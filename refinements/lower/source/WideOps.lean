import Std

/-! Executable operations on packed naturals. A width parameter counts payload bits.
Every lane has one further bit, reserved for the comparison operation. -/
namespace Wide

namespace Width

@[inline] def lane (p x i : Nat) := (x >>> ((p+1)*i)) % (2^(p+1))

/-- The quotient is exact. It produces one at each lane origin. -/
@[inline] def ones (p n : Nat) := ((1 <<< ((p+1)*n)) - 1) / (2^(p+1) - 1)
@[inline] def guard (p n : Nat) := ones p n <<< p
@[inline] def splat (p n a : Nat) := a * ones p n

/-- Only the first n lanes are tested. High garbage is deliberately ignored. -/
@[inline] def fits (p n x : Nat) : Bool := ((x &&& guard p n) == 0)

/-- Inputs must both fit. If x occupies only n lanes, this test is also complete. -/
@[inline] def leAll (p n x y : Nat) : Bool :=
  let g := guard p n
  ((((y ||| g) - x) &&& g) == g)

end Width

@[inline] def lane (x i : Nat) := (x >>> (80*i)) % (2^80)
@[inline] def ones (n : Nat) := ((1 <<< (80*n)) - 1) / (2^80 - 1)
@[inline] def guard (n : Nat) := ones n <<< 79
@[inline] def splat (n a : Nat) := a * ones n
@[inline] def fits (n x : Nat) : Bool := ((x &&& guard n) == 0)
@[inline] def leAll (n x y : Nat) : Bool :=
  let g := guard n
  ((((y ||| g) - x) &&& g) == g)

end Wide
