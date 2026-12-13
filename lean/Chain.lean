import Mathlib
open Finset
noncomputable section

/-! A direct proof of the geometric-kernel ratio estimate on every
finite interval. No assumptions on positive definite matrices are used. -/
namespace EdenChain

def mass (p : ℕ → ℝ) (r : ℝ) (n i : ℕ) :=
  ∑ j ∈ range (n+1), r^(Nat.dist i j)*p j

def left (p : ℕ → ℝ) (r : ℝ) (i : ℕ) :=
  ∑ j ∈ range (i+1), r^(i-j)*p j

theorem step (p : ℕ → ℝ) (r : ℝ) (i : ℕ) :
    left p r (i+1) = p (i+1) + r*left p r i := by
  unfold left
  rw [sum_range_succ, Nat.sub_self, pow_zero,one_mul,mul_sum,add_comm]
  congr 1
  apply sum_congr rfl
  intro j hj
  have v := mem_range.mp hj
  rw [show i+1-j=i-j+1 by omega, pow_succ]
  ring

theorem final_row (p : ℕ → ℝ) (r : ℝ) (n : ℕ) :
    left p r n = mass p r n n := by
  apply sum_congr rfl
  intro j hj
  rw [Nat.dist_eq_sub_of_le_right (show j ≤ n by have := mem_range.mp hj; omega)]

theorem eliminate (p : ℕ → ℝ) (r : ℝ) (n i : ℕ) (hin : i < n) :
    mass p r n i - r * mass p r n (i+1) = (1-r^2)*left p r i := by
  unfold mass left
  rw [mul_sum, ← sum_sub_distrib, mul_sum]
  have sub : range (i+1) ⊆ range (n+1) := range_mono (by omega)
  let f := fun j => r^Nat.dist i j*p j-r*(r^Nat.dist (i+1) j*p j)
  have del : ∑ j ∈ range (i+1), f j = ∑ j ∈ range (n+1), f j := by
    apply sum_subset sub
    intro j _ hj
    have ij : i+1 ≤ j := le_of_not_gt (fun h => hj (mem_range.mpr h))
    unfold f
    rw [Nat.dist_eq_sub_of_le (by omega : i ≤ j), Nat.dist_eq_sub_of_le ij,
        show j-i = (j-(i+1))+1 by omega, pow_succ]
    ring
  change (∑ j ∈ range (n+1), f j) = _
  rw [← del]
  apply sum_congr rfl
  intro j hj
  have ji := mem_range.mp hj
  unfold f
  rw [Nat.dist_eq_sub_of_le_right (by omega : j ≤ i),
      Nat.dist_eq_sub_of_le_right (by omega : j ≤ i+1),
      show i+1-j=i-j+1 by omega,pow_succ]
  ring

theorem link (r x y a : ℝ) (hr : 0 ≤ r) (ht : r < 1) (hx : 0 < x)
    (hy : 0 < y) (rel : x-r*y=(1-r^2)*a) :
    a/x-r*a/y ≤ (1-r)/(1+r) := by
  have nz : 0 < 1+r := by linarith
  have id :
      ((1-r)/(1+r)-(a/x-r*a/y))*((1-r^2)*x*y) = r*(x-y)^2 := by
    rw [show 1-r^2=(1-r)*(1+r) by ring] at rel ⊢
    field_simp
    linarith only [congrArg (fun z : ℝ => z*x) rel, congrArg (fun z : ℝ => z*y) rel,
      congrArg (fun z : ℝ => z*r*x) rel, congrArg (fun z : ℝ => z*r*y) rel]
  have pos : 0 < (1-r^2)*x*y := by
    have pos1 : 0 < 1-r^2 := by nlinarith
    positivity
  exact sub_nonneg.mp (nonneg_of_mul_nonneg_left (le_trans (mul_nonneg hr (sq_nonneg _)) id.ge) pos)

theorem telescope (p B : ℕ → ℝ) (r : ℝ) (n : ℕ) :
    (∑ i ∈ range (n+1), p i / B i) =
    left p r n / B n + ∑ i ∈ range n, (left p r i/B i - r*left p r i/B (i+1)) := by
  induction n with
  | zero => simp [left]
  | succ n ih =>
    rw [sum_range_succ,ih,sum_range_succ,step]
    ring

theorem geometric (p : ℕ → ℝ) (r : ℝ) (n : ℕ) (hr : 0 < r) (ht : r < 1)
    (hp : ∀ i, 0 ≤ p i) (has : ∃ j ≤ n, 0 < p j) :
    (∑ i ∈ range (n+1), p i/mass p r n i) ≤ 1+n*((1-r)/(1+r)) := by
  obtain ⟨j,hj,hpos⟩ := has
  have pos (i : ℕ) : 0 < mass p r n i := by
    unfold mass
    apply sum_pos'
    · exact fun k _ => mul_nonneg (pow_nonneg hr.le _) (hp k)
    · exact ⟨j,mem_range.mpr (by omega),mul_pos (pow_pos hr _) hpos⟩
  rw [telescope p (mass p r n) r n, final_row, div_self (pos n).ne']
  have m := Finset.sum_le_sum (s:=range n)
    (fun i hi => link _ _ _ _ hr.le ht (pos i) (pos (i+1))
      (eliminate p r n i (mem_range.mp hi)))
  simpa only [sum_const,card_range,nsmul_eq_mul] using add_le_add_right m (1:ℝ)

/-- The companion estimate used for the upper bound on the mean.
Completing a square removes the need to invert the kernel. -/
theorem energy (p : ℕ → ℝ) (r : ℝ) (n : ℕ) (hr : 0 < r) (ht : r < 1)
    (hp : ∀ i, 0 ≤ p i) (has : ∃ j ≤ n, 0 < p j) :
    (∑ i ∈ range (n+1), p i)^2 / (1+n*((1-r)/(1+r))) ≤
      ∑ i ∈ range (n+1), p i * mass p r n i := by
  let W : ℝ := 1+n*((1-r)/(1+r))
  let P := ∑ i ∈ range (n+1), p i
  have hw : 0 < W := by
    have j := sub_pos.mpr ht
    unfold W
    positivity
  have cap := geometric p r n hr ht hp has
  obtain ⟨j,hj,hpos⟩ := has
  have pos (i : ℕ) : 0 < mass p r n i := by
    unfold mass
    apply sum_pos'
    · exact fun k _ => mul_nonneg (pow_nonneg hr.le _) (hp k)
    · exact ⟨j,mem_range.mpr (by omega),mul_pos (pow_pos hr _) hpos⟩
  let a := P/W
  have term (i : ℕ) :
      2*a*p i - a^2*(p i/mass p r n i) ≤ p i * mass p r n i := by
    have e := mul_nonneg (hp i) (sq_nonneg (mass p r n i-a))
    have den := pos i
    field_simp
    linarith only [e]
  have low := Finset.sum_le_sum (s:=range (n+1)) (fun i _ => term i)
  rw [sum_sub_distrib,← mul_sum,← mul_sum] at low
  have key : 2*a*P-a^2*W=P^2/W := by
    unfold a
    field_simp
    ring
  change P^2/W ≤ _
  rw [← key]
  exact (sub_le_sub_left (mul_le_mul_of_nonneg_left cap (sq_nonneg a)) _).trans low

end EdenChain
end
