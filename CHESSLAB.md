# Fairy-Stockfish for ChessLab

This is the complete source code of the chess engine shipped inside the Android app ChessLab.
It is Fairy-Stockfish 14 (https://github.com/fairy-stockfish/Fairy-Stockfish/tree/fairy_sf_14), **modified on 2026-12-26**:
custom pieces may leap four squares and make blocked jumps that skip nearer squares.

Changed files: `src/piece.cpp`, `src/bitboard.cpp`, `src/psqt.cpp`. New file: `src/far.h`.
Without such pieces the engine plays exactly like the original.

License: GNU GPL v3 or later, see `Copying.txt`. No warranty.

ChessLab runs the engine as a separate program and talks to it through the text protocol UCI.

## Build

Install Zig 0.16.0 and run `sh build_chesslab.sh`. The result is `libfairystockfish.so`:
a normal ARM64 program; the name only makes Android unpack it on installation.
