#!/usr/bin/env bash
# Usage: ./build-lua.sh <version> [prefix]
# Fetches Lua <version>, applies ./patch/<version>/*.patch, builds, installs.
set -euo pipefail

version=${1:?usage: $0 <version> [prefix]}
prefix=/wallos/sysroot

root=$(cd "$(dirname "$0")" && pwd)
src=$root/build/lua-$version
patches=("$root/patches/$version"/*.patch)

[ -e "${patches[0]}" ] || { echo "error: no patches in $root/patch/$version" >&2; exit 1; }

rm -rf "$src"
mkdir -p "$root/build"
curl -fsSL "https://www.lua.org/ftp/lua-$version.tar.gz" | tar -xz -C "$root/build"

for p in "${patches[@]}"; do
    echo "patching: ${p##*/}"
    patch -d "$src" -p1 < "$p"
done

make -C "$src" -j"$(nproc)"
make -C "$src" INSTALL_TOP="$prefix" install