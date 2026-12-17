import Mathlib.Combinatorics.SimpleGraph.Walk.Operations
import Mathlib.Probability.Distributions.Exponential
import Mathlib.Probability.ProductMeasure
import Mathlib.MeasureTheory.Integral.Bochner.Basic

/-! The axial first-passage problem stated using only Mathlib.
The first edge is read in reverse order and added after the rest of the walk.
The sum still counts every traversal of an undirected edge. -/
open MeasureTheory ProbabilityTheory Filter
open scoped Topology
noncomputable section
namespace IndependentAxis
set_option autoImplicit false

abbrev Site := ℤ × ℤ

def graph : SimpleGraph Site where
  Adj x y := |x.1-y.1| + |x.2-y.2| = 1
  symm := ⟨by intro x y h; simpa only [abs_sub_comm] using h⟩
  loopless := ⟨by intro x; simp⟩

abbrev Field := graph.edgeSet → ℝ

local instance : IsProbabilityMeasure (expMeasure 1) :=
  isProbabilityMeasure_expMeasure (by norm_num)

def law : Measure Field :=
  Measure.infinitePi (fun _ : graph.edgeSet => expMeasure 1)

def cost (w : Field) {x y : Site} : graph.Walk x y → ℝ
  | .nil => 0
  | .cons h p => cost w p + w ⟨s(_, _), h.symm⟩

def passage (n : ℕ) (w : Field) : ℝ :=
  sInf (Set.range fun p : graph.Walk (0,0) ((n:ℤ),0) => cost w p)

def line (n : ℕ) (w : Field) : ℝ :=
  ⨅ j : ℤ, sInf (Set.range fun p : graph.Walk (0,0) ((n:ℤ),j) => cost w p)

end IndependentAxis
end

#print axioms IndependentAxis.graph
#print axioms IndependentAxis.cost
#print axioms IndependentAxis.law
#print axioms IndependentAxis.passage
#print axioms IndependentAxis.line
