{ lib, config, pkgs, ... }:
let
  release = config.system.nixos.release;
  versionId = config.system.nixos.release;
in
{
  # Product identity only — never show "NixOS" / "nix" in user-facing OS metadata.
  system.nixos.distroId = lib.mkForce "vk";
  system.nixos.distroName = lib.mkForce "VK OS";
  system.nixos.vendorId = lib.mkForce "vk";
  system.nixos.vendorName = lib.mkForce "VK";
  system.nixos.variant_id = lib.mkForce "family";
  system.nixos.variantName = lib.mkForce "Private family OS";
  # codeName is read-only upstream — PRETTY_NAME is set via forced os-release below.
  system.nixos.label = lib.mkForce "vk-os";

  # Fully replace os-release so ID_LIKE / NixOS leftovers cannot leak through.
  environment.etc."os-release".text = lib.mkForce ''
    NAME="VK OS"
    ID=vk
    PRETTY_NAME="VK OS ${release} (Family)"
    VARIANT="Private family OS"
    VARIANT_ID=family
    VERSION="${release} (Family)"
    VERSION_ID="${versionId}"
    VERSION_CODENAME=family
    BUILD_ID="${config.system.nixos.version or release}"
    VENDOR_NAME=VK
    VENDOR_ID=vk
    HOME_URL="https://github.com/mads5/vk-family-os"
    DOCUMENTATION_URL="https://github.com/mads5/vk-family-os"
    SUPPORT_URL="https://github.com/mads5/vk-family-os"
    BUG_REPORT_URL="https://github.com/mads5/vk-family-os/issues"
    LOGO=distributor-logo
    DEFAULT_HOSTNAME=vk
    CPE_NAME="cpe:/o:vk:vk:${versionId}"
  '';

  environment.etc."lsb-release".text = lib.mkForce ''
    DISTRIB_ID=VK
    DISTRIB_RELEASE=${release}
    DISTRIB_CODENAME=family
    DISTRIB_DESCRIPTION="VK OS ${release} (Family)"
  '';

  # Login banners — no nixos-help / NixOS manual.
  environment.etc.issue.text = lib.mkForce ''

    <<< Welcome to VK OS (\m) - \l >>>

  '';
  environment.etc."issue.net".text = lib.mkForce ''

    <<< VK OS >>>

  '';
  services.getty.helpLine = lib.mkForce "";

  # Quiet / hide NixOS-branded helper docs from default PATH messaging.
  documentation.nixos.enable = lib.mkDefault false;

  environment.etc."sovereign-home/BRAND.txt".text = ''
    Display name: VK OS
    Tagline: Private family OS
    Repo / flake codename: sovereign-home
    Surfaces: os-release, issue, About this System, Plymouth/SDDM when desktop branding is enabled
  '';

  environment.etc."xdg/kcm-about-distrorc".text = ''
    [General]
    Name=VK OS
    Version=${release}
    Variant=Private family OS
    Website=https://github.com/mads5/vk-family-os
  '';

  # Optional: hide common Nix CLI names from casual discovery (tools remain for rebuilds).
  environment.shellAliases = {
    nixos-help = "echo 'VK OS — see /etc/sovereign-home/ and the project README.'";
    nixos-version = "cat /etc/os-release | grep PRETTY_NAME";
  };
}
