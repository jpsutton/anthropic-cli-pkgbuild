#!/usr/bin/env bash
# CI (build): build the package from PKGBUILD in a clean archlinux container
# (runs the tests in check()), written to out/.
#   docker run --rm -v "$PWD:/src" -w /src archlinux:base-devel scripts/ci/build-arch.sh
set -euo pipefail
cd "$(dirname "$0")/../.."
scripts/ci/version.sh >/dev/null

pacman -Syu --noconfirm --needed base-devel git >/dev/null

# makepkg refuses to run as root. --syncdeps installs go through sudo.
id builder >/dev/null 2>&1 || useradd -m builder
echo 'builder ALL=(ALL) NOPASSWD: ALL' > /etc/sudoers.d/builder
chown -R builder: "$PWD"
su builder -c "git config --global --add safe.directory '*' \
  && cd '$PWD' && PKGDEST='$PWD/out' makepkg --syncdeps --clean --noconfirm"
ls -la out
