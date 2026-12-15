import TiltSeg1266
import TiltLink

/-! Direct check of the state with the smallest observed slack in the separate
scalar scan. The claims concern this input, with no global minimality claim. -/
open EdenMoment WideRoute
open WideGeo (item)
open EdenPay (entry)
namespace Witness5064
noncomputable section
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000

noncomputable def src := prices 5064

noncomputable def packetAt : Packet EdenMoment.prices 5064 Bundle0633.v0 :=
  witness% EdenMoment.prices 5064 Zone633.valid0 Bundle0633.v0

noncomputable def groupRow := entry (groups Bundle0633.v0) 500
noncomputable def successorRow := entry (EdenMoment.columns packetAt.result) 500
noncomputable def lowTotal := loSum (item src 500) 32 groupRow successorRow 1
noncomputable def highTotal := hiSum 32 groupRow successorRow 1
noncomputable def priceHere := EdenCap.price (item src 500) 1

theorem numerical_price : priceHere = 847043142 := by decide +kernel

theorem packed_entry :
    Wide.lane (total (EdenBatch.size 5064) src (groups Bundle0633.v0)
      (EdenMoment.columns packetAt.result) 32) 4001 =
        2099609362 + 2^40 * 1094400139 := by decide +kernel

theorem digits : lowTotal = 2099609362 ∧ highTotal = 1094400139 := by
  have bound : lowTotal < 2^40 := bounds (item src 500) 1 groupRow successorRow le_rfl
  have eq : lowTotal + 2^40 * highTotal = 2099609362 + 2^40 * 1094400139 :=
    ((total_ok (EdenBatch.size 5064) src (groups Bundle0633.v0)
      (EdenMoment.columns packetAt.result) (len := 32) le_rfl).2 500 (by decide) 1
        (by decide)).symm.trans packed_entry
  omega

theorem slack :
    31441037000 * lowTotal =
      31250000000 * highTotal + 31441037 * (1000000000000 + 14 * priceHere) +
        7485683338444 := by
  rw [digits.1, digits.2, numerical_price]

theorem paid : Paid (item src 500) 32 groupRow successorRow 1 := by
  change 31250000000 * highTotal + 31441037 * (1000000000000 + 14 * priceHere) ≤
    31441037000 * lowTotal
  rw [slack]
  exact Nat.le_add_right _ _

theorem physical : validAt prices (⟨10371572, by decide⟩, ⟨1, by decide⟩) := by
  obtain ⟨_, pkt, accepted⟩ := TiltSeg1266.ok5064
  exact on_row pkt accepted _ 500 (by decide) (by decide)

end
end Witness5064

#check Witness5064.slack
#check Witness5064.physical
#print axioms Witness5064.numerical_price
#print axioms Witness5064.packed_entry
#print axioms Witness5064.digits
#print axioms Witness5064.slack
#print axioms Witness5064.paid
#print axioms Witness5064.physical
