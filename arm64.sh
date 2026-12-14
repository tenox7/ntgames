#!/bin/sh
# arm64.sh - the games for Windows XP on ARM64 (PiXPSP1's ARM64 port), built with PiXPSP1's kit
# (tools/apps64/a64.sh: Microsoft C for ARM64 in Docker, XP's headers and msvcrt.dll).
# Usage: ./arm64.sh      A64: the kit's a64.sh (default ~/repos/PiXPSP1/tools/apps64/a64.sh)
# Output: out/arm64/ with the 11 exes.

cd "$(dirname "$0")" || exit 1
ROOT=$(pwd)
A64=${A64:-$HOME/repos/PiXPSP1/tools/apps64/a64.sh}
GAMES="2048:2048 breakout:breakout bubbles:bubbles lander:lander missile:misl ntrigue:ntrigue
       riscoban:RISCoban riscque:riscque snake:snake sokoban:sokoban tankz:tankz"

# levels DIR: DIR/levels.h and DIR/levels.rc for the levels in DIR/levels, as pint.sh makes them
levels() {
    n=0
    printf '/* Auto-generated level resources */\r\n' > "$1/levels.rc"
    hdr=
    for f in $(cd "$1" && ls levels/*.sok | LC_ALL=C sort); do
        printf '%d RCDATA "levels\\\\%s"\r\n' $((3000 + n)) "${f#levels/}" >> "$1/levels.rc"
        hdr="$hdr#define IDR_LEVEL_$n $((3000 + n))\r\n"
        n=$((n + 1))
    done
    printf "/* Auto-generated level resource IDs */\r\n#ifndef LEVELS_H\r\n#define LEVELS_H\r\n\r\n#define IDR_LEVEL_BASE 3000\r\n#define NUM_LEVELS $n\r\n\r\n$hdr\r\n#endif /* LEVELS_H */\r\n" > "$1/levels.h"
}

work=$ROOT/.build/arm64
out=$ROOT/out/arm64
mkdir -p "$work" "$out" && find "$work" "$out" -mindepth 1 -delete || exit 1
cp arch.h "$work/" || exit 1
for g in $GAMES; do
    d=${g%%:*}
    mkdir -p "$work/$d" && (cd "$d" && find . -maxdepth 1 -type f ! -name '*.exe' -exec cp {} "$work/$d/" \;) || exit 1
    [ ! -d "$d/levels" ] || cp -R "$d/levels" "$work/$d/" || exit 1
done
levels "$work/sokoban" && levels "$work/riscoban" || exit 1
rc=0
for g in $GAMES; do
    d=${g%%:*} x=${g#*:}
    echo "=== ARM64: $d"
    (cd "$work/$d" && "$A64" "nmake -nologo all") && cp "$work/$d/$x.exe" "$out/" || rc=1
done
exit $rc
