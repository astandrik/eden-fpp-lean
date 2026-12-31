import DistanceUniform

/-! Limits of the two deterministic ends. We allow the certified rate
inputs themselves to be convergent sequences. -/
noncomputable section
namespace EdenDistance
open MeasureTheory Filter Real IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 1800000
set_option maxRecDepth 8192

theorem log_over : Tendsto (fun n : ℕ ↦ log n / n) atTop (𝓝 0) :=
  Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero.comp tendsto_natCast_atTop_atTop

theorem succ_log_over : Tendsto (fun n : ℕ ↦ log ((n:ℝ)+1) / n) atTop (𝓝 0) := by
  have h := (log_over.comp (tendsto_add_atTop_nat 1)).mul
    ((tendsto_const_nhds (x:=(1:ℝ))).add (tendsto_const_div_atTop_nhds_zero_nat (1:ℝ)))
  rw [zero_mul] at h
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop (0:ℕ)] with n hn
  simp only [Function.comp_apply, Nat.cast_add,Nat.cast_one]
  field_simp

theorem shell_over : Tendsto (fun n : ℕ ↦ log (8*n) / n) atTop (𝓝 0) := by
  have h := (tendsto_const_div_atTop_nhds_zero_nat (log 8)).add log_over
  rw [zero_add] at h
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop (0:ℕ)] with n hn
  rw [Real.log_mul (by norm_num) (by positivity), add_div]

theorem pointLog_over {d : ℝ} (hd : 0 < d) :
    Tendsto (fun n : ℕ ↦ pointLog d n / n) atTop (𝓝 0) := by
  have h := (((tendsto_const_div_atTop_nhds_zero_nat (log 2)).add log_over).add
    succ_log_over).sub (tendsto_const_div_atTop_nhds_zero_nat (log d))
  simp only [zero_add, sub_zero] at h
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop (0:ℕ)] with n hn
  rw [pointLog,Real.log_div (by positivity) hd.ne',Real.log_mul (by positivity) (by positivity),
    Real.log_mul (by norm_num) (by positivity),sub_div,add_div,add_div]

theorem lineLog_over {d : ℝ} (hd : 0 < d) :
    Tendsto (fun n : ℕ ↦ lineLog d n / n) atTop (𝓝 0) := by
  simpa only [lineLog,add_div,zero_add] using shell_over.add (pointLog_over hd)

theorem remainder_over :
    Tendsto (fun n : ℕ ↦ ((n%2:ℕ):ℝ)/n) atTop (𝓝 0) := by
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
    (tendsto_const_div_atTop_nhds_zero_nat (1:ℝ)) (fun _ ↦ by positivity) ?_
  intro n
  apply div_le_div_of_nonneg_right _ (by positivity)
  exact ((Nat.cast_le (α := ℝ)).mpr (show n%2 ≤ 1 by omega)).trans_eq Nat.cast_one

theorem meanRate_limit {u : ℕ → ℝ} {b : ℝ} (hb : 0 < b) (hu : Tendsto u atTop (𝓝 b)) :
    Tendsto (fun n ↦ meanRate (u n) n) atTop (𝓝 b) := by
  have h := (shell_over.div hu hb.ne').sqrt
  simp only [zero_div,Real.sqrt_zero] at h
  simpa only [Pi.div_apply,meanRate,squareSlope,add_zero,one_pow,mul_one] using
    (hu.mul (((tendsto_const_nhds (x:=(1:ℝ))).add h).pow 2)).add remainder_over

theorem bend_limit {v x : ℕ → ℝ} {a : ℝ} (ha : 0 < a) (hv : Tendsto v atTop (𝓝 a))
    (hx : Tendsto (fun n ↦ x n / n) atTop (𝓝 0)) :
    Tendsto (fun n ↦ bend (radius (v n) (x n) n)) atTop (𝓝 0) := by
  have h := ((hx.const_mul 2).div hv ha.ne').sqrt
  simp only [mul_zero,zero_div,Real.sqrt_zero] at h
  simpa only [Pi.div_apply,bend,radius,zero_pow (by decide : (2:ℕ) ≠ 0),zero_div,add_zero]
    using h.add ((h.pow 2).div_const 2)

theorem lower_limit {m : ℕ → ℝ} {a d : ℝ} (ha : 0 < a) (hm : Tendsto m atTop (𝓝 a))
    (hd : 0 < d) : Tendsto (fun n ↦ lower (m n) d n / n) atTop (𝓝 a) := by
  have h := bend_limit ha hm (x := lineLog d) (lineLog_over hd)
  have t := hm.mul (Real.continuous_exp.continuousAt.tendsto.comp h.neg)
  simp only [neg_zero,exp_zero,mul_one] at t
  refine t.congr' ?_
  filter_upwards [eventually_gt_atTop (0:ℕ)] with n hn
  rw [lower,earlyTime,mul_div_cancel_right₀ _ (show (n:ℝ) ≠ 0 by positivity)]
  rfl

theorem upper_limit {u : ℕ → ℝ} {b d : ℝ} (hb : 0 < b) (hu : Tendsto u atTop (𝓝 b))
    (hd : 0 < d) : Tendsto (fun n ↦ upper (u n) d n / n) atTop (𝓝 b) := by
  have p := meanRate_limit hb hu
  have h := bend_limit hb p (x := pointLog d) (pointLog_over hd)
  have t := p.mul ((tendsto_const_nhds (x:=(1:ℝ))).add h)
  rw [add_zero,mul_one] at t
  refine t.congr' ?_
  filter_upwards [eventually_gt_atTop (0:ℕ)] with n hn
  rw [upper,lateTime,mul_div_cancel_right₀ _ (show (n:ℝ) ≠ 0 by positivity)]

/-- One band for all n≥1, with explicit limiting slopes m and u. -/
theorem all_distances {m u : ℝ} (hp : 0 < m) (hl : m ≤ EdenAxis.mu) (hu : EdenAxis.mu ≤ u)
    {δ : ℝ} (hδ : 0 < δ) :
    (∀ n : ℕ, 0 < n → 0 < lower m (min δ 1) n) ∧
    Tendsto (fun n : ℕ ↦ lower m (min δ 1) n / n) atTop (𝓝 m) ∧
    Tendsto (fun n : ℕ ↦ upper u (min δ 1) n / n) atTop (𝓝 u) ∧
    1-δ ≤ law.real {w | ∀ n : ℕ, 0 < n →
      lower m (min δ 1) n ≤ line n w ∧ line n w ≤ passage n w ∧
      passage n w ≤ upper u (min δ 1) n} := by
  have hd := lt_min hδ zero_lt_one
  exact ⟨fun _ hn ↦ lower_pos hp _ hn,lower_limit hp tendsto_const_nhds hd,
    upper_limit (hp.trans_le (hl.trans hu)) tendsto_const_nhds hd,uniform hp hl hu hδ⟩

end EdenDistance
#print axioms EdenDistance.lower_limit
#print axioms EdenDistance.upper_limit
#print axioms EdenDistance.all_distances
