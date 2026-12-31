import PortAffine7
import Seven7
namespace Port7
open Box7
set_option autoImplicit false
set_option maxHeartbeats 2000000

def rowEq (s t : Box7.Row) : Bool :=
  (s.base == t.base) && (s.a1 == t.a1) && (s.a2 == t.a2) && (s.a3 == t.a3) &&
  (s.a4 == t.a4) && (s.a5 == t.a5) && (s.a6 == t.a6) && (s.a7 == t.a7) &&
  (s.a8 == t.a8) && (s.a9 == t.a9) && (s.a10 == t.a10) && (s.a11 == t.a11) &&
  (s.a12 == t.a12)

theorem row_eq {s t : Box7.Row} (h : rowEq s t = true) : s = t := by
  cases s
  cases t
  simp only [rowEq, Bool.and_eq_true, beq_iff_eq] at h
  simp_all

theorem response {d u v l r : ℕ} {B : ℤ} {row : Box7.Row}
    (h : rowEq (primitive (priceAt d u v l r)) (mul B row) = true) (x : Change) :
    priceAt d u v l r x = B * evaluate row x := by
  exact (price_aff d u v l r x).trans (by rw [row_eq h, distribute_mul])

#print axioms row_eq
#print axioms response
end Port7
