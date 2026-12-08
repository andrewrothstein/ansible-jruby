#!/usr/bin/env sh
set -e
# the s3.amazonaws.com/jruby.org bucket now answers 403; jruby.org/download
# links the binary dist on Maven Central (same bytes as the old jruby-bin-*)
MIRROR=https://repo1.maven.org/maven2/org/jruby/jruby-dist
DIR=$(mktemp -d)
trap 'rm -rf "$DIR"' EXIT

dl_ver() {
    local ver="$1"
    local file="jruby-dist-${ver}-bin.tar.gz"
    local url="$MIRROR/$ver/${file}.sha256"
    local lchecksum="$DIR/${file}.sha256"
    local hash
    curl -fsSL --proto '=https' --tlsv1.2 -o "$lchecksum" "$url"
    hash=$(awk 'NR == 1 { print $1 }' "$lchecksum")
    if ! printf '%s\n' "$hash" | grep -Eqx '[0-9a-f]{64}'; then
        echo "ERROR: no valid sha256 for $file in $url (got '$hash')" >&2
        exit 1
    fi
    printf "  # %s\n" "$url"
    printf "  '%s': sha256:%s\n" "$ver" "$hash"
}

for v in "${@:-10.1.3.1}"; do
    dl_ver "$v"
done
