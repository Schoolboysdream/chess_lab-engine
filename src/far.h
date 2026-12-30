// ChessLab: extra piece moves that the Betza parser of Fairy-Stockfish 14 cannot express on 8x8:
// leaps of four squares and blocked jumps along a line that skip nearer squares.
// Part of the modified Fairy-Stockfish used by ChessLab, GPL v3 or later.
#ifndef FAR_H_INCLUDED
#define FAR_H_INCLUDED

#include <map>
#include <vector>

#include "piece.h"

namespace Stockfish {

struct FarMove {
  int file, rank;   // relative to the owner, rank > 0 is forward
  bool blocked;     // cannot jump over pieces, only for straight or diagonal lines
};

struct FarMoves {
  std::vector<FarMove> list[MOVE_MODALITY_NB];
};

extern std::map<const PieceInfo*, FarMoves> farMoves;

inline const FarMoves& far_moves(const PieceInfo* pi) {
  static const FarMoves none;
  auto it = farMoves.find(pi);
  return it == farMoves.end() ? none : it->second;
}

} // namespace Stockfish

#endif
