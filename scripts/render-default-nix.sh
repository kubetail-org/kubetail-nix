#!/usr/bin/env bash
# Prints default.nix for a kubetail CLI version and its vendored source
# archive, rendered from .github/ci-config/default.nix.tmpl. release.yml
# publishes its output, and kubetail-org/kubetail's check-builds-cli.yml builds
# it from that repo's main, so its arguments are a contract with that repo.
#
# Usage: scripts/render-default-nix.sh <version> <archive>
#   (needs tar, openssl and envsubst)
set -euo pipefail

usage="usage: render-default-nix.sh <version> <archive>"
VERSION="${1:?$usage}"
archive="${2:?$usage}"
if [ "$(basename "$archive")" != "kubetail-$VERSION-vendored.tar.gz" ]; then
  echo "Not the vendored source archive of $VERSION: $archive" >&2
  exit 1
fi

files=$(tar tzf "$archive")
# The CLI moved from modules/cli to cli; its Go module path follows.
if grep -qx "kubetail-$VERSION/cli/go.mod" <<<"$files"; then
  MOD_ROOT=cli
elif grep -qx "kubetail-$VERSION/modules/cli/go.mod" <<<"$files"; then
  MOD_ROOT=modules/cli
else
  echo "No CLI module in $archive" >&2
  exit 1
fi
HASH="sha256-$(openssl dgst -sha256 -binary "$archive" | base64)"
if [[ ! "$HASH" =~ ^sha256-[A-Za-z0-9+/]{43}=$ ]]; then
  echo "Cannot hash $archive" >&2
  exit 1
fi
export VERSION MOD_ROOT HASH

# shellcheck disable=SC2016 # envsubst's list of variables to replace
envsubst '${VERSION} ${HASH} ${MOD_ROOT}' \
  <"$(dirname "$0")/../.github/ci-config/default.nix.tmpl"
