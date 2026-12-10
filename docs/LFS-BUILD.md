# Polaris LFS Build Guide

Polaris is built following the **Linux From Scratch 12.2 (systemd)** book:
https://www.linuxfromscratch.org/lfs/view/12.2-systemd/

## Build host
WSL2 Ubuntu 22.04. Verify with `build/host-check.sh`.

## Setup
```bash
sudo bash build/setup-lfs-host.sh
```
Creates `/mnt/lfs`, the `lfs` user, and the build environment.

## Phase 1: LFS base system (summary)

1. Download sources into `$LFS/sources` (wget-list + md5sums from the LFS book).
2. Build temporary toolchain (binutils, gcc, glibc) into `$LFS/tools` as the `lfs` user.
3. Adjust the toolchain (specs, limits.h).
4. Build basic system software (m4, ncurses, bash, coreutils, ...) in chroot.
5. Build the final system (glibc, zlib, binutils, gcc, ...) in chroot.
6. Configure the system: /etc/fstab, /etc/hosts, /etc/passwd, network, locale, inputrc, sh, /etc/resolv.conf.
7. Linux kernel (custom config, seeded from Ubuntu 22.04).
8. GRUB bootloader (UEFI).
9. Make the system bootable; test in VirtualBox.

## Phase 2: BLFS
Xorg/Wayland, Mesa, firmware, PipeWire, NetworkManager, fonts, D-Bus, polkit.

## Phase 3: KDE Plasma
Qt6, KDE Frameworks, Plasma, SDDM.

## Phase 4: Polaris identity
os-release, hostname, GRUB theme, Plymouth, wallpapers, default Plasma layout.

## Phase 5: Packaging
pacman integration, package definitions in `packages/`, CI in `.github/workflows/`.

## Phase 6: External-drive dual boot
See `docs/INSTALL.md` (TODO).

## Phase 7: Testing
VirtualBox UEFI matrix.

## Phase 8: Release
Tag `Polaris 0.1`.