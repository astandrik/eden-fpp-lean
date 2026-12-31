import Series

/-! Kronecker substitution for shifted laws. Each base-L lane is indexed by
s + 154 t. Positions 23 through 130 give the 108 required shifts. The 23 padding
positions on either side guarantee separation of adjacent profiles. -/
namespace EdenQuad.GridFee
open Finset
set_option autoImplicit false
set_option maxRecDepth 15000
set_option maxHeartbeats 4500000

abbrev Signal := ℕ → ℤ
abbrev Family := ℕ → ℕ → ℤ
def radix : ℤ := 2^256
def encode (bits n : ℕ) (a : Signal) : ℤ :=
  (List.range n).foldr (fun i z ↦ a i + (z <<< bits)) 0

theorem encode_eq (bits n : ℕ) (a : Signal) :
    encode bits n a = ∑ i ∈ range n, a i * ((2:ℤ)^bits)^i := by
  induction n generalizing a with
  | zero => simp [encode]
  | succ n ih =>
    rw [sum_range_succ',encode,List.range_succ_eq_map,List.foldr_cons,List.foldr_map]
    change a 0 + (encode bits n (fun i ↦ a (i+1)) <<< bits) = _
    rw [Int.shiftLeft_eq,ih,sum_mul]
    simp only [pow_zero,mul_one,pow_succ,mul_assoc]
    rw [add_comm]

def strip (f : Signal) :=
  ∑ i ∈ range 131, f i * radix^i
def bank (w : Family) (n : ℕ) :=
  ∑ t ∈ range n, (∑ k ∈ range 24, w t k * radix^(23-k)) * radix^(154*t)
def window (w : Family) (f : Signal) (s t : ℕ) :=
  ∑ k ∈ range 24, w t k *
    (if 23-k ≤ s ∧ s-(23-k) < 131 then f (s-(23-k)) else 0)
def plane (n : ℕ) (a : Family) :=
  Series.grid 154 n radix a

theorem shift_sum (k : ℕ) (hk : k ≤ 23) (f : Signal) :
    (∑ i ∈ range 131, f i * radix^(i+(23-k))) =
    ∑ i ∈ range 154,
        (if 23-k ≤ i ∧ i-(23-k) < 131 then f (i-(23-k)) else 0) * radix^i := by
  have h : 154 = (23-k)+131+k := by omega
  rw [h,sum_range_add,sum_range_add]
  have prev : (∑ i ∈ range (23-k),
      (if 23-k ≤ i ∧ i-(23-k) < 131 then f (i-(23-k)) else 0) * radix^i) = 0 := by
    exact sum_eq_zero fun i hi ↦ by
      rw [if_neg (by have := mem_range.mp hi; omega),zero_mul]
  have tail : (∑ i ∈ range k,
      (if 23-k ≤ 23-k+131+i ∧ 23-k+131+i-(23-k) < 131
        then f (23-k+131+i-(23-k)) else 0) * radix^(23-k+131+i)) = 0 := by
    exact sum_eq_zero fun i _ ↦ by rw [if_neg (by omega),zero_mul]
  rw [prev,zero_add,tail,add_zero]
  refine sum_congr rfl fun i hi ↦ ?_
  have u := mem_range.mp hi
  rw [if_pos (by omega),show 23-k+i-(23-k)=i by omega,Nat.add_comm i]

theorem layer (w f : Signal) :
    (∑ k ∈ range 24, w k * radix^(23-k)) * strip f =
      ∑ i ∈ range 154, window (fun _ ↦ w) f i 0 * radix^i := by
  simp only [window,sum_mul]
  rw [sum_comm (s := range 154) (t := range 24)]
  refine sum_congr rfl fun k hk ↦ ?_
  have h := shift_sum k (by have := mem_range.mp hk;omega) f
  rw [mul_assoc]
  conv_lhs =>
    rhs
    rw [strip,mul_sum]
    arg 2
    ext i
    rw [mul_left_comm,← pow_add,Nat.add_comm (23-k)]
  rw [h,mul_sum]
  exact sum_congr rfl fun i _ ↦ by ring

theorem product (w : Family) (f : Signal) (n : ℕ) :
    bank w n * strip f = plane n (window w f) := by
  rw [bank,sum_mul,plane,Series.grid]
  refine sum_congr rfl fun t _ ↦ ?_
  rw [mul_right_comm,layer,sum_mul]
  refine sum_congr rfl fun i _ ↦ ?_
  change window w f i t * radix^i * radix^(154*t) = _
  rw [mul_assoc,← pow_add,Nat.add_comm i]

theorem at_shift (w : Family) (f : Signal) (t s : ℕ) (hs : s < 108) :
    window w f (23+s) t = ∑ k ∈ range 24, w t k * f (s+k) := by
  apply sum_congr rfl
  intro i hi
  have g := mem_range.mp hi
  rw [if_pos (by omega),show 23+s-(23-i)=s+i by omega]

theorem plane_add (n : ℕ) (a b : Family) :
    plane n a + plane n b = plane n (fun i j ↦ a i j + b i j) :=
  Series.linear 154 n radix a b

theorem plane_sub (n : ℕ) (a b : Family) :
    plane n a - plane n b = plane n (fun i j ↦ a i j - b i j) := by
  simp only [plane,Series.grid,sub_mul,← sum_sub_distrib]

theorem plane_mul (n : ℕ) (a : Family) (k : ℤ) :
    k * plane n a = plane n (fun i j ↦ k * a i j) := by
  simp only [plane,Series.grid,mul_sum,mul_assoc]

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.product
#print axioms EdenQuad.GridFee.at_shift
#print axioms EdenQuad.GridFee.plane_add
#print axioms EdenQuad.GridFee.plane_sub
#print axioms EdenQuad.GridFee.plane_mul
