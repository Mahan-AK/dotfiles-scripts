// Serves public/ as static assets and gives one cross-platform entry point:
//   /claude  -> claude.ps1 for PowerShell users, claude.sh for everyone else
//   /       -> the same redirect
// Everything else (/claude.sh, /claude.ps1, ...) is served from public/.
export default {
  async fetch(request, env) {
    const url = new URL(request.url);

    if (url.pathname === "/" || url.pathname === "/claude") {
      const ua = request.headers.get("user-agent") || "";
      const target = /powershell/i.test(ua) ? "/claude.ps1" : "/claude.sh";
      return Response.redirect(new URL(target, url).toString(), 302);
    }

    return env.ASSETS.fetch(request);
  },
};
