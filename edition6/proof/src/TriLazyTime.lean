import TriLazyStep
import TriLazyCenter

/-! One physical step at spatial scale seven is covered by 172 lazy steps
and a deterministic error with harmonic growth. -/
noncomputable section
namespace EdenTri.LazyHeat
open Finset
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 18000

def elapsed (n : ℕ) := 172*(n+1)
def harmonic (n : ℕ) : ℝ := ∑ k ∈ range n, 1/((k:ℝ)+1)

theorem temporal (m : ℕ) (x : ℤ) :
    pulse m x ≤ pulse (m+1) x + (1/((m:ℝ)+1))/2 := by
  have l := (abs_le.mp (gradient m (x-1))).2
  have r := (abs_le.mp (gradient m x)).1
  rw [sub_add_cancel] at l
  rw [pulse_next]
  linarith only [l,r]

theorem advance (m : ℕ) (x : ℤ) (k : ℕ) :
    pulse m x ≤ pulse (m+k) x + (k:ℝ)*(1/(m+1))/2 ∧
    shape m x + (k:ℝ)/2*pulse m x ≤
      shape (m+k) x + (k:ℝ)*(k-1)/8*(1/(m+1)) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [← Nat.add_assoc,Nat.cast_succ,evolve]
    have w := temporal (m+k) x
    have v : 1/((m:ℝ)+k+1) ≤ 1/(m+1) :=
      one_div_le_one_div_of_le (by positivity) (by linarith only [Nat.cast_nonneg (α:=ℝ) k])
    rw [Nat.cast_add] at w
    exact ⟨by linarith only [w,v,ih.1],by linarith only [ih.1,ih.2]⟩

theorem error (n : ℕ) :
    (9095:ℝ) * (1/(elapsed n+1:ℝ)) ≤ 53*(1/(n+1:ℝ)) := by
  rw [← mul_div_assoc,← mul_div_assoc,div_le_div_iff₀ (by positivity) (by positivity),elapsed]
  push_cast
  linarith only [Nat.cast_nonneg (α:=ℝ) n]

theorem transfer {p : ℤ → ℝ} (h : StencilLaw p) (fit : 49*variance p ≤ 86)
    (n : ℕ) (x : ℤ) :
    (∑ z ∈ stencil, p z*shape (elapsed n) (x+7*z)) ≤
      shape (elapsed (n+1)) x + 53*(1/(n+1:ℝ)) := by
  have a := spatial h (elapsed n) x
  have b := (advance (elapsed n) x 172).2
  rw [show elapsed n + 172 = elapsed (n+1) by unfold elapsed; omega] at b
  have pos : 0≤limit (elapsed n) x := add_nonneg (pulse_pos _ _) (by positivity)
  have c := mul_le_mul_of_nonneg_right fit pos
  have d := error n
  have e : (0:ℝ) ≤ 1/(elapsed n+1:ℝ) := by positivity
  unfold limit at a c
  rw [← mul_one_div] at a c
  norm_num only [Nat.cast_ofNat] at b
  linarith only [a,b,c,d,e]

theorem harmonic_mono {n m : ℕ} (h : n≤m) : harmonic n ≤ harmonic m :=
  sum_le_sum_of_subset_of_nonneg (range_mono h) (fun _ _ _ ↦ by positivity)

theorem harmonic_bound (k : ℕ) : harmonic (2^k) ≤ k+1 := by
  induction k with
  | zero => norm_num [harmonic]
  | succ k ih =>
    have part : (∑ j ∈ range (2^k), (1:ℝ)/(((2^k+j:ℕ):ℝ)+1)) ≤
        ∑ _j ∈ range (2^k:ℕ), (1:ℝ)/(2:ℝ)^k := by
      apply sum_le_sum
      intro j _
      apply one_div_le_one_div_of_le (by positivity)
      push_cast
      linarith only [Nat.cast_nonneg (α:=ℝ) j]
    rw [sum_const,card_range,nsmul_eq_mul] at part
    push_cast at part
    rw [mul_one_div,div_self (by positivity)] at part
    rw [harmonic,pow_succ,Nat.mul_two,sum_range_add,Nat.cast_succ]
    unfold harmonic at ih
    refine add_le_add ih ?_
    push_cast
    exact part

end EdenTri.LazyHeat
#print axioms EdenTri.LazyHeat.advance
#print axioms EdenTri.LazyHeat.transfer
#print axioms EdenTri.LazyHeat.harmonic_bound
