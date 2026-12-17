import Margins40

/-! Consequences of the two v5 axial bounds for one million steps.
The only numerical log estimate reused from Mean897 is independent of the endpoint.
The early event refers to the line and the late event to the point on the same field. -/
noncomputable section
namespace EdenForty.V5Windows
open MeasureTheory
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 16000

section Internal
open EdenAxis

theorem mean_high (hi : mu ≤ (10^28 : ℝ)/24395186016480318590202839368) :
    (∫ w, point 1000000 w ∂law) < 41491965/100 := by
  have h := EdenV4.price (L := 500000) (by decide +kernel)
    (s := 122/10000) (by norm_num)
  rw [Nat.cast_ofNat, show (8:ℝ)*500000 = 4000000 by norm_num] at h
  have nonneg : 0 ≤ ∫ w, point 1000000 w ∂law :=
    integral_nonneg (fun w ↦ (line_nonneg _ w).trans (cover _ w))
  have p := (mul_le_mul_of_nonneg_right Eden897.mean_log nonneg).trans h
  linarith only [p, EdenV4.shell, hi]

private theorem scaled (k : ℕ) (q u : ℝ) (hq : 1 ≤ q)
    (hu : u < EdenFitted.Rate.odd3 (q-1) - (k:ℝ)*0.6931471808) :
    Real.exp u ≤ q/2^k := by
  have pos : 0 < q := lt_of_lt_of_le zero_lt_one hq
  apply le_of_lt
  apply (Real.lt_log_iff_exp_lt (by positivity)).mp
  rw [Real.log_div pos.ne' (by positivity), Real.log_pow]
  have a := EdenFitted.Rate.log_lb (x := q-1) (sub_nonneg.mpr hq)
  rw [show 1+(q-1) = q by ring] at a
  have b := mul_le_mul_of_nonneg_left Real.log_two_lt_d9.le (Nat.cast_nonneg (α := ℝ) k)
  linarith only [hu, a, b]

theorem early395 (lo : (400234241705:ℝ)/10^12 < mu) :
    law.real {w | line 1000000 w < 395000} ≤ 8000000 * ((8/7)/2^50) := by
  have f := EdenV4.fast (n := 1000000) (by decide +kernel)
    (s := 1325/100000) (by norm_num) lo.le 395000
  rw [Nat.cast_ofNat, show (8:ℝ)*1000000 = 8000000 by norm_num] at f
  refine f.trans (mul_le_mul_of_nonneg_left (scaled 50 (8/7) _ (by norm_num) ?_) (by norm_num))
  have h : (13162986526:ℝ)/10^12 ≤ Real.log (1+1325/100000) := by
    refine le_trans ?_ (EdenFitted.Rate.log_lb (by norm_num))
    norm_num [EdenFitted.Rate.odd3, Finset.sum_range_succ]
  norm_num [EdenFitted.Rate.odd3, Finset.sum_range_succ] at h ⊢
  linarith only [h]

theorem early389 (lo : (400234241705:ℝ)/10^12 < mu) :
    law.real {w | line 1000000 w < 389600} ≤ 8000000 * ((10/7)/2^208) := by
  have f := EdenV4.fast (n := 1000000) (by decide +kernel)
    (s := 273/10000) (by norm_num) lo.le 389600
  rw [Nat.cast_ofNat, show (8:ℝ)*1000000 = 8000000 by norm_num] at f
  refine f.trans (mul_le_mul_of_nonneg_left (scaled 208 (10/7) _ (by norm_num) ?_) (by norm_num))
  have h : (26934001240:ℝ)/10^12 ≤ Real.log (1+273/10000) := by
    refine le_trans ?_ (EdenFitted.Rate.log_lb (by norm_num))
    norm_num [EdenFitted.Rate.odd3, Finset.sum_range_succ]
  norm_num [EdenFitted.Rate.odd3, Finset.sum_range_succ] at h ⊢
  linarith only [h]

private theorem log418 : -(7397292954:ℝ)/10^12 ≤ Real.log (1-737/100000) := by
  rw [show (1:ℝ)-737/100000 = (1+49263/50000)/2 by norm_num,
    Real.log_div (by norm_num) (by norm_num)]
  have h := sum_le_hasSum (Finset.range 9) (fun i _ ↦ by positivity)
    (Real.hasSum_log_one_add (show (0:ℝ) ≤ 49263/50000 by norm_num))
  refine le_trans ?_ (sub_le_sub h Real.log_two_lt_d9.le)
  norm_num [Finset.sum_range_succ]

private theorem log425 : -(24589868162:ℝ)/10^12 ≤ Real.log (1-2429/100000) := by
  rw [show (1:ℝ)-2429/100000 = (1+47571/50000)/2 by norm_num,
    Real.log_div (by norm_num) (by norm_num)]
  have h := sum_le_hasSum (Finset.range 9) (fun i _ ↦ by positivity)
    (Real.hasSum_log_one_add (show (0:ℝ) ≤ 47571/50000 by norm_num))
  refine le_trans ?_ (sub_le_sub h Real.log_two_lt_d9.le)
  norm_num [Finset.sum_range_succ]

theorem late418 (hi : mu ≤ (10^28 : ℝ)/24395186016480318590202839368) :
    law.real {w | 418000 < point 1000000 w} ≤ (1501/1000)/2^17 := by
  have f := EdenV4.slow (t := 737/100000) (by norm_num) (by norm_num)
    (mean_high hi).le 418000
  refine f.trans (scaled 17 (1501/1000) _ (by norm_num) ?_)
  have h := log418
  norm_num [EdenFitted.Rate.odd3, Finset.sum_range_succ] at h ⊢
  linarith only [h]

theorem late425 (hi : mu ≤ (10^28 : ℝ)/24395186016480318590202839368) :
    law.real {w | 425250 < point 1000000 w} ≤ (10/7)/2^183 := by
  have f := EdenV4.slow (t := 2429/100000) (by norm_num) (by norm_num)
    (mean_high hi).le 425250
  refine f.trans (scaled 183 (10/7) _ (by norm_num) ?_)
  have h := log425
  norm_num [EdenFitted.Rate.odd3, Finset.sum_range_succ] at h ⊢
  linarith only [h]

end Internal

open IndependentAxis

theorem mean (lo : (400234241705:ℝ)/10^12 < EdenAxis.mu)
    (hi : EdenAxis.mu ≤ (10^28 : ℝ)/24395186016480318590202839368) :
    400234241705/1000000 < (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 41491965/100 := by
  rw [IndependentAxis.raw_mean]
  refine ⟨?_, mean_high hi⟩
  have h := EdenAxis.mu_le_mean 1000000
  rw [Nat.cast_ofNat] at h
  linarith only [lo, h]

theorem narrow (lo : (400234241705:ℝ)/10^12 < EdenAxis.mu)
    (hi : EdenAxis.mu ≤ (10^28 : ℝ)/24395186016480318590202839368) :
    99998854/100000000 ≤ law.real {w |
      395000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧
      passage 1000000 w ≤ 418000} :=
  le_trans (by norm_num) (EdenV4.window (early395 lo) (late418 hi))

theorem wide (lo : (400234241705:ℝ)/10^12 < EdenAxis.mu)
    (hi : EdenAxis.mu ≤ (10^28 : ℝ)/24395186016480318590202839368) :
    1-145/10^57 ≤ law.real {w |
      389600 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧
      passage 1000000 w ≤ 425250} :=
  le_trans (by norm_num) (EdenV4.window (early389 lo) (late425 hi))

theorem separate_tails (lo : (400234241705:ℝ)/10^12 < EdenAxis.mu)
    (hi : EdenAxis.mu ≤ (10^28 : ℝ)/24395186016480318590202839368) :
    law.real {w | line 1000000 w < 395000} ≤ 8000000 * ((8/7)/2^50) ∧
    law.real {w | 418000 < passage 1000000 w} ≤ (1501/1000)/2^17 ∧
    law.real {w | line 1000000 w < 389600} ≤ 8000000 * ((10/7)/2^208) ∧
    law.real {w | 425250 < passage 1000000 w} ≤ (10/7)/2^183 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [IndependentAxis.pair 1000000 (fun l _ ↦ l < 395000)]
    exact early395 lo
  · rw [IndependentAxis.pair 1000000 (fun _ t ↦ 418000 < t)]
    exact late418 hi
  · rw [IndependentAxis.pair 1000000 (fun l _ ↦ l < 389600)]
    exact early389 lo
  · rw [IndependentAxis.pair 1000000 (fun _ t ↦ 425250 < t)]
    exact late425 hi

theorem separate_windows (lo : (400234241705:ℝ)/10^12 < EdenAxis.mu)
    (hi : EdenAxis.mu ≤ (10^28 : ℝ)/24395186016480318590202839368) :
    (99998854/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧ line 1000000 w ≤ 418000} ∧
     99998854/100000000 ≤ law.real {w | 395000 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000}) ∧
    (1-145/10^57 ≤ law.real {w | 389600 ≤ line 1000000 w ∧ line 1000000 w ≤ 425250} ∧
     1-145/10^57 ≤ law.real {w | 389600 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250}) :=
  ⟨Million.marginals (narrow lo hi), Million.marginals (wide lo hi)⟩

theorem million (lo : (400234241705:ℝ)/10^12 < EdenAxis.mu)
    (hi : EdenAxis.mu ≤ (10^28 : ℝ)/24395186016480318590202839368) :
    (400234241705/1000000 < (∫ w, passage 1000000 w ∂law) ∧
      (∫ w, passage 1000000 w ∂law) < 41491965/100) ∧
    99998854/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
      line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
    1-145/10^57 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
      line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250} :=
  ⟨mean lo hi, narrow lo hi, wide lo hi⟩

end EdenForty.V5Windows
#check EdenForty.V5Windows.million
#check EdenForty.V5Windows.separate_tails
#check EdenForty.V5Windows.separate_windows
#print axioms EdenForty.V5Windows.mean_high
#print axioms EdenForty.V5Windows.early395
#print axioms EdenForty.V5Windows.early389
#print axioms EdenForty.V5Windows.late418
#print axioms EdenForty.V5Windows.late425
#print axioms EdenForty.V5Windows.mean
#print axioms EdenForty.V5Windows.narrow
#print axioms EdenForty.V5Windows.wide
#print axioms EdenForty.V5Windows.million
#print axioms EdenForty.V5Windows.separate_tails
#print axioms EdenForty.V5Windows.separate_windows
