#!/bin/sh
# Builds the ARM64 engine used by ChessLab. Needs Zig 0.16.0 (set ZIG to its path if it is not in PATH).
set -e
cd "$(dirname "$0")/src"
ZIG="${ZIG:-zig}"
mkdir -p ../obj
for f in $(find . -name '*.cpp' ! -name 'pyffish.cpp' ! -name 'ffishjs.cpp' | sed 's|^\./||'); do
  o="../obj/$(echo "$f" | tr '/' '_').o"
  [ -s "$o" ] || "$ZIG" c++ -target aarch64-linux-musl -std=c++17 -O3 -fno-sanitize=undefined -fno-strict-aliasing \
    -DNDEBUG -DIS_64BIT -DUSE_POPCNT -DUSE_NEON -DUSE_PTHREADS -DNNUE_EMBEDDING_OFF -w -c "$f" -o "$o"
done
# No -O3 here: this is how the shipped file was linked.
"$ZIG" c++ -target aarch64-linux-musl -static -s ../obj/*.o -o ../libfairystockfish.so
