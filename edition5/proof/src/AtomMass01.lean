import Position01
import Abstract40

/-! Each physical step costs at most n in ℓ¹ and each signed atom carries one mark.
The bound passes to any normalized exterior mixture. -/

noncomputable section
namespace EdenForty
open Finset
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 12000

private theorem pos01_triple (a : Atm) (t : ℤ) :
    |pos01 a t 0| + |pos01 a t 1| + |pos01 a t 2| ≤
      1 + (if source01 a = t then 1 else 0) := by
  rcases a with _ | ⟨x,s⟩
  · have e : |pos01 none t 0| + |pos01 none t 1| + |pos01 none t 2| = 1 := by
      norm_num [pos01]
    rw [e]
    split <;> norm_num
  by_cases h : x = t
  · subst x
    fin_cases s <;> norm_num [pos01, source01]
  · have low : |pos01 (some (x,s)) t 0| ≤ 1 := by
      rw [pos01_step]
      split <;> norm_num
    have e1 : pos01 (some (x,s)) t 1 = 0 := by simp [pos01, h]
    have e2 : pos01 (some (x,s)) t 2 = 0 := by simp [pos01, h]
    rw [e1, e2, abs_zero, add_zero, add_zero]
    refine low.trans ?_
    split <;> norm_num

private theorem atom01_partial (a : Atm) (lo : ℤ) (n : ℕ) :
    ∑ i ∈ range (3*n), |pos01 a (lo + ((i/3 : ℕ) : ℤ)) (i%3)| ≤
      (n : ℤ) + (if source01 a < lo + n then 1 else 0) := by
  induction n with
  | zero =>
    rw [Nat.mul_zero, sum_range_zero]
    split <;> norm_num
  | succ n ih =>
    rw [Nat.mul_succ, sum_range_succ, sum_range_succ, sum_range_succ,
      show (3*n+2)/3 = n by omega, show (3*n+2)%3 = 2 by omega,
      show (3*n+1)/3 = n by omega, show (3*n+1)%3 = 1 by omega,
      show 3*n/3 = n by omega, show 3*n%3 = 0 by omega]
    have h := pos01_triple a (lo+n)
    split_ifs at * <;> omega

theorem atom01_abs_sum (a : Atm) (lo : ℤ) (n : ℕ) :
    ∑ i ∈ range (3*n), |pos01 a (lo + ((i/3 : ℕ) : ℤ)) (i%3)| ≤ (n : ℤ)+1 := by
  refine (atom01_partial a lo n).trans ?_
  split <;> omega

private theorem mixture01_abs_sum (w : Weights) (I : Finset ℕ) (f : ℕ → Atm → ℝ) (B : ℝ)
    (nonneg : ∀ p ∈ w, 0 ≤ p.1) (bound : ∀ a, ∑ i ∈ I, |f i a| ≤ B) :
    ∑ i ∈ I, |act w (f i)| ≤ act w (fun _ ↦ B) := by
  induction w with
  | nil => simp [act]
  | cons p w ih =>
    have hp := nonneg p (List.mem_cons_self ..)
    have rest := ih (fun t ht ↦ nonneg t (List.mem_cons_of_mem _ ht))
    have e (F : Atm → ℝ) : act (p :: w) F = p.1 * F (some p.2) + act w F := by
      simp only [act, List.map_cons, List.sum_cons]
    simp_rw [e]
    calc
      _ ≤ ∑ i ∈ I, (p.1 * |f i (some p.2)| + |act w (f i)|) := by
        apply sum_le_sum
        intro i _
        simpa only [abs_mul, abs_of_nonneg hp] using
          abs_add_le (p.1 * f i (some p.2)) (act w (f i))
      _ ≤ _ := by
        rw [sum_add_distrib, ← mul_sum]
        exact add_le_add (mul_le_mul_of_nonneg_left (bound _) hp) rest

theorem view01_abs_sum (q : View) (lo : ℤ) (n : ℕ) :
    ∑ i ∈ range (3*n),
      |view g01 (fun a ↦ (pos01 a (lo + ((i/3 : ℕ) : ℤ)) (i%3) : ℝ)) q| ≤
      (n : ℝ)+1 := by
  let f : ℕ → Atm → ℝ := fun i a ↦ (pos01 a (lo + ((i/3 : ℕ) : ℤ)) (i%3) : ℝ)
  have b (a : Atm) : ∑ i ∈ range (3*n), |f i a| ≤ (n : ℝ)+1 := by
    unfold f
    exact_mod_cast atom01_abs_sum a lo n
  rcases q with _ | ⟨i,x⟩
  · exact b none
  · have h := mixture01_abs_sum (g01 i x) _ f _ (growth01.positive i x) b
    rw [Mixture.act_const growth01] at h
    exact h

end EdenForty

#print axioms EdenForty.atom01_abs_sum
#print axioms EdenForty.view01_abs_sum
