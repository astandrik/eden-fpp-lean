import TrJoinCore

namespace EdenTri.Paid.Join
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 14000

/-- Smaller threshold in [-12, -7] and gap in [0, 24]. -/
theorem rowsA : ∀ (u : Msk) (i : Fin 6) (d : Fin 25) (s t : Fin 4),
    Cell u ((-12 : ℤ) + i.val) d.val s t := by
  decide +kernel

end EdenTri.Paid.Join
#print axioms EdenTri.Paid.Join.rowsA
