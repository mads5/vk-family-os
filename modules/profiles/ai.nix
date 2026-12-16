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
    enable = lib.mkEnableOption "Sovereign Home M8 local AI lab (Ollama); not for personal/family by default";

    dataRoot = lib.mkOption {
      type = lib.types.str;
      default = "/var/lib/sovereign-home/ai";
      description = "Lab AI data root (models/cache). Synthetic / owner-chosen weights only.";
    };
  };

  config = lib.mkIf cfg.enable {
    # Optional owner staging area (docs); Ollama service uses its module home/models
    # so the dynamic ollama user can write (root-owned custom paths fail at serve).
    systemd.tmpfiles.rules = [
      "d ${dataRoot} 0755 root root -"
      "d ${dataRoot}/notes 0755 root root -"
    ];

    # Upstream NixOS Ollama (ADR-007). Localhost only — Tailscale/SSH later if needed.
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
      Local AI lab (M8) — Ollama on 127.0.0.1:11434
      Models: service default under Ollama home (manual pull; not in automated smoke)
      Notes staging: ${dataRoot}/notes (synthetic only)
      Desktop independence: personal/family profiles must NOT import this module.
      See docs/AI.md and ADR-007. Synthetic prompts only; no family data.

      OpenClaw (optional, lab only — REQ-OPENCLAW-LAB)
      ------------------------------------------------
      Not packaged in this OS image. Install only on this disposable AI lab host
      using upstream docs (openclaw.ai / project README). No API keys in git.
      Prefer docs/LAB.md discover→isolate. Wipe this lab disk when finished.
      Do NOT install OpenClaw on personal or family desktops without a new SPEC.
    '';
  };
}
