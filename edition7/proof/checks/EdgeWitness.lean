import Q7SStamp00000
import Q7Controls
import Q7TriClose0012

/-! A right-hand tag can extend beyond the input. The equality used to
consume that tag cannot extend. The old bills have a separate control. -/
namespace EdenCutAudit
open EdenSeven
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 12000000
set_option exponentiation.threshold 35000000

section
open EdenSeven.R00000

theorem empty_tail : RegionTag forest book 0 flagR c0000 276 2 := by
  constructor
  unfold region
  rw [List.drop_eq_nil_of_le (Nat.le_of_eq colsCount)]
  rfl

theorem length_required :
    RegionTag forest book 0 flagR c0000 0 278 ∧
    c0000.length ≠ 278 ∧ c0000.length ≠ 274 := by
  refine ⟨tagJoin side0to276 empty_tail, ?_, ?_⟩ <;> rw [colsCount] <;> decide

theorem actual_right :
    guard forest = true ∧ twin forest book 0 flagR 0 c0000 = true :=
  rightSeal

end

section
open EdenSeven.R16010

theorem separate_payment :
    (guard forest = true ∧ twin forest book 16 flagR 0 c1601 = true) ∧
    ¬ Complete forest book 16 paymentL 0 flagL flagR c1601 := by
  refine ⟨rightSeal, fun h ↦ ?_⟩
  have eq := h.payments
  rw [EdenQuad.Controls.payments.2] at eq
  cases eq

end

section
open EdenQuad EdenQuad.GridFee
theorem both_directions :
    Size 0 1 2 ∧
    Tri.Claim Tilt.profit Tilt.tilt 0 1 2 false ∧
    Tri.Claim Tilt.profit Tilt.tilt 0 1 2 true :=
  ⟨Tri.done0012.1, Tri.done0012.2 false Controls.orientation.2.1,
    Tri.done0012.2 true Controls.orientation.1⟩
end

end EdenCutAudit
#print axioms EdenCutAudit.empty_tail
#print axioms EdenCutAudit.length_required
#print axioms EdenCutAudit.actual_right
#print axioms EdenCutAudit.separate_payment
#print axioms EdenCutAudit.both_directions
