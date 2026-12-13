import Strong

open MeasureTheory
namespace EdenMillion

set_option maxHeartbeats 1800000 in
theorem early_numerical :
    Real.exp ((13736858/10000000:ℝ)*384092-1000000*Real.log (100/59)) <
      1/50000 := by
  have h := Real.sum_range_le_log_div (x := 41/159) (by norm_num) (by norm_num) 9
  rw [show (1+(41:ℝ)/159)/(1-41/159) = 100/59 by norm_num] at h
  have r : 2 * (∑ i ∈ Finset.range 9, (41/159:ℝ)^(2*i+1)/(2*(i:ℝ)+1)) * 1000000 >
      (13736858/10000000:ℝ)*384092 + 11 := by norm_num [Finset.sum_range_succ]
  have e : (13736858/10000000:ℝ)*384092-1000000*Real.log (100/59) ≤ -11 := by
    linarith
  have m : (50000:ℝ) < Real.exp 11 := by
    refine lt_of_lt_of_le ?_ (Real.sum_le_exp_of_nonneg (by norm_num : (0:ℝ) ≤ 11) 15)
    norm_num [Finset.sum_range_succ, Nat.factorial]
  refine (Real.exp_le_exp.mpr e).trans_lt ?_
  rw [Real.exp_neg, ← one_div]
  exact one_div_lt_one_div_of_lt (by norm_num) m

set_option maxHeartbeats 1800000 in
theorem late_numerical :
    Real.exp ((6115425/1000:ℝ)-(14/1000:ℝ)*437195) < 1/201 := by
  have m : (201:ℝ) < Real.exp (5305/1000) := by
    refine lt_of_lt_of_le ?_ (Real.sum_le_exp_of_nonneg (by norm_num : (0:ℝ) ≤ 5305/1000) 14)
    norm_num [Finset.sum_range_succ, Nat.factorial]
  rw [show (6115425/1000:ℝ)-(14/1000:ℝ)*437195 = -(5305/1000) by norm_num,
      Real.exp_neg, ← one_div]
  exact one_div_lt_one_div_of_lt (by norm_num) m

/-- The probability envelopes use a separate first-hit construction for
each tail. No joint coupling of the two comparison processes is needed. -/
theorem million {Ω : Type} [MeasurableSpace Ω] (P : Measure Ω)
    [IsProbabilityMeasure P] (T : Ω → ℝ)
    (early : P.real {w | T w ≤ 384092} ≤
      Real.exp ((13736858/10000000:ℝ)*384092-1000000*Real.log (100/59)))
    (late : P.real {w | 437195 ≤ T w} ≤
      Real.exp ((6115425/1000:ℝ)-(14/1000:ℝ)*437195)) :
    995/1000 < P.real {w | 384092 ≤ T w ∧ T w ≤ 437195} := by
  let A := {w | T w ≤ 384092}
  let B := {w | 437195 ≤ T w}
  let C := {w | 384092 ≤ T w ∧ T w ≤ 437195}
  have cover : Set.univ ⊆ (A ∪ B) ∪ C := by
    intro w _
    by_cases h : T w ≤ 384092
    · exact Or.inl (Or.inl h)
    by_cases k : 437195 ≤ T w
    · exact Or.inl (Or.inr k)
    exact Or.inr ⟨le_of_not_ge h, le_of_not_ge k⟩
  have total : P.real Set.univ = 1 := by simp [Measure.real]
  have c : P.real Set.univ ≤ P.real (A ∪ B) + P.real C :=
    (measureReal_mono cover).trans (measureReal_union_le _ _)
  have a : P.real A < 1/50000 := early.trans_lt early_numerical
  have b : P.real B < 1/201 := late.trans_lt late_numerical
  have ab : P.real (A ∪ B) ≤ P.real A + P.real B := measureReal_union_le _ _
  change 995/1000 < P.real C
  linarith

/-- A distinct tail bound for a point. The upper envelope here includes
both slab truncations, and does not use a fixed-height claim for the line. -/
theorem point {Ω : Type} [MeasurableSpace Ω] (P : Measure Ω)
    [IsProbabilityMeasure P] (T L : Ω → ℝ)
    (cover : ∀ w, L w ≤ T w)
    (earliest : P.real {w | L w ≤ 384092} ≤ 16440073/1000000000000)
    (latest : P.real {w | 440600 ≤ T w} ≤ 4808971627/1000000000000) :
    9951745883/10000000000 ≤ P.real {w | 384092 ≤ T w ∧ T w ≤ 440600} := by
  let A := {w | L w ≤ 384092}
  let B := {w | 440600 ≤ T w}
  let C := {w | 384092 ≤ T w ∧ T w ≤ 440600}
  have c : Set.univ ⊆ (A ∪ B) ∪ C := by
    intro w _
    by_cases h : T w ≤ 384092
    · exact Or.inl (Or.inl ((cover w).trans h))
    by_cases k : 440600 ≤ T w
    · exact Or.inl (Or.inr k)
    exact Or.inr ⟨le_of_not_ge h, le_of_not_ge k⟩
  have prob : P.real Set.univ = 1 := by simp [Measure.real]
  have sub : P.real Set.univ ≤ P.real (A ∪ B) + P.real C :=
    (measureReal_mono c).trans (measureReal_union_le _ _)
  have ab : P.real (A ∪ B) ≤ P.real A + P.real B := measureReal_union_le _ _
  change P.real A ≤ _ at earliest
  change P.real B ≤ _ at latest
  change 9951745883/10000000000 ≤ P.real C
  linarith

end EdenMillion
