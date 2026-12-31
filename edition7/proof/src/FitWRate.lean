import FitWInitial
import WallLower
import RectLimit
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-! A scalar consequence of the open-list drift, using the same finite
undirected rectangle and the exact auxiliary coefficients. -/
noncomputable section
namespace EdenFitted
set_option autoImplicit false
set_option maxHeartbeats 2500000
set_option maxRecDepth 8192

namespace Rate
open Real

/-- The first three nonnegative terms of the odd logarithm series. -/
def odd3 (x : ℝ) : ℝ :=
  ∑ k ∈ Finset.range 3, (2 : ℝ) * (1 / (2 * k + 1)) * (x / (x + 2)) ^ (2*k+1)

theorem log_lb {x : ℝ} (hx : 0 ≤ x) : odd3 x ≤ log (1+x) := by
  exact sum_le_hasSum (Finset.range 3) (fun i _ => by positivity)
    (Real.hasSum_log_one_add hx)

theorem small_log :
    2376589568727 / (10:ℝ)^16 ≤ log (1 + 2376872/10000000000) := by
  refine le_trans ?_ (log_lb (x := 2376872/10000000000) (by norm_num))
  norm_num [odd3,Finset.sum_range_succ]

theorem shell_log :
    log (8 * (2111398000:ℝ)) ≤ 2355005769 / (10:ℝ)^8 := by
  have low := log_lb (x := 2255353/131962375) (by norm_num)
  have eq : 1 + (2255353:ℝ)/131962375 = 2^34 / (8*2111398000) := by norm_num
  rw [eq, log_div (by norm_num) (by norm_num), log_pow] at low
  norm_num [odd3,Finset.sum_range_succ] at low
  norm_num
  linarith only [low,Real.log_two_lt_d9]

theorem flat :
    price (List.replicate (2*2111398000+1) (0:ℤ)) ≤ (84120288190:ℝ)/1000000 := by
  apply le_of_sq_le_sq _ (by norm_num)
  refine (Initial.flat_sq (2*2111398000)).trans ?_
  norm_num [Initial.variance]

def rate (eps : ℝ) := speed + ((2*2111398000+2)*eps)/4

def ratio (eps : ℝ) :=
  (2*2111398000 - 84120288190/1000000) / (rate eps * (2*2111398000))

theorem wall {eps : ℝ} (hr : 0 < rate eps)
    (drift : ∀ hs : List ℤ, hs ≠ [] →
      4 * EdenWall.drift price hs ≤ 4*speed + ((hs.length:ℝ)+1)*eps) :
    ratio eps ≤ EdenRect.U 2111398000 := by
  have arg : 0 < speed + ((2*((2111398000:ℕ):ℝ)+2)*eps)/4 := by
    rw [Nat.cast_ofNat]
    exact hr
  have cap := EdenWall.scaled_bound (L := 2111398000) (F := price) (eps := eps)
    (v := speed) (B := 84120288190/1000000) (by decide +kernel) arg flat
    (fun hs _ _ j hj => dominates hs j hj)
    (fun hs hn _ => drift hs (by intro h; subst hs; simp at hn))
  rw [Nat.cast_ofNat] at cap
  exact cap

/-- The error per face is kept symbolic, with both open ends charged. -/
theorem transfer {eps : ℝ} (hr : 0 < rate eps)
    (drift : ∀ hs : List ℤ, hs ≠ [] →
      4 * EdenWall.drift price hs ≤ 4*speed + ((hs.length:ℝ)+1)*eps) :
    (2376589568727 / 10^16 * (2111398000 * ratio eps) - 2355005769 / 10^8) /
      (2376872/10000000000 * 2111398000) ≤ EdenAxis.mu := by
  have rectangle := (EdenRect.rectangle_bound (L := 2111398000) (s := 2376872/10000000000)
    (by decide +kernel) (by norm_num)).1
  rw [Nat.cast_ofNat] at rectangle
  refine le_trans ?_ rectangle
  refine div_le_div_of_nonneg_right (sub_le_sub ?_ shell_log) (by norm_num)
  have hU := wall hr drift
  have h0 := EdenRect.at_least_zero 2111398000
  exact (mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_left hU (by norm_num : (0:ℝ) ≤ 2111398000))
    (by norm_num : (0:ℝ) ≤ 2376589568727 / 10^16)).trans
    (mul_le_mul_of_nonneg_right small_log (mul_nonneg (by norm_num) h0))

end Rate

theorem lower_of_drift
    (drift : ∀ hs : List ℤ, hs ≠ [] →
      4 * EdenWall.drift price hs ≤ 4*speed + ((hs.length:ℝ)+1)*err) :
    (394763709667:ℝ) / 1000000000000 < EdenAxis.mu := by
  have hr : 0 < Rate.rate err := by norm_num [Rate.rate,speed_exact,err,FittedInt.bound]
  refine lt_of_lt_of_le ?_ (Rate.transfer hr drift)
  norm_num [Rate.ratio,Rate.rate,speed_exact,err,FittedInt.bound]

end EdenFitted
#check EdenFitted.lower_of_drift
#print axioms EdenFitted.Rate.small_log
#print axioms EdenFitted.Rate.shell_log
#print axioms EdenFitted.Rate.flat
#print axioms EdenFitted.Rate.wall
#print axioms EdenFitted.Rate.transfer
#print axioms EdenFitted.lower_of_drift
