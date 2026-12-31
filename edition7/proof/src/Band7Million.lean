import Band7Mean

/-! All four pairs of tails are computed from the new constants.
The proof gives the joint event first, and also gives the original tails. -/
noncomputable section
open MeasureTheory
namespace EdenBands7
open EdenBands (early_on_field late_on_field window marginals scaled short_time priceRope)
set_option autoImplicit false
set_option maxRecDepth 18000
set_option maxHeartbeats 6500000

section
open EdenAxis
theorem earlyNarrow (lo : lower ≤ mu) :
    law.real {w | line 1000000 w < 397430} ≤ 8413 * ((15270/10000)/2^32) := by
  have h := EdenFitted.Rate.log_lb (x:=(1048:ℝ)/100000) (by norm_num)
  norm_num [EdenFitted.Rate.odd3, Finset.sum_range_succ] at h
  have z : 1/3 ≤ Real.log (1+1048/100000) * (lower*238) := by
    unfold lower
    linarith only [h]
  have r := short_time (L:=1000000) (g:=238) (J:=4203) (s:=1048/100000)
    (by decide +kernel) (by norm_num) lo (by norm_num [lower]) (by decide +kernel) z 397430
  rw [show 2*((4203:ℕ):ℝ)+7=8413 by norm_num] at r
  refine r.trans (mul_le_mul_of_nonneg_left (scaled 32 (15270/10000)
    _ (by norm_num) ?_) (by norm_num))
  norm_num [lower,priceRope,EdenFitted.Rate.odd3, Finset.sum_range_succ]
  linarith only [h]

theorem costNarrow :
    (-75786458465:ℝ)/10^13 ≤ Real.log (1-755/100000) := by
  rw [show (1:ℝ)-755/100000 = (1+49245/50000)/2 by norm_num,
    Real.log_div (by norm_num) (by norm_num)]
  have h := sum_le_hasSum (Finset.range 9) (fun i _ ↦ by positivity)
    (Real.hasSum_log_one_add (show (0:ℝ) ≤ 49245/50000 by norm_num))
  refine le_trans ?_ (sub_le_sub h Real.log_two_lt_d9.le)
  norm_num [Finset.sum_range_succ]

theorem lateNarrow (lo : lower ≤ mu) (hi : mu ≤ upper) :
    law.real {w | 415830 < point 1000000 w} ≤ (18339/10000)/2^18 := by
  have r := EdenV4.slow (t:=755/100000) (by norm_num) (by norm_num)
    (mean_top lo hi).le 415830
  refine r.trans (scaled 18 (18339/10000) _ (by norm_num) ?_)
  have h := costNarrow
  norm_num [ceiling,EdenFitted.Rate.odd3,Finset.sum_range_succ] at h ⊢
  linarith only [h]
end

section
open IndependentAxis
theorem togetherNarrow (lo : lower ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upper) :
    1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧
      line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830} :=
  le_trans (by norm_num) (window (earlyNarrow lo) (lateNarrow lo hi))

theorem apartNarrow (lo : lower ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upper) :
    (1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧ line 1000000 w ≤ 415830}) ∧
    (1-1/10^5 ≤ law.real {w | 397430 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830}) :=
  marginals (togetherNarrow lo hi)

theorem tailsNarrow (lo : lower ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upper) :
    law.real {w | line 1000000 w < 397430} ≤ 8413 * ((15270/10000)/2^32) ∧
    law.real {w | 415830 < passage 1000000 w} ≤ (18339/10000)/2^18 := by
  rw [early_on_field,late_on_field]
  exact ⟨earlyNarrow lo,lateNarrow lo hi⟩

end

section
open EdenAxis
theorem earlyWide (lo : lower ≤ mu) :
    law.real {w | line 1000000 w < 391230} ≤ 21063 * ((13552/10000)/2^199) := by
  have h := EdenFitted.Rate.log_lb (x:=(2664:ℝ)/100000) (by norm_num)
  norm_num [EdenFitted.Rate.odd3, Finset.sum_range_succ] at h
  have z : 1/3 ≤ Real.log (1+2664/100000) * (lower*95) := by
    unfold lower
    linarith only [h]
  have r := short_time (L:=1000000) (g:=95) (J:=10528) (s:=2664/100000)
    (by decide +kernel) (by norm_num) lo (by norm_num [lower]) (by decide +kernel) z 391230
  rw [show 2*((10528:ℕ):ℝ)+7=21063 by norm_num] at r
  refine r.trans (mul_le_mul_of_nonneg_left (scaled 199 (13552/10000)
    _ (by norm_num) ?_) (by norm_num))
  norm_num [lower,priceRope,EdenFitted.Rate.odd3, Finset.sum_range_succ]
  linarith only [h]

theorem costWide :
    (-247231133484:ℝ)/10^13 ≤ Real.log (1-2442/100000) := by
  rw [show (1:ℝ)-2442/100000 = (1+47558/50000)/2 by norm_num,
    Real.log_div (by norm_num) (by norm_num)]
  have h := sum_le_hasSum (Finset.range 9) (fun i _ ↦ by positivity)
    (Real.hasSum_log_one_add (show (0:ℝ) ≤ 47558/50000 by norm_num))
  refine le_trans ?_ (sub_le_sub h Real.log_two_lt_d9.le)
  norm_num [Finset.sum_range_succ]

theorem lateWide (lo : lower ≤ mu) (hi : mu ≤ upper) :
    law.real {w | 423020 < point 1000000 w} ≤ (15232/10000)/2^184 := by
  have r := EdenV4.slow (t:=2442/100000) (by norm_num) (by norm_num)
    (mean_top lo hi).le 423020
  refine r.trans (scaled 184 (15232/10000) _ (by norm_num) ?_)
  have h := costWide
  norm_num [ceiling,EdenFitted.Rate.odd3,Finset.sum_range_succ] at h ⊢
  linarith only [h]
end

section
open IndependentAxis
theorem togetherWide (lo : lower ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upper) :
    1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧
      line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020} :=
  le_trans (by norm_num) (window (earlyWide lo) (lateWide lo hi))

theorem apartWide (lo : lower ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upper) :
    (1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ 423020}) ∧
    (1-1/10^55 ≤ law.real {w | 391230 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020}) :=
  marginals (togetherWide lo hi)

theorem tailsWide (lo : lower ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upper) :
    law.real {w | line 1000000 w < 391230} ≤ 21063 * ((13552/10000)/2^199) ∧
    law.real {w | 423020 < passage 1000000 w} ≤ (15232/10000)/2^184 := by
  rw [early_on_field,late_on_field]
  exact ⟨earlyWide lo,lateWide lo hi⟩

end

section
open EdenAxis
theorem earlyFirst (lo : lower ≤ mu) :
    law.real {w | line 1000000 w < 397200} ≤ 8343 * ((10340/10000)/2^35) := by
  have h := EdenFitted.Rate.log_lb (x:=(1107:ℝ)/100000) (by norm_num)
  norm_num [EdenFitted.Rate.odd3, Finset.sum_range_succ] at h
  have z : 1/3 ≤ Real.log (1+1107/100000) * (lower*240) := by
    unfold lower
    linarith only [h]
  have r := short_time (L:=1000000) (g:=240) (J:=4168) (s:=1107/100000)
    (by decide +kernel) (by norm_num) lo (by norm_num [lower]) (by decide +kernel) z 397200
  rw [show 2*((4168:ℕ):ℝ)+7=8343 by norm_num] at r
  refine r.trans (mul_le_mul_of_nonneg_left (scaled 35 (10340/10000)
    _ (by norm_num) ?_) (by norm_num))
  norm_num [lower,priceRope,EdenFitted.Rate.odd3, Finset.sum_range_succ]
  linarith only [h]

theorem costFirst :
    (-84657337345:ℝ)/10^13 ≤ Real.log (1-843/100000) := by
  rw [show (1:ℝ)-843/100000 = (1+49157/50000)/2 by norm_num,
    Real.log_div (by norm_num) (by norm_num)]
  have h := sum_le_hasSum (Finset.range 9) (fun i _ ↦ by positivity)
    (Real.hasSum_log_one_add (show (0:ℝ) ≤ 49157/50000 by norm_num))
  refine le_trans ?_ (sub_le_sub h Real.log_two_lt_d9.le)
  norm_num [Finset.sum_range_succ]

theorem lateFirst (lo : lower ≤ mu) (hi : mu ≤ upper) :
    law.real {w | 416200 < point 1000000 w} ≤ (15273/10000)/2^22 := by
  have r := EdenV4.slow (t:=843/100000) (by norm_num) (by norm_num)
    (mean_top lo hi).le 416200
  refine r.trans (scaled 22 (15273/10000) _ (by norm_num) ?_)
  have h := costFirst
  norm_num [ceiling,EdenFitted.Rate.odd3,Finset.sum_range_succ] at h ⊢
  linarith only [h]
end

section
open IndependentAxis
theorem togetherFirst (lo : lower ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upper) :
    1-616/10^9 ≤ law.real {w | 397200 ≤ line 1000000 w ∧
      line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200} :=
  le_trans (by norm_num) (window (earlyFirst lo) (lateFirst lo hi))

theorem apartFirst (lo : lower ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upper) :
    (1-616/10^9 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ 416200}) ∧
    (1-616/10^9 ≤ law.real {w | 397200 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200}) :=
  marginals (togetherFirst lo hi)

theorem tailsFirst (lo : lower ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upper) :
    law.real {w | line 1000000 w < 397200} ≤ 8343 * ((10340/10000)/2^35) ∧
    law.real {w | 416200 < passage 1000000 w} ≤ (15273/10000)/2^22 := by
  rw [early_on_field,late_on_field]
  exact ⟨earlyFirst lo,lateFirst lo hi⟩

end

section
open EdenAxis
theorem earlySecond (lo : lower ≤ mu) :
    law.real {w | line 1000000 w < 391000} ≤ 21063 * ((14122/10000)/2^208) := by
  have h := EdenFitted.Rate.log_lb (x:=(2725:ℝ)/100000) (by norm_num)
  norm_num [EdenFitted.Rate.odd3, Finset.sum_range_succ] at h
  have z : 1/3 ≤ Real.log (1+2725/100000) * (lower*95) := by
    unfold lower
    linarith only [h]
  have r := short_time (L:=1000000) (g:=95) (J:=10528) (s:=2725/100000)
    (by decide +kernel) (by norm_num) lo (by norm_num [lower]) (by decide +kernel) z 391000
  rw [show 2*((10528:ℕ):ℝ)+7=21063 by norm_num] at r
  refine r.trans (mul_le_mul_of_nonneg_left (scaled 208 (14122/10000)
    _ (by norm_num) ?_) (by norm_num))
  norm_num [lower,priceRope,EdenFitted.Rate.odd3, Finset.sum_range_succ]
  linarith only [h]

theorem costSecond :
    (-256152884162:ℝ)/10^13 ≤ Real.log (1-2529/100000) := by
  rw [show (1:ℝ)-2529/100000 = (1+47471/50000)/2 by norm_num,
    Real.log_div (by norm_num) (by norm_num)]
  have h := sum_le_hasSum (Finset.range 9) (fun i _ ↦ by positivity)
    (Real.hasSum_log_one_add (show (0:ℝ) ≤ 47471/50000 by norm_num))
  refine le_trans ?_ (sub_le_sub h Real.log_two_lt_d9.le)
  norm_num [Finset.sum_range_succ]

theorem lateSecond (lo : lower ≤ mu) (hi : mu ≤ upper) :
    law.real {w | 423400 < point 1000000 w} ≤ (19756/10000)/2^198 := by
  have r := EdenV4.slow (t:=2529/100000) (by norm_num) (by norm_num)
    (mean_top lo hi).le 423400
  refine r.trans (scaled 198 (19756/10000) _ (by norm_num) ?_)
  have h := costSecond
  norm_num [ceiling,EdenFitted.Rate.odd3,Finset.sum_range_succ] at h ⊢
  linarith only [h]
end

section
open IndependentAxis
theorem togetherSecond (lo : lower ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upper) :
    1-773/10^61 ≤ law.real {w | 391000 ≤ line 1000000 w ∧
      line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400} :=
  le_trans (by norm_num) (window (earlySecond lo) (lateSecond lo hi))

theorem apartSecond (lo : lower ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upper) :
    (1-773/10^61 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ 423400}) ∧
    (1-773/10^61 ≤ law.real {w | 391000 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400}) :=
  marginals (togetherSecond lo hi)

theorem tailsSecond (lo : lower ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ upper) :
    law.real {w | line 1000000 w < 391000} ≤ 21063 * ((14122/10000)/2^208) ∧
    law.real {w | 423400 < passage 1000000 w} ≤ (19756/10000)/2^198 := by
  rw [early_on_field,late_on_field]
  exact ⟨earlySecond lo,lateSecond lo hi⟩

end

end EdenBands7
#print axioms EdenBands7.earlyNarrow
#print axioms EdenBands7.costNarrow
#print axioms EdenBands7.lateNarrow
#print axioms EdenBands7.togetherNarrow
#print axioms EdenBands7.apartNarrow
#print axioms EdenBands7.tailsNarrow
#print axioms EdenBands7.earlyWide
#print axioms EdenBands7.costWide
#print axioms EdenBands7.lateWide
#print axioms EdenBands7.togetherWide
#print axioms EdenBands7.apartWide
#print axioms EdenBands7.tailsWide
#print axioms EdenBands7.earlyFirst
#print axioms EdenBands7.costFirst
#print axioms EdenBands7.lateFirst
#print axioms EdenBands7.togetherFirst
#print axioms EdenBands7.apartFirst
#print axioms EdenBands7.tailsFirst
#print axioms EdenBands7.earlySecond
#print axioms EdenBands7.costSecond
#print axioms EdenBands7.lateSecond
#print axioms EdenBands7.togetherSecond
#print axioms EdenBands7.apartSecond
#print axioms EdenBands7.tailsSecond
