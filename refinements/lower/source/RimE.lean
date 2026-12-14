import Stencil

namespace EdenStencil
open EdenBaseFast Wide

/-- At each step select just those lanes whose last digit is at least s. -/
def live (k s : Nat) :=
  let B := cut k + 1
  Width.splat (80*B-1) (B^(4+k)) (((1 <<< (80*(B-s))) - 1) <<< (80*s))

def rimLoop (k t x v : Nat) : Nat → Nat
  | 0 => v
  | j+1 =>
    let h := live k (t+(j+1))
    let l := (x <<< (80*(j+1))) &&& h
    let r := x &&& h
    (rimLoop k t x v j + 2*l) - 2*r

def rimB (k a t g u : Nat) : Nat :=
  rimLoop k t (band k a g) (band k a u) (cut k - t)

end EdenStencil
