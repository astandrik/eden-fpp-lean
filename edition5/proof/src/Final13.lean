import PriceLimit
import Block
import LowerResult

/-! These are logical reductions. They take numerical witnesses and
comparison laws explicitly. No log or foreign code is used as an axiom. -/
open EdenInternal EdenCesaro EdenAxis OAI.PlanarFPP
noncomputable section
namespace EdenFinal

abbrev Cells := Fin 107586808
abbrev Starts13 := Fin 25010344

/-- The suffix of the ordered table occupied by O and G. -/
def start13 (s : Starts13) : Cells := ⟨8*10322058 + s.val, by omega⟩
def seed13 : Starts13 := ⟨25010336, by decide⟩

theorem seed_address : (start13 seed13).val = 8*13448350 := by rfl

theorem index_inj : Function.Injective start13 := by
  intro i j h
  exact Fin.ext (Nat.add_left_cancel (congrArg Fin.val h))

def strategy (T : Counts Cells Starts13) : ℕ → ℝ :=
  total (transition (T.network.P start13)) (T.network.g start13 1) seed13

/-- For the verified data the low endpoint bounds the strategy only. -/
theorem policy13
    (T : Counts Cells Starts13) (V : Starts13 → ℤ) (W : Cells → ℤ)
    (sl : ∀ i, 0 ≤ T.slack V W i ∧ T.slack V W i ≤ T.advance i * 33)
    (bounds : ∀ s, 434953262 ≤ W (start13 s) - V s ∧ W (start13 s) - V s ≤ 434953314) :
    ∃ L : ℝ, Filter.Tendsto (fun n : ℕ => strategy T n / n) Filter.atTop (nhds L) ∧
      434953229/1000000000 ≤ L ∧ L ≤ 434953314/1000000000 := by
  obtain ⟨x, _, h⟩ := integer_policy_mean T start13 V W sl bounds
  refine ⟨x seed13, (h seed13).1, ?_⟩
  simpa only [show (10:ℝ)^9=1000000000 by norm_num] using (h seed13).2

theorem checked_interval
    (g : EdenLower.Tables) (low : EdenLower.LowerInput g)
    (T : Counts Cells Starts13) (V : Starts13 → ℤ) (W : Cells → ℤ)
    (sl : ∀ i, 0 ≤ T.slack V W i ∧ T.slack V W i ≤ T.advance i * 33)
    (bounds : ∀ s, 434953262 ≤ W (start13 s) - V s ∧ W (start13 s) - V s ≤ 434953314)
    (cmp : FiniteBlockComparison (strategy T)) :
    3843339737/10000000000 ≤ mu ∧ mu ≤ 434953314/1000000000 := by
  obtain ⟨L, conv, _, hu⟩ := policy13 T V W sl bounds
  exact ⟨EdenLower.lower_axis g low, (upper_of_blocks _ cmp L conv).trans hu⟩

theorem strict_interval
    (g : EdenLower.Tables) (low : EdenLower.LowerInput g)
    (T : Counts Cells Starts13) (V : Starts13 → ℤ) (W : Cells → ℤ)
    (sl : ∀ i, 0 ≤ T.slack V W i ∧ T.slack V W i ≤ T.advance i * 33)
    (bounds : ∀ s, 434953262 ≤ W (start13 s) - V s ∧ W (start13 s) - V s ≤ 434953314)
    (cmp : FiniteBlockComparison (strategy T)) :
    1153/3000 < actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ∧
      actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) < 87/200 := by
  change 1153/3000 < mu ∧ mu < 87/200
  obtain ⟨hl,hu⟩ := checked_interval g low T V W sl bounds cmp
  exact ⟨EdenRational.simple_lower mu hl,hu.trans_lt (by norm_num)⟩
end EdenFinal
end

#check EdenFinal.strict_interval
#print axioms EdenFinal.seed_address
#print axioms EdenFinal.index_inj
#print axioms EdenFinal.policy13
#print axioms EdenFinal.checked_interval
#print axioms EdenFinal.strict_interval
