import PriceBatch
import Mathlib.Data.Int.Lemmas

/-! A product of integer polynomials is a batch of shifted inner products.
The low part can have either sign. Nearest-integer division handles the borrow. -/
namespace EdenPrice
open EdenFitted
set_option autoImplicit false
set_option maxHeartbeats 2500000

def radix : ℤ := 2^256

theorem radix_pos : 1 < radix := by decide

theorem series_cut (d n : ℕ) (f : ℕ → ℤ) :
    series (d+n) f = series d f + radix^d * series n (fun i ↦ f (d+i)) := by
  unfold series radix
  rw [Finset.sum_range_add,Finset.mul_sum]
  refine congrArg (fun z ↦ _ + z) (Finset.sum_congr rfl fun i _ ↦ ?_)
  rw [Nat.mul_add,pow_add,pow_mul]
  ring

theorem series_abs (n : ℕ) (f : ℕ → ℤ) (M : ℤ) (hm : 0 ≤ M)
    (h : ∀ i < n, |f i| ≤ M) :
    |series n f| * (radix-1) ≤ M*radix^n := by
  induction n with
  | zero => simpa [series] using hm
  | succ n ih =>
    have hb := radix_pos
    have hpos : 0 < radix := by omega
    have hn := ih fun i hi ↦ h i (by omega)
    have g : series 1 (fun i ↦ f (n+i)) = f n := by simp [series]
    rw [series_cut n 1,g]
    calc
      _ ≤ (|series n f| + |radix^n*f n|) * (radix-1) :=
        mul_le_mul_of_nonneg_right (abs_add_le _ _) (by omega)
      _ ≤ M * radix^n + radix^n * M * (radix-1) := by
        rw [add_mul,abs_mul,abs_of_pos (pow_pos hpos n)]
        exact add_le_add hn (mul_le_mul_of_nonneg_right
          (mul_le_mul_of_nonneg_left (h n (by omega)) (pow_pos hpos n).le) (by omega))
      _ = _ := by rw [pow_succ]; ring

theorem balanced_div (a q b : ℤ) (h : 2*|a| < b) :
    (a+b*q+b/2)/b=q := by
  have u := abs_nonneg a
  have v := le_abs_self a
  have w := neg_le_abs a
  have hb : 0 < b := by omega
  have z : 0 ≤ a+b/2 := by omega
  have p : a+b/2 < |b| := by rw [abs_of_pos hb]; omega
  rw [add_right_comm,Int.add_mul_ediv_left _ _ hb.ne',Int.ediv_eq_zero_of_lt_abs z p,zero_add]

/-- The offset of each signal is at most the total number of dropped lanes. -/
theorem shift_product {ι : Type} (I : Finset ι) (n K : ℕ) (a : ι → ℤ)
    (d : ι → ℕ) (f : ι → ℕ → ℤ) (M : ℤ) (hm : 0 ≤ M)
    (hd : ∀ i ∈ I, d i ≤ K)
    (hf : ∀ i ∈ I, ∀ t < d i, |f i t| ≤ M)
    (small : 2*(∑ i ∈ I, |a i| * M) < radix-1) :
    ((∑ i ∈ I, a i * radix^(K-d i) * series (d i+n) (f i)) + radix^K/2) /
       radix^K = series n (fun t ↦ ∑ i ∈ I, a i * f i (d i+t)) := by
  have hp : 0 < radix := lt_trans (by decide) radix_pos
  have hR : 0 < radix-1 := sub_pos.mpr radix_pos
  let rem (i : ι) := a i * radix^(K-d i) * series (d i) (f i)
  have he :
      (∑ i ∈ I, a i * radix^(K-d i) * series (d i+n) (f i)) =
      (∑ i ∈ I, rem i) + radix^K * series n (fun t ↦ ∑ i ∈ I, a i * f i (d i+t)) := by
    rw [series_linear n I a (fun t i ↦ f i (d i+t)), Finset.mul_sum, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    change _ = a i * radix^(K-d i) * series (d i) (f i) + _
    rw [series_cut,mul_add]
    have ne : radix^(K-d i) * radix^(d i) = radix^K := by
      rw [← pow_add,Nat.sub_add_cancel (hd i hi)]
    exact congrArg (fun v ↦ a i * radix^(K-d i) * series (d i) (f i) + v)
      (by simp only [← mul_assoc]; rw [mul_assoc (a i) _ (radix^(d i)),ne]; ring)
  rw [he]
  apply balanced_div
  apply lt_of_mul_lt_mul_right _ hR.le
  have hs : |∑ i ∈ I, rem i| * (radix-1) ≤ (∑ i ∈ I, |a i| * M) * radix^K := by
    refine le_trans (mul_le_mul_of_nonneg_right
      (Finset.abs_sum_le_sum_abs rem I) hR.le) ?_
    rw [Finset.sum_mul, Finset.sum_mul]
    refine Finset.sum_le_sum fun i hi ↦ ?_
    unfold rem
    rw [abs_mul,abs_mul,abs_of_pos (pow_pos hp _),mul_assoc]
    have hle := series_abs (d i) (f i) M hm (hf i hi)
    calc
      _ ≤ |a i| * radix^(K-d i) * (M * radix^(d i)) :=
        mul_le_mul_of_nonneg_left hle (mul_nonneg (abs_nonneg _) (pow_pos hp _).le)
      _ = |a i| * M * (radix^(K-d i)*radix^(d i)) := by ring
      _ = _ := by rw [← pow_add,Nat.sub_add_cancel (hd i hi)]
  calc
    _ = 2*(|∑ i ∈ I, rem i| * (radix-1)) := by ring
    _ ≤ 2*((∑ i ∈ I, |a i| * M) * radix^K) :=
      mul_le_mul_of_nonneg_left hs (by decide)
    _ < _ := by
      rw [← mul_assoc,mul_comm (radix^K)]
      exact mul_lt_mul_of_pos_right small (pow_pos hp K)

end EdenPrice
#print axioms EdenPrice.shift_product
