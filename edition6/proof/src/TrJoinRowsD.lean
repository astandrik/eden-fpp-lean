import TrJoinCore

namespace EdenTri.Paid.Join
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 14000

/-- Smaller threshold in [3, 6] and gap in [0, 24]. -/
theorem componentD0 : ∀ (i : Fin 4) (d : Fin 25) (s t : Fin 4),
    Cell 0 ((3 : ℤ) + i.val) d.val s t := by
  decide +kernel

theorem componentD1 : ∀ (i : Fin 4) (d : Fin 25) (s t : Fin 4),
    Cell 1 ((3 : ℤ) + i.val) d.val s t := by
  decide +kernel

theorem componentD2 : ∀ (i : Fin 4) (d : Fin 25) (s t : Fin 4),
    Cell 2 ((3 : ℤ) + i.val) d.val s t := by
  decide +kernel

theorem rowsD : ∀ (u : Msk) (i : Fin 4) (d : Fin 25) (s t : Fin 4),
    Cell u ((3 : ℤ) + i.val) d.val s t := by
  intro u
  fin_cases u
  · exact componentD0
  · exact componentD1
  · exact componentD2


end EdenTri.Paid.Join
#print axioms EdenTri.Paid.Join.rowsD
