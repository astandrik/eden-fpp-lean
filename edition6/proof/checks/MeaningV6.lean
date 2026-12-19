import AxisBounds

/-! A semantic control for uniqueness, independent of either numerical proof. -/
open MeasureTheory ProbabilityTheory Filter IndependentAxis
open scoped Topology
noncomputable section
namespace TestMeaning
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
  401430268786/10^12 ≤ c ∧ c ≤ 10^17/244506386786418781 ∧
  244506386786418781/10^17 ≤ 1/c ∧ 1/c ≤ 10^12/401430268786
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
end TestMeaning
#print axioms TestMeaning.pair
#print axioms TestMeaning.not_unique
#print axioms TestMeaning.unique_value
#print axioms TestMeaning.impossible
