#!/bin/sh
set -eu

case "${ARCH:-}" in
    x86_64) runtime_sha=2fca8b443c92510f1483a883f60061ad09b46b978b2631c807cd873a47ec260d ;;
    aarch64) runtime_sha=00cbdfcf917cc6c0ff6d3347d59e0ca1f7f45a6df1a428a0d6d8a78664d87444 ;;
    *) echo "Unsupported AppImage architecture: ${ARCH:-unset}" >&2; exit 1 ;;
esac

cache_dir=$(CDPATH='' cd -- "$(dirname -- "$0")/../cache" && pwd)
runtime="$cache_dir/runtime-$ARCH"
printf '%s  %s\n' "$runtime_sha" "$runtime" | sha256sum --check
exec "$cache_dir/appimagetool-x86_64.AppImage" --runtime-file "$runtime" "$@"
