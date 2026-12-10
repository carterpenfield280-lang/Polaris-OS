# Building the Polaris ISO

## Prerequisites
- Arch Linux environment (VM, container, or WSL with Arch)
- `archiso` package installed: `pacman -S archiso`

## Build
```bash
cd iso/
./build-iso.sh ../output
```

## Test in VirtualBox
1. Create a VM with UEFI enabled
2. Attach the generated ISO
3. Boot and verify it reaches the KDE Plasma desktop

## Install to disk
Use the Arch install script or manual installation from the live ISO.
