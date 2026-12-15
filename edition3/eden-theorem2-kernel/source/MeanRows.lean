import LineRates
import TiltLeadProof
import BatchProof
import AllBlocks

/-! The finite mean comparison uses the verified ninth-sweep potential.
The seed is a specific word and mask, not a bound on all possible starts. -/
open Set MeasureTheory Real Filter OAI.PlanarFPP EdenRace ProbabilityTheory EdenAxis EdenUpper
open AhlbergHoffman.Strict.Improvement.EntropyTensorization
noncomputable section
namespace EdenT2
local instance : IsProbabilityMeasure EdenAxis.law :=
  exponentialProductLaw_environment.probability
set_option autoImplicit false
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

open EdenCap EdenBatch EdenWorld

abbrev TableState := EdenCap.State wordSet

lemma ordinary_verified (w : ℕ) (hw : w ∈ wordSet) : WordOK wordSet w := by
  obtain ⟨n,hn,rfl⟩ := hw
  have eq : n / 2048 * 2048 + n % 2048 = n := by
    rw [Nat.mul_comm,Nat.div_add_mod]
  have hi := Nat.mod_lt n (by decide : 0 < 2048)
  have hk : n/2048 < 6567 := by omega
  have chk := EdenBatch.accepted hk (EdenBatch.AllBlocks _ (Nat.zero_le _) hk)
  have item := chk (n%2048) hi (by omega)
  rwa [block_item _ hi, eq] at item

theorem ordinary_rows (i : TableState) : EdenCap.Row siteOf weightOf i := by
  obtain ⟨_,_,_,_,hr⟩ := word_row i (ordinary_verified i.1.val i.1.property)
  exact hr.row

theorem ordinary_leader (i : TableState) : ∃ c ∈ siteOf i, c.1 = 0 := by
  obtain ⟨⟨w,h⟩,mask⟩ := i
  obtain ⟨n,hn,rfl⟩ := h
  exact EdenMoment.leader (⟨n,hn⟩,mask)

def startRow : TableState := (⟨word 13448350,member (by decide)⟩,0)

set_option exponentiation.threshold 1024 in
lemma startRow_flat : ∀ c ∈ siteOf startRow, c.2 = 0 := EdenMoment.flat

lemma startRow_price : weightOf startRow ≤ 1500000000 :=
  Int.ofNat_le.mpr EdenMoment.seedMeanLe

theorem side_mean (u : ℝ) (hu : 0 ≤ u) :
    (∫ w, min u (line 499997 w) ∂law) ≤ 21747912/100 := by
  let _ : Finite ↥wordSet := finite_wordSet.to_subtype
  have hw (i : TableState) : 0 ≤ weightOf i := Int.natCast_nonneg _
  have bound := line_average hu hw ordinary_rows ordinary_leader startRow startRow_flat 499993
  refine bound.trans ?_
  have val : (weightOf startRow : ℝ) ≤ 1500000000 := by exact_mod_cast startRow_price
  unfold meanPrice
  norm_num only [Nat.cast_ofNat]
  linarith only [val]

#print axioms EdenT2.side_mean

end EdenT2
end

