{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.sovereign.ai;
  dataRoot = cfg.dataRoot;

  vkAi = pkgs.writeShellApplication {
    name = "vk-ai";
    runtimeInputs = [
      pkgs.ollama
      pkgs.curl
      pkgs.coreutils
    ];
    text = ''
      set -euo pipefail
      echo "VK OS — Local AI"
      echo "================"
      if systemctl is-active --quiet ollama 2>/dev/null; then
        echo "Ollama: active (http://127.0.0.1:11434)"
      else
        echo "Ollama: not active — try: sudo systemctl start ollama"
      fi
      echo
      echo "Models:"
      ollama list 2>/dev/null || true
      echo
      if [[ "''${1:-}" == "run" ]]; then
        shift
        MODEL="''${1:-tinyllama}"
        if ! ollama list 2>/dev/null | grep -q "$MODEL"; then
          echo "Pulling $MODEL (first time)…"
          ollama pull "$MODEL"
        fi
        exec ollama run "$MODEL"
      fi
      if [[ "''${1:-}" == "pull" ]]; then
        shift
        MODEL="''${1:-tinyllama}"
        exec ollama pull "$MODEL"
      fi
      cat <<'EOF'
      Commands:
        vk-ai               status
        vk-ai pull [model]  download a model (default: tinyllama)
        vk-ai run  [model]  chat in this terminal

      Menu: Local AI (Ollama) · Local AI Status · OpenClaw
      Help: /etc/sovereign-home/ai-README.txt
      EOF
    '';
  };

  localAiDesktop = pkgs.makeDesktopItem {
    name = "vk-local-ai";
    desktopName = "Local AI (Ollama)";
    comment = "VK OS local LLM chat";
    exec = "${vkAi}/bin/vk-ai run";
    icon = "utilities-terminal";
    terminal = true;
    categories = [
      "Network"
      "Utility"
    ];
  };

  vkAiStatus = pkgs.writeShellApplication {
    name = "vk-ai-status";
    runtimeInputs = [ vkAi ];
    text = ''
      vk-ai
      echo
      read -r -p "Press Enter…"
    '';
  };

  vkOpenclawHelp = pkgs.writeShellApplication {
    name = "vk-openclaw-help";
    runtimeInputs = [ pkgs.less ];
    text = ''
      exec less /etc/sovereign-home/ai-README.txt
    '';
  };

  localAiStatusDesktop = pkgs.makeDesktopItem {
    name = "vk-local-ai-status";
    desktopName = "Local AI Status";
    comment = "Show Ollama status and models";
    exec = "${vkAiStatus}/bin/vk-ai-status";
    icon = "dialog-information";
    terminal = true;
    categories = [ "Utility" ];
  };

  openclawHelpDesktop = pkgs.makeDesktopItem {
    name = "vk-openclaw-help";
    desktopName = "OpenClaw Help";
    comment = "VK notes for OpenClaw on this desktop";
    exec = "${vkOpenclawHelp}/bin/vk-openclaw-help";
    icon = "help-contents";
    terminal = true;
    categories = [ "Utility" ];
  };
in
{
  imports = [ ../apps/openclaw.nix ];

  options.sovereign.ai = {
    enable = lib.mkEnableOption "VK OS local AI (Ollama) on this machine";

    dataRoot = lib.mkOption {
      type = lib.types.str;
      default = "/var/lib/sovereign-home/ai";
      description = "AI data root (notes staging). Ollama models use the service account home by default.";
    };
  };

  config = lib.mkIf cfg.enable {
    # Real OpenClaw launcher (npm under ~/.local/share/vk-openclaw), not a website link.
    sovereign.openclaw.enable = true;

    systemd.tmpfiles.rules = [
      "d ${dataRoot} 0755 root root -"
      "d ${dataRoot}/notes 0755 root root -"
    ];

    services.ollama = {
      enable = true;
      host = "127.0.0.1";
      port = 11434;
    };

    environment.systemPackages = [
      pkgs.ollama
      pkgs.curl
      pkgs.jq
      pkgs.xdg-utils
      vkAi
      vkAiStatus
      vkOpenclawHelp
      localAiDesktop
      localAiStatusDesktop
      openclawHelpDesktop
    ];

    programs.zsh.enable = true;

    system.activationScripts.vkAiDesktopIcons = {
      deps = [ "users" ];
      text = ''
        for uhome in /home/*; do
          [ -d "$uhome" ] || continue
          desk="$uhome/Desktop"
          mkdir -p "$desk"
          for item in vk-local-ai.desktop vk-openclaw.desktop vk-local-ai-status.desktop; do
            src="/run/current-system/sw/share/applications/$item"
            if [ -f "$src" ]; then
              cp -f "$src" "$desk/$item"
              chmod 0755 "$desk/$item" || true
            fi
          done
          chown -R --reference="$uhome" "$desk" 2>/dev/null || true
        done
      '';
    };

    environment.etc."sovereign-home/ai-README.txt".text = ''
      VK OS — Local AI (persistent desktop)
      =====================================

      Look on the Desktop / app menu for:
        Local AI (Ollama)  — chat
        Local AI Status    — service + model list
        OpenClaw           — installs CLI (first run) then opens dashboard/TUI
        OpenClaw Help      — this file

      CLI:
        vk-ai
        vk-ai pull tinyllama
        vk-ai run tinyllama
        vk-openclaw              # real OpenClaw (not the website)
        vk-openclaw onboard

      Ollama: 127.0.0.1:11434
      OpenClaw prefix: ~/.local/share/vk-openclaw
      Notes:  ${dataRoot}/notes
      Docs:   docs/AI.md (ADR-007 / SPEC-M22)

      No API keys in git. Prefer synthetic prompts for experiments.
    '';
  };
}
