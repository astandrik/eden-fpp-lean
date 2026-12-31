import AxisBounds

/-! A semantic control for uniqueness, independent of either numerical proof. -/
open MeasureTheory ProbabilityTheory Filter IndependentAxis
open scoped Topology
noncomputable section
namespace V7Meaning
set_option autoImplicit false
set_option maxHeartbeats 3000000

example (x y : Site) : graph.Adj x y ↔ |x.1-y.1| + |x.2-y.2| = 1 := Iff.rfl
example : IndependentAxis.Field = (graph.edgeSet → ℝ) := rfl
local instance : IsProbabilityMeasure (expMeasure 1) := isProbabilityMeasure_expMeasure (by norm_num)
example : law = Measure.infinitePi (fun _ : graph.edgeSet ↦ expMeasure 1) := rfl
example (w : IndependentAxis.Field) (x : Site) :
    cost w (SimpleGraph.Walk.nil : graph.Walk x x) = 0 := rfl
example (w : IndependentAxis.Field) (x y z : Site) (h : graph.Adj x y)
    (p : graph.Walk y z) :
    cost w (.cons h p) = cost w p + w ⟨s(y,x),h.symm⟩ := rfl
example (w : IndependentAxis.Field) (n : ℕ) :
    passage n w = sInf (Set.range fun p : graph.Walk (0,0) ((n:ℤ),0) ↦ cost w p) := rfl
example (w : IndependentAxis.Field) (n : ℕ) :
    line n w = ⨅ j : ℤ, sInf (Set.range fun p : graph.Walk (0,0) ((n:ℤ),j) ↦ cost w p) := rfl

def Numbers (c : ℝ) :=
  40169171120966/10^14 ≤ c ∧ c ≤ 10^17/244709069338783178 ∧
  244709069338783178/10^17 ≤ 1/c ∧ 1/c ≤ 10^14/40169171120966
def Limit (c : ℝ) :=
  ∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)

theorem pair : Numbers (402/1000) ∧ Numbers (408/1000) := by norm_num [Numbers]

theorem not_unique : ¬(∃! c : ℝ, Numbers c) := by
  rintro ⟨c,_,only⟩
  have h := (only _ pair.1).trans (only _ pair.2).symm
  norm_num at h

theorem unique_value {c d : ℝ} (h : Limit c) (g : Limit d) : c = d :=
  (IndependentAxis.identify h).trans (IndependentAxis.identify g).symm

theorem impossible : ¬ (Limit (402/1000) ∧ Limit (408/1000)) := by
  rintro ⟨a,b⟩
  have h := unique_value a b
  norm_num at h
end V7Meaning
#print axioms V7Meaning.pair
#print axioms V7Meaning.not_unique
#print axioms V7Meaning.unique_value
#print axioms V7Meaning.impossible

namespace V7Meaning
open OAI

theorem mean_limit :
    Tendsto (fun n : ℕ ↦ (∫ w, passage n w ∂law) / n) atTop (𝓝 EdenAxis.mu) := by
  have ident : EdenAxis.mu = CompanionFPP.directionalMeanConstant EdenAxis.axis :=
    CompanionFPP.timeSeminorm_embed EdenAxis.axis
  simp_rw [IndependentAxis.raw_mean, EdenAxis.point_mean, ident]
  exact CompanionFPP.meanPassageSequence_tendsto EdenAxis.axis

/-- The infimum of the positive-distance normalized expectations in Section 1. -/
theorem mean_infimum :
    EdenAxis.mu = sInf (Set.range fun n : ℕ ↦
      (∫ w, passage (n+1) w ∂law) / ((n:ℝ)+1)) := by
  let f (n : ℕ) := (∫ w, passage (n+1) w ∂law) / ((n:ℝ)+1)
  have lower (n : ℕ) : EdenAxis.mu ≤ f n := by
    change EdenAxis.mu ≤ (∫ w, passage (n+1) w ∂law) / ((n:ℝ)+1)
    rw [raw_mean, le_div_iff₀ (by positivity)]
    simpa only [Nat.cast_add, Nat.cast_one] using EdenAxis.mu_le_mean (n+1)
  have low : ∀ x ∈ Set.range f, EdenAxis.mu ≤ x := by
    rintro _ ⟨n,rfl⟩
    exact lower n
  apply le_antisymm (le_csInf (Set.range_nonempty f) low)
  have h : Tendsto f atTop (𝓝 EdenAxis.mu) := by
    simpa only [Function.comp_def, Nat.cast_add, Nat.cast_one, f] using
      (mean_limit.comp (tendsto_add_atTop_nat 1))
  exact ge_of_tendsto h (Eventually.of_forall fun n ↦
    csInf_le (show BddBelow (Set.range f) from ⟨_,low⟩) (Set.mem_range_self n))

end V7Meaning
#check V7Meaning.mean_infimum
#print axioms V7Meaning.mean_limit
#print axioms V7Meaning.mean_infimum
