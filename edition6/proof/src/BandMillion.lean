import BandJoint

/-! All four pairs of tails are computed from the new constants.
The proof gives the joint event first, and also gives the original tails. -/
noncomputable section
open MeasureTheory
namespace EdenBands
set_option autoImplicit false
set_option maxRecDepth 18000
set_option maxHeartbeats 6500000

section
open EdenAxis
theorem earlyNarrow (lo : lower ≤ mu) :
    law.real {w | line 1000000 w < 397200} ≤ 8343 * ((10460/10000)/2^31) := by
  have h := EdenFitted.Rate.log_lb (x:=(1041:ℝ)/100000) (by norm_num)
  norm_num [EdenFitted.Rate.odd3, Finset.sum_range_succ] at h
  have z : 1/3 ≤ Real.log (1+1041/100000) * (lower*240) := by
    unfold lower
    linarith only [h]
  have r := short_time (L:=1000000) (g:=240) (J:=4168) (s:=1041/100000)
    (by decide +kernel) (by norm_num) lo (by norm_num [lower]) (by decide +kernel) z 397200
  rw [show 2*((4168:ℕ):ℝ)+7=8343 by norm_num] at r
  refine r.trans (mul_le_mul_of_nonneg_left (scaled 31 (10460/10000)
    _ (by norm_num) ?_) (by norm_num))
  norm_num [lower,priceRope,EdenFitted.Rate.odd3, Finset.sum_range_succ]
  linarith only [h]

theorem costNarrow :
    (-76391041201:ℝ)/10^13 ≤ Real.log (1-761/100000) := by
  rw [show (1:ℝ)-761/100000 = (1+49239/50000)/2 by norm_num,
    Real.log_div (by norm_num) (by norm_num)]
  have h := sum_le_hasSum (Finset.range 9) (fun i _ ↦ by positivity)
    (Real.hasSum_log_one_add (show (0:ℝ) ≤ 49239/50000 by norm_num))
  refine le_trans ?_ (sub_le_sub h Real.log_two_lt_d9.le)
  norm_num [Finset.sum_range_succ]

theorem lateNarrow (lo : lower ≤ mu) (hi : mu ≤ upper) :
    law.real {w | 416200 < point 1000000 w} ≤ (14819/10000)/2^18 := by
  have r := EdenV4.slow (t:=761/100000) (by norm_num) (by norm_num)
    (mean_top lo hi).le 416200
  refine r.trans (scaled 18 (14819/10000) _ (by norm_num) ?_)
  have h := costNarrow
  norm_num [ceiling,EdenFitted.Rate.odd3,Finset.sum_range_succ] at h ⊢
  linarith only [h]
end

section
open IndependentAxis
theorem togetherNarrow (lo : lower ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upper) :
    1-1/10^5 ≤ law.real {w | 397200 ≤ line 1000000 w ∧
      line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200} :=
  le_trans (by norm_num) (window (earlyNarrow lo) (lateNarrow lo hi))

theorem apartNarrow (lo : lower ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upper) :
    (1-1/10^5 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ 416200}) ∧
    (1-1/10^5 ≤ law.real {w | 397200 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200}) :=
  marginals (togetherNarrow lo hi)

theorem tailsNarrow (lo : lower ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upper) :
    law.real {w | line 1000000 w < 397200} ≤ 8343 * ((10460/10000)/2^31) ∧
    law.real {w | 416200 < passage 1000000 w} ≤ (14819/10000)/2^18 := by
  rw [early_on_field,late_on_field]
  exact ⟨earlyNarrow lo,lateNarrow lo hi⟩

end

section
open EdenAxis
theorem earlyWide (lo : lower ≤ mu) :
    law.real {w | line 1000000 w < 391000} ≤ 21063 * ((14005/10000)/2^198) := by
  have h := EdenFitted.Rate.log_lb (x:=(2658:ℝ)/100000) (by norm_num)
  norm_num [EdenFitted.Rate.odd3, Finset.sum_range_succ] at h
  have z : 1/3 ≤ Real.log (1+2658/100000) * (lower*95) := by
    unfold lower
    linarith only [h]
  have r := short_time (L:=1000000) (g:=95) (J:=10528) (s:=2658/100000)
    (by decide +kernel) (by norm_num) lo (by norm_num [lower]) (by decide +kernel) z 391000
  rw [show 2*((10528:ℕ):ℝ)+7=21063 by norm_num] at r
  refine r.trans (mul_le_mul_of_nonneg_left (scaled 198 (14005/10000)
    _ (by norm_num) ?_) (by norm_num))
  norm_num [lower,priceRope,EdenFitted.Rate.odd3, Finset.sum_range_succ]
  linarith only [h]

theorem costWide :
    (-247948681110:ℝ)/10^13 ≤ Real.log (1-2449/100000) := by
  rw [show (1:ℝ)-2449/100000 = (1+47551/50000)/2 by norm_num,
    Real.log_div (by norm_num) (by norm_num)]
  have h := sum_le_hasSum (Finset.range 9) (fun i _ ↦ by positivity)
    (Real.hasSum_log_one_add (show (0:ℝ) ≤ 47551/50000 by norm_num))
  refine le_trans ?_ (sub_le_sub h Real.log_two_lt_d9.le)
  norm_num [Finset.sum_range_succ]

theorem lateWide (lo : lower ≤ mu) (hi : mu ≤ upper) :
    law.real {w | 423400 < point 1000000 w} ≤ (12890/10000)/2^185 := by
  have r := EdenV4.slow (t:=2449/100000) (by norm_num) (by norm_num)
    (mean_top lo hi).le 423400
  refine r.trans (scaled 185 (12890/10000) _ (by norm_num) ?_)
  have h := costWide
  norm_num [ceiling,EdenFitted.Rate.odd3,Finset.sum_range_succ] at h ⊢
  linarith only [h]
end

section
open IndependentAxis
theorem togetherWide (lo : lower ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upper) :
    1-1/10^55 ≤ law.real {w | 391000 ≤ line 1000000 w ∧
      line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400} :=
  le_trans (by norm_num) (window (earlyWide lo) (lateWide lo hi))

theorem apartWide (lo : lower ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upper) :
    (1-1/10^55 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ 423400}) ∧
    (1-1/10^55 ≤ law.real {w | 391000 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400}) :=
  marginals (togetherWide lo hi)

theorem tailsWide (lo : lower ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upper) :
    law.real {w | line 1000000 w < 391000} ≤ 21063 * ((14005/10000)/2^198) ∧
    law.real {w | 423400 < passage 1000000 w} ≤ (12890/10000)/2^185 := by
  rw [early_on_field,late_on_field]
  exact ⟨earlyWide lo,lateWide lo hi⟩

end

section
open EdenAxis
theorem earlyFirst (lo : lower ≤ mu) :
    law.real {w | line 1000000 w < 395000} ≤ 12913 * ((12561/10000)/2^74) := by
  have h := EdenFitted.Rate.log_lb (x:=(1612:ℝ)/100000) (by norm_num)
  norm_num [EdenFitted.Rate.odd3, Finset.sum_range_succ] at h
  have z : 1/3 ≤ Real.log (1+1612/100000) * (lower*155) := by
    unfold lower
    linarith only [h]
  have r := short_time (L:=1000000) (g:=155) (J:=6453) (s:=1612/100000)
    (by decide +kernel) (by norm_num) lo (by norm_num [lower]) (by decide +kernel) z 395000
  rw [show 2*((6453:ℕ):ℝ)+7=12913 by norm_num] at r
  refine r.trans (mul_le_mul_of_nonneg_left (scaled 74 (12561/10000)
    _ (by norm_num) ?_) (by norm_num))
  norm_num [lower,priceRope,EdenFitted.Rate.odd3, Finset.sum_range_succ]
  linarith only [h]

theorem costFirst :
    (-119511314338:ℝ)/10^13 ≤ Real.log (1-1188/100000) := by
  rw [show (1:ℝ)-1188/100000 = (1+48812/50000)/2 by norm_num,
    Real.log_div (by norm_num) (by norm_num)]
  have h := sum_le_hasSum (Finset.range 9) (fun i _ ↦ by positivity)
    (Real.hasSum_log_one_add (show (0:ℝ) ≤ 48812/50000 by norm_num))
  refine le_trans ?_ (sub_le_sub h Real.log_two_lt_d9.le)
  norm_num [Finset.sum_range_succ]

theorem lateFirst (lo : lower ≤ mu) (hi : mu ≤ upper) :
    law.real {w | 418000 < point 1000000 w} ≤ (11873/10000)/2^43 := by
  have r := EdenV4.slow (t:=1188/100000) (by norm_num) (by norm_num)
    (mean_top lo hi).le 418000
  refine r.trans (scaled 43 (11873/10000) _ (by norm_num) ?_)
  have h := costFirst
  norm_num [ceiling,EdenFitted.Rate.odd3,Finset.sum_range_succ] at h ⊢
  linarith only [h]
end

section
open IndependentAxis
theorem togetherFirst (lo : lower ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upper) :
    1-136/10^15 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
      line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} :=
  le_trans (by norm_num) (window (earlyFirst lo) (lateFirst lo hi))

theorem apartFirst (lo : lower ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upper) :
    (1-136/10^15 ≤ law.real {w | 395000 ≤ line 1000000 w ∧ line 1000000 w ≤ 418000}) ∧
    (1-136/10^15 ≤ law.real {w | 395000 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000}) :=
  marginals (togetherFirst lo hi)

theorem tailsFirst (lo : lower ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upper) :
    law.real {w | line 1000000 w < 395000} ≤ 12913 * ((12561/10000)/2^74) ∧
    law.real {w | 418000 < passage 1000000 w} ≤ (11873/10000)/2^43 := by
  rw [early_on_field,late_on_field]
  exact ⟨earlyFirst lo,lateFirst lo hi⟩

end

section
open EdenAxis
theorem earlySecond (lo : lower ≤ mu) :
    law.real {w | line 1000000 w < 389600} ≤ 23819 * ((18542/10000)/2^256) := by
  have h := EdenFitted.Rate.log_lb (x:=(3028:ℝ)/100000) (by norm_num)
  norm_num [EdenFitted.Rate.odd3, Finset.sum_range_succ] at h
  have z : 1/3 ≤ Real.log (1+3028/100000) * (lower*84) := by
    unfold lower
    linarith only [h]
  have r := short_time (L:=1000000) (g:=84) (J:=11906) (s:=3028/100000)
    (by decide +kernel) (by norm_num) lo (by norm_num [lower]) (by decide +kernel) z 389600
  rw [show 2*((11906:ℕ):ℝ)+7=23819 by norm_num] at r
  refine r.trans (mul_le_mul_of_nonneg_left (scaled 256 (18542/10000)
    _ (by norm_num) ?_) (by norm_num))
  norm_num [lower,priceRope,EdenFitted.Rate.odd3, Finset.sum_range_succ]
  linarith only [h]

theorem costSecond :
    (-291507857786:ℝ)/10^13 ≤ Real.log (1-2873/100000) := by
  rw [show (1:ℝ)-2873/100000 = (1+47127/50000)/2 by norm_num,
    Real.log_div (by norm_num) (by norm_num)]
  have h := sum_le_hasSum (Finset.range 9) (fun i _ ↦ by positivity)
    (Real.hasSum_log_one_add (show (0:ℝ) ≤ 47127/50000 by norm_num))
  refine le_trans ?_ (sub_le_sub h Real.log_two_lt_d9.le)
  norm_num [Finset.sum_range_succ]

theorem lateSecond (lo : lower ≤ mu) (hi : mu ≤ upper) :
    law.real {w | 425250 < point 1000000 w} ≤ (12669/10000)/2^256 := by
  have r := EdenV4.slow (t:=2873/100000) (by norm_num) (by norm_num)
    (mean_top lo hi).le 425250
  refine r.trans (scaled 256 (12669/10000) _ (by norm_num) ?_)
  have h := costSecond
  norm_num [ceiling,EdenFitted.Rate.odd3,Finset.sum_range_succ] at h ⊢
  linarith only [h]
end

section
open IndependentAxis
theorem togetherSecond (lo : lower ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upper) :
    1-39/10^74 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
      line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250} :=
  le_trans (by norm_num) (window (earlySecond lo) (lateSecond lo hi))

theorem apartSecond (lo : lower ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upper) :
    (1-39/10^74 ≤ law.real {w | 389600 ≤ line 1000000 w ∧ line 1000000 w ≤ 425250}) ∧
    (1-39/10^74 ≤ law.real {w | 389600 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250}) :=
  marginals (togetherSecond lo hi)

theorem tailsSecond (lo : lower ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upper) :
    law.real {w | line 1000000 w < 389600} ≤ 23819 * ((18542/10000)/2^256) ∧
    law.real {w | 425250 < passage 1000000 w} ≤ (12669/10000)/2^256 := by
  rw [early_on_field,late_on_field]
  exact ⟨earlySecond lo,lateSecond lo hi⟩

end

end EdenBands
#print axioms EdenBands.earlyNarrow
#print axioms EdenBands.costNarrow
#print axioms EdenBands.lateNarrow
#print axioms EdenBands.togetherNarrow
#print axioms EdenBands.apartNarrow
#print axioms EdenBands.tailsNarrow
#print axioms EdenBands.earlyWide
#print axioms EdenBands.costWide
#print axioms EdenBands.lateWide
#print axioms EdenBands.togetherWide
#print axioms EdenBands.apartWide
#print axioms EdenBands.tailsWide
#print axioms EdenBands.earlyFirst
#print axioms EdenBands.costFirst
#print axioms EdenBands.lateFirst
#print axioms EdenBands.togetherFirst
#print axioms EdenBands.apartFirst
#print axioms EdenBands.tailsFirst
#print axioms EdenBands.earlySecond
#print axioms EdenBands.costSecond
#print axioms EdenBands.lateSecond
#print axioms EdenBands.togetherSecond
#print axioms EdenBands.apartSecond
#print axioms EdenBands.tailsSecond
