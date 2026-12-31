import DistanceTheorem

/-! Independent, literal statement without using the named thresholds. -/
noncomputable section
namespace DistanceStatement
open MeasureTheory ProbabilityTheory Filter Real IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 20000

example (u v : ℤ × ℤ) : graph.Adj u v ↔ |u.1-v.1| + |u.2-v.2| = 1 := Iff.rfl
local instance : IsProbabilityMeasure (expMeasure 1) :=
  isProbabilityMeasure_expMeasure (by norm_num)
example : law = Measure.infinitePi (fun _ : graph.edgeSet ↦ expMeasure 1) := rfl
example (n : ℕ) (w : Field) :
    passage n w = sInf (Set.range fun p : graph.Walk (0,0) ((n:ℤ),0) ↦ cost w p) := rfl
example (n : ℕ) (w : Field) :
    line n w = ⨅ j : ℤ, sInf (Set.range fun p : graph.Walk (0,0) ((n:ℤ),j) ↦ cost w p) := rfl

def price (n : ℕ) : ℝ := (EdenRect.compute n : ℝ)
def bottom (n : ℕ) : ℝ := max (log 2 / 20) (price n - √(2 * (log (8*n) / n)))
def top (n : ℕ) : ℝ := min 1 (price n)
def meanSlope (n : ℕ) :=
  top n * (1 + √(log (8*n) / (n:ℝ) / top n))^2 + ((n%2:ℕ):ℝ)/n
def Y (δ : ℝ) (n : ℕ) := log (2*n*(n+1)/min δ 1)
def A (δ : ℝ) (n : ℕ) :=
  let r := √(2*((log (8*n)+Y δ n)/n)/bottom n)
  bottom n * exp (-(r+r^2/2)) * n
def B (δ : ℝ) (n : ℕ) :=
  let t := √(2*(Y δ n/n)/meanSlope n)
  meanSlope n * (1 + (t + t^2/2)) * n

def target : Prop :=
  ∃! c : ℝ, 0 < c ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ line n w / n) atTop (𝓝 c) ∧
      Tendsto (fun n : ℕ ↦ passage n w / n) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ line n w / n) law) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / n) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |line n w / n - c| ∂law) atTop (𝓝 0) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / n - c| ∂law) atTop (𝓝 0) ∧
    (∀ δ : ℝ, 0 < δ →
      (∀ n : ℕ, 0 < n → 0 < A δ n) ∧
      Tendsto (fun n : ℕ ↦ A δ n / n) atTop (𝓝 c) ∧
      Tendsto (fun n : ℕ ↦ B δ n / n) atTop (𝓝 c) ∧
      1-δ ≤ law.real {w | ∀ n : ℕ, 0 < n →
        A δ n ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ B δ n}) ∧
    (∀ᵐ w ∂law, ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 0 < n →
      c*n-C*√(n*log (8*n)) ≤ line n w ∧ line n w ≤ passage n w ∧
      passage n w ≤ c*n+C*√(n*log (8*n)))

example : EdenDistance.A = A := rfl
example : EdenDistance.B = B := rfl
theorem audited : target := EdenDistance.uniform_theorem
#print axioms audited
end DistanceStatement
