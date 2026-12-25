#!/usr/bin/env bash
# Set Casks/koushi.rb to the latest stable release of koushi-matrix. Pre-releases are never used:
# the "latest" endpoint of GitHub leaves them out. Prints "unchanged" or "updated <version>".
set -euo pipefail

repo="shinaoka/koushi-matrix"
asset="Koushi-macos-arm64.dmg"
cask="$(cd "$(dirname "$0")/.." && pwd)/Casks/koushi.rb"

tag="$(gh api "repos/$repo/releases/latest" --jq .tag_name)"
version="${tag#v}"
[[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "unexpected tag: $tag" >&2; exit 1; }

current="$(sed -nE 's/^  version "([^"]+)"$/\1/p' "$cask")"
if [[ "$current" == "$version" ]]; then echo "unchanged"; exit 0; fi
newest="$(printf '%s\n%s\n' "$current" "$version" | sort -V | tail -1)"
[[ "$newest" == "$version" ]] || { echo "refusing to go back from $current to $version" >&2; exit 1; }

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
gh release download "$tag" -R "$repo" -p "$asset" -p "$asset.sha256" -D "$tmp"
actual="$(shasum -a 256 "$tmp/$asset" | cut -d' ' -f1)"
published="$(cut -d' ' -f1 "$tmp/$asset.sha256")"
[[ "$actual" == "$published" ]] || { echo "checksum of $asset differs from the published one" >&2; exit 1; }

sed -E -e "s/^  version \"[^\"]+\"$/  version \"$version\"/" -e "s/^  sha256 \"[^\"]+\"$/  sha256 \"$actual\"/" "$cask" > "$tmp/koushi.rb"
cat "$tmp/koushi.rb" > "$cask"
echo "updated $version"
