import EqualVectors
import RimE

namespace EdenStencil
open EdenBaseFast LatticeNums

noncomputable def equalClosed (k a t : Nat) :=
  equalVec rimB k a t (G k) (U k) (R (k+1))

end EdenStencil
