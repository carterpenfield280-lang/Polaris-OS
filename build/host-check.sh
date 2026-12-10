#!/bin/bash
# LFS host tool version check for Ubuntu 22.04 build host.
set -u
fail=0
chk() {
  if command -v "$2" >/dev/null 2>&1; then
    printf "OK   %-12s -> %s\n" "$1" "$("$2" --version 2>/dev/null | head -1)"
  else
    printf "MISS %-12s -> %s NOT FOUND\n" "$1" "$2"; fail=1
  fi
}
chk bash bash
chk binutils ld
chk binutils as
chk bison bison
chk coreutils ls
chk diffutils diff
chk findutils find
chk gawk gawk
chk gcc gcc
chk grep grep
chk gzip gzip
chk m4 m4
chk make make
chk patch patch
chk perl perl
chk python3 python3
chk sed sed
chk tar tar
chk texinfo makeinfo
chk xz xz
chk flex flex
chk bc bc
echo
echo "glibc: $(ldd --version 2>/dev/null | head -1)"
echo "kernel: $(uname -r)"
echo "disk: $(df -h / | tail -1)"
exit $fail
