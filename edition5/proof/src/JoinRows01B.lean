import JoinCore01

namespace EdenForty.Join
set_option autoImplicit false
set_option maxHeartbeats 90000000
set_option maxRecDepth 14000

/-- Smaller threshold in [-6, -2] and gap in [0, 24]. -/
theorem rowsB : ∀ (i : Fin 5) (d : Fin 25) (s t : Fin 4),
    Cell ((-6 : ℤ) + i.val) d.val s t := by
  decide +kernel

end EdenForty.Join
#print axioms EdenForty.Join.rowsB
