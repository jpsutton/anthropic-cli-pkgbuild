# Maintainer: Jared Sutton <jpsutton@protonmail.com>
#
# Packages the Anthropic CLI (the `ant` command), built from the tagged source.
# pkgver follows the upstream release; raise pkgrel (never pkgver) for a packaging
# change that ships under the same upstream version. scripts/ci/bump.sh updates
# pkgver, pkgrel and the checksum when upstream tags a new release.

pkgname=anthropic-cli
pkgver=2.19.0
pkgrel=1
pkgdesc="The CLI for the Claude API (ant)"
arch=('x86_64')
url="https://github.com/anthropics/anthropic-cli"
license=('Apache-2.0')
depends=('glibc')
makedepends=('go')
# The binary is /usr/bin/ant, which the Java build tool's package also ships.
conflicts=('ant')
options=(!lto !debug)
source=("$pkgname-$pkgver.tar.gz::$url/archive/refs/tags/v$pkgver.tar.gz")
sha256sums=('0a39026abc05546b8068c579c863a2469821de20efcac7d8e0c3682ad7cf2858')

prepare() {
  cd "$pkgname-$pkgver"
  export GOFLAGS="-modcacherw"
  go mod download
}

build() {
  cd "$pkgname-$pkgver"
  export CGO_ENABLED=0
  export GOFLAGS="-trimpath -mod=readonly -modcacherw"
  go build -ldflags "-s -w" -o ant ./cmd/ant
  # Shell completions and the man page come from the binary itself.
  for shell in bash zsh fish; do
    ./ant @completion "$shell" > "ant.$shell"
  done
  ./ant @manpages -o man
}

check() {
  cd "$pkgname-$pkgver"
  export CGO_ENABLED=0
  export GOFLAGS="-trimpath -mod=readonly -modcacherw"
  # pkg/cmd's tests need upstream's mock API server on localhost:4010, so skip them.
  go test ./cmd/... ./internal/...
}

package() {
  cd "$pkgname-$pkgver"
  install -Dm755 ant "$pkgdir/usr/bin/ant"
  install -Dm644 ant.bash "$pkgdir/usr/share/bash-completion/completions/ant"
  install -Dm644 ant.zsh "$pkgdir/usr/share/zsh/site-functions/_ant"
  install -Dm644 ant.fish "$pkgdir/usr/share/fish/vendor_completions.d/ant.fish"
  install -Dm644 man/man1/ant.1.gz "$pkgdir/usr/share/man/man1/ant.1.gz"
  install -Dm644 LICENSE "$pkgdir/usr/share/licenses/$pkgname/LICENSE"
}
