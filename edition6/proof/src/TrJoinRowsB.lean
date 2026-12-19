import TrJoinCore

namespace EdenTri.Paid.Join
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 14000

/-- Smaller threshold in [-6, -2] and gap in [0, 24]. -/
theorem componentB0 : ∀ (i : Fin 5) (d : Fin 25) (s t : Fin 4),
    Cell 0 ((-6 : ℤ) + i.val) d.val s t := by
  decide +kernel

theorem componentB1 : ∀ (i : Fin 5) (d : Fin 25) (s t : Fin 4),
    Cell 1 ((-6 : ℤ) + i.val) d.val s t := by
  decide +kernel

theorem componentB2 : ∀ (i : Fin 5) (d : Fin 25) (s t : Fin 4),
    Cell 2 ((-6 : ℤ) + i.val) d.val s t := by
  decide +kernel

theorem rowsB : ∀ (u : Msk) (i : Fin 5) (d : Fin 25) (s t : Fin 4),
    Cell u ((-6 : ℤ) + i.val) d.val s t := by
  intro u
  fin_cases u
  · exact componentB0
  · exact componentB1
  · exact componentB2


end EdenTri.Paid.Join
#print axioms EdenTri.Paid.Join.rowsB
