import Q7SepReach
import Q7SForest00111

/-! The cover used by the arithmetic checker can strictly contain the
geometrically required set. Both tests below are at the same height. -/
namespace V7Mask
open EdenQuad EdenQuad.GridFee
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 5000000
set_option exponentiation.threshold 20000000

theorem address :
    addr 204 21 = 31514 ∧ offset 204 = 13 ∧ mode 204 = 1 ∧
    (gate 204 21).h = 8 ∧ (pin 204 21).1 = 21 := by decide +kernel

theorem missing : ¬ admiss (left 0 1) true 204 21 := by
  intro h
  exact (show mode 204 ≠ 0 by decide +kernel) (h.2.2.1 (by decide +kernel))

theorem extra : Marks EdenSeven.R00111.flagR 204 21 := by
  unfold Marks
  decide +kernel

theorem active : admiss (left 0 1) true 100 21 := by
  unfold admiss nearStrong
  decide +kernel

theorem included : Marks EdenSeven.R00111.flagR 100 21 := by
  unfold Marks
  decide +kernel

theorem forced_superset :
    Contains (left 0 1) true EdenSeven.R00111.flagR ∧
    ¬(∀ t < 416, ∀ z, Marks EdenSeven.R00111.flagR t z → admiss (left 0 1) true t z) :=
  ⟨side_contains (d:=0) (by decide) 1 true, fun h ↦ missing (h 204 (by decide) 21 extra)⟩

end V7Mask
#print axioms V7Mask.address
#print axioms V7Mask.missing
#print axioms V7Mask.extra
#print axioms V7Mask.active
#print axioms V7Mask.included
#print axioms V7Mask.forced_superset
