import Q7TData

/-! Integer moment checks for the central table and all free translations. -/

namespace EdenQuad.Paid
set_option autoImplicit false
set_option maxRecDepth 10000
set_option maxHeartbeats 5000000

def score01 : Row01 → (Pt → ℤ) → ℤ
  | [], _ => 0
  | p :: r, f => (p.1 : ℤ) * f p.2 + score01 r f

def mass01 (r : Row01) : ℤ := score01 r fun _ ↦ 1
def mean01 (r : Row01) : ℤ := score01 r Prod.fst
def square01 (r : Row01) : ℤ := score01 r fun p ↦ p.1 ^ 2
def excess01 (r : Row01) : ℤ := score01 r fun p ↦ max (p.1 - 4) 0 ^ 2

abbrev Safe01 (x : ℤ) (r : Row01) : Prop :=
  mass01 r = den01 ∧ max x (-2) * den01 ≤ mean01 r ∧
  excess01 r ≤ (max (x - 4) 0 ^ 2 + 4) * den01

theorem den01_eq : den01 = 2 * 10^52 := by decide +kernel
theorem den01_pos : 0 < den01 := by decide +kernel

theorem blank01_safe : ∀ u : Msk, Safe01 (-2) (blank01 u) := by decide +kernel

theorem free01_checked (s : Fin 4) :
    mass01 (free01 s) = den01 ∧ mean01 (free01 s) = 0 ∧
    square01 (free01 s) ≤ 4 * (den01 : ℤ) := by
  revert s
  decide +kernel

theorem center01_checked (u : Msk) (j : Fin 24) (s : Fin 4) :
    Safe01 ((j.val : ℤ) - 11) (center01 u ((j.val : ℤ) - 11) s) := by
  revert u j s
  decide +kernel

end EdenQuad.Paid

#print axioms EdenQuad.Paid.center01_checked
#print axioms EdenQuad.Paid.free01_checked
#print axioms EdenQuad.Paid.blank01_safe
