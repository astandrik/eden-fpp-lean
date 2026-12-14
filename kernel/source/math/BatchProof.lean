import BatchAPI
import CapCompose
import CapWorld
import GeoParallel
import PriceSound

namespace EdenBatch
open EdenCap WideRoute OAI.PlanarFPP
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

theorem accepted {k : Nat} (hk : k < 6567) (h : Certified k) : BlockOK k := by
  obtain ⟨x,yes,cost⟩ := h
  have hc : Closed wordSet (size k) (groups x) (deliver x) 32 := by
    intro g hg i hi _
    have hl : i < 2048 := by unfold size at hi;split at hi <;> omega
    exact member_columns yes g i hg hl
  have r := series_of_accept (@WideGeo.slots) (@EdenPay.paid_ok) hc cost
  by_cases e : k = 6566
  · subst k
    exact last_block r
  · rw [size,if_neg e] at r
    exact block_of_series r

theorem upper (h : Covered 0 6567) :
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ≤ 434953314/1000000000 :=
  Region.upper (fun k a b ↦ accepted b (h k a b))

#print axioms EdenBatch.accepted
#print axioms EdenBatch.upper
end EdenBatch
