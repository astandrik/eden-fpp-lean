import DistanceBounds

/-! Countably many distances on one sample. Deterministic input rates may
vary with distance, so this accepts both fixed bounds and finite rectangles. -/
noncomputable section
namespace EdenDistance
open MeasureTheory Filter Real IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 1800000
set_option maxRecDepth 8192
local instance : IsProbabilityMeasure law := IndependentAxis.probability

/-- Combined allowance for both tails at distance n≥1. -/
def allowance (d : ℝ) (n : ℕ) : ℝ := d/(n:ℝ) - d/(n+1)

def pointLog (d : ℝ) (n : ℕ) : ℝ := log (2*n*(n+1)/d)
def lineLog (d : ℝ) (n : ℕ) : ℝ := log (8*n) + pointLog d n

def lower (m d : ℝ) (n : ℕ) : ℝ := earlyTime m (lineLog d n) n
def upper (u d : ℝ) (n : ℕ) : ℝ := lateTime (meanRate u n) (pointLog d n) n

theorem pointLog_pos {n : ℕ} (hn : 0 < n) {d : ℝ} (hd : 0 < d) (hd' : d ≤ 1) :
    0 < pointLog d n := by
  have a : (1:ℝ) ≤ n := by exact_mod_cast hn
  apply Real.log_pos
  rw [lt_div_iff₀ hd]
  nlinarith only [a,hd',sq_nonneg (n:ℝ)]

theorem lineLog_pos {n : ℕ} (hn : 0 < n) {d : ℝ} (hd : 0 < d) (hd' : d ≤ 1) :
    0 < lineLog d n := add_pos (shell_log_pos hn) (pointLog_pos hn hd hd')

theorem lower_pos {m : ℝ} (hm : 0 < m) (d : ℝ) {n : ℕ} (hn : 0 < n) :
    0 < lower m d n := by unfold lower earlyTime; positivity

theorem exact_payment {n : ℕ} (hn : 0 < n) {d : ℝ} (hd : 0 < d) :
    8*n * exp (-lineLog d n) + exp (-pointLog d n) = allowance d n := by
  unfold lineLog pointLog allowance
  rw [exp_neg,exp_add, exp_log (by positivity), exp_log (by positivity), exp_neg,
    exp_log (by positivity)]
  field_simp
  ring

theorem allowance_nonneg {d : ℝ} (hd : 0 < d) {n : ℕ} (hn : 0 < n) :
    0 ≤ allowance d n := by
  rw [← exact_payment hn hd]
  positivity

theorem allowance_sum {d : ℝ} (hd : 0 < d) :
    HasSum (fun i : ℕ ↦ allowance d (i+1)) d := by
  refine (hasSum_iff_tendsto_nat_of_nonneg
    (fun i ↦ allowance_nonneg hd (Nat.succ_pos i)) d).mpr ?_
  have lim : Tendsto (fun n : ℕ ↦ d / ((n:ℝ)+1)) atTop (𝓝 0) :=
    (tendsto_atTop_add_const_right atTop (1:ℝ) tendsto_natCast_atTop_atTop).const_div_atTop d
  have t := (tendsto_const_nhds (x := d)).sub lim
  rw [sub_zero] at t
  refine t.congr (fun n ↦ ?_)
  have s := Finset.sum_range_sub' (fun i : ℕ ↦ d/((i:ℝ)+1)) n
  simpa [allowance] using s.symm

/-- No independence across indices is required. -/
theorem uniform_budget (A B : ℕ → ℝ) {d : ℝ} (hd : 0 < d)
    (per : ∀ n : ℕ, 0 < n →
      1-allowance d n ≤ law.real {w |
        A n ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ B n}) :
    1-d ≤ law.real {w | ∀ n : ℕ, 0 < n →
      A n ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ B n} := by
  let good (n : ℕ) := {w | A n ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ B n}
  let bad (i : ℕ) := (good (i+1))ᶜ
  have meas (n : ℕ) : MeasurableSet (good n) := measurable_window n _ _
  have bound (i : ℕ) : law (bad i) ≤ ENNReal.ofReal (allowance d (i+1)) := by
    have v : law.real (bad i) ≤ allowance d (i+1) := by
      rw [show bad i = (good (i+1))ᶜ from rfl, probReal_compl_eq_one_sub (meas _)]
      have h : 1-allowance d (i+1) ≤ law.real (good (i+1)) := per _ (Nat.succ_pos i)
      linarith only [h]
    have w := ENNReal.ofReal_le_ofReal v
    rwa [Measure.real, ENNReal.ofReal_toReal (measure_ne_top _ _)] at w
  have total : law (⋃ i, bad i) ≤ ENNReal.ofReal d := by
    refine (measure_iUnion_le bad).trans ((ENNReal.tsum_le_tsum bound).trans_eq ?_)
    rw [← ENNReal.ofReal_tsum_of_nonneg (fun i ↦ allowance_nonneg hd (Nat.succ_pos i))
      (allowance_sum hd).summable, (allowance_sum hd).tsum_eq]
  have h := ENNReal.toReal_mono ENNReal.ofReal_ne_top total
  rw [ENNReal.toReal_ofReal hd.le] at h
  have failure : law.real (⋃ i, bad i) ≤ d := h
  refine le_trans ?_ (measureReal_mono (s₁ := (⋃ i, bad i)ᶜ) ?_)
  · rw [probReal_compl_eq_one_sub (MeasurableSet.iUnion (fun i ↦ (meas (i+1)).compl))]
    exact sub_le_sub_left failure _
  · intro w hw n hn
    obtain ⟨i,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
    by_contra out
    exact hw (Set.mem_iUnion.mpr ⟨i,out⟩)

theorem varying {m u : ℕ → ℝ}
    (rates : ∀ n, 0 < n → 0 < m n ∧ m n ≤ EdenAxis.mu ∧ EdenAxis.mu ≤ u n)
    {d : ℝ} (hd : 0 < d) (hd' : d ≤ 1) :
    1-d ≤ law.real {w | ∀ n : ℕ, 0 < n →
      lower (m n) d n ≤ line n w ∧ line n w ≤ passage n w ∧
      passage n w ≤ upper (u n) d n} := by
  apply uniform_budget (fun n ↦ lower (m n) d n) (fun n ↦ upper (u n) d n) hd
  intro n hn
  obtain ⟨hp,hl,hu⟩ := rates n hn
  rw [← exact_payment hn hd]
  exact one_window hp hl hu (lineLog_pos hn hd hd') (pointLog_pos hn hd hd') hn

theorem uniform {m u : ℝ} (hp : 0 < m) (hl : m ≤ EdenAxis.mu) (hu : EdenAxis.mu ≤ u)
    {δ : ℝ} (hδ : 0 < δ) :
    1-δ ≤ law.real {w | ∀ n : ℕ, 0 < n →
      lower m (min δ 1) n ≤ line n w ∧ line n w ≤ passage n w ∧
      passage n w ≤ upper u (min δ 1) n} := by
  exact (sub_le_sub_left (min_le_left δ 1) _).trans
    (varying (m := fun _ ↦ m) (u := fun _ ↦ u) (fun _ _ ↦ ⟨hp,hl,hu⟩)
      (lt_min hδ zero_lt_one) (min_le_right _ _))

end EdenDistance
#print axioms EdenDistance.uniform_budget
#print axioms EdenDistance.varying
#print axioms EdenDistance.uniform
