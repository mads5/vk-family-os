{ pkgs, lib, ... }:
let
  helpText = ''
    Sovereign Home — Family Help (offline)
    ======================================

    Daily folders (open from Kickoff or Dolphin Places):
      Files, Photos, Media, Documents, Learning, Help

    Common apps:
      Firefox  — web
      Dolphin  — files
      Gwenview — photos
      Elisa    — music / media
      Okular   — PDFs / documents

    If something breaks after an update:
      1. Restart the computer.
      2. At the boot menu, choose an older "NixOS" generation.
      3. Ask a trusted technician (see docs/FAMILY.md + docs/RECOVERY.md).

    This machine does not need the home cloud, Tailscale, or AI to work.
    Do not store the only copy of important photos here until backups are verified.

    Synthetic / lab systems only until production restore is VERIFIED.
  '';
in
{
  environment.etc."sovereign-home/FAMILY-HELP.txt".text = helpText;

  # Seed Help workspace on activation (empty dirs only aside from this guide).
  system.activationScripts.sovereignFamilyHelp = {
    deps = [ "users" "sovereignFamilyWorkspaces" ];
    text = ''
      mkdir -p /home/family/SovereignHome/Help
      cp -f /etc/sovereign-home/FAMILY-HELP.txt /home/family/SovereignHome/Help/FAMILY-HELP.txt
      chown -R family:users /home/family/SovereignHome/Help
      chmod 644 /home/family/SovereignHome/Help/FAMILY-HELP.txt
    '';
  };

  environment.systemPackages = [
    (pkgs.makeDesktopItem {
      name = "sovereign-family-guide";
      desktopName = "Family · Offline Help";
      comment = "Open the offline family help guide";
      exec = "${lib.getExe' pkgs.kdePackages.kate "kate"} /home/family/SovereignHome/Help/FAMILY-HELP.txt";
      icon = "help-contents";
      categories = [
        "X-SovereignHome"
        "System"
      ];
      startupNotify = true;
    })
  ];
}
