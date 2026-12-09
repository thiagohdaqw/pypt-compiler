#!/bin/sh
cd "$(dirname "$0")/.." || exit 1

BIN=./bin/main
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

pass=0
fail=0
failed=""

for src in tests/*.pypt examples/*.pypt; do
    expected="${src%.pypt}.out"
    [ -f "$expected" ] || continue
    name="${src%.pypt}"
    exe="$TMP/prog"
    rm -f "$exe"

    if ! "$BIN" "$src" -o "$exe" > "$TMP/compile.log" 2>&1 || [ ! -x "$exe" ]; then
        result="compile error"
    elif ! timeout 5 "$exe" > "$TMP/actual" 2>&1; then
        result="runtime error"
    elif ! cmp -s "$expected" "$TMP/actual"; then
        result="wrong output"
    else
        result=""
    fi

    if [ -z "$result" ]; then
        pass=$((pass + 1))
        [ -n "$VERBOSE" ] && echo "PASS $name"
    else
        fail=$((fail + 1))
        failed="$failed $name"
        echo "FAIL $name ($result)"
        if [ -n "$VERBOSE" ]; then
            if [ "$result" = "compile error" ]; then
                grep -E "ERROR|Assertion|not found|error" "$TMP/compile.log" | head -3 | sed 's/^/    /'
            else
                diff "$expected" "$TMP/actual" | head -6 | sed 's/^/    /'
            fi
        fi
    fi
done

echo
echo "$pass passed, $fail failed"
[ "$fail" -eq 0 ]
