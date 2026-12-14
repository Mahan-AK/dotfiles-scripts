# The LLM landscape — 2026-W51

As of 2026-12-14: **105 live models** from 14 developers, plus 2 deprecated or retired. Evidence base: 185 observations and 133 scoped capability claims.

Specs come from provider catalogues (context, price, modalities). Evidence comes only from instruments recorded in `dist/model_landscape.json`; a blank evidence cell means no measurement exists for that model, not that the model is weak.

## Task leaders — with evidence

Top three measured models per construct. Percentile is within each instrument; the instrument and its status are shown because a discriminating instrument and an `unknown` one are not equivalent evidence.

| construct | leader | percentile | evidence |
|---|---|---|---|
| `agentic_computer_use` | **Claude Opus 5** | 0.83 | osworld-2.1/2.1/audit 44.33 (2026-12-01, discriminating) |
| `agentic_stateful_workflow` | **Qwen3.8 Max** | 0.91 | tau-bench/tau3-banking.v1.0.1/sierra 55.15 (2026-08-03, discriminating) |
| `context_long_utilization` | **Gemini 3.5 Flash Lite** | 0.50 | gdm-mrcr/v2/audit 72.2 (2026-07-21, unknown) _(instrument not confirmed discriminating)_ |
| `expression_writing` | **DeepSeek V4.1 Flash** | 0.93 | tonebench/2026-12/audit 80.8 (2026-12-04, unknown) _(instrument not confirmed discriminating)_ |
| `knowledge_parametric` | **GPT-6.3 Astra** | 0.50 | aa-omniscience/v1.1/aa 33.66 (2026-12-14, discriminating) |
| `perception_visual_documents` | **Qwen3.8 Max** | 0.83 | charxiv/v1/princeton 93.5 (2026-12-03, unknown) _(instrument not confirmed discriminating)_ |
| `reasoning_closed` | **Gemini 4 Argon** | 0.98 | livebench-reasoning/2026-11-06/audit 95.1 (2026-11-06, discriminating) |
| `reasoning_novel_adaptation` | **GPT-6.2 Astra** | 0.95 | arc-agi/2/owner 95.8 (2026-11-17, saturated) _(instrument not confirmed discriminating)_ |
| `research_hard_retrieval` | **Gemini 4 Carbon** | 0.94 | browsecomp/v1/openai 87 (2026-11-30, integrity_compromised) _(instrument not confirmed discriminating)_ |
| `research_synthesis` | **Amazon Ergo** | 0.50 | finance-agent/v2.1/audit 61.72 (2026-12-02, discriminating) |
| `software_algorithmic` | **GPT-6.2 Astra** | 0.98 | livebench-coding/2026-11-06/audit 91.9 (2026-11-06, discriminating) |
| `software_repo_repair` | **Claude Fable 5.2** | 0.94 | frontiercode/2.0/cognition 50.2 (2026-12-05, discriminating) |
| `software_terminal_ops` | **GPT-6.3 Astra** | 0.95 | terminal-bench/4.1/aa 79 (2026-12-14, discriminating) |

## Choosing by criteria

| question | model | basis |
|---|---|---|
| Measures best overall (composite v1, equal weights) | **Gemini 4 Argon** | composite v1: mean percentile 0.88 over 2 constructs with discriminating instruments (equal weights; not a universal ranking) |
| Capability per dollar (non-dominated pairs) | **Gemini 4 Argon** | non-dominated: percentile 0.88 at $20.00/Mtok output |
| Published weights (licence not evaluated) | **DeepSeek V4.1 Flash 1017** | published weights, mean percentile 0.52 (licence terms not evaluated) |
| Best small / fast variant (name proxy) | **Gemini 3.7 Flash** | small/fast variant, mean percentile 0.75 |
| Cheapest priced endpoint | **Qwen3.7 Flash** | $0.13/Mtok output (no capability evidence — price alone) |
| Largest advertised context | **GPT-5.6 Luna** | 1050k context (no capability evidence) |
| Experimental / preview | **DeepSeek V4 Flash Vision Exp** | preview / restricted access |

_Criteria and their computability are defined in `registry/selection_criteria.yaml`, which also records the phrases that sound like criteria but do not support a verdict ("most intelligent", "best value", "open source"). A criterion with no measured model behind it is omitted rather than filled with a guess._

## Recent changes

**New in the last 14 days (10):** `deepseek-v4.1-flash-1214`, `ergo-1.0`, `gemini-nano-banana-3`, `gpt-6-luna-healthcare`, `gpt-6.1-terra-healthcare`, `gpt-6.3-astra`, `gpt-6.3-astra-healthcare`, `minimax-m4`, `muse-ember-1.1`, `qwen4-35b-a3b`

**Material events queued for research:**

- `catalog_added` meta/muse-ember-1.1 — new in a catalogue; new in-scope model from an onboarded developer
- `catalog_added` openai/gpt-6.3-astra — new in a catalogue; new in-scope model from an onboarded developer

## Live models by developer

### openai — 21 models

| model | what it is | context | $/Mtok in→out | inputs | weights | evidence |
|---|---|---|---|---|---|---|
| **GPT-5.6 Cyber** (`gpt-5.6-cyber`) | GPT-5.6 Cyber is OpenAI's purpose-trained cybersecurity model for approved defenders conducting authorized vulnerability research, exploit validati… | 400k | $12.50 → $75.00 | text, image | closed | — |
| **GPT-6 Astra** (`gpt-6-astra`) | GPT-6 Astra is OpenAI's flagship model for demanding end-to-end work. It is suited for advanced analysis, software engineering, deep research, scie… | 1050k | $10.00 → $50.00 | text, image, pdf | closed | strong reasoning novel adaptation (low); strong software algorithmic (low) |
| **Gpt 6 Astra Healthcare** (`gpt-6-astra-healthcare`) | No vendor description recovered. Listed by 1 provider (openai). Advertised context 1050k. Inputs: image, pdf, text. Closed weights. Licence recorde… | 1050k | $10.00 → $50.00 | text, image, pdf | closed | — |
| **GPT-6.2 Astra** (`gpt-6.2-astra`) | Our most capable model for your hardest projects, from start to finish. | 1050k | $8.00 → $40.00 | text, image, pdf | closed | strong reasoning novel adaptation (low); strong software algorithmic (low) |
| **Gpt 6.2 Astra Healthcare** (`gpt-6.2-astra-healthcare`) | No vendor description recovered. Listed by 1 provider (openai). Advertised context 1050k. Inputs: image, pdf, text. Closed weights. Licence recorde… | 1050k | $8.00 → $40.00 | text, image, pdf | closed | — |
| **GPT-6.3 Astra** (`gpt-6.3-astra`) | — | 1050k | $8.00 → $40.00 | text, image, pdf, audio | closed | strong software repo repair (medium); strong software terminal ops (medium) |
| **GPT 6.3 Astra Healthcare** (`gpt-6.3-astra-healthcare`) | — | 1050k | $8.00 → $40.00 | text, image, pdf, audio | closed | — |
| **Gpt Live 1** (`gpt-live-1`) | No vendor description recovered. Closed weights. Licence recorded as proprietary. | — | — | — | closed | — |
| **GPT-5.6 Luna** (`gpt-5.6-luna`) | GPT-5.6 Luna is a fast, cost-efficient model in OpenAI's GPT-5.6 series. It is suited for high-volume, latency-sensitive tasks such as chat, classi… | 1050k | $0.20 → $1.20 | text, image, pdf | closed | adequate expression writing (low) |
| **GPT-6 Luna** (`gpt-6-luna`) | GPT-6 Luna is our most efficient model for focused, high-volume tasks. | 1050k | $0.10 → $0.50 | text, image, pdf | closed | weak reasoning closed (low); weak software algorithmic (low) |
| **GPT 6 Luna Healthcare** (`gpt-6-luna-healthcare`) | — | 1050k | $0.10 → $0.50 | text, image, pdf | closed | — |
| **Gpt Realtime 2.1** (`gpt-realtime-2.1`) | No vendor description recovered. Closed weights. Licence recorded as proprietary. | — | — | — | closed | — |
| **GPT-5.6 Sol** (`gpt-5.6-sol`) | GPT-5.6 Sol is the flagship model in OpenAI's GPT-5.6 series. It is suited for complex reasoning, coding, and agentic workflows, and is particularl… | 1050k | $5.00 → $30.00 | text, image, pdf | closed | weak agentic stateful workflow (low); weak reasoning novel adaptation (low) |
| **GPT-6 Sol** (`gpt-6-sol`) | GPT-6 Sol is the cost-efficient high-end model in OpenAI's GPT-6 series, positioned below the flagship GPT-6 Astra and above the fast GPT-6 Luna ti… | 1050k | $2.00 → $10.00 | text, image, pdf | closed | strong software repo repair (low) |
| **GPT-6.1 Sol** (`gpt-6.1-sol`) | GPT-6.1 Sol is an upgrade to GPT-6 Sol from OpenAI, positioned below the flagship GPT-6 Astra in the GPT-6 series. It is suited for agentic coding,… | 1050k | $2.00 → $10.00 | text, image, pdf | closed | strong reasoning closed (high); strong reasoning novel adaptation (low) |
| **Gpt 6.1 Sol Healthcare** (`gpt-6.1-sol-healthcare`) | No vendor description recovered. Listed by 1 provider (openai). Advertised context 1050k. Inputs: image, pdf, text. Closed weights. Licence recorde… | 1050k | $2.00 → $10.00 | text, image, pdf | closed | — |
| **GPT-6.2 Sol** (`gpt-6.2-sol`) | Our go-to model for everyday work, from coding to powering agents at scale. | 1050k | $2.00 → $10.00 | text, image, pdf | closed | adequate reasoning closed (high); adequate software algorithmic (low) |
| **Gpt 6.2 Sol Healthcare** (`gpt-6.2-sol-healthcare`) | No vendor description recovered. Listed by 1 provider (openai). Advertised context 1050k. Inputs: image, pdf, text. Closed weights. Licence recorde… | 1050k | $2.00 → $10.00 | text, image, pdf | closed | — |
| **GPT-5.6 Terra** (`gpt-5.6-terra`) | GPT-5.6 Terra is a balanced model in OpenAI's GPT-5.6 series, positioned between the flagship Sol tier and the cost-efficient Luna tier. It is suit… | 1050k | $2.00 → $12.00 | text, image, pdf | closed | adequate reasoning closed (low); adequate software algorithmic (low) |
| **GPT-6.1 Terra** (`gpt-6.1-terra`) | GPT-6.1 Terra is the mid-tier model in OpenAI's GPT-6.1 series, priced below GPT-6.1 Sol. It is suited for everyday agentic, coding, and writing wo… | 1050k | $1.00 → $5.00 | text, image, pdf | closed | strong software algorithmic (low); weak reasoning closed (high) |
| **GPT 6.1 Terra Healthcare** (`gpt-6.1-terra-healthcare`) | — | 1050k | $1.00 → $5.00 | text, image, pdf | closed | — |

### google — 15 models

| model | what it is | context | $/Mtok in→out | inputs | weights | evidence |
|---|---|---|---|---|---|---|
| **Gemini 4 Argon** (`gemini-4-argon`) | Gemini 4 Argon is Google's flagship reasoning model, built for complex software engineering, deep mathematical and scientific problem solving, and … | 1048k | $4.00 → $20.00 | text, image, video, audio, pdf | closed | strong reasoning closed (low); strong software algorithmic (low) |
| **Gemini 4 Carbon** (`gemini-4-carbon`) | Gemini 4 Carbon (gemini-4-carbon) is our most capable reasoning model, built for complex software engineering, mathematical and scientific problem … | 1048k | $4.00 → $20.00 | text, image, video, audio, pdf | closed | strong reasoning novel adaptation (low); strong research hard retrieval (low) |
| **Gemini 4 Hydrogen** (`gemini-4-hydrogen`) | Gemini 4 Hydrogen (gemini-4-hydrogen) brings cutting-edge intelligence to everyone, with speed and efficiency for everyday coding and agentic workf… | 1048k | $1.50 → $7.50 | text, image, video, audio, pdf | closed | adequate research hard retrieval (low); adequate software algorithmic (low) |
| **Gemini 4 Neon** (`gemini-4-neon`) | Gemini 4 Neon (gemini-4-neon) brings frontier-level intelligence with fast end-to-end task completion across complex software engineering, knowledg… | 1048k | $3.00 → $15.00 | text, image, video, audio, pdf | closed | strong research hard retrieval (low); strong software algorithmic (low) |
| **Gemini 3.6 Flash** (`gemini-3.6-flash`) | Gemini 3.6 Flash provides sustained frontier-level intelligence optimized for real-world tasks at a higher speed and lower cost. Designed for the a… | 1048k | $0.75 → $3.75 | text, image, video, audio, pdf | closed | weak software repo repair (medium) |
| **Gemini 3.7 Flash** (`gemini-3.7-flash`) | {% callout type="caution" %} Deprecated: Gemini 3.7 Flash (gemini-3.7-flash) is deprecated and has been replaced by Gemini 3.8 Flash (gemini-3.8-fl… | 1048k | $0.75 → $3.75 | text, image, video, audio, pdf | closed | adequate software repo repair (high) |
| **Gemini 3.8 Flash** (`gemini-3.8-flash`) | Gemini 3.8 Flash is our most intelligent Flash model, engineered for long-horizon software engineering, autonomous agents, and complex enterprise w… | 1048k | $0.75 → $3.75 | text, image, video, audio, pdf | closed | adequate reasoning closed (low); weak software algorithmic (low) |
| **Gemini Flash Latest** (`gemini-flash-latest`) | This model always redirects to the latest model in the Gemini Flash family. | — | — | — | closed | — |
| **Gemini 3.5 Flash Lite** (`gemini-3.5-flash-lite`) | Gemini 3.5 Flash-Lite is a low-latency, cost-effective multimodal model optimized for high-throughput, low-cost execution for subagent tasks and do… | 1048k | $0.30 → $2.50 | text, image, video, audio, pdf | closed | adequate context long utilization (low); weak software repo repair (low) |
| **Gemini Flash Lite Latest** (`gemini-flash-lite-latest`) | No vendor description recovered. Closed weights. Licence recorded as proprietary. | — | — | — | closed | — |
| **Gemini 3.8 Live** (`gemini-3.8-live`) | {% callout type="note" %} Gemini 4 Live (gemini-4-live) is now available with over 3x faster Time to First Audio, configurable thinking levels, ove… | — | — | — | closed | — |
| **Gemini 3.8 Live Extended Thinking** (`gemini-3.8-live-extended-thinking`) | {% callout type="note" %} Gemini 4 Live (gemini-4-live) is now available, unifying fast default mode and configurable thinking levels (LOW, MEDIUM,… | — | — | — | closed | — |
| **Gemini Omni 1.2 Flash** (`gemini-omni-1.2-flash`) | Start building free of charge with generous limits, then scale up with prepaid and pay-as-you-go pricing for your production-ready applications. To… | 131k | $1.50 → $9.00 | text, image, video | closed | — |
| **Nano Banana 2.1** (`gemini-nano-banana-2.1`) | No vendor description recovered. Listed by 2 providers (google-vertex, openrouter). Advertised context 131k. Inputs: image, pdf, text, video. Close… | 65k | $1.50 → $7.50 | image, text | closed | — |
| **Nano Banana 3** (`gemini-nano-banana-3`) | — | 131k | $1.50 → $7.50 | image, text | closed | — |

### qwen — 11 models

| model | what it is | context | $/Mtok in→out | inputs | weights | evidence |
|---|---|---|---|---|---|---|
| **Qwen3.8 2.4T A95B** (`qwen3.8.2.4t-a95b`) | No vendor description recovered. Listed by 1 provider (openrouter). Advertised context 1000k. Inputs: text. Published weights. Licence recorded as … | 1000k | $2.00 → $6.00 | text | open | — |
| **Qwen4 35B A3B** (`qwen4-35b-a3b`) | Qwen4-35B-A3B is an open-weight multimodal model from Alibaba's Qwen team, built on the same architecture as Qwen4 Max. It is suited for coding, to… | 1048k | $0.06 → $0.36 | text, image, video | open | — |
| **Qwen3.7 Flash** (`qwen3.7-flash`) | Qwen3.7 Flash is a vision-language reasoning model from Alibaba. It is suited for multimodal agents, visual coding, search, and computer interactio… | 1000k | $0.03 → $0.13 | text, image, video | closed | — |
| **Qwen3.8 Flash** (`qwen3.8-flash`) | Qwen3.8 Flash is a multimodal reasoning model from Alibaba. It is suited for coding assistance, agentic workflows, visual understanding, document a… | 1000k | $0.15 → $0.47 | text, image, video | closed | — |
| **Qwen3.8 Flash Next** (`qwen3.8-flash-next`) | No vendor description recovered. Published weights. Licence recorded as qwen-community-1.0. | — | — | — | open | — |
| **Qwen3.8 Max** (`qwen3.8-max`) | No vendor description recovered. Listed by 1 provider (alibaba). Advertised context 1000k. Inputs: image, pdf, text, video. Closed weights. | 1000k | $2.00 → $6.00 | text, image, video, pdf | closed | strong agentic stateful workflow (low); strong perception visual documents (low) |
| **Qwen3.8 Max (0902)** (`qwen3.8-max-0902`) | Qwen3.8 Max 0902 is an updated snapshot of Qwen3.8 Max from Alibaba's Qwen team. It is a 2.4-trillion-parameter mixture-of-experts model that accep… | 1000k | $2.00 → $6.00 | text, image, video | closed | — |
| **Qwen3.8 Max Prime** (`qwen3.8-max-prime`) | Qwen3.8 Max Prime is a higher-throughput variant of Qwen3.8 Max from Alibaba's Qwen team, served as a separate SKU at a higher price point. It acce… | 1000k | $4.00 → $12.00 | text, image, video | closed | — |
| **Qwen4 Max** (`qwen4-max`) | Qwen4 Max is the flagship model in Alibaba's Qwen4 series. It accepts text, image, and video input and returns text, with a 1M-token context window… | 1000k | $1.43 → $4.28 | text, image, video | closed | strong reasoning closed (low); weak software algorithmic (low) |
| **Qwen3.8 Omni Flash** (`qwen3.8-omni-flash`) | Qwen3.8 Omni Flash is an omni-modal reasoning model from Alibaba, the first Qwen model built around agentic capabilities with native audio-video un… | 1000k | $0.15 → $0.47 | text, image, audio, video | closed | weak perception visual documents (low) |
| **Qwen3.7 Plus** (`qwen3.7-plus`) | Qwen3.7-Plus is a cost-effective model in Alibaba's Qwen3.7 series. It supports text and image input with text output, building on the series' text… | 1000k | $0.32 → $1.28 | text, image | closed | — |

### anthropic — 10 models

| model | what it is | context | $/Mtok in→out | inputs | weights | evidence |
|---|---|---|---|---|---|---|
| **Claude Fable 5** (`claude-fable-5`) | Claude Fable 5 is a Mythos-class model from Anthropic, built for autonomous knowledge work and coding. It supports text, image, and file inputs wit… | 1000k | $10.00 → $50.00 | text, image, pdf | closed | weak agentic stateful workflow (low) |
| **Claude Fable 5.1** (`claude-fable-5.1`) | Claude Fable 5.1 improves on Claude Fable 5 across the board, with the biggest gains in agentic coding, long-running agentic workflows, and knowled… | 1000k | $10.00 → $50.00 | text, image, pdf | closed | strong software algorithmic (low); conflicting reasoning closed (medium) |
| **Claude Fable 5.2** (`claude-fable-5.2`) | No vendor description recovered. Listed by 5 providers (amazon-bedrock, anthropic, azure, google-vertex). Advertised context 1000k. Inputs: image, … | 1000k | $8.00 → $40.00 | text, image, pdf | closed | strong research hard retrieval (low); strong software repo repair (low) |
| **Claude Haiku 5.5** (`claude-haiku-5.5`) | Claude Haiku 5.5 is Anthropic's small, fast model for high-volume, cost-sensitive work such as summarization, subagents, and browser use. It succee… | 1000k | $0.10 → $0.50 | text, image, pdf | closed | adequate software algorithmic (low); weak reasoning closed (low) |
| **Claude Mythos 5** (`claude-mythos-5`) | Claude Mythos 5 is the same model as Claude Fable 5, offered by Anthropic to organizations verified through its verification programs (such as the … | — | — | — | closed | — |
| **Claude Mythos 5.1** (`claude-mythos-5.1`) | Claude Mythos 5.1 is the same model as Claude Fable 5.1, offered by Anthropic to organizations verified through its verification programs (such as … | — | — | — | closed | weak software terminal ops (low) |
| **Claude Opus 5** (`claude-opus-5`) | Claude Opus 5 is Anthropic’s flagship model for demanding reasoning, coding, and long-horizon agentic work. It is particularly strong at end-to-end… | 1000k | $5.00 → $25.00 | text, image, pdf | closed | strong agentic computer use (low); strong agentic stateful workflow (low) |
| **Claude Opus 5.5** (`claude-opus-5.5`) | Claude Opus 5.5 is Anthropic's flagship model for demanding reasoning, coding, and long-horizon agentic work, succeeding Claude Opus 5. It is parti… | 1000k | $4.00 → $20.00 | text, image, pdf | closed | strong software terminal ops (high); strong software algorithmic (low) |
| **Claude Sonnet 5** (`claude-sonnet-5`) | Sonnet 5 is Anthropic's most capable Sonnet-class model, with frontier performance across coding, agents, and professional work. It supports adapti… | 1000k | $2.00 → $10.00 | text, image, pdf | closed | weak expression writing (low) |
| **Claude Sonnet 5.5** (`claude-sonnet-5.5`) | Claude Sonnet 5.5 is Anthropic's Sonnet-class model for well-scoped everyday work, succeeding Claude Sonnet 5 as a direct upgrade. It is especially… | 1000k | $2.00 → $10.00 | text, image, pdf | closed | strong reasoning closed (low); adequate software algorithmic (low) |

### meta — 7 models

| model | what it is | context | $/Mtok in→out | inputs | weights | evidence |
|---|---|---|---|---|---|---|
| **Muse Ember 1.0** (`muse-ember-1.0`) | No vendor description recovered. Listed by 2 providers (meta, openrouter). Advertised context 1048k. Inputs: audio, image, pdf, text, video. Closed… | 1048k | $0.10 → $0.50 | text, image, video, pdf, audio | closed | — |
| **Muse Ember 1.1** (`muse-ember-1.1`) | — | 1048k | $0.07 → $0.35 | text, image, video, pdf, audio | closed | adequate agentic computer use (low) |
| **Muse Glimmer 30B** (`muse-glimmer-30b`) | Muse Glimmer 30B is a dense, open-weight multimodal model from Meta Superintelligence Labs, distilled from Muse Spark and optimized for autonomous … | 131k | $0.30 → $1.20 | text, image | open | — |
| **Muse Spark 1.2** (`muse-spark-1.2`) | Muse Spark 1.2 is a reasoning model from Meta, designed for complex agentic tasks. It accepts text, images, video, and PDF documents, returns text,… | 1048k | $1.25 → $4.25 | text, image, video, pdf, audio | closed | weak agentic stateful workflow (low) |
| **Muse Spark 1.3** (`muse-spark-1.3`) | Muse Spark 1.3 is a multimodal reasoning model from Meta for long-running agentic, multi-agent, and coding workflows. It is designed to keep track … | 1048k | $1.25 → $4.25 | text, image, video, pdf, audio | closed | strong software algorithmic (low); adequate reasoning closed (low) |
| **Muse Spark Open** (`muse-spark-open`) | Guides, API reference, and examples for building with Meta models. Site navigation links open website pages; documentation links in the remaining s… | 1048k | $1.25 → $4.25 | text, image, video, pdf, audio | open | weak reasoning closed (low); weak software algorithmic (low) |
| **Muse Wonder 1.0** (`muse-wonder-1.0`) | No vendor description recovered. Listed by 2 providers (meta, openrouter). Advertised context 1048k. Inputs: audio, image, pdf, text, video. Closed… | 1048k | $4.00 → $20.00 | text, image, video, pdf, audio | closed | adequate reasoning closed (low); weak software algorithmic (low) |

### nvidia — 6 models

| model | what it is | context | $/Mtok in→out | inputs | weights | evidence |
|---|---|---|---|---|---|---|
| **Ising Calibration 1.5 31B** (`ising-calibration-1.5-31b`) | No vendor description recovered. Listed by 1 provider (nvidia). Advertised context 262k. Inputs: image, text. Published weights. Licence recorded a… | 262k | $0.00 → $0.00 | text, image | open | — |
| **Nemotron 3.5 Bolt E4B** (`nemotron-3.5-bolt-e4b`) | No vendor description recovered. Listed by 1 provider (nvidia). Advertised context 65k. Inputs: text. Published weights. Licence recorded as OpenMD… | 65k | $0.00 → $0.00 | text | open | — |
| **Nemotron 3.5 Lightning** (`nemotron-3.5-lightning`) | NVIDIA Nemotron 3.5 Lightning is an open mixture-of-experts model from NVIDIA, with 3B active parameters out of 30B total. It is suited for high-th… | 262k | $0.00 → $0.00 | text | open | — |
| **Nemotron 3.5 Content Safety** (`nemotron-3.5-content-safety`) | No vendor description recovered. Listed by 1 provider (nvidia). Advertised context 128k. Inputs: image, text. Published weights. Licence recorded a… | 128k | $0.00 → $0.00 | text, image | open | — |
| **Nemotron 3.5 Super Vl 120B A12B** (`nemotron-3.5-super-vl-120b-a12b`) | No vendor description recovered. Listed by 2 providers (nvidia, openrouter). Advertised context 1048k. Inputs: image, text, video. Published weight… | 1048k | $0.00 → $0.00 | text, image, video | open | — |
| **Nemotron 3 Ultra** (`nemotron-3-ultra-550b-a55b`) | NVIDIA Nemotron 3 Ultra is an open frontier-reasoning and orchestration model from NVIDIA, with 55B active parameters out of 550B total (MoE). Buil… | 1000k | $0.00 → $0.00 | text | open | — |

### zai — 6 models

| model | what it is | context | $/Mtok in→out | inputs | weights | evidence |
|---|---|---|---|---|---|---|
| **GLM 5.2** (`glm-5.2`) | Use GLM models like GLM-5.4, GLM-5.3, GLM-5.3-Flash, GLM-5.3-FlashX, GLM-5.3-FlashX-Legal, GLM-5.2 & GLM-5-Turbo for AI coding in Claude Code, Kilo… | 1048k | $7000.00 → $5.80 | text | open | weak reasoning novel adaptation (low) |
| **GLM 5.3** (`glm-5.3`) | Use GLM models like GLM-5.4, GLM-5.3, GLM-5.3-Flash, GLM-5.3-FlashX, GLM-5.3-FlashX-Legal, GLM-5.2 & GLM-5-Turbo for AI coding in Claude Code, Kilo… | 1048k | $0.07 → $1.40 | text | open | strong expression writing (low) |
| **GLM 5.4** (`glm-5.4`) | Use GLM models like GLM-5.4, GLM-5.3, GLM-5.3-Flash, GLM-5.3-FlashX, GLM-5.3-FlashX-Legal, GLM-5.2 & GLM-5-Turbo for AI coding in Claude Code, Kilo… | 1048k | $1.40 → $4.40 | text, image, video | closed | weak reasoning closed (low); weak software algorithmic (low) |
| **GLM 5.3 Flash** (`glm-5.3-flash`) | Use GLM models like GLM-5.4, GLM-5.3, GLM-5.3-Flash, GLM-5.3-FlashX, GLM-5.3-FlashX-Legal, GLM-5.2 & GLM-5-Turbo for AI coding in Claude Code, Kilo… | 1048k | $0.15 → $0.50 | text, image, video | open | weak reasoning closed (low); weak software algorithmic (low) |
| **GLM 5.3 FlashX** (`glm-5.3-flashx`) | GLM-5.3-FlashX is the high-speed variant of Z.ai's GLM-5.3-Flash, a native multimodal model delivering inference speeds of up to 200 tokens/s. Buil… | 1048k | $0.37 → $1.25 | text, image, video | open | — |
| **GLM 5.3 FlashX Legal** (`glm-5.3-flashx-legal`) | GLM-5.3-FlashX-Legal (GLM-Legal) is Z.ai's legal-domain variant of GLM-5.3-FlashX, a native multimodal model that accepts text, image, and video in… | 1048k | $0.37 → $1.25 | text, image, video | closed | — |

### deepseek — 5 models

| model | what it is | context | $/Mtok in→out | inputs | weights | evidence |
|---|---|---|---|---|---|---|
| **DeepSeek V4 Flash 0731** (`deepseek-v4-flash-0731`) | DeepSeek V4 Flash 0731 is a sparse mixture-of-experts model from DeepSeek, with 13B active parameters out of 284B total. This re-post-trained revis… | 1048k | $0.13 → $0.23 | text | open | weak expression writing (low) |
| **DeepSeek V4.1 Flash** (`deepseek-v4.1-flash`) | DeepSeek V4.1 Flash is a sparse mixture-of-experts model from DeepSeek, and the first built on the company's Causal Encoder-Decoder (CED) architect… | 1048k | $0.05 → $0.48 | text, image | open | strong expression writing (low) |
| **DeepSeek V4.1 Flash 1017** (`deepseek-v4.1-flash-1017`) | DeepSeek V4.1 Flash 1017 is the October 17, 2026 snapshot of DeepSeek V4.1 Flash, served by DeepSeek under the deepseek-flash API model name. V4.1 … | 1048k | $0.15 → $0.60 | text, image | open | adequate reasoning closed (low); adequate software algorithmic (low) |
| **DeepSeek V4.1 Flash 1214** (`deepseek-v4.1-flash-1214`) | — | — | — | — | open | — |
| **DeepSeek V4 Pro 0813** (`deepseek-v4-pro-0813`) | DeepSeek V4 Pro 0813 is a large-scale mixture-of-experts model from DeepSeek. This is the GA release of DeepSeek V4 Pro. | 1048k | $0.66 → $1.98 | text | open | adequate expression writing (low) |

### minimax — 5 models

| model | what it is | context | $/Mtok in→out | inputs | weights | evidence |
|---|---|---|---|---|---|---|
| **Minimax H3** (`minimax-h3`) | No vendor description recovered. Published weights. Licence recorded as MiniMax H3 Community License Agreement. | — | — | — | open | — |
| **Minimax H3 Max** (`minimax-h3-max`) | No vendor description recovered. Closed weights. | — | — | — | closed | — |
| **MiniMax M3** (`minimax-m3`) | MiniMax-M3 is a multimodal foundation model from MiniMax. It supports text, image, and video inputs with text output, a 1M-token context window, an… | 1048k | $0.30 → $1.20 | text, image, video | open | weak agentic computer use (low) |
| **MiniMax M4** (`minimax-m4`) | MiniMax M4 is a flagship open-weight multimodal reasoning model from MiniMax, with 66B active / 2.74T total parameters. It is suited for demanding … | 1000k | $0.80 → $3.10 | text, image | closed | adequate software algorithmic (low); weak reasoning closed (low) |
| **MiniMax M3.1 Flash** (`minimax-m3.1-flash`) | MiniMax-M3.1-Flash is a multimodal model from MiniMax. Compared with M3, it delivers significant improvements across multiple benchmarks, particula… | 1000k | $0.15 → $0.60 | text, image, video | open | weak reasoning closed (low); weak software algorithmic (low) |

### moonshot — 5 models

| model | what it is | context | $/Mtok in→out | inputs | weights | evidence |
|---|---|---|---|---|---|---|
| **Kimi K3** (`kimi-k3`) | Kimi K3 is a 2.8T parameter open-weight multimodal reasoning model from Moonshot AI. It is suited for complex coding, knowledge work, and long-hori… | 1048k | $0.19 → $16.00 | text, image, video | open | adequate reasoning closed (low); weak software algorithmic (low) |
| **Kimi K2.7 Code** (`kimi-k2.7-code`) | MoonshotAI: Kimi K2.7 Code is a coding-focused model in Moonshot AI's Kimi K2 family, built to complete end-to-end programming tasks reliably over … | 262k | $0.63 → $3.50 | text, image | open | — |
| **Kimi K2.7 Code Highspeed** (`kimi-k2.7-code-highspeed`) | No vendor description recovered. Listed by 1 provider (moonshotai). Advertised context 262k. Inputs: image, text, video. Published weights. | 262k | $1.90 → $8.00 | text, image, video | open | — |
| **Kimi K3.1 Pro** (`kimi-k3.1-pro`) | Kimi K3.1 Pro is Moonshot AI's flagship open-weight multimodal reasoning model and a post-trained successor to Kimi K3, with a 1M-token context win… | 1048k | $0.25 → $8.80 | text, image, video | open | strong reasoning closed (low); adequate perception visual documents (low) |
| **Kimi K3.1 Pro Highspeed** (`kimi-k3.1-pro-highspeed`) | No vendor description recovered. Listed by 2 providers (amazon-bedrock, moonshotai). Advertised context 1048k. Inputs: image, text, video. Publishe… | 1048k | $4.00 → $20.00 | text, image | open | — |

### xai — 3 models

| model | what it is | context | $/Mtok in→out | inputs | weights | evidence |
|---|---|---|---|---|---|---|
| **Grok 4.5** (`grok-4.5`) | Grok 4.5 is a model from SpaceXSI with frontier performance on coding, knowledge work, and STEM. | 500k | $2.00 → $6.00 | text, image, pdf | closed | adequate agentic stateful workflow (low) |
| **Grok 4.6** (`grok-4.6`) | Grok 4.6 is a model from SpaceXSI with frontier performance on coding, knowledge work, and STEM. It is succeeded by Grok 4.7. | 500k | $2.00 → $6.00 | text, image, pdf | closed | strong reasoning closed (low); adequate software algorithmic (low) |
| **Grok 4.7** (`grok-4.7`) | Official SpaceXSI (xAI) developer documentation at https://docs.grok.com — Grok models, REST API reference, SDKs, guides, pricing, and app docs. Th… | 500k | $2.00 → $6.00 | text, image, pdf | closed | weak reasoning closed (low); weak software algorithmic (low) |

### cohere — 2 models

| model | what it is | context | $/Mtok in→out | inputs | weights | evidence |
|---|---|---|---|---|---|---|
| **North Mini Code 1.0** (`north-mini-code-1.0`) | No vendor description recovered. Listed by 1 provider (cohere). Advertised context 256k. Inputs: text. Published weights. Licence recorded as Apach… | 256k | $0.00 → $0.00 | text | open | — |
| **North Small Translate 1.0** (`north-small-translate-1.0`) | No vendor description recovered. Listed by 1 provider (cohere). Advertised context 32k. Inputs: text. Published weights. Licence recorded as Creati… | 32k | $0.00 → $0.00 | text | open | — |

### mistral — 2 models

| model | what it is | context | $/Mtok in→out | inputs | weights | evidence |
|---|---|---|---|---|---|---|
| **Mistral Large 4** (`mistral-large-4`) | Mistral 1 in Sovereign AI: frontier open models you own. Mistral builds and serves frontier and specialized AI on European infrastructure, so organ… | 1048k | $0.70 → $2.10 | text, image, pdf | open | weak reasoning closed (low); weak software algorithmic (low) |
| **Mistral Large Latest** (`mistral-large-latest`) | — | — | — | — | open | — |

### amazon — 1 models

| model | what it is | context | $/Mtok in→out | inputs | weights | evidence |
|---|---|---|---|---|---|---|
| **Amazon Ergo** (`ergo-1.0`) | Amazon Ergo is an open-weight agentic reasoning model built for enterprise agent and software development work. It is a mixture-of-experts transfor… | 1048k | $1.00 → $3.00 | text | open | strong software algorithmic (low); adequate research synthesis (low) |

## Preview / restricted access

- **DeepSeek V4 Flash Vision Exp** (`deepseek-v4-flash-vision-exp`) — deepseek: DeepSeek V4 Flash Vision Exp is an experimental vision-enabled version of DeepSeek V4 Flash 0731 from DeepSeek, adding image understanding w
- **Gemini 3.5 Live Translate Preview** (`gemini-3.5-live-translate-preview`) — google: Gemini 3.5 Live Translate is our low-latency, audio-to-audio model optimized for real-time translation of spoken conversations. It enables s
- **Gemini Omni Flash Preview** (`gemini-omni-flash-preview`) — google: No vendor description recovered. Closed weights. Licence recorded as proprietary.
- **Gemini Robotics Er 2 Preview** (`gemini-robotics-er-2-preview`) — google: No vendor description recovered. Closed weights. Licence recorded as proprietary.
- **Kimi K2.8 Preview** (`kimi-k2.8-preview`) — moonshot: No vendor description recovered. Closed weights.
- **Minimax M3.1 Flash Preview** (`minimax-m3.1-flash-preview`) — minimax: No vendor description recovered. Closed weights.

## Deprecated and retired

| model | developer | status | retirement date | why |
|---|---|---|---|---|
| `gemini-omni-1.1-flash` | google | retired | 2026-12-10 | removed from catalogue |
| `qwen3.8-max-preview` | qwen | retired | — | removed from catalogue |

### Not models

Catalogue entries that research established are configurations or hosted names rather than separate models. They are kept so a query for them resolves to the truth.

- `gpt-6-astra-fast` — OpenAI documents Fast as a service_tier on gpt-6-astra, not a separate model id
- `nemotron-3.5-super-120b-a12b` — hosted naming of nemotron-3.5-super-vl; not a distinct model

### Configurations of another model

- `gpt-6-astra-healthcare` → same underlying model as `gpt-6-astra`
- `gpt-6.1-sol-healthcare` → same underlying model as `gpt-6.1-sol`
- `gpt-6.2-astra-healthcare` → same underlying model as `gpt-6.2-astra`
- `gpt-6.2-sol-healthcare` → same underlying model as `gpt-6.2-sol`
- `kimi-k2.7-code-highspeed` → same underlying model as `kimi-k2.7-code`
- `mistral-large-latest` → same underlying model as `mistral-large-4`

## What the evidence does not cover

- **7 of 23 constructs** have no discriminating instrument: `knowledge_calibration`, `reasoning_novel_adaptation`, `agentic_tool_protocol`, `expression_constraint_following`, `context_long_utilization`, `safety_jailbreak_resistance`, `efficiency_operational`
- **45 of 99 live models** have no capability claim at all (no observation in the base mentions them).

## Supersession

Newer family members that exist in the catalogue. An older model is not automatically obsolete — check its status and the evidence above — but this is where a replacement exists.

| model | newer sibling |
|---|---|
| `claude-fable-5` | `claude-fable-5.1` |
| `claude-fable-5.1` | `claude-fable-5.2` |
| `claude-mythos-5` | `claude-mythos-5.1` |
| `claude-opus-5` | `claude-opus-5.5` |
| `claude-sonnet-5` | `claude-sonnet-5.5` |
| `deepseek-v4-flash-0731` | `deepseek-v4.1-flash-1017` |
| `deepseek-v4.1-flash-1017` | `deepseek-v4.1-flash-1214` |
| `gemini-3.6-flash` | `gemini-3.7-flash` |
| `gemini-3.7-flash` | `gemini-3.8-flash` |
| `gemini-3.8-live` | `gemini-3.8-live-extended-thinking` |
| `gemini-4-argon` | `gemini-4-carbon` |
| `gemini-4-carbon` | `gemini-4-hydrogen` |
| `gemini-4-hydrogen` | `gemini-4-neon` |
| `gemini-nano-banana-2.1` | `gemini-nano-banana-3` |
| `gemini-omni-1.1-flash` | `gemini-omni-1.2-flash` |
| `glm-5.2` | `glm-5.3` |
| `glm-5.3` | `glm-5.4` |
| `glm-5.3-flash` | `glm-5.3-flashx` |
| `gpt-5.6-luna` | `gpt-6-luna` |
| `gpt-5.6-sol` | `gpt-6-sol` |

## Instruments cited but not tracked

Published measurements that reference an instrument this base has no record for. They are queued, not adopted: adopting needs a construct fit and a provenance check.

- Artificial Analysis Intelligence Index v5.0.2 — cited in deep-research week 2026-12-14 with 4 measurement row(s); no instrument record exists
- CritPt v2, Hard Subset — cited in deep-research week 2026-12-14 with 1 measurement row(s); no instrument record exists
- FrontierCode 2.0.1 — cited in deep-research week 2026-12-14 with 1 measurement row(s) (as FrontierCode 2.0.1-AA, as Meta labels it); no instrument record exists
- Harvey LAB — cited in deep-research week 2026-12-14 with 1 measurement row(s) (as Harvey LAB-AA v1.1); no instrument record exists
- Terminal-Bench 4.1-AA; mini-swe-agent — cited in deep-research week 2026-12-14 with 1 measurement row(s); no instrument record exists
- Vals Code Migration v1.1 — cited in deep-research week 2026-12-14 with 1 measurement row(s); no instrument record exists
- Vals Index v2.3 — cited in deep-research week 2026-12-14 with 1 measurement row(s); no instrument record exists

## Where this comes from

Model pages: `docs/models/` (109). Instrument pages: `docs/instruments/` (51). Machine release: `dist/model_landscape.json`. Evidence appendix: coverage by construct is in `docs/index.md`.
