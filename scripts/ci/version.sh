#!/usr/bin/env bash
# Prints the release version: <pkgver>-<pkgrel> from PKGBUILD. It is also the tag
# (v<version>), so every packaging change needs a new pkgrel (or a new pkgver).
set -euo pipefail
cd "$(dirname "$0")/../.."
pkgver=$(sed -n 's/^pkgver=//p' PKGBUILD)
pkgrel=$(sed -n 's/^pkgrel=//p' PKGBUILD)
[[ $pkgver =~ ^[0-9]+(\.[0-9]+)*$ ]] || { echo "version.sh: bad pkgver '$pkgver'" >&2; exit 1; }
[[ $pkgrel =~ ^[0-9]+$ ]] || { echo "version.sh: bad pkgrel '$pkgrel'" >&2; exit 1; }
echo "$pkgver-$pkgrel"
