import FitWDecode

/-! Level-channel triples and bounded signed digits in a radix-256 packet. -/
namespace EdenPrice
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 1000000

structure Triple where
  x : ℤ
  y : ℤ
  z : ℤ

def Triple.atC (r : Triple) (i : ℕ) : ℤ :=
  match i with
  | 0 => r.x
  | 1 => r.y
  | _ => r.z

def limb (n w t : ℕ) (x : ℤ) : ℤ :=
  let off := ((1 : ℕ) <<< w : ℕ)
  let v := x + (off : ℤ) * FittedInt.repeated n
  (((v.toNat >>> (256*t)) % (2^256) : ℕ) : ℤ) - off

def small (n w : ℕ) (x : ℤ) : Bool :=
  let off := ((1 : ℕ) <<< w : ℕ)
  let v := x + (off : ℤ) * FittedInt.repeated n
  let mask := (2*off-1) * (FittedInt.repeated n).toNat
  decide (0 ≤ v) && ((v.toNat &&& mask) == v.toNat)

end EdenPrice
