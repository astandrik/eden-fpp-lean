import TrJoinCore

namespace EdenTri.Paid.Join
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 14000

/-- Smaller threshold in [-1, 2] and gap in [0, 24]. -/
theorem componentC0 : ∀ (i : Fin 4) (d : Fin 25) (s t : Fin 4),
    Cell 0 ((-1 : ℤ) + i.val) d.val s t := by
  decide +kernel

theorem componentC1 : ∀ (i : Fin 4) (d : Fin 25) (s t : Fin 4),
    Cell 1 ((-1 : ℤ) + i.val) d.val s t := by
  decide +kernel

theorem componentC2 : ∀ (i : Fin 4) (d : Fin 25) (s t : Fin 4),
    Cell 2 ((-1 : ℤ) + i.val) d.val s t := by
  decide +kernel

theorem rowsC : ∀ (u : Msk) (i : Fin 4) (d : Fin 25) (s t : Fin 4),
    Cell u ((-1 : ℤ) + i.val) d.val s t := by
  intro u
  fin_cases u
  · exact componentC0
  · exact componentC1
  · exact componentC2


end EdenTri.Paid.Join
#print axioms EdenTri.Paid.Join.rowsC
