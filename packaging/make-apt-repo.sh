#!/usr/bin/env bash
# Turn dist/*.deb into a flat APT repository — Ash
# Host the output folder anywhere static (GitHub Pages works, free).
# Users then run once:
#   echo "deb [trusted=yes] https://xemonbae01.github.io/Anchestor-Termux/ ./" \
#     > $PREFIX/etc/apt/sources.list.d/anchestor.list
#   pkg update && pkg install anchestor
set -eu
DIST="${1:-dist}"
cd "$DIST"
dpkg-scanpackages --multiversion . /dev/null > Packages 2>/dev/null
gzip -kf Packages
{
  echo "Origin: Anchestor"
  echo "Label: Anchestor"
  echo "Suite: stable"
  echo "Codename: stable"
  echo "Architectures: all"
  echo "Components: main"
  echo "Description: Anchestor GODLY for Termux — by Ash Redwan"
  echo "Date: $(date -Ru)"
  echo "SHA256:"
  for f in Packages Packages.gz; do
    printf ' %s %8d %s\n' "$(sha256sum "$f" | cut -d' ' -f1)" "$(stat -c%s "$f")" "$f"
  done
} > Release
echo "APT repo ready in $DIST: $(ls)"
