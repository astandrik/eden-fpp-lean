import TrJoinCore

namespace EdenTri.Paid.Join
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 14000

/-- Smaller threshold in [11, 13] and gap in [0, 24]. -/
theorem componentF0 : ∀ (i : Fin 3) (d : Fin 25) (s t : Fin 4),
    Cell 0 ((11 : ℤ) + i.val) d.val s t := by
  decide +kernel

theorem componentF1 : ∀ (i : Fin 3) (d : Fin 25) (s t : Fin 4),
    Cell 1 ((11 : ℤ) + i.val) d.val s t := by
  decide +kernel

theorem componentF2 : ∀ (i : Fin 3) (d : Fin 25) (s t : Fin 4),
    Cell 2 ((11 : ℤ) + i.val) d.val s t := by
  decide +kernel

theorem rowsF : ∀ (u : Msk) (i : Fin 3) (d : Fin 25) (s t : Fin 4),
    Cell u ((11 : ℤ) + i.val) d.val s t := by
  intro u
  fin_cases u
  · exact componentF0
  · exact componentF1
  · exact componentF2


end EdenTri.Paid.Join
#print axioms EdenTri.Paid.Join.rowsF
