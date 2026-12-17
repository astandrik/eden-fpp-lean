import SpreadCover01
import SpreadDominate01
import SpreadPadding01
import PriceSpread
import PriceSpread16

/-! A single matrix comparison covers every smaller aligned member. The input
matrix enclosure and the numerical spread check are explicit hypotheses. -/

namespace EdenPrice
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 4000000

theorem certified_of_spread_blocks (d : ℕ) (hd : d ≤ 16) (A C Δ : ℕ → ℕ → ℤ)
    (fit : InSpread01 d 16 A C Δ)
    (tests : ∀ row ∈ spreadPlan, ∀ k < 156, row.2.2.2.testBit k = true →
      SpreadBlock 16 C Δ row.1 row.2.1 k row.2.2.1) :
    Certified g01 d A := by
  apply certified_of_pad01 d 16 hd
  apply certified_of_spreadPlan
  intro row hr k hk bit
  exact spreadBlock_to_padded d 16 A C Δ fit _ _ _ _ (tests row hr k hk bit)

theorem certified_of_spread_numbers (d : ℕ) (hd : d ≤ 16) (A : ℕ → ℕ → ℤ)
    (fit : InSpread01 d 16 A center16 delta16)
    (ok : Lanes.spreadCheck 16 centerRows16 deltaRows16 spreadPlan = true) :
    Certified g01 d A :=
  certified_of_spread_blocks d hd A center16 delta16 fit
    (Lanes.spread_sound 16 le_rfl centerRows16 deltaRows16 center16_rows delta16_rows
      center16_well delta16_well spreadPlan ok)

end EdenPrice

#check EdenPrice.certified_of_spread_blocks
#check EdenPrice.certified_of_spread_numbers
#print axioms EdenPrice.certified_of_spread_blocks
#print axioms EdenPrice.certified_of_spread_numbers
