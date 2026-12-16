# Evidence: VK branding (eval)

- Status: **VERIFIED** (config + package closure; visual splash not screenshot-tested)
- Source revision: local dirty tree (post-branding module)
- Date (UTC): 2026-12-16T07:45:00Z
- Test id: TEST-VK-BRANDING-EVAL
- Method: `nix eval` on `#nixosConfigurations.vm-dev` + build `boot.plymouth.themePackages`
- Environment: Docker `nixos/nix` linux/arm64
- Result:
  - `system.nixos.distroName` = `VK`
  - `boot.plymouth.theme` = `vk`, `enable` = true
  - `services.displayManager.sddm.theme` = `vk`
  - `environment.etc."sovereign-home/BRAND.txt"` present
  - Plymouth theme package contains `logo.png`, `vk.plymouth`, `vk.script`
- Known limitations: Plymouth/SDDM/Plasma visuals need a GUI boot to confirm pixels; headless smoke cannot screenshot splash
