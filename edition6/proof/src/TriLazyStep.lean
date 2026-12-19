import TriLazyRadius

/-! A uniform second-difference estimate for all 19 physical steps,
in the integer coordinate multiplied by seven. -/
noncomputable section
namespace EdenTri.LazyHeat
open Finset
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 16000

def limit (m : ℕ) (x : ℤ) := pulse m x + 63/((m:ℝ)+1)
def both (m : ℕ) (x : ℤ) (k : ℕ) := shape m (x+k) + shape m (x-k)

theorem nearby (m : ℕ) (x : ℤ) (k : ℕ) (hk : k≤63) :
    pulse m (x+k) ≤ limit m x ∧ pulse m (x-k) ≤ limit m x := by
  have h : (k:ℝ) ≤ 63 := by exact_mod_cast hk
  have v : pulse m x + (k:ℝ)/(m+1) ≤ limit m x :=
    add_le_add le_rfl (div_le_div_of_nonneg_right h (by positivity))
  exact ⟨(distance m x k).1.trans v,(distance m x k).2.trans v⟩

theorem increments (m : ℕ) (x : ℤ) {k : ℕ} (hk : k≤63) :
    both m x (k+1) - both m x k ≤ 2*(2*(k:ℝ)+1) * limit m x := by
  induction k with
  | zero =>
    have p : pulse m x ≤ limit m x := le_add_of_nonneg_right (by positivity)
    simp only [both,zero_add,Nat.cast_zero,Nat.cast_one,add_zero,sub_zero]
    linarith only [p,second m x]
  | succ k ih =>
    have a := second m (x+(k:ℤ)+1)
    have b := second m (x-(k:ℤ)-1)
    rw [add_sub_cancel_right] at a
    rw [sub_add_cancel] at b
    obtain ⟨l,r⟩ := nearby m x _ hk
    have prev := ih (by omega)
    simp only [both,Nat.cast_succ,← add_assoc,← sub_sub] at prev l r ⊢
    linarith only [a,b,l,r,prev]

theorem pair_nat (m : ℕ) (x : ℤ) {k : ℕ} (hk : k≤63) :
    both m x k ≤ 2*shape m x + 2*(k:ℝ)^2*limit m x := by
  induction k with
  | zero => simp [both,two_mul]
  | succ k ih =>
    rw [Nat.cast_succ]
    linarith only [ih (by omega),increments m x (show k≤63 by omega)]

theorem pair_int (m : ℕ) (x z : ℤ) (lo : -63≤z) (hi : z≤63) :
    shape m (x+z) + shape m (x-z) ≤ 2*shape m x + 2*(z:ℝ)^2*limit m x := by
  have pos (k : ℤ) (h : 0≤k) (b : k≤63) :
      shape m (x+k) + shape m (x-k) ≤ 2*shape m x + 2*(k:ℝ)^2*limit m x := by
    have e := pair_nat m x (show k.toNat≤63 by omega)
    rw [both,Int.toNat_of_nonneg h] at e
    have k0 : (k.toNat:ℝ)=k := by exact_mod_cast (Int.toNat_of_nonneg h)
    rw [k0] at e
    exact e
  by_cases a : 0≤z
  · exact pos z a hi
  have u := pos (-z) (by omega) (by omega)
  rw [sub_neg_eq_add,← sub_eq_add_neg,add_comm (shape m _),Int.cast_neg,neg_sq] at u
  exact u

theorem spatial {p : ℤ → ℝ} (h : StencilLaw p) (m : ℕ) (x : ℤ) :
    (∑ z ∈ stencil, p z * shape m (x+7*z)) ≤
      shape m x + 49*variance p * limit m x := by
  have turn : (∑ z ∈ stencil, p z*shape m (x-7*z)) =
      ∑ z ∈ stencil, p z*shape m (x+7*z) := by
    have neg : ∀ z ∈ stencil, -z ∈ stencil := by
      intro z hz
      unfold stencil at *
      rw [mem_Icc] at *
      omega
    refine sum_bij (fun z _ ↦ -z) neg ?_ ?_ ?_
    · exact fun _ _ _ _ e ↦ neg_injective e
    · exact fun z hz ↦ ⟨-z,neg z hz,neg_neg _⟩
    · intro z hz
      rw [h.symm z hz,mul_neg,sub_eq_add_neg]
  have single (z : ℤ) (hz : z ∈ stencil) :
      p z*shape m (x+7*z)+p z*shape m (x-7*z) ≤
      p z*(2*shape m x)+p z*(z:ℝ)^2*(98*limit m x) := by
    obtain ⟨a,b⟩ := mem_Icc.mp hz
    have e := mul_le_mul_of_nonneg_left
      (pair_int m x (7*z) (by omega) (by omega)) (h.positive z hz)
    push_cast at e
    linarith only [e]
  have y := sum_le_sum single
  rw [sum_add_distrib,turn,sum_add_distrib,← sum_mul,← sum_mul,h.unit] at y
  unfold variance
  linarith only [y]

end EdenTri.LazyHeat
#print axioms EdenTri.LazyHeat.pair_int
#print axioms EdenTri.LazyHeat.spatial
