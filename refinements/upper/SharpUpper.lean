import SlackSound

namespace Tight
open WideRoute EdenWorld OAI.PlanarFPP
open EdenBatch (size)
open EdenCap (wordSet finite_wordSet member rowAt unique_of_columns)

set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

theorem rowOK {k : Nat} (h : Verified k) :
    ∀ i < size k, WordOK wordSet (WideGeo.item (block k) i) := by
  obtain ⟨x,⟨bel,accept⟩,test⟩ := h
  obtain ⟨sep,geo⟩ := EdenCap.shapes_iff.mp (EdenCap.accept_iff.mp accept).1
  intro i hi
  have hi' : i<2048 := by unfold size at hi; split at hi <;> omega
  refine ⟨32,le_rfl, rowAt (groups x) i, rowAt (deliver x) i,
    fun j hj _ ↦ member_columns bel j i hj hi', unique_of_columns sep geo hi, ?_, ?_,?_⟩
  · intro j hj m _ zero
    exact WideGeo.zero_rate (geo j hj) hi zero
  · intro j hj m hm
    exact WideGeo.slots (geo j hj) hi hm
  · intro m hm
    exact extra_ok test hi hm

theorem strengthened (all : Complete 0 6567) :
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ≤ 1739813255/4000000043 := by
  apply upper_of_words wordSet finite_wordSet ⟨word 0, member (by decide)⟩
  rintro _ ⟨n,hn,rfl⟩
  have hk : n/2048<6567 := by omega
  have hi : n%2048<size (n/2048) := by unfold size; split <;> omega
  have e := rowOK (all _ (Nat.zero_le _) hk) _ hi
  rw [EdenCap.block_item _ (Nat.mod_lt n (by decide : 0<2048)),
    show n/2048*2048+n%2048=n by omega] at e
  exact e

end Tight

#check Tight.strengthened
#print axioms Tight.rowOK
#print axioms Tight.strengthened
