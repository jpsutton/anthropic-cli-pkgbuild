#!/usr/bin/env bash
# Point PKGBUILD at an upstream release: sets pkgver, resets pkgrel to 1 and
# updates the source checksum.
#   bump.sh <upstream version, without the v>
set -euo pipefail
cd "$(dirname "$0")/../.."
ver=${1:?upstream version}
[[ $ver =~ ^[0-9]+(\.[0-9]+)*$ ]] || { echo "bump.sh: bad version '$ver'" >&2; exit 1; }
url=$(sed -n 's/^url="\(.*\)"$/\1/p' PKGBUILD)
sum=$(curl -fsSL "$url/archive/refs/tags/v$ver.tar.gz" | sha256sum | cut -d' ' -f1)
[[ $sum =~ ^[0-9a-f]{64}$ ]] || { echo "bump.sh: no checksum" >&2; exit 1; }
sed -i -e "s/^pkgver=.*/pkgver=$ver/" -e 's/^pkgrel=.*/pkgrel=1/' \
  -e "s/^sha256sums=.*/sha256sums=('$sum')/" PKGBUILD
echo "PKGBUILD is now $ver-1 ($sum)"
