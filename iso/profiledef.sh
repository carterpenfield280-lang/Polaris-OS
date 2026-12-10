#!/usr/bin/env bash

# Polaris 0.1 - archiso profile
iso_name="polaris"
iso_label="POLARIS_0_1"
iso_publisher="Polaris Project <https://github.com/carterpenfield280-lang/Polaris-OS>"
iso_application="Polaris 0.1"
iso_version="0.1"
install_dir="arch"
buildmodes=('iso')
bootmodes=('bios.syslinux' 'uefi.systemd-boot')
arch="x86_64"
pacman_conf="pacman.conf"
airootfs_image_type="squashfs"
airootfs_image_tool_options=('-comp' 'xz' '-Xbcj' 'x86' '-b' '1M' '-Xdict-size' '1M')
bootstrap_tarball_compression=('zstd' '-c' '-T0' '--long' '-19')
file_permissions=(
  ["/etc/shadow"]="0:0:400"
  ["/root"]="0:0:750"
)