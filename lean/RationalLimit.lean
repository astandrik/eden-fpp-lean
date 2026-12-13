import Tilt

open Filter Topology MeasureTheory
namespace EdenRational

noncomputable def lower : ℝ := 3843339737/10000000000
noncomputable def rate : ℝ := 13728496/10000000
noncomputable def theta : ℝ := Real.log (100/59)

-- A lower log enclosure at the full precision used in the paper.
set_option maxHeartbeats 2800000 in
theorem theta_bound : (527632742082371917 : ℝ) / 10^18 < Real.log (100/59) := by
  have h := Real.sum_range_le_log_div (x := 41/159) (by norm_num) (by norm_num) 15
  rw [show (1+(41:ℝ)/159)/(1-41/159) = 100/59 by norm_num] at h
  have num : (527632742082371917 : ℝ) / 10^18 / 2 <
      ∑ i ∈ Finset.range 15, (41/159:ℝ)^(2*i+1)/(2*(i:ℝ)+1) := by
    norm_num [Finset.sum_range_succ]
  linarith only [num.trans_le h]

set_option maxHeartbeats 850000 in
theorem log_margin : rate * lower < theta := by
  have h := Real.sum_range_le_log_div (x := 41/159) (by norm_num) (by norm_num) 9
  rw [show (1+(41:ℝ)/159)/(1-41/159) = 100/59 by norm_num] at h
  have num : rate * lower / 2 <
      ∑ i ∈ Finset.range 9, (41/159:ℝ)^(2*i+1)/(2*(i:ℝ)+1) := by
    norm_num [Finset.sum_range_succ, rate, lower]
  unfold theta
  linarith [num.trans_le h]

/-- Passing from the early probability envelope for the line to the a.s.
axial constant. The early probability and convergence are hypotheses. -/
theorem from_early {Ω : Type} [MeasurableSpace Ω] (P : Measure Ω)
    [IsProbabilityMeasure P] (point line : ℕ → Ω → ℝ) (mu : ℝ)
    (conv : ∀ᵐ w ∂P, Tendsto (fun n : ℕ => point n w / n) atTop (𝓝 mu))
    (cover : ∀ n w, line n w ≤ point n w)
    (early : ∀ n : ℕ, P.real {w | line n w ≤ lower * n} ≤
      Real.exp ((rate*lower-theta)*n)) :
    3843339737 / 10000000000 ≤ mu := by
  let A (n : ℕ) := {w | line n w ≤ lower * n}
  have pos : 0 < theta - rate*lower := sub_pos.mpr log_margin
  have decay : Summable fun n : ℕ => Real.exp ((rate*lower-theta)*n) := by
    simpa [neg_sub] using Real.summable_pow_mul_exp_neg_nat_mul 0 pos
  have hsum : Summable fun n : ℕ => P.real (A n) :=
    Summable.of_nonneg_of_le (fun n => measureReal_nonneg) early decay
  have total : (∑' n, P (A n)) ≠ ⊤ := by
    have e : (∑' n, P (A n)) =
        ENNReal.ofReal (∑' n, P.real (A n)) := by
      rw [ENNReal.ofReal_tsum_of_nonneg (fun _ => measureReal_nonneg) hsum]
      exact tsum_congr fun n => (ofReal_measureReal (measure_ne_top P (A n))).symm
    rw [e]
    exact ENNReal.ofReal_ne_top
  have bc : ∀ᵐ w ∂P, ∀ᶠ n in atTop, w ∉ A n := ae_eventually_notMem total
  obtain ⟨w, hw, havoid⟩ := (conv.and bc).exists
  change lower ≤ mu
  by_contra! h
  have small := hw.eventually (gt_mem_nhds h)
  obtain ⟨n, hn, hbad, hnpos⟩ :=
    (havoid.and (small.and (eventually_ge_atTop (1:ℕ)))).exists
  have np : (0:ℝ) < (n:ℝ) := Nat.cast_pos.mpr hnpos
  exact hn ((cover n w).trans ((div_lt_iff₀ np).mp hbad).le)

/-- The asserted early tail, convergence and the reflected-block
expectation bound must be supplied by the two stochastic comparisons. -/
theorem interval {Ω : Type} [MeasurableSpace Ω] (P : Measure Ω)
    [IsProbabilityMeasure P] (point line : ℕ → Ω → ℝ) (mu : ℝ)
    (conv : ∀ᵐ w ∂P, Tendsto (fun n : ℕ => point n w / n) atTop (𝓝 mu))
    (cover : ∀ n w, line n w ≤ point n w)
    (early : ∀ n : ℕ, P.real {w | line n w ≤ 3843339737/10000000000 * n} ≤
      Real.exp ((((13728496:ℝ)/10000000)*(3843339737/10000000000)-Real.log (100/59))*n))
    (overhead : ℝ)
    (blocks : ∀ n : ℕ, mu*(n+4) ≤ overhead+n*(434953314/1000000000)) :
    3843339737/10000000000 ≤ mu ∧ mu ≤ 434953314/1000000000 :=
  ⟨from_early P point line mu conv cover early,
   EdenTilt.discard_overhead mu (434953314/1000000000) overhead blocks⟩

/-- Outward-rounded bounds on the reciprocal of the time constant. -/
theorem speed (mu : ℝ) (lo : 3843339737/10000000000 ≤ mu)
    (hi : mu ≤ 434953314/1000000000) :
    2299097/1000000 ≤ 1/mu ∧ 1/mu ≤ 2601904/1000000 := by
  have pos : 0 < mu := by linarith
  constructor
  · rw [le_div_iff₀ pos]
    linarith
  · rw [div_le_iff₀ pos]
    linarith

/-- The improved threshold at one million has no larger exponential
penalty than the earlier threshold. The implication uses monotonicity of the exponential. -/
theorem early_budget :
    rate * 384326 ≤ (1373:ℝ)/1000 * 384285 := by norm_num [rate]

theorem wider_charge :
    (0:ℤ) < 6*3174609244 - 7*1000000015 - 8*99999998 - 9*48000002 - 10*211336 := by
  norm_num

theorem simple_lower (mu : ℝ) (h : lower ≤ mu) :
    1153 / 3000 < mu := by
  apply lt_of_lt_of_le _ h
  norm_num [lower]

theorem speed_bound (mu : ℝ) (h : lower ≤ mu) :
    1/mu < 3000/1153 := by
  have a := simple_lower mu h
  have pos : 0 < mu := by linarith
  rw [div_lt_iff₀ pos]
  linarith

end EdenRational
