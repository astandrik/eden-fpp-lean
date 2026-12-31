import ChoiceTheorem7

/-! Literal check on the product field with thresholds expanded, independent
of the definitions in the proof and of the two rate certificates. -/
noncomputable section
namespace ChoiceStatement
open Filter MeasureTheory ProbabilityTheory Real IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 35000

example (x y : ℤ × ℤ) : graph.Adj x y ↔ |x.1-y.1|+|x.2-y.2|=1 := Iff.rfl
example : IndependentAxis.Field = (graph.edgeSet → ℝ) := rfl
local instance : IsProbabilityMeasure (expMeasure 1) := isProbabilityMeasure_expMeasure (by norm_num)
example : law = Measure.infinitePi (fun _ : graph.edgeSet ↦ expMeasure 1) := rfl
example (w : IndependentAxis.Field) (x y z : Site)
    (e : graph.Adj x y) (p : graph.Walk y z) :
    cost w (.cons e p) = cost w p + w ⟨s(y,x),e.symm⟩ := rfl
example (w : IndependentAxis.Field) (n : ℕ) :
    passage n w = sInf (Set.range fun p : graph.Walk (0,0) ((n:ℤ),0) ↦ cost w p) := rfl
example (w : IndependentAxis.Field) (n : ℕ) :
    line n w = ⨅ j : ℤ, sInf (Set.range fun p : graph.Walk (0,0) ((n:ℤ),j) ↦ cost w p) := rfl

def lo (n : ℕ) : ℝ :=
  max (log 2 / 20) ((EdenRect.compute n : ℝ)-√(2*log (8*n)/n))
def hi (n : ℕ) : ℝ := min 1 (EdenRect.compute n : ℝ)
def y (δ : ℝ) (n : ℕ) := log (2*n*(n+1)/min δ 1)
def x (δ : ℝ) (n : ℕ) := y δ n + log (8*n)
def M (n : ℕ) : ℝ :=
  (√(n*hi n)+√(log (8*n)))^2 + ((n%2:ℕ):ℝ)
def A (δ : ℝ) (n : ℕ) : ℝ :=
  n*lo n*exp (-√(2*x δ n/(n*lo n))-x δ n/(n*lo n))
def B (δ : ℝ) (n : ℕ) : ℝ := M n+√(2*M n*y δ n)+y δ n
def event (δ : ℝ) : Set IndependentAxis.Field :=
  {w | ∀ N : IndependentAxis.Field → ℕ, Measurable N → 0 < N w →
       A δ (N w) ≤ line (N w) w ∧ line (N w) w ≤ passage (N w) w ∧
           passage (N w) w ≤ B δ (N w)}

def requirement : Prop :=
  ∃! c : ℝ,
     0<c ∧
     c=sInf (Set.range fun n : ℕ ↦ (∫ w, passage (n+1) w ∂law)/((n:ℝ)+1)) ∧
     (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ line n w / n) atTop (𝓝 c) ∧
       Tendsto (fun n : ℕ ↦ passage n w / n) atTop (𝓝 c)) ∧
     (∀ n : ℕ, Integrable (fun w ↦ line n w / n) law) ∧
     (∀ n : ℕ, Integrable (fun w ↦ passage n w / n) law) ∧
     Tendsto (fun n : ℕ ↦ ∫ w, |line n w / n-c| ∂law) atTop (𝓝 0) ∧
     Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / n-c| ∂law) atTop (𝓝 0) ∧
     (∀ᵐ w ∂law, ∃ C : ℝ, 0<C ∧ ∀ n : ℕ, 0<n →
       c*n-C*√(n*log (8*n)) ≤ line n w ∧ line n w ≤ passage n w ∧
       passage n w ≤ c*n+C*√(n*log (8*n))) ∧
     ∀ δ : ℝ, 0<δ →
       (∀ n : ℕ, 0<n → 0<A δ n) ∧
       Tendsto (fun n : ℕ ↦ A δ n / n) atTop (𝓝 c) ∧
       Tendsto (fun n : ℕ ↦ B δ n / n) atTop (𝓝 c) ∧
       MeasurableSet (event δ) ∧ 1-δ ≤ law.real (event δ)

example (δ : ℝ) (n : ℕ) : V7Formula.A (log 2/20) δ n = A δ n := rfl
example (δ : ℝ) (n : ℕ) : V7Formula.B 1 δ n = B δ n := rfl

theorem audited : requirement := V7Choice.all_distances
#print axioms ChoiceStatement.audited
end ChoiceStatement
