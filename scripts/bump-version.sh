#!/bin/sh
# Bump the workspace version, both PKGBUILDs, Cargo.lock and the
# changelog for a new release.
#
# Usage: scripts/bump-version.sh <major.minor.patch>

set -eu

if [ $# -ne 1 ] || ! printf '%s\n' "$1" | grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+$'; then
    echo "usage: $0 <major.minor.patch>" >&2
    exit 1
fi
version=$1

cd "$(dirname "$0")/.."

current=$(sed -n '/^\[workspace\.package\]/,/^\[/ s/^version = "\(.*\)"$/\1/p' Cargo.toml)
if [ "$current" = "$version" ]; then
    echo "already at $version" >&2
    exit 1
fi

replace() {
    sed "$1" "$2" > "$2.tmp"
    mv "$2.tmp" "$2"
}

replace "/^\[workspace\.package\]/,/^\[/ s/^version = \".*\"$/version = \"$version\"/" Cargo.toml
for pkgbuild in PKGBUILD PKGBUILD-librsvg-shim; do
    replace "s/^pkgver=.*/pkgver=$version/; s/^pkgrel=.*/pkgrel=1/" "$pkgbuild"
done
cargo update --workspace --quiet
RUST_LOG=warn git-cliff --unreleased --tag "$version" --strip header --prepend CHANGELOG.md > /dev/null

echo "bumped $current -> $version"
