import TrJoinCore

namespace EdenTri.Paid.Join
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 14000

/-- Smaller threshold in [7, 10] and gap in [0, 24]. -/
theorem componentE0 : ∀ (i : Fin 4) (d : Fin 25) (s t : Fin 4),
    Cell 0 ((7 : ℤ) + i.val) d.val s t := by
  decide +kernel

theorem componentE1 : ∀ (i : Fin 4) (d : Fin 25) (s t : Fin 4),
    Cell 1 ((7 : ℤ) + i.val) d.val s t := by
  decide +kernel

theorem componentE2 : ∀ (i : Fin 4) (d : Fin 25) (s t : Fin 4),
    Cell 2 ((7 : ℤ) + i.val) d.val s t := by
  decide +kernel

theorem rowsE : ∀ (u : Msk) (i : Fin 4) (d : Fin 25) (s t : Fin 4),
    Cell u ((7 : ℤ) + i.val) d.val s t := by
  intro u
  fin_cases u
  · exact componentE0
  · exact componentE1
  · exact componentE2


end EdenTri.Paid.Join
#print axioms EdenTri.Paid.Join.rowsE
