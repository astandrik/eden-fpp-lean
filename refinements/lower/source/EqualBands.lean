import EqualFull
import EqualBridge
import RimBand

/-! No caller-supplied array tests or per-address hypotheses. -/
namespace EdenStencil
open EdenBaseFast LatticeNums

theorem equalTests {k : Nat} (hk : k < 6) :
    ∀ t ≤ cut k, ∀ a ≤ t, equalClosed k a t = true := by
  intro t ht a ha
  have hh : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 := by omega
  rcases hh with rfl|rfl|rfl|rfl|rfl|rfl
  · exact full_0 _ (Nat.lt_succ_of_le ht) _ (Nat.lt_succ_of_le ha)
  · exact full_1 _ (Nat.lt_succ_of_le ht) _ (Nat.lt_succ_of_le ha)
  · exact full_2 _ (Nat.lt_succ_of_le ht) _ (Nat.lt_succ_of_le ha)
  · exact full_3 _ (Nat.lt_succ_of_le ht) _ (Nat.lt_succ_of_le ha)
  · exact full_4 _ (Nat.lt_succ_of_le ht) _ (Nat.lt_succ_of_le ha)
  · exact full_5 _ (Nat.lt_succ_of_le ht) _ (Nat.lt_succ_of_le ha)

theorem equal : ∀ k < 6, EdenLowWire.Bands (read G) (read R) (read U) k := by
  intro k hk
  let r : PairRim := fun h a t ↦ rimB h a t (G h) (U h)
  have he : RimExact r := fun _ h _ a _ i t ↦ rimB_lane h a i t
  have hb : RimBound r := fun _ h _ a _ i t ↦ rimB_lt47 h a i t
  exact equalCheck_sound he hb hk (equalTests hk)

theorem equalPairs :
    ∀ k < 6, ∀ t ≤ cut k, ∀ n < count k, valid k n = true →
      digit k n 0 ≤ t → valid k (EdenLowWire.flip k n t) = true →
      EdenLowWire.PairOK (read G) (read R) (read U) k n t :=
  fun k hk ↦ EdenLowWire.pair_of_bands hk (equal k hk)

end EdenStencil
#check EdenStencil.equal
#check EdenStencil.equalPairs
#print axioms EdenStencil.equalTests
#print axioms EdenStencil.equal
#print axioms EdenStencil.equalPairs
