{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.sovereign.ai;
  dataRoot = cfg.dataRoot;
in
{
  options.sovereign.ai = {
    enable = lib.mkEnableOption "VK OS local AI (Ollama) on this machine";

    dataRoot = lib.mkOption {
      type = lib.types.str;
      default = "/var/lib/sovereign-home/ai";
      description = "AI data root (notes staging). Ollama models use the service account home by default.";
    };
  };

  config = lib.mkIf cfg.enable {
    # Optional staging area (docs); Ollama service uses its module home/models
    # so the dynamic ollama user can write (root-owned custom paths fail at serve).
    systemd.tmpfiles.rules = [
      "d ${dataRoot} 0755 root root -"
      "d ${dataRoot}/notes 0755 root root -"
    ];

    # Upstream NixOS Ollama (ADR-007 / SPEC-M22). Localhost only.
    services.ollama = {
      enable = true;
      host = "127.0.0.1";
      port = 11434;
      # Default modelsDir under the service account home — do not override to root-only paths.
    };

    environment.systemPackages = with pkgs; [
      ollama
      curl
      jq
    ];

    programs.zsh.enable = true;

    environment.etc."sovereign-home/ai-README.txt".text = ''
      VK OS — Local AI (persistent desktop)
      =====================================

      Ollama listens on 127.0.0.1:11434
      Check:  systemctl status ollama
              curl -s http://127.0.0.1:11434/api/tags
      Models: pull manually, e.g.  ollama pull tinyllama
              (not downloaded automatically)

      Notes staging: ${dataRoot}/notes (synthetic / owner-chosen only)
      Docs: docs/AI.md and ADR-007 (amended SPEC-M22).

      Independence: if Ollama is stopped, the desktop still works.

      OpenClaw (optional personal agent — REQ-OPENCLAW-DESKTOP)
      ---------------------------------------------------------
      Not packaged in this OS image yet. Install from upstream on this
      desktop when you want it (https://openclaw.ai / project README).
      No API keys in git. Prefer synthetic prompts for experiments.
      See docs/AI.md.
    '';
  };
}
