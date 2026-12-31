import DistanceLimit
import RectExact

/-! Replace the fixed rate bounds at distance n by bounds from a finite
rectangle of order n. Neither explicit threshold needs the unknown μ. -/
noncomputable section
namespace EdenDistance
open MeasureTheory Filter Real IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 1800000
set_option maxRecDepth 8192

/-- A positive starting value from the analytic axial estimate. -/
theorem baseline : 0 < log 2 / 20 ∧ log 2 / 20 ≤ EdenAxis.mu ∧ EdenAxis.mu ≤ 1 := by
  have e : EdenAxis.mu = OAI.CompanionFPP.directionalMeanConstant EdenAxis.axis :=
    OAI.CompanionFPP.timeSeminorm_embed _
  refine ⟨div_pos (log_pos (by norm_num)) (by norm_num),?_,?_⟩
  · rw [e]
    simpa [OAI.CompanionFPP.latticeDistance,EdenAxis.axis] using
      OAI.CompanionFPP.directionalMeanConstant_linear_lower EdenAxis.axis
  · simpa using (EdenAxis.mu_le_mean 1).trans (straight_mean 1)

theorem mu_pos : 0 < EdenAxis.mu := baseline.1.trans_le baseline.2.1

def gap (n : ℕ) : ℝ := √(2 * (log (8*n) / n))

/-- Finite, rational recursion followed by real elementary operations. -/
def rectLower (m : ℝ) (n : ℕ) : ℝ := max m ((EdenRect.compute n : ℝ) - gap n)
def rectUpper (u : ℝ) (n : ℕ) : ℝ := min u (EdenRect.compute n : ℝ)

theorem gap_bound {n : ℕ} (hn : 0 < n) :
    (EdenRect.compute n : ℝ) - gap n ≤ EdenAxis.mu ∧
    EdenAxis.mu ≤ (EdenRect.compute n : ℝ) := by
  have hp := shell_log_pos hn
  have hg : 0 < gap n := by unfold gap; positivity
  have hh : (gap n)^2 = 2 * (log (8*n) / n) := Real.sq_sqrt (by positivity)
  have s : log (8*n)/(gap n*n) = gap n/2 := by
    rw [div_eq_iff (by positivity)]
    field_simp at hh
    linarith only [hh]
  rw [EdenRect.correct]
  obtain ⟨a,b⟩ := EdenRect.error_bound hn hg
  rw [s] at a
  exact ⟨by linarith only [a],b⟩

theorem rectRates {m u : ℝ} (hp : 0 < m) (hl : m ≤ EdenAxis.mu) (hu : EdenAxis.mu ≤ u)
    (n : ℕ) (hn : 0 < n) :
    0 < rectLower m n ∧ rectLower m n ≤ EdenAxis.mu ∧ EdenAxis.mu ≤ rectUpper u n :=
  ⟨hp.trans_le (le_max_left _ _),max_le hl (gap_bound hn).1,le_min hu (gap_bound hn).2⟩

theorem rectLimits {m u : ℝ} (hl : m ≤ EdenAxis.mu) (hu : EdenAxis.mu ≤ u) :
    Tendsto (rectLower m) atTop (𝓝 EdenAxis.mu) ∧
    Tendsto (rectUpper u) atTop (𝓝 EdenAxis.mu) := by
  have g : Tendsto gap atTop (𝓝 0) := by
    unfold gap
    simpa only [mul_zero,Real.sqrt_zero] using (shell_over.const_mul 2).sqrt
  have h : Tendsto (fun n ↦ (EdenRect.compute n : ℝ)) atTop (𝓝 EdenAxis.mu) := by
    simp_rw [EdenRect.correct]
    exact EdenRect.converges
  constructor
  · have a := (tendsto_const_nhds (x:=m)).max (h.sub g)
    rw [sub_zero,max_eq_right hl] at a
    exact a
  · have a := (tendsto_const_nhds (x:=u)).min h
    rw [min_eq_right hu] at a
    exact a

def rectA (m δ : ℝ) (n : ℕ) := lower (rectLower m n) (min δ 1) n
def rectB (u δ : ℝ) (n : ℕ) := upper (rectUpper u n) (min δ 1) n

/-- Both normalized thresholds tend to the true μ. They use only fixed
certified inputs and an explicit finite recursion at each n. -/
theorem exact_band {m u : ℝ} (hp : 0 < m) (hl : m ≤ EdenAxis.mu) (hu : EdenAxis.mu ≤ u)
    {δ : ℝ} (hδ : 0 < δ) :
    (∀ n : ℕ, 0 < n → 0 < rectA m δ n) ∧
    Tendsto (fun n : ℕ ↦ rectA m δ n / n) atTop (𝓝 EdenAxis.mu) ∧
    Tendsto (fun n : ℕ ↦ rectB u δ n / n) atTop (𝓝 EdenAxis.mu) ∧
    1-δ ≤ law.real {w | ∀ n : ℕ, 0 < n →
      rectA m δ n ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ rectB u δ n} := by
  have hd := lt_min hδ zero_lt_one
  have rates := rectRates hp hl hu
  obtain ⟨a,b⟩ := rectLimits hl hu
  exact ⟨fun n hn ↦ lower_pos (rates n hn).1 _ hn,
    lower_limit mu_pos a hd,upper_limit mu_pos b hd,
    (sub_le_sub_left (min_le_left δ 1) _).trans (varying rates hd (min_le_right _ _))⟩

/-- A self-contained version without any input numerical certificate. -/
theorem explicit_band {δ : ℝ} (hδ : 0 < δ) :
    (∀ n : ℕ, 0 < n → 0 < rectA (log 2 / 20) δ n) ∧
    Tendsto (fun n : ℕ ↦ rectA (log 2 / 20) δ n / n) atTop (𝓝 EdenAxis.mu) ∧
    Tendsto (fun n : ℕ ↦ rectB 1 δ n / n) atTop (𝓝 EdenAxis.mu) ∧
    1-δ ≤ law.real {w | ∀ n : ℕ, 0 < n →
      rectA (log 2 / 20) δ n ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ rectB 1 δ n} :=
  exact_band baseline.1 baseline.2.1 baseline.2.2 hδ

end EdenDistance
#print axioms EdenDistance.baseline
#print axioms EdenDistance.gap_bound
#print axioms EdenDistance.exact_band
#check EdenDistance.explicit_band
#print axioms EdenDistance.explicit_band
