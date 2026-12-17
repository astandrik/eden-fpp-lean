import Mathlib.Analysis.Complex.ExponentialBounds
import RectError

/-! A uniform modulus for every larger rectangle. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths
open scoped Topology
noncomputable section
namespace EdenRect
set_option autoImplicit false
set_option maxHeartbeats 2400000
set_option maxRecDepth 8192
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

open Real

def size (r : ℕ) : ℕ := 16 * (r+1) * 4^r
def tolerance (r : ℕ) : ℝ := (2^r : ℝ)⁻¹

theorem size_pos (r : ℕ) : 0 < size r := by unfold size; positivity
theorem tol_pos (r : ℕ) : 0 < tolerance r := by unfold tolerance; positivity

theorem count_le (r : ℕ) : 8*size r ≤ 2^(3*r+7) := by
  have h : r+1 ≤ 2^r := Nat.lt_two_pow_self
  calc
    8*size r ≤ 8 * (16 * 2^r * 4^r) :=
      Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ h))
    _ = 2^(3*r+7) := by
      rw [pow_add,pow_mul]
      norm_num
      rw [show (8:ℕ)=2*4 by decide,mul_pow]
      ring

theorem height_log (r : ℕ) :
    log (8 * size r) ≤ (tolerance r)^2 * size r / 2 := by
  have h := size_pos r
  have b : 8 * (size r:ℝ) ≤ 2^(3*r+7) := by exact_mod_cast count_le r
  refine (log_le_log (by positivity) b).trans ?_
  rw [log_pow]
  have u : (tolerance r)^2 * size r / 2 = 8*((r:ℝ)+1) := by
    unfold tolerance size
    push_cast
    rw [inv_pow,← pow_mul,Nat.mul_comm r 2,pow_mul]
    norm_num
    field_simp
    ring
  rw [u]
  have l : log 2 ≤ 1 := by linarith [log_two_lt_d9]
  have a := mul_le_mul_of_nonneg_left l (show (0:ℝ) ≤ ↑(3*r+7:ℕ) by positivity)
  push_cast at *
  linarith [Nat.cast_nonneg (α := ℝ) r]

theorem larger_log {m n : ℕ} (hm : 0 < m) (h : m ≤ n) :
    log (8*(n:ℝ)) ≤ (n:ℝ)/m * log (8*m) := by
  have hp : (0:ℝ) < m := by exact_mod_cast hm
  have hn : (0:ℝ) < n := by exact_mod_cast hm.trans_le h
  have hr : (1:ℝ) ≤ (n:ℝ)/m := (one_le_div hp).mpr (by exact_mod_cast h)
  have lb : 1 ≤ log (8*(m:ℝ)) := by
    have lm : (1:ℝ) ≤ m := by exact_mod_cast hm
    have h2 := log_quadratic (show (0:ℝ) ≤ 1 by norm_num)
    norm_num at h2
    have k : (2:ℝ)^3 ≤ 8*m := by linarith
    refine le_trans ?_ (log_le_log (by norm_num) k)
    rw [log_pow]
    push_cast
    linarith
  have ht := log_le_sub_one_of_pos (div_pos hn hp)
  have z := mul_nonneg (sub_nonneg.mpr hr) (sub_nonneg.mpr lb)
  have he : log (8 * (n:ℝ)) = log ((n:ℝ)/m) + log (8*m) := by
    rw [← log_mul (by positivity) (by positivity)]
    congr 1
    field_simp
  linarith

theorem effective (r L : ℕ) (h : 16 * (r+1) * 4^r ≤ L) :
    U L - (2^r : ℝ)⁻¹ ≤ mu ∧ mu ≤ U L := by
  have hs := tol_pos r
  change size r ≤ L at h
  have h0 := size_pos r
  have hl := h0.trans_le h
  have bound : log (8 * (L:ℝ)) / (tolerance r * L) ≤ tolerance r / 2 := by
    rw [div_le_iff₀ (by positivity)]
    refine (larger_log h0 h).trans ?_
    refine (mul_le_mul_of_nonneg_left (height_log r)
      (by positivity : 0 ≤ (L:ℝ)/size r)).trans ?_
    apply le_of_eq
    field_simp
  obtain ⟨low,high⟩ := error_bound hl hs
  refine ⟨?_,high⟩
  change U L - tolerance r ≤ mu
  linarith

theorem tol_tends : Tendsto tolerance atTop (𝓝 0) := by
  unfold tolerance
  simpa only [inv_pow] using
    (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : 0 ≤ (2:ℝ)⁻¹) (by norm_num))

theorem converges : Tendsto U atTop (𝓝 mu) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨r,hr⟩ := (tol_tends.eventually_lt_const hε).exists
  filter_upwards [eventually_ge_atTop (size r)] with n hn
  obtain ⟨a,b⟩ := effective r n hn
  rw [Real.dist_eq,abs_of_nonneg (sub_nonneg.mpr b)]
  unfold tolerance at hr
  linarith

end EdenRect
#print axioms EdenRect.effective
#print axioms EdenRect.converges
#check EdenRect.effective
#check EdenRect.converges
