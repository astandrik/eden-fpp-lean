import BalCore01

/-! Eliminate the fourth label. At a fixed level only three moment coordinates remain. -/
namespace EdenForty.Label
set_option autoImplicit false
set_option maxHeartbeats 80000000
set_option maxRecDepth 16000

def coeff (x : ℤ) (k : Fin 3) (p : Pt) : ℤ :=
  if p.1 = x then
    if p.2.val = 3 then (if k.val = 2 then -1 else 1)
    else if p.2.val = k.val then 1 else 0
  else 0

abbrev Balanced (r : Fin 4 → Row01) : Prop :=
  ∀ (j : Fin 31) (k : Fin 3),
    score01 (r 0) (coeff ((j.val : ℤ)-9) k) + score01 (r 1) (coeff ((j.val : ℤ)-9) k) =
    score01 (r 2) (coeff ((j.val : ℤ)-9) k) + score01 (r 3) (coeff ((j.val : ℤ)-9) k)

theorem free_balanced : Balanced free01 := by
  decide +kernel

theorem center_balanced : ∀ i : Fin 24, Balanced (center01 ((i.val : ℤ)-11)) := by
  decide +kernel

end EdenForty.Label
#print axioms EdenForty.Label.free_balanced
#print axioms EdenForty.Label.center_balanced
