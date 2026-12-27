# happyz-first-rice

My NixOS config, split into modules, Built for stability and peace of mind. if I break something, I roll back a generation and keep going cuh,dream on brochacho

## Structure

| File | What it does |
| --- | --- |
| `configuration.nix` | Base system: GRUB (not systemd-boot very mid), NetworkManager, user, locale/keyboard (ABNT2), Bluetooth, essential CLI tools, 32-bit graphics enabled |
| `nvidia.nix` | NVIDIA open kernel modules, PRIME offload, Vulkan tools |
| `steam.nix` | Steam via `programs.steam.enable` |
| `apps.nix` | Daily apps: mpv, Shotcut, OBS, Krita, Inkscape, LibreWolf, Tor Browser, LocalSend, Bitwarden, Flatpak |
| `kde.nix` | Plasma 6 with a lot of bloat excluded (didnt work) (legacy — KDE is shit, XFCE is the plan) |

## Status

Work in progress. The modules exist but are **not imported yet** in `configuration.nix` — that's the next step, along with:

- [ ] Import `nvidia.nix`, `steam.nix` and `apps.nix` in `configuration.nix`
- [ ] Replace `kde.nix` with an XFCE module (LightDM, not SDDM)
- [ ] Pin the NVIDIA driver version so updates don't surprise me
- [ ] Home Manager + flakes
- [ ] Add the Flathub remote for Flatpak
- [ ] Fonts and rice (the original point of this repo)

## Notes

- `hardware-configuration.nix` is generated per machine and is not in this repo.
- `system.stateVersion` stays untouched, obviously.
