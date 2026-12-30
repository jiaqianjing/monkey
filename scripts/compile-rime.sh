#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
shared="$PWD/Resources/Rime"
staging="$shared/build"
mkdir -p "$staging"
temporary="$(mktemp -d)"
trap 'rm -rf "$temporary"' EXIT
log=Vendor/Rime/dictionary-build.log
if ! DYLD_LIBRARY_PATH="$PWD/Vendor/Rime/lib" Vendor/Rime/bin/rime_deployer --build "$temporary" "$shared" "$staging" >"$log" 2>&1; then
    tail -100 "$log"
    exit 1
fi
for schema in monkey_{pinyin,english,mixed,flypy,ziranma,mspy,sogou}; do
    for suffix in schema.yaml prism.bin; do
        [[ -s "$staging/$schema.$suffix" ]] || { echo "Missing $schema.$suffix, see $log" >&2; exit 1; }
    done
done
for dict in monkey_{pinyin,english,mixed}; do
    test -s "$staging/$dict.table.bin"
done
test -s "$staging/default.yaml"
