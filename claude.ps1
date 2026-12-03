# claude.ps1 - install/update Claude Code and point it at DeepSeek.
#
#   irm https://get.mahanak.dev/claude.ps1 | iex
#
# Interactive. Needs Node.js 18+ and npm; Git for Windows is recommended.
$ErrorActionPreference = "Stop"

$ConfigDir = Join-Path $HOME ".config\claude-deepseek"
$EnvFile   = Join-Path $ConfigDir "env.ps1"

# --- DeepSeek endpoint and model catalogue -----------------------------------
# Edit these arrays if DeepSeek renames models; the menus follow them.
$BaseUrl       = "https://api.deepseek.com/anthropic"
$EffortLevel   = "medium"          # never "max": it burns 20k-30k thinking tokens per turn
$AutoModeModel = "deepseek-flash"  # cheap model for Claude Code's own permission checks
$CompactWindow = "786432"          # auto-compact at ~75% of a 1M-token context

$ModelIds = @(
    "deepseek-v4-pro[1m]",
    "deepseek-flash[1m]",
    "deepseek-flash"
)
$ModelNotes = @(
    "heavy reasoning, 1M context",
    "fast/cheap, 1M context",
    "fast/cheap, standard context"
)

function Test-Dependencies {
    if (-not (Get-Command node -ErrorAction SilentlyContinue) -or -not (Get-Command npm -ErrorAction SilentlyContinue)) {
        Write-Host "Error: Node.js 18+ and npm are required. Install with: winget install OpenJS.NodeJS.LTS" -ForegroundColor Red
        return $false
    }
    if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
        Write-Host "Warning: Git for Windows is recommended for Claude Code (winget install Git.Git)." -ForegroundColor Yellow
    }
    $nodeMajor = [int]((node -v).TrimStart('v').Split('.')[0])
    if ($nodeMajor -lt 18) {
        Write-Host "Error: Node.js 18+ required (found $(node -v))." -ForegroundColor Red
        return $false
    }
    return $true
}

function Install-OrUpdateClaude {
    if (-not (Test-Dependencies)) { return $false }

    Write-Host "Installing / updating @anthropic-ai/claude-code..." -ForegroundColor Cyan
    # Out-Host keeps npm's output out of this function's pipeline, so the
    # boolean return value stays the only thing callers see.
    npm install -g @anthropic-ai/claude-code@latest | Out-Host
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Error: npm install failed. If it was a permissions error, set a user-level prefix with 'npm config set prefix'." -ForegroundColor Red
        return $false
    }
    Write-Host "Claude Code: $(claude --version)" -ForegroundColor Green
    return $true
}

function Select-Model {
    param([string]$Tier, [int]$DefaultChoice)

    Write-Host ""
    Write-Host "Select model for ${Tier}:" -ForegroundColor Cyan
    for ($i = 0; $i -lt $ModelIds.Count; $i++) {
        Write-Host ("  {0}) {1,-22} ({2})" -f ($i + 1), $ModelIds[$i], $ModelNotes[$i])
    }
    Write-Host ("  {0}) Custom model ID" -f ($ModelIds.Count + 1))

    $choice = Read-Host "Choice [$DefaultChoice]"
    if ([string]::IsNullOrWhiteSpace($choice)) { $choice = [string]$DefaultChoice }

    $n = 0
    if ([int]::TryParse($choice, [ref]$n)) {
        if ($n -ge 1 -and $n -le $ModelIds.Count) { return $ModelIds[$n - 1] }
        if ($n -eq $ModelIds.Count + 1) {
            $custom = Read-Host "Enter custom model ID"
            if (-not [string]::IsNullOrWhiteSpace($custom)) { return $custom.Trim() }
        }
    }
    return $ModelIds[1]
}

function ConvertTo-PsQuoted {
    param([string]$Value)
    return "'" + ($Value -replace "'", "''") + "'"
}

function Protect-File {
    param([string]$Path)
    # The file holds the API key; grant access to the current user only.
    try { & icacls $Path /inheritance:r /grant:r "$($env:USERNAME):(F)" 2>$null | Out-Null } catch { }
}

function Write-EnvFile {
    param([System.Collections.IDictionary]$EnvMap)

    if (-not (Test-Path $ConfigDir)) { New-Item -ItemType Directory -Path $ConfigDir -Force | Out-Null }
    $lines = foreach ($entry in $EnvMap.GetEnumerator()) {
        '$env:{0} = {1}' -f $entry.Key, (ConvertTo-PsQuoted ([string]$entry.Value))
    }
    Set-Content -Path $EnvFile -Value ($lines -join "`r`n") -Encoding UTF8
    Protect-File $EnvFile
}

function Write-JsonConfig {
    param([string]$TargetPath, [System.Collections.IDictionary]$EnvMap)

    $dir = Split-Path -Parent $TargetPath
    if ($dir -and -not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }

    # Merge into an existing file so unrelated settings survive.
    $settings = [ordered]@{}
    if (Test-Path $TargetPath) {
        $raw = Get-Content -Path $TargetPath -Raw
        if (-not [string]::IsNullOrWhiteSpace($raw)) {
            try { $existing = $raw | ConvertFrom-Json }
            catch {
                Write-Host "Error: $TargetPath is not valid JSON; refusing to overwrite it." -ForegroundColor Red
                return
            }
            if ($existing -is [System.Management.Automation.PSCustomObject]) {
                foreach ($prop in $existing.PSObject.Properties) { $settings[$prop.Name] = $prop.Value }
            }
        }
    }

    $envSection = [ordered]@{}
    if ($settings.Contains("env") -and $settings["env"]) {
        foreach ($prop in $settings["env"].PSObject.Properties) { $envSection[$prop.Name] = $prop.Value }
    }
    foreach ($key in $EnvMap.Keys) { $envSection[$key] = $EnvMap[$key] }
    $settings["env"] = $envSection

    $payload = $settings | ConvertTo-Json -Depth 8
    Set-Content -Path $TargetPath -Value $payload -Encoding UTF8
    Protect-File $TargetPath
    Write-Host "Wrote configuration to $TargetPath" -ForegroundColor Green
}

function Install-Wrapper {
    param([System.Collections.IDictionary]$EnvMap)

    Write-EnvFile $EnvMap

    $profileDir = Split-Path -Parent $PROFILE
    if ($profileDir -and -not (Test-Path $profileDir)) { New-Item -ItemType Directory -Path $profileDir -Force | Out-Null }
    if (-not (Test-Path $PROFILE)) { New-Item -ItemType File -Path $PROFILE -Force | Out-Null }

    $profileText = Get-Content -Path $PROFILE -Raw -ErrorAction SilentlyContinue
    if ($profileText -notmatch "function claude-ds") {
        $keys = ($EnvMap.Keys | ForEach-Object { "        '$_'" }) -join "`r`n"
        $template = @'
# DeepSeek wrapper for Claude Code
function claude-ds {
    $dsKeys = @(
__KEYS__
    )
    $dsSaved = @{}
    foreach ($k in $dsKeys) {
        $dsSaved[$k] = [Environment]::GetEnvironmentVariable($k, 'Process')
    }
    . "__ENVFILE__"
    try {
        & claude @args
    }
    finally {
        foreach ($k in $dsKeys) {
            [Environment]::SetEnvironmentVariable($k, $dsSaved[$k], 'Process')
        }
    }
}
'@
        $snippet = $template.Replace('__KEYS__', $keys).Replace('__ENVFILE__', $EnvFile)
        Add-Content -Path $PROFILE -Value $snippet -Encoding UTF8
        Write-Host "Added 'claude-ds' to $PROFILE" -ForegroundColor Green
    }
    else {
        Write-Host "'claude-ds' is already defined in $PROFILE" -ForegroundColor Yellow
    }

    Write-Host "DeepSeek settings saved to $EnvFile" -ForegroundColor Green
    Write-Host "Restart PowerShell or run '. `$PROFILE', then start a session with 'claude-ds'."
}

function Configure-DeepSeek {
    $secure = Read-Host "Enter DeepSeek API Key" -AsSecureString
    if (-not $secure -or $secure.Length -eq 0) {
        Write-Host "Error: API key cannot be empty." -ForegroundColor Red
        return
    }
    $bstr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure)
    try { $apiKey = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($bstr) }
    finally { [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($bstr) }

    $envMap = [ordered]@{
        ANTHROPIC_BASE_URL                       = $BaseUrl
        ANTHROPIC_AUTH_TOKEN                     = $apiKey
        ANTHROPIC_API_KEY                        = $apiKey
        ANTHROPIC_MODEL                          = (Select-Model "Primary / Default" 2)
        ANTHROPIC_DEFAULT_OPUS_MODEL             = (Select-Model "Opus tier" 1)
        ANTHROPIC_DEFAULT_SONNET_MODEL           = (Select-Model "Sonnet tier" 2)
        ANTHROPIC_DEFAULT_HAIKU_MODEL            = (Select-Model "Haiku tier" 3)
        CLAUDE_CODE_SUBAGENT_MODEL               = (Select-Model "Subagent tier" 3)
        CLAUDE_CODE_EFFORT_LEVEL                 = $EffortLevel
        CLAUDE_CODE_AUTO_MODE_SERVER             = "0"
        CLAUDE_CODE_AUTO_MODE_MODEL              = $AutoModeModel
        CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS   = "1"
        CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC = "1"
        CLAUDE_CODE_AUTO_COMPACT_WINDOW          = $CompactWindow
    }

    Write-Host ""
    Write-Host "Where should this configuration be saved?"
    Write-Host "  1) Isolated 'claude-ds' function in your PowerShell profile"
    Write-Host "  2) Project-local .claude\settings.local.json (current directory)"
    Write-Host "  3) Global ~/.claude/settings.json"
    $target = Read-Host "Choice [1]"
    if ([string]::IsNullOrWhiteSpace($target)) { $target = "1" }

    switch ($target) {
        "1" { Install-Wrapper $envMap }
        "2" {
            Write-JsonConfig (Join-Path (Get-Location) ".claude\settings.local.json") $envMap
            Write-Host "This file holds your API key - keep it out of version control." -ForegroundColor Yellow
        }
        "3" { Write-JsonConfig (Join-Path $HOME ".claude\settings.json") $envMap }
        default { Write-Host "Invalid choice." -ForegroundColor Red }
    }
}

function Show-Status {
    Write-Host ""
    Write-Host "--- Environment Status ---" -ForegroundColor Cyan
    $nodeVersion = if (Get-Command node -ErrorAction SilentlyContinue) { node -v } else { "not installed" }
    $claudeVersion = if (Get-Command claude -ErrorAction SilentlyContinue) { claude --version } else { "not installed" }
    Write-Host "Node:           $nodeVersion"
    Write-Host "Claude Code:    $claudeVersion"
    Write-Host "Wrapper config: $(if (Test-Path $EnvFile) { $EnvFile } else { 'none' })"

    $localCfg = Join-Path (Get-Location) ".claude\settings.local.json"
    if (Test-Path $localCfg) { Write-Host "Project config: $localCfg" }
    $globalCfg = Join-Path $HOME ".claude\settings.json"
    if (Test-Path $globalCfg) { Write-Host "Global config:  $globalCfg" }
}

do {
    Write-Host ""
    Write-Host "=== Claude Code + DeepSeek Setup ===" -ForegroundColor Yellow
    Write-Host "1) Full setup (install/update + configure DeepSeek)"
    Write-Host "2) Install / update Claude Code only"
    Write-Host "3) Configure / reconfigure DeepSeek models & key"
    Write-Host "4) Check status"
    Write-Host "5) Exit"
    $opt = Read-Host "Select an option [1-5]"

    switch ($opt) {
        "1" { if (Install-OrUpdateClaude) { Configure-DeepSeek } }
        "2" { $null = Install-OrUpdateClaude }
        "3" { Configure-DeepSeek }
        "4" { Show-Status }
        "5" { }
        default { Write-Host "Invalid option." -ForegroundColor Red }
    }
} while ($opt -ne "5")
