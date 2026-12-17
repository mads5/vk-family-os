{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.sovereign.openclaw;
  node = pkgs.nodejs_24;

  vkOpenclaw = pkgs.writeShellApplication {
    name = "vk-openclaw";
    runtimeInputs = [
      node
      pkgs.coreutils
      pkgs.gnugrep
    ];
    text = ''
      set -euo pipefail
      PREFIX="''${VK_OPENCLAW_PREFIX:-$HOME/.local/share/vk-openclaw}"
      export NPM_CONFIG_PREFIX="$PREFIX"
      export PATH="$PREFIX/bin:$PATH"
      mkdir -p "$PREFIX"

      ensure_install() {
        if command -v openclaw >/dev/null 2>&1; then
          return 0
        fi
        echo "Installing OpenClaw into $PREFIX (first run; needs network)…"
        # Upstream: npm i -g openclaw@latest (Node 24+)
        if npm install -g openclaw@latest --allow-scripts=openclaw; then
          :
        else
          # Older npm without allow-scripts flag
          npm install -g openclaw@latest
        fi
        if ! command -v openclaw >/dev/null 2>&1; then
          echo "FAIL: openclaw not on PATH after npm install" >&2
          exit 1
        fi
        echo "OpenClaw installed: $(command -v openclaw)"
        openclaw --version 2>/dev/null || true
      }

      ensure_install

      cmd="''${1:-}"
      if [[ -z "$cmd" ]]; then
        # Prefer real UI; fall back to TUI / help
        if openclaw dashboard --help >/dev/null 2>&1; then
          # Ensure gateway when possible (non-fatal)
          openclaw gateway start >/dev/null 2>&1 || openclaw gateway install >/dev/null 2>&1 || true
          exec openclaw dashboard
        fi
        exec openclaw
      fi
      shift || true
      exec openclaw "$cmd" "$@"
    '';
  };

  openclawDesktop = pkgs.makeDesktopItem {
    name = "vk-openclaw";
    desktopName = "OpenClaw";
    comment = "Personal AI agent (installed CLI + dashboard)";
    exec = "${vkOpenclaw}/bin/vk-openclaw";
    icon = "applications-internet";
    terminal = true;
    categories = [ "Network" ];
  };
in
{
  options.sovereign.openclaw = {
    enable = lib.mkEnableOption "OpenClaw personal agent (npm install under ~/.local/share/vk-openclaw)";
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      node
      vkOpenclaw
      openclawDesktop
    ];

    # OpenClaw gateway default port (docs); keep local-only unless user opens it.
    networking.firewall.allowedTCPPorts = lib.mkAfter [ ];

    environment.etc."sovereign-home/openclaw-README.txt".text = ''
      VK OS — OpenClaw (installed)
      ============================

      Launcher: OpenClaw (Desktop / menu) or:  vk-openclaw
      Install root: ~/.local/share/vk-openclaw  (per-user npm prefix)

      First run downloads the upstream npm package (needs network).
      Then opens the dashboard / CLI — not the marketing website.

      Useful:
        vk-openclaw                 # dashboard (or TUI)
        vk-openclaw onboard         # guided setup / providers
        vk-openclaw gateway status
        vk-openclaw gateway start

      Pair with local Ollama (vk-ai) when configuring providers.
      No API keys in git. See docs/AI.md.
    '';
  };
}
