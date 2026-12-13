import ExpChecks

namespace EdenRanges
open MeasureTheory
set_option autoImplicit false
set_option maxHeartbeats 2300000

theorem early_numerical :
    Real.exp ((13728496/10000000:ℝ)*384326-1000000*Real.log (100/59)) ≤
      17615828/10^12 := by
  apply le_trans (Real.exp_le_exp.mpr _) (early326.trans (by norm_num))
  linarith only [EdenRational.theta_bound]

theorem old_early :
    Real.exp ((13728496/10000000:ℝ)*384327-1000000*Real.log (100/59)) ≤
      69522288/10^12 := by
  apply le_trans (Real.exp_le_exp.mpr _) (early327.trans (by norm_num))
  linarith only [EdenRational.theta_bound]

theorem late_numerical :
    Real.exp ((6094658059602953/10^12:ℝ)-(14/1000:ℝ)*435712) ≤ 4942221280/10^12 :=
  (Real.exp_le_exp.mpr (by norm_num)).trans (line712.trans (by norm_num))

theorem late_joint :
    Real.exp ((6094658059602953/10^12:ℝ)-(14/1000:ℝ)*435810) ≤ 1253343628/10^12 :=
  (Real.exp_le_exp.mpr (by norm_num)).trans (line810.trans (by norm_num))

theorem late_old :
    Real.exp ((6094658059602953/10^12:ℝ)-(14/1000:ℝ)*436800) ≤ 1199/10^12 :=
  (Real.exp_le_exp.mpr (by norm_num)).trans (line800.trans (by norm_num))

/-- The right side of (5) after replacing its log constants by outward bounds. -/
noncomputable def pointEnvelope (x : ℝ) :=
  Real.exp ((483375396847501549/10^20)*(4773376/10^6) - (512097817/106198307750)*x
    + (277936400/424793231)*(7726729116601408/10^15)
    + 2*(1-277936400/424793231)*(3047325493850366/10^12)) +
  2*Real.exp (3047325493850366/10^12 - (14/1000)*218700) +
  4*Real.exp ((13728496/10000000)*218700 - (527632742082371917/10^18)*569100)

theorem point_control {x y b : ℝ}
    (h : Real.exp (-y) ≤ b)
    (ok : (483375396847501549/10^20)*(4773376/10^6) - (512097817/106198307750)*x
      + (277936400/424793231)*(7726729116601408/10^15)
      + 2*(1-277936400/424793231)*(3047325493850366/10^12) ≤ -y) :
    pointEnvelope x ≤ b + 2*(517370726/10^15) + 4*(3/10^15) := by
  unfold pointEnvelope
  refine add_le_add (add_le_add ((Real.exp_le_exp.mpr ok).trans h)
    (mul_le_mul_of_nonneg_left ?_ (by norm_num))) (mul_le_mul_of_nonneg_left ?_ (by norm_num))
  · exact (Real.exp_le_exp.mpr (by norm_num)).trans side_time
  · exact (Real.exp_le_exp.mpr (by norm_num)).trans side_height

theorem point_102 : pointEnvelope 439102 ≤ 4959512103/10^12 :=
  (point_control point102 (by norm_num)).trans (by norm_num)

theorem point_165 : pointEnvelope 439165 ≤ 3660463391/10^12 :=
  (point_control point165 (by norm_num)).trans (by norm_num)

theorem point_previous : pointEnvelope 440165 ≤ 30492937/10^12 :=
  (point_control point_old (by norm_num)).trans (by norm_num)

/-- The probability envelopes use a separate first-hit construction for
each tail. No joint coupling of the two comparison processes is needed. -/
theorem million {Ω : Type} [MeasurableSpace Ω] (P : Measure Ω)
    [IsProbabilityMeasure P] (T : Ω → ℝ)
    (early : P.real {w | T w ≤ 384326} ≤
      Real.exp ((13728496/10000000:ℝ)*384326-1000000*Real.log (100/59)))
    (late : P.real {w | 435712 ≤ T w} ≤
      Real.exp ((6094658059602953/10^12:ℝ)-(14/1000:ℝ)*435712)) :
    995040162892/10^12 ≤ P.real {w | 384326 ≤ T w ∧ T w ≤ 435712} := by
  let A := {w | T w ≤ 384326}
  let B := {w | 435712 ≤ T w}
  let C := {w | 384326 ≤ T w ∧ T w ≤ 435712}
  have cover : Set.univ ⊆ (A ∪ B) ∪ C := by
    intro w _
    by_cases h : T w ≤ 384326
    · exact Or.inl (Or.inl h)
    by_cases k : 435712 ≤ T w
    · exact Or.inl (Or.inr k)
    exact Or.inr ⟨le_of_not_ge h, le_of_not_ge k⟩
  have total : P.real Set.univ = 1 := by simp [Measure.real]
  have c : P.real Set.univ ≤ P.real (A ∪ B) + P.real C :=
    (measureReal_mono cover).trans (measureReal_union_le _ _)
  have a : P.real A ≤ 17615828/10^12 := early.trans early_numerical
  have b : P.real B ≤ 4942221280/10^12 := late.trans late_numerical
  have ab : P.real (A ∪ B) ≤ P.real A + P.real B := measureReal_union_le _ _
  change 995040162892/10^12 ≤ P.real C
  linarith

/-- A distinct tail bound for a point. The upper envelope here includes
both slab truncations, and does not use a fixed-height claim for the line. -/
theorem point {Ω : Type} [MeasurableSpace Ω] (P : Measure Ω)
    [IsProbabilityMeasure P] (T L : Ω → ℝ)
    (cover : ∀ w, L w ≤ T w)
    (earliest : P.real {w | L w ≤ 384326} ≤ 17615828/1000000000000)
    (latest : P.real {w | 439102 ≤ T w} ≤ 4959512103/1000000000000) :
    995022872069/1000000000000 ≤ P.real {w | 384326 ≤ T w ∧ T w ≤ 439102} := by
  let A := {w | L w ≤ 384326}
  let B := {w | 439102 ≤ T w}
  let C := {w | 384326 ≤ T w ∧ T w ≤ 439102}
  have c : Set.univ ⊆ (A ∪ B) ∪ C := by
    intro w _
    by_cases h : T w ≤ 384326
    · exact Or.inl (Or.inl ((cover w).trans h))
    by_cases k : 439102 ≤ T w
    · exact Or.inl (Or.inr k)
    exact Or.inr ⟨le_of_not_ge h, le_of_not_ge k⟩
  have prob : P.real Set.univ = 1 := by simp [Measure.real]
  have sub : P.real Set.univ ≤ P.real (A ∪ B) + P.real C :=
    (measureReal_mono c).trans (measureReal_union_le _ _)
  have ab : P.real (A ∪ B) ≤ P.real A + P.real B := measureReal_union_le _ _
  change P.real A ≤ _ at earliest
  change P.real B ≤ _ at latest
  change 995022872069/1000000000000 ≤ P.real C
  linarith

/-- A common probability statement on the actual first-passage space.
Only one early event is needed because the axis point lies on the line. -/
theorem simultaneous {Ω : Type} [MeasurableSpace Ω] (P : Measure Ω)
    [IsProbabilityMeasure P] (T L : Ω → ℝ)
    (cover : ∀ w, L w ≤ T w)
    (early : P.real {w | L w ≤ 384326} ≤ 17615828/1000000000000)
    (line : P.real {w | 435810 ≤ L w} ≤ 1253343628/1000000000000)
    (axis : P.real {w | 439165 ≤ T w} ≤ 3660463391/1000000000000) :
    995068577153/1000000000000 ≤
      P.real {w | (384326 ≤ L w ∧ L w ≤ 435810) ∧ (384326 ≤ T w ∧ T w ≤ 439165)} := by
  let A := {w | L w ≤ 384326}
  let B := {w | 435810 ≤ L w}
  let C := {w | 439165 ≤ T w}
  let G := {w | (384326 ≤ L w ∧ L w ≤ 435810) ∧ (384326 ≤ T w ∧ T w ≤ 439165)}
  have sub : Set.univ ⊆ ((A ∪ B) ∪ C) ∪ G := by
    intro w _
    by_cases h : L w ≤ 384326
    · exact Or.inl (Or.inl (Or.inl h))
    by_cases k : 435810 ≤ L w
    · exact Or.inl (Or.inl (Or.inr k))
    by_cases e : 439165 ≤ T w
    · exact Or.inl (Or.inr e)
    have hh : 384326 ≤ L w := le_of_not_ge h
    exact Or.inr ⟨⟨hh, le_of_not_ge k⟩,hh.trans (cover w),le_of_not_ge e⟩
  have prob : P.real Set.univ = 1 := by simp [Measure.real]
  have s : P.real Set.univ ≤ P.real ((A ∪ B) ∪ C) + P.real G :=
    (measureReal_mono sub).trans (measureReal_union_le _ _)
  have ab : P.real (A ∪ B) ≤ P.real A + P.real B := measureReal_union_le _ _
  have abc : P.real ((A ∪ B) ∪ C) ≤ P.real (A ∪ B) + P.real C :=
    measureReal_union_le _ _
  change P.real A ≤ _ at early
  change P.real B ≤ _ at line
  change P.real C ≤ _ at axis
  change 995068577153/1000000000000 ≤ P.real G
  linarith only [prob,s,ab,abc,early,line,axis]

end EdenRanges
