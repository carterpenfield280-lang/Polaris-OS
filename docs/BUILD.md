# Building Polaris

## Prerequisites
- WSL2 with Ubuntu 22.04 (or any LFS-compatible host).
- Run `build/host-check.sh` and install anything reported MISSING.

## Phases
1. LFS base system (systemd variant) -> `build/` scripts (TODO).
2. Custom kernel.
3. BLFS layer (Xorg/Wayland, PipeWire, NetworkManager).
4. KDE Plasma.
5. Package + repo (pacman).
6. ISO / disk image.

See the project plan for full detail.
