import JoinCore01

namespace EdenForty.Join
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 14000

/-- Smaller threshold in [7, 10] and gap in [0, 24]. -/
theorem rowsE : ∀ (i : Fin 4) (d : Fin 25) (s t : Fin 4),
    Cell ((7 : ℤ) + i.val) d.val s t := by
  decide +kernel

end EdenForty.Join
#print axioms EdenForty.Join.rowsE
