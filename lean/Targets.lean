import Triple

open MeasureTheory
namespace EdenTargets

set_option maxHeartbeats 1800000 in
theorem early_numerical :
    Real.exp ((13730000/10000000:ℝ)*384285-1000000*Real.log (100/59)) <
      1/12500 := by
  have h := Real.sum_range_le_log_div (x := 41/159) (by norm_num) (by norm_num) 9
  rw [show (1+(41:ℝ)/159)/(1-41/159) = 100/59 by norm_num] at h
  have r : 2 * (∑ i ∈ Finset.range 9, (41/159:ℝ)^(2*i+1)/(2*(i:ℝ)+1)) * 1000000 >
      (13730000/10000000:ℝ)*384285 + 9437/1000 := by norm_num [Finset.sum_range_succ]
  have e : (13730000/10000000:ℝ)*384285-1000000*Real.log (100/59) ≤ -(9437/1000) := by
    linarith
  have m : (12500:ℝ) < Real.exp (9437/1000) := by
    refine lt_of_lt_of_le ?_ (Real.sum_le_exp_of_nonneg (by norm_num : (0:ℝ) ≤ 9437/1000) 24)
    norm_num [Finset.sum_range_succ, Nat.factorial]
  refine (Real.exp_le_exp.mpr e).trans_lt ?_
  rw [Real.exp_neg, ← one_div]
  exact one_div_lt_one_div_of_lt (by norm_num) m

set_option maxHeartbeats 1800000 in
theorem late_numerical :
    Real.exp ((6108554275/1000000:ℝ)-(14/1000:ℝ)*436705) < 5/1017 := by
  have m : (1017/5:ℝ) < Real.exp (5315725/1000000) := by
    refine lt_of_lt_of_le ?_ (Real.sum_le_exp_of_nonneg (by norm_num : (0:ℝ) ≤ 5315725/1000000) 18)
    norm_num [Finset.sum_range_succ, Nat.factorial]
  rw [show (6108554275/1000000:ℝ)-(14/1000:ℝ)*436705 = -(5315725/1000000) by norm_num,
      Real.exp_neg, ← one_div]
  rw [show (5:ℝ)/1017=1/(1017/5) by norm_num]
  exact one_div_lt_one_div_of_lt (by norm_num) m

/-- The probability envelopes use a separate first-hit construction for
each tail. No joint coupling of the two comparison processes is needed. -/
theorem million {Ω : Type} [MeasurableSpace Ω] (P : Measure Ω)
    [IsProbabilityMeasure P] (T : Ω → ℝ)
    (early : P.real {w | T w ≤ 384285} ≤
      Real.exp ((13730000/10000000:ℝ)*384285-1000000*Real.log (100/59)))
    (late : P.real {w | 436705 ≤ T w} ≤
      Real.exp ((6108554275/1000000:ℝ)-(14/1000:ℝ)*436705)) :
    995/1000 < P.real {w | 384285 ≤ T w ∧ T w ≤ 436705} := by
  let A := {w | T w ≤ 384285}
  let B := {w | 436705 ≤ T w}
  let C := {w | 384285 ≤ T w ∧ T w ≤ 436705}
  have cover : Set.univ ⊆ (A ∪ B) ∪ C := by
    intro w _
    by_cases h : T w ≤ 384285
    · exact Or.inl (Or.inl h)
    by_cases k : 436705 ≤ T w
    · exact Or.inl (Or.inr k)
    exact Or.inr ⟨le_of_not_ge h, le_of_not_ge k⟩
  have total : P.real Set.univ = 1 := by simp [Measure.real]
  have c : P.real Set.univ ≤ P.real (A ∪ B) + P.real C :=
    (measureReal_mono cover).trans (measureReal_union_le _ _)
  have a : P.real A < 1/12500 := early.trans_lt early_numerical
  have b : P.real B < 5/1017 := late.trans_lt late_numerical
  have ab : P.real (A ∪ B) ≤ P.real A + P.real B := measureReal_union_le _ _
  change 995/1000 < P.real C
  linarith

/-- A distinct tail bound for a point. The upper envelope here includes
both slab truncations, and does not use a fixed-height claim for the line. -/
theorem point {Ω : Type} [MeasurableSpace Ω] (P : Measure Ω)
    [IsProbabilityMeasure P] (T L : Ω → ℝ)
    (cover : ∀ w, L w ≤ T w)
    (earliest : P.real {w | L w ≤ 384285} ≤ 79712642/1000000000000)
    (latest : P.real {w | 440105 ≤ T w} ≤ 4864642184/1000000000000) :
    995055645174/1000000000000 ≤ P.real {w | 384285 ≤ T w ∧ T w ≤ 440105} := by
  let A := {w | L w ≤ 384285}
  let B := {w | 440105 ≤ T w}
  let C := {w | 384285 ≤ T w ∧ T w ≤ 440105}
  have c : Set.univ ⊆ (A ∪ B) ∪ C := by
    intro w _
    by_cases h : T w ≤ 384285
    · exact Or.inl (Or.inl ((cover w).trans h))
    by_cases k : 440105 ≤ T w
    · exact Or.inl (Or.inr k)
    exact Or.inr ⟨le_of_not_ge h, le_of_not_ge k⟩
  have prob : P.real Set.univ = 1 := by simp [Measure.real]
  have sub : P.real Set.univ ≤ P.real (A ∪ B) + P.real C :=
    (measureReal_mono c).trans (measureReal_union_le _ _)
  have ab : P.real (A ∪ B) ≤ P.real A + P.real B := measureReal_union_le _ _
  change P.real A ≤ _ at earliest
  change P.real B ≤ _ at latest
  change 995055645174/1000000000000 ≤ P.real C
  linarith

end EdenTargets
