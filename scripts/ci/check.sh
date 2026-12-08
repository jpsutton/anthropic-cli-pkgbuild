#!/usr/bin/env bash
# CI (checks): the fast checks that run on every pull request. Runs as root in an
# archlinux container.
#   - shellcheck on every shell script;
#   - namcap on the PKGBUILD;
#   - makepkg parses the PKGBUILD and the source checksum matches (no build).
set -euo pipefail
cd "$(dirname "$0")/../.."
pacman -Syu --noconfirm --needed base-devel git namcap shellcheck >/dev/null

git config --global --add safe.directory "$PWD"
scripts/ci/version.sh >/dev/null
mapfile -t scripts < <(git ls-files '*.sh')
shellcheck -x "${scripts[@]}"
namcap PKGBUILD

# makepkg refuses to run as root.
id builder >/dev/null 2>&1 || useradd -m builder
chown -R builder: "$PWD"
su builder -c 'git config --global --add safe.directory "*" \
  && makepkg --printsrcinfo >/dev/null \
  && makepkg --verifysource --noconfirm'
