import DistanceTheorem

/-! Independently written thresholds in the notation of equation (21).
The proof relates these expressions to the functions in the theorem. -/
noncomputable section
namespace V7Formula
open EdenDistance Real IndependentAxis MeasureTheory
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 3000000

def y (δ : ℝ) (n : ℕ) : ℝ := log (2*n*(n+1)/min δ 1)
def x (δ : ℝ) (n : ℕ) : ℝ := y δ n + log (8*n)
def M (u : ℝ) (n : ℕ) : ℝ := (√(n*u) + √(log (8*n)))^2 + ((n%2:ℕ):ℝ)
def A (m δ : ℝ) (n : ℕ) : ℝ :=
  let a := max m ((EdenRect.compute n : ℝ) - √(2*log (8*n)/n))
  n*a*exp (-√(2*x δ n/(n*a)) - x δ n/(n*a))
def B (u δ : ℝ) (n : ℕ) : ℝ :=
  let b := min u (EdenRect.compute n : ℝ)
  M b n + √(2*M b n*y δ n) + y δ n

theorem shapeA {n : ℕ} {a z : ℝ} (hn : 0<n) (ha : 0<a) (hz : 0<z) :
    earlyTime a z n = n*a*exp (-√(2*z/(n*a)) - z/(n*a)) := by
  have r : radius a z n = √(2*z/(n*a)) := by
    unfold radius
    congr 1
    field_simp
  have v : (radius a z n)^2/2 = z/(n*a) := by
    rw [eq_div_iff (by positivity),mul_comm (n:ℝ)]
    exact radius_sq ha hz hn
  rw [earlyTime,bend,v,r,neg_add_rev]
  rw [sub_eq_add_neg, add_comm]
  ring

theorem shapeM {n : ℕ} {u : ℝ} (hn : 0<n) (hu : 0<u) :
    meanRate u n * n = M u n := by
  have hp : 0 < (n:ℝ)*u := by positivity
  have h := squareSlope_pos hu hn
  have b : squareSlope u n * √(n*u) = √(log (8*n)) := by
    calc
      _ = √((squareSlope u n * √(n*u))^2) := (Real.sqrt_sq (by positivity)).symm
      _ = _ := by rw [mul_pow,Real.sq_sqrt hp.le,mul_comm (n:ℝ) u,squareSlope_sq hu hn]
  rw [meanRate,M,add_mul,div_mul_cancel₀ _ (by positivity),← b]
  congr 1
  calc
    _ = (n*u)*(1+squareSlope u n)^2 := by ring
    _ = (√(n*u))^2*(1+squareSlope u n)^2 := by rw [Real.sq_sqrt hp.le]
    _ = _ := by ring

theorem shapeB {n : ℕ} {v z : ℝ} (hn : 0<n) (hv : 0<v) (hz : 0<z) :
    lateTime v z n = v*n + √(2*(v*n)*z) + z := by
  have h := radius_sq hv hz hn
  have hr := radius_pos hv hz hn
  have b : v*n*radius v z n = √(2*(v*n)*z) := by
    calc
      _ = √((v*n*radius v z n)^2) := (Real.sqrt_sq (by positivity)).symm
      _ = _ := by
        congr 1
        calc
          _ = 2*(v*n)*((radius v z n)^2/2 * (v*n)) := by ring
          _ = _ := by rw [h]
  rw [← b,lateTime,bend]
  linarith only [h]

theorem as_printed {m u δ : ℝ} (hp : 0<m)
    (lo : m ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ u)
    (hδ : 0<δ) {n : ℕ} (hn : 0<n) :
    rectA m δ n = A m δ n ∧ rectB u δ n = B u δ n := by
  have rates := rectRates hp lo hi n hn
  have p := (hp.trans_le lo).trans_le rates.2.2
  have y₀ := pointLog_pos hn (lt_min hδ zero_lt_one) (min_le_right δ 1)
  have x₀ := lineLog_pos hn (lt_min hδ zero_lt_one) (min_le_right δ 1)
  constructor
  · have a : rectLower m n = max m ((EdenRect.compute n : ℝ) - √(2*log (8*n)/n)) := by
      rw [rectLower,gap, mul_div_assoc]
    have b : lineLog (min δ 1) n = x δ n := add_comm _ _
    rw [rectA,lower,shapeA hn rates.1 x₀,a,b]
    rfl
  · rw [rectB,EdenDistance.upper,shapeB hn (meanRate_pos p hn) y₀,shapeM hn p]
    rfl

/-- No numerical rate hypotheses are needed for this specialization. -/
theorem printed_event {δ : ℝ} (hδ : 0 < δ) :
    1-δ ≤ law.real {w | ∀ n : ℕ, 0 < n →
       A (log 2/20) δ n ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ B 1 δ n} := by
  let _ : IsProbabilityMeasure law := IndependentAxis.probability
  refine (explicit_band hδ).2.2.2.trans (measureReal_mono ?_)
  intro w hw n hn
  have p := as_printed baseline.1 baseline.2.1 baseline.2.2 hδ hn
  rw [← p.1,← p.2]
  exact hw n hn
end V7Formula
#check V7Formula.printed_event
#print axioms V7Formula.shapeA
#print axioms V7Formula.shapeM
#print axioms V7Formula.shapeB
#print axioms V7Formula.as_printed
#print axioms V7Formula.printed_event
