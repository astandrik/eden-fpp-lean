import TriPolyTransfer

/-! Integer lazy heat kernel and the expected absolute displacement.
All recurrences are finite, including the ratio identity away from the support. -/
noncomputable section
namespace EdenTri.LazyHeat
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 14000

def pulse : ℕ → ℤ → ℝ
  | 0,x => if x=0 then 1 else 0
  | m+1,x => (pulse m (x-1)+2*pulse m x+pulse m (x+1))/4

def shape : ℕ → ℤ → ℝ
  | 0,x => |(x:ℝ)|
  | m+1,x => (shape m (x-1)+2*shape m x+shape m (x+1))/4

theorem pulse_zero (x : ℤ) : pulse 0 x = if x=0 then 1 else 0 := by rfl
theorem shape_zero (x : ℤ) : shape 0 x = |(x:ℝ)| := by rfl
theorem pulse_next (m : ℕ) (x : ℤ) : pulse (m+1) x =
    (pulse m (x-1)+2*pulse m x+pulse m (x+1))/4 := by rfl
theorem shape_next (m : ℕ) (x : ℤ) : shape (m+1) x =
    (shape m (x-1)+2*shape m x+shape m (x+1))/4 := by rfl

theorem pulse_pos (m : ℕ) (x : ℤ) : 0 ≤ pulse m x := by
  induction m generalizing x with
  | zero => rw [pulse_zero]; split <;> norm_num
  | succ m ih =>
    rw [pulse_next]
    have a := ih (x-1)
    have b := ih x
    have c := ih (x+1)
    positivity

theorem pulse_even (m : ℕ) (x : ℤ) : pulse m (-x) = pulse m x := by
  induction m generalizing x with
  | zero => simp only [pulse_zero,neg_eq_zero]
  | succ m ih =>
    rw [pulse_next,pulse_next,show -x-1 = -(x+1) by omega,show -x+1 = -(x-1) by omega,
      ih,ih,ih]
    ring

theorem shape_even (m : ℕ) (x : ℤ) : shape m (-x) = shape m x := by
  induction m generalizing x with
  | zero => rw [shape_zero,shape_zero,Int.cast_neg,abs_neg]
  | succ m ih =>
    rw [shape_next,shape_next,show -x-1 = -(x+1) by omega,show -x+1 = -(x-1) by omega,
      ih,ih,ih]
    ring

theorem ratio (m : ℕ) (x : ℤ) :
    ((m:ℝ)+x+1)*pulse m (x+1) = ((m:ℝ)-x)*pulse m x := by
  induction m generalizing x with
  | zero =>
    by_cases a : x+1=0
    · rw [show x=(-1) by omega]
      norm_num [pulse_zero]
    by_cases b : x=0
    · subst x; norm_num [pulse_zero]
    rw [pulse_zero,pulse_zero,if_neg a,if_neg b,mul_zero,mul_zero]
  | succ m ih =>
    have l := ih (x-1)
    have r := ih (x+1)
    rw [sub_add_cancel,Int.cast_sub,Int.cast_one] at l
    rw [Int.cast_add,Int.cast_one] at r
    rw [pulse_next,pulse_next,add_sub_cancel_right,Nat.cast_succ]
    linear_combination l/4 + ih x/2 + r/4

theorem second (m : ℕ) (x : ℤ) :
    shape m (x+1)-2*shape m x+shape m (x-1) = 2*pulse m x := by
  induction m generalizing x with
  | zero =>
    by_cases h : x=0
    · subst x; norm_num [shape_zero,pulse_zero]
    rw [shape_zero,shape_zero,shape_zero,pulse_zero,if_neg h,
      Int.cast_add,Int.cast_sub,Int.cast_one]
    rcases lt_or_gt_of_ne h with a|a
    · have b : (x:ℝ) ≤ -1 := by exact_mod_cast (show x ≤ -1 by omega)
      rw [abs_of_nonpos (by linarith : (x:ℝ)+1≤0),abs_of_nonpos (by linarith : (x:ℝ)≤0),
        abs_of_nonpos (by linarith : (x:ℝ)-1≤0)]
      ring
    · have b : (1:ℝ) ≤ x := by exact_mod_cast (show 1 ≤ x by omega)
      rw [abs_of_nonneg (by linarith : (0:ℝ)≤x+1),abs_of_nonneg (by linarith : (0:ℝ)≤x),
        abs_of_nonneg (by linarith : (0:ℝ)≤x-1)]
      ring
  | succ m ih =>
    have l := ih (x-1)
    have r := ih (x+1)
    rw [sub_add_cancel] at l
    rw [add_sub_cancel_right] at r
    rw [shape_next,shape_next,shape_next,pulse_next,add_sub_cancel_right,sub_add_cancel]
    linear_combination l/4 + ih x/2 + r/4

theorem evolve (m : ℕ) (x : ℤ) :
    shape (m+1) x = shape m x + pulse m x/2 := by
  rw [shape_next]
  linarith only [second m x]

def slope (m : ℕ) (x : ℤ) := shape m (x+1)-shape m x

theorem upper (m : ℕ) (x : ℤ) : slope m x ≤ 1 := by
  induction m generalizing x with
  | zero =>
    rw [slope,shape_zero,shape_zero,Int.cast_add,Int.cast_one]
    have q := abs_add_le (x:ℝ) 1
    rw [abs_one] at q
    linarith
  | succ m ih =>
    have l := ih (x-1)
    have r := ih (x+1)
    have c := ih x
    unfold slope at l r c ⊢
    rw [sub_add_cancel] at l
    rw [shape_next,shape_next,add_sub_cancel_right]
    linarith only [l,c,r]

end EdenTri.LazyHeat
#print axioms EdenTri.LazyHeat.ratio
#print axioms EdenTri.LazyHeat.second
#print axioms EdenTri.LazyHeat.upper
