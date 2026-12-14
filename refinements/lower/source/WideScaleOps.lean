import WideRoundOps

/-! Exact division by 100 within independent lanes. Input for scale has payload
width 47 including the bias. Arithmetic after multiplication fits in 80 bits. -/
namespace Wide.Scale

/-- Drop low bits from every lane, discarding any bits of the next lane. -/
@[inline] def dropBits (n x b : Nat) :=
  (x >>> b) &&& splat n (2^(80-b) - 1)

/-- Exact when every input lane is below 2^31. -/
@[inline] def divSmall (n x : Nat) := dropBits n (2748779070*x) 38

/-- Exact when every input lane is below 2^54 and x has no high garbage. -/
def div100 (n x : Nat) :=
  let q := divSmall n (dropBits n x 24)
  let r := x - (100*2^24) * q
  2^24 * q + divSmall n r

/-- If x stores z+K, the output stores (59*z+offset)/100 + K. -/
def scale (n x offset : Nat) :=
  div100 n (59*x + splat n (41*2^46 + offset))

def clip (n x : Nat) := x &&& Affine.allLanes n
def slice (n first x : Nat) := clip n (x >>> (80*first))

end Wide.Scale
