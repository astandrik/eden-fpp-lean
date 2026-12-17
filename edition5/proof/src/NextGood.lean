import PriceAbs

/-! Converse to EdenFitted.series_nonneg for the original signed packed predicate. -/
namespace EdenPrice.Lanes.NextGood
open EdenFitted
set_option autoImplicit false
set_option maxHeartbeats 1600000
set_option maxRecDepth 16000

private theorem cover_succ (n : ℕ) :
    FittedInt.cover (n+1) = (2:ℕ)^255 - 1 + 2^256 * FittedInt.cover n := by
  have pos : 0 ≤ series n (fun _ ↦ 1) := by
    unfold series
    apply Finset.sum_nonneg
    intro i _
    positivity
  have one : FittedInt.pw (FittedInt.radix - 1) 1 = (2:ℤ)^255 := by decide
  have first : series (n+1) (fun _ ↦ 1) = 1 + (2:ℤ)^256 * series n (fun _ ↦ 1) :=
    packet01_head 256 n (fun _ ↦ 1)
  unfold FittedInt.cover
  rw [one, repeated_series, repeated_series, first, add_mul, one_mul, mul_assoc]
  have nonneg : 0 ≤ (2:ℤ)^255 - 1 := by decide
  have more : 0 ≤ (2:ℤ)^256 := by decide
  rw [Int.toNat_add nonneg (mul_nonneg more (mul_nonneg pos nonneg)),
      Int.toNat_mul more (mul_nonneg pos nonneg)]
  rfl

private theorem good_cons (n : ℕ) (x y : ℤ) (hx : 0 ≤ x) (hx' : x < (2:ℤ)^255)
    (hy : FittedInt.good n y = true) :
    FittedInt.good (n+1) (x + (2:ℤ)^256*y) = true := by
  rw [FittedInt.good, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hy
  rw [FittedInt.good, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  have hy0 := hy.1
  have mag : x.toNat < 2^255 := by omega
  have h : (x+(2:ℤ)^256*y).toNat = x.toNat + 2^256*y.toNat := by
    omega
  refine ⟨add_nonneg hx (mul_nonneg (by decide) hy0), ?_⟩
  have xsmall : x.toNat < 2^256 := by omega
  have msmall : (2:ℕ)^255 - 1 < 2^256 := by decide
  rw [h, cover_succ, and_head _ _ _ _ xsmall msmall,
    Nat.and_two_pow_sub_one_of_lt_two_pow mag, hy.2]

theorem good_of_nonnegative {n : ℕ} (v : ℕ → ℤ)
    (lo : ∀ i<n, 0 ≤ v i) (hi : ∀ i<n, v i < (2:ℤ)^255) :
    FittedInt.good n (series n v) = true := by
  induction n generalizing v with
  | zero =>
    simpa only [show series 0 v = 0 by simp [series]] using
      (show FittedInt.good 0 0 = true by decide)
  | succ n ih =>
    have step : series (n+1) v = v 0 + (2:ℤ)^256 * series n (fun i ↦ v (i+1)) :=
      packet01_head 256 n v
    rw [step]
    exact good_cons n _ _ (lo 0 (by omega)) (hi 0 (by omega))
      (ih (fun i ↦ v (i+1)) (fun i h ↦ lo _ (by omega)) (fun i h ↦ hi _ (by omega)))

theorem relax {n : ℕ} (balance addition : ℕ → ℤ)
    (hbal : ∀ k<n, |balance k| ≤ (2:ℤ)^228)
    (hadd : ∀ k<n, 0 ≤ addition k ∧ addition k ≤ (2:ℤ)^228)
    (test : FittedInt.good n (series n balance - series n addition) = true) :
    FittedInt.good n (series n balance) = true := by
  have decomp : series n balance - series n addition =
      series n (fun i ↦ balance i - addition i) := by
    simp only [series, sub_mul, Finset.sum_sub_distrib]
  rw [decomp] at test
  have small : ∀ i<n, |balance i - addition i| < (2:ℤ)^255 := by
    intro i hi
    have ha := hadd i hi
    have hb := abs_le.mp (hbal i hi)
    rw [abs_lt]
    omega
  have nonneg := series_nonneg _ small test
  apply good_of_nonnegative
  · intro i hi
    exact le_trans (hadd i hi).1 (sub_nonneg.mp (nonneg i hi))
  · intro i hi
    have h := abs_le.mp (hbal i hi)
    omega

end EdenPrice.Lanes.NextGood
#print axioms EdenPrice.Lanes.NextGood.relax
