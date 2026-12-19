import Series

/-! Kronecker substitution for shifted laws. Each base-L lane is indexed by
s + 148 t. Positions 25 through 122 give the 98 required shifts. The 25 padding
positions on either side guarantee separation of adjacent profiles. -/
namespace Signed1184.Poly
open Finset
set_option autoImplicit false
set_option maxRecDepth 15000
set_option maxHeartbeats 4500000

abbrev Signal := ℕ → ℤ
abbrev Family := ℕ → ℕ → ℤ
def radix : ℤ := 2^160
def strip (f : Signal) :=
  ∑ i ∈ range 123, f i * radix^i
def bank (w : Family) (n : ℕ) :=
  ∑ t ∈ range n, (∑ k ∈ range 26, w t k * radix^(25-k)) * radix^(148*t)
def window (w : Family) (f : Signal) (s t : ℕ) :=
  ∑ k ∈ range 26, w t k *
    (if 25-k ≤ s ∧ s-(25-k) < 123 then f (s-(25-k)) else 0)
def plane (n : ℕ) (a : Family) :=
  Series.grid 148 n radix a

theorem shift_sum (k : ℕ) (hk : k ≤ 25) (f : Signal) :
    (∑ i ∈ range 123, f i * radix^(i+(25-k))) =
    ∑ i ∈ range 148,
        (if 25-k ≤ i ∧ i-(25-k) < 123 then f (i-(25-k)) else 0) * radix^i := by
  have h : 148 = (25-k)+123+k := by omega
  rw [h,sum_range_add,sum_range_add]
  have prev : (∑ i ∈ range (25-k),
      (if 25-k ≤ i ∧ i-(25-k) < 123 then f (i-(25-k)) else 0) * radix^i) = 0 := by
    exact sum_eq_zero fun i hi ↦ by
      rw [if_neg (by have := mem_range.mp hi; omega),zero_mul]
  have tail : (∑ i ∈ range k,
      (if 25-k ≤ 25-k+123+i ∧ 25-k+123+i-(25-k) < 123
        then f (25-k+123+i-(25-k)) else 0) * radix^(25-k+123+i)) = 0 := by
    exact sum_eq_zero fun i _ ↦ by rw [if_neg (by omega),zero_mul]
  rw [prev,zero_add,tail,add_zero]
  refine sum_congr rfl fun i hi ↦ ?_
  have u := mem_range.mp hi
  rw [if_pos (by omega),show 25-k+i-(25-k)=i by omega,Nat.add_comm i]

theorem layer (w f : Signal) :
    (∑ k ∈ range 26, w k * radix^(25-k)) * strip f =
      ∑ i ∈ range 148, window (fun _ ↦ w) f i 0 * radix^i := by
  simp only [window,sum_mul]
  rw [sum_comm (s := range 148) (t := range 26)]
  refine sum_congr rfl fun k hk ↦ ?_
  have h := shift_sum k (by have := mem_range.mp hk;omega) f
  rw [mul_assoc]
  conv_lhs =>
    rhs
    rw [strip,mul_sum]
    arg 2
    ext i
    rw [mul_left_comm,← pow_add,Nat.add_comm (25-k)]
  rw [h,mul_sum]
  exact sum_congr rfl fun i _ ↦ by ring

theorem product (w : Family) (f : Signal) (n : ℕ) :
    bank w n * strip f = plane n (window w f) := by
  rw [bank,sum_mul,plane,Series.grid]
  refine sum_congr rfl fun t _ ↦ ?_
  rw [mul_right_comm,layer,sum_mul]
  refine sum_congr rfl fun i _ ↦ ?_
  change window w f i t * radix^i * radix^(148*t) = _
  rw [mul_assoc,← pow_add,Nat.add_comm i]

theorem at_shift (w : Family) (f : Signal) (t s : ℕ) (hs : s < 98) :
    window w f (25+s) t = ∑ k ∈ range 26, w t k * f (s+k) := by
  apply sum_congr rfl
  intro i hi
  have g := mem_range.mp hi
  rw [if_pos (by omega),show 25+s-(25-i)=s+i by omega]

theorem plane_add (n : ℕ) (a b : Family) :
    plane n a + plane n b = plane n (fun i j ↦ a i j + b i j) :=
  Series.linear 148 n radix a b

theorem plane_sub (n : ℕ) (a b : Family) :
    plane n a - plane n b = plane n (fun i j ↦ a i j - b i j) := by
  simp only [plane,Series.grid,sub_mul,← sum_sub_distrib]

theorem plane_mul (n : ℕ) (a : Family) (k : ℤ) :
    k * plane n a = plane n (fun i j ↦ k * a i j) := by
  simp only [plane,Series.grid,mul_sum,mul_assoc]

end Signed1184.Poly
#print axioms Signed1184.Poly.product
#print axioms Signed1184.Poly.at_shift
#print axioms Signed1184.Poly.plane_add
#print axioms Signed1184.Poly.plane_sub
#print axioms Signed1184.Poly.plane_mul
