# anthropic-cli (Arch Linux package)

PKGBUILD for the [Anthropic CLI](https://github.com/anthropics/anthropic-cli) (the `ant` command). It builds from the upstream source tarball. The package is `anthropic-cli`. It conflicts with `ant` (the Java build tool), which ships the same `/usr/bin/ant`.

## Install

Set up the [jpsutton repository](https://github.com/jpsutton/arch-repo), then:

```bash
sudo pacman -S anthropic-cli
```

Or build it yourself: `makepkg -si`.

## Versions

`pkgver` follows the upstream release. `pkgrel` counts packaging changes within one upstream version: raise it for a PKGBUILD fix, and it resets to 1 on a new upstream version. A release is tagged `v<pkgver>-<pkgrel>`.

The [upstream workflow](.github/workflows/upstream.yml) checks for new upstream releases every six hours and opens a pull request into `staging` that bumps `pkgver` and the checksum.

## Workflow

Changes go feature branch, then `staging`, then `main`.

- Pull requests into `staging` run [checks](.github/workflows/checks.yml): shellcheck, namcap, actionlint and a source checksum check. They take seconds.
- A pull request from `staging` into `main` also runs [build](.github/workflows/build.yml): a clean-container `makepkg` build with the tests.
- Merging it into `main` (use "Create a merge commit") runs [release](.github/workflows/release.yml). It signs the package built by the pull request, tags `v<pkgver>-<pkgrel>`, creates the GitHub Release and starts the `publish` workflow of [jpsutton/arch-repo](https://github.com/jpsutton/arch-repo).

The release key's public half is [packaging/anthropic-cli-signing-key.asc](packaging/anthropic-cli-signing-key.asc) (fingerprint `CA453D406A61ED3972446526F93B54FAE8BAF35D`). Its private half is the `ANTHROPIC_CLI_GPG_KEY` secret.

`pkg/cmd`'s upstream tests need a mock API server, so `check()` skips them.
