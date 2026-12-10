#!/bin/bash
set -e
LFS=/mnt/lfs

# Create LFS directory
mkdir -p "$LFS"
chmod 755 "$LFS"

# Create lfs group/user if missing
if ! getent group lfs >/dev/null; then
  groupadd lfs
fi
if ! id lfs >/dev/null 2>&1; then
  useradd -s /bin/bash -g lfs -m -k /dev/null lfs
  # Set password (lfs) for interactive use
  echo 'lfs:lfs' | chpasswd
fi

# Ownership
chown -v lfs "$LFS"

# LFS user environment
cat > /home/lfs/.bash_profile << 'EOF'
exec env -i HOME=$HOME TERM=$TERM PS1='\u:\w\$ ' /bin/bash
EOF
cat > /home/lfs/.bashrc << 'EOF'
set +h
umask 022
LFS=/mnt/lfs
LC_ALL=POSIX
LFS_TGT=$(uname -m)-lfs-linux-gnu
PATH=/usr/bin
if [ ! -L /etc/mtab ]; then
  ln -sf /proc/self/mounts /etc/mtab
fi
export LFS LC_ALL LFS_TGT PATH
EOF
chown lfs:lfs /home/lfs/.bash_profile /home/lfs/.bashrc

echo "=== LFS host setup complete ==="
echo "LFS=$LFS"
id lfs
ls -ld "$LFS"