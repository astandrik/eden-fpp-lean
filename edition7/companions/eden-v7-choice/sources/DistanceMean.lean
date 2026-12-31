import BandJoint

/-! A finite mean bound at every integer distance, including odd distances. -/
noncomputable section
namespace EdenDistance
open MeasureTheory Real
open EdenAxis EdenRect

set_option autoImplicit false
set_option maxHeartbeats 1800000
set_option maxRecDepth 8192

/-- The first term of the odd expansion of the logarithm. -/
theorem log_first {c : ℝ} (hc : 0 < c) : 2*c/(1+c) ≤ log (1 + 2*c) := by
  have h := sum_le_hasSum (Finset.range 1) (fun i _ ↦ by positivity)
    (Real.hasSum_log_one_add (show 0 ≤ 2*c by positivity))
  simp at h
  refine le_trans (le_of_eq ?_) h
  field_simp
  ring

theorem straight_mean (n : ℕ) : EdenBands.avg n ≤ n := by
  have p := EdenMirror.east_allowed (A := Set.univ) 0 0 n (fun _ _ _ ↦ Set.mem_univ _)
  have q : (0 : OAI.PlanarFPP.Vertex) +
      OAI.PlanarFPP.displacement (List.replicate n OAI.PlanarFPP.Step.east) = n • axis := by
    rw [axis_scale]
    exact p.1.trans (by simp)
  have c := cost_mean 0 (List.replicate n OAI.PlanarFPP.Step.east)
  refine (integral_mono (point_integrable n) c.1 ?_).trans_eq ?_
  · intro w
    rw [point, ← EdenGammaPaths.restricted_univ]
    exact EdenBands.pay q w
  · rw [c.2, List.length_replicate]

/-- A comparison with the finite rectangle, in units of raw time. -/
theorem to_rectangle (L : ℕ) : EdenBands.avg (2*L) ≤ 2 * (L:ℝ) * U L := by
  by_cases h : 0 < L
  · unfold U
    rw [mul_div_cancel₀ _ (show 2*(L:ℝ) ≠ 0 by positivity)]
    refine integral_mono (point_integrable _) (trip_integrable _) (fun w ↦ ?_)
    rw [point, axis_scale]
    simpa [far,trip] using EdenMirror.le_restricted (reach L) w
  · have z : L = 0 := by omega
    simpa [z] using straight_mean (2*L)

/-- Put c = √(log(8n)/(un)). Using the first logarithm term on a
rectangle of half-width L with tilt 2c gives the square (1+c)². -/
def squareSlope (u : ℝ) (n : ℕ) : ℝ := √(log (8*n) / (n:ℝ) / u)

theorem shell_log_pos {n : ℕ} (hn : 0 < n) : 0 < log (8*(n:ℝ)) := by
  have one : 1 ≤ (n:ℝ) := by exact_mod_cast hn
  exact Real.log_pos (by linarith)

theorem squareSlope_pos {u : ℝ} (hu : 0 < u) {n : ℕ} (hn : 0 < n) :
    0 < squareSlope u n := by
  unfold squareSlope
  have := shell_log_pos hn
  positivity

theorem squareSlope_sq {u : ℝ} (hu : 0 < u) {n : ℕ} (hn : 0 < n) :
    (squareSlope u n)^2 * (u*n) = log (8*n) := by
  unfold squareSlope
  have := shell_log_pos hn
  rw [Real.sq_sqrt (by positivity)]
  field_simp

theorem even_mean {n L : ℕ} (hn : 0 < n) (hL : 2*L ≤ n)
    {u : ℝ} (hu : 0 < u) (hi : mu ≤ u) :
    EdenBands.avg (2*L) ≤ u*(1+squareSlope u n)^2*n := by
  let c := squareSlope u n
  have hc : 0 < c := squareSlope_pos hu hn
  have hs : c^2 * (u*n) = log (8*n) := squareSlope_sq hu hn
  refine (to_rectangle L).trans ?_
  by_cases hl : 0 < L
  · have h : 2*(L:ℝ) ≤ n := by exact_mod_cast hL
    have a := (div_le_iff₀ (by positivity)).mp
      ((rectangle_bound hl (show 0 < 2*c by positivity)).1.trans hi)
    have b := mul_le_mul_of_nonneg_right (log_first hc)
      (show 0 ≤ (L:ℝ) * U L from mul_nonneg (by positivity) (at_least_zero L))
    have d : log (8*L) ≤ log (8*n) :=
      Real.log_le_log (by positivity) (by linarith)
    have r : 2*c/(1+c) * (L * U L) ≤ u*(2*c*L) + c^2*(u*n) := by
      linarith only [a,b,d,hs]
    rw [div_mul_eq_mul_div,div_le_iff₀ (by positivity)] at r
    have e := mul_le_mul_of_nonneg_right h (show 0 ≤ u*c*(1+c) by positivity)
    apply (mul_le_mul_iff_left₀ hc).mp
    change 2*(L:ℝ)*U L * c ≤ u*(1+c)^2*n*c
    linarith only [r,e]
  · have z : L = 0 := by omega
    rw [z,Nat.cast_zero,mul_zero,zero_mul]
    positivity

/-- The additive correction vanishes at even distances and equals one
at odd distances, including n=1. -/
def meanRate (u : ℝ) (n : ℕ) : ℝ :=
  u*(1+squareSlope u n)^2 + ((n%2:ℕ):ℝ)/n

theorem meanRate_pos {u : ℝ} (hu : 0 < u) {n : ℕ} (hn : 0 < n) :
    0 < meanRate u n := by
  unfold meanRate
  have := squareSlope_pos hu hn
  positivity

theorem mean_upper {u : ℝ} (hu : 0 < u) (hi : mu ≤ u) {n : ℕ} (hn : 0 < n) :
    EdenBands.avg n ≤ meanRate u n * n := by
  let L := n/2
  have h : 2*L + n%2 = n := by omega
  have split : EdenBands.avg n ≤ EdenBands.avg (2*L) + EdenBands.avg (n%2) := by
    have sub := OAI.CompanionFPP.meanPassageSequence_subadditive axis (2*L) (n%2)
    rw [h] at sub
    simpa only [EdenBands.avg, point_mean] using sub
  rw [meanRate,add_mul,div_mul_cancel₀ _ (show (n:ℝ) ≠ 0 by positivity)]
  exact split.trans (add_le_add (even_mean hn (by omega) hu hi) (straight_mean (n%2)))

theorem finite_mean {m u : ℝ} (hm : 0 < m) (lo : m ≤ mu) (hi : mu ≤ u)
    {n : ℕ} (hn : 0 < n) :
    m*n ≤ (∫ w, IndependentAxis.passage n w ∂IndependentAxis.law) ∧
    (∫ w, IndependentAxis.passage n w ∂IndependentAxis.law) ≤ meanRate u n * n := by
  rw [IndependentAxis.raw_mean]
  exact ⟨(mul_le_mul_of_nonneg_right lo (by positivity)).trans (mu_le_mean n),
    mean_upper (hm.trans_le (lo.trans hi)) hi hn⟩

end EdenDistance
#print axioms EdenDistance.finite_mean
