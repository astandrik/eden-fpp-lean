import QScan

/-! Extra drift from the equal-peak test. We keep the original rates and
integer tables fixed. A strict jump of the maximum creates a gap between
the masses of the two overlapping windows. -/
noncomputable section
namespace EdenPeak
open Quinn EdenLower EdenLong
set_option maxHeartbeats 1800000

def newRate : ℝ := test - 42 / (2 * capSum)

theorem newRate_eq : newRate = 4321247915177881 / 3147649367500000 := by
  norm_num [newRate, test, capSum]

theorem newRate_pos : 0 < newRate := by rw [newRate_eq]; norm_num

theorem single_gap {x y : ℤ} (h : x < y) :
    (100:ℝ) * ((100/59:ℝ)^x) ≤ 59 * ((100/59:ℝ)^y) := by
  have b := zpow_le_zpow_right₀ (by norm_num : (1:ℝ) ≤ 100/59)
    (show x + 1 ≤ y by omega)
  rw [zpow_add₀ (by norm_num), zpow_one] at b
  linarith only [b]

variable {ι : Type} [AddCommGroup ι] (u : ι)

/-- The right side equals the strong bound if both peaks agree.
If one peak is higher, the smaller weight is at most 59/100 of the larger one. -/
def allowance (h : Profile ι) (i : ι) : ℝ :=
  28 * weight u h 12 i - 35 * weight u h 11 i - 35 * weight u h 11 (i+u)

theorem local_allowance (h : Profile ι) (i : ι) (c : ℝ)
    (regular : c ≤ -28) (tie : gap u h 5 i = 0 → c ≤ -42) :
    c * weight u h 12 i ≤ allowance u h i := by
  have bigger := weight_unite u h 10 i
  have hx : weight u h 11 i = (100/59:ℝ)^top u h 5 i := weight_top u h 5 i
  have hy : weight u h 11 (i+u) = (100/59:ℝ)^top u h 5 (i+u) := weight_top u h 5 (i+u)
  have nn := weight_nonneg u h 12 i
  have step := mul_le_mul_of_nonneg_right regular nn
  unfold allowance
  rcases lt_trichotomy (top u h 5 i) (top u h 5 (i+u)) with lt|eq|gt
  · have less := single_gap lt
    rw [← hx, ← hy] at less
    have le : weight u h 11 (i+u) ≤ weight u h 12 i := bigger.symm ▸ le_max_right _ _
    linarith only [step, nn, le, less]
  · have z : gap u h 5 i = 0 := by simp [gap, eq]
    have t := mul_le_mul_of_nonneg_right (tie z) nn
    have x : weight u h 11 i ≤ weight u h 12 i := bigger.symm ▸ le_max_left _ _
    have y : weight u h 11 (i+u) ≤ weight u h 12 i := bigger.symm ▸ le_max_right _ _
    linarith only [t, x, y]
  · have less := single_gap gt
    rw [← hy, ← hx] at less
    have le : weight u h 11 i ≤ weight u h 12 i := bigger.symm ▸ le_max_left _ _
    linarith only [step, nn, le, less]

variable [Fintype ι]

theorem allowance_mass (h : Profile ι) :
    (∑ i, allowance u h i) =
      28 * mass (weight u h) 12 - 70 * mass (weight u h) 11 := by
  simp only [allowance, mass, Finset.sum_sub_distrib, ← Finset.mul_sum]
  have e : (∑ i, weight u h 11 (i+u)) = ∑ i, weight u h 11 i :=
    Equiv.sum_comp (Equiv.addRight u) _
  rw [e]
  ring

/-- Only the largest positive coefficient, at width six, needs the sharper mass estimate. -/
theorem improved_cap (g : Tables) (hg : Bounds g) (h : Profile ι) :
    V u g h ≤ capSum * mass (weight u h) 12 -
      2 * 74954557419 * (mass (weight u h) 12 - mass (weight u h) 11) := by
  let S := mass (weight u h)
  have mono : Monotone S := by
    refine monotone_nat_of_le_succ (fun k ↦ ?_)
    apply Finset.sum_le_sum
    intro i _
    simpa only [sub_add_cancel] using
      (le_trans (weight_inside u h k (i-u)) (min_le_right ..))
  have small : S 6 ≤ S 10 := mono (by decide)
  have c : S 12 + S 10 ≤ 2 * S 11 :=
    concave (Equiv.addRight u) (weight u h) (weight_unite u h) (weight_inside u h) 10
  have est (k : ℕ) (hk : k < 6) :
      ∑ i, contribution u g h k i ≤ hi k * S (6+k) := by
    rw [show S (6+k) = ∑ i, weight u h (6+k) i from rfl,Finset.mul_sum]
    exact Finset.sum_le_sum fun i _ =>
      mul_le_mul_of_nonneg_right (hg k hk _ (good_code ..)).2 (weight_nonneg ..)
  have other (k : ℕ) (hk : k < 6) :
      ∑ i, contribution u g h k i ≤ hi k * S 12 :=
    (est k hk).trans (mul_le_mul_of_nonneg_left (mono (by omega)) (signs k hk).1)
  have init := est 0 (by decide)
  rw [show hi 0 = 74954557419 by norm_num [hi, upperZ]] at init
  have b : ∑ k ∈ Finset.range 6, ∑ i, contribution u g h k i ≤
      ∑ k ∈ Finset.range 6, (hi k * S 12 -
        (if k = 0 then 2 * 74954557419 * (S 12 - S 11) else 0)) := by
    apply Finset.sum_le_sum
    intro k hk
    by_cases hz : k = 0
    · subst k
      rw [if_pos rfl,show hi 0 = 74954557419 by norm_num [hi,upperZ]]
      linarith only [init,small,c]
    · rw [if_neg hz,sub_zero]
      exact other k (Finset.mem_range.mp hk)
  rw [Finset.sum_sub_distrib,← Finset.sum_mul, margins.2] at b
  simpa only [V, S, Finset.sum_ite_eq', show 0 ∈ Finset.range 6 by decide, if_true] using b

theorem reserve (g : Tables) (hg : Bounds g) (h : Profile ι) (L : ℝ)
    (localSum : 2 * (L - test * V u g h) ≤ ∑ i, allowance u h i) :
    L ≤ newRate * V u g h := by
  rw [allowance_mass] at localSum
  have b := improved_cap u g hg h
  have le : mass (weight u h) 11 ≤ mass (weight u h) 12 := by
    apply Finset.sum_le_sum
    intro i _
    have hv := weight_unite u h 10 i
    exact hv.symm ▸ le_max_left _ _
  unfold newRate capSum at *
  linarith only [b,le,localSum]

end EdenPeak
end
#print axioms EdenPeak.local_allowance
#print axioms EdenPeak.improved_cap
#print axioms EdenPeak.reserve
