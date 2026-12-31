import Q7RawCanonical

/-! Exact extraction of the first-face polynomial. Its signed lanes are
padded before a right shift. The 132-lane bound is independent of d. -/
namespace EdenQuad.Raw
open Paid Finset
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 3000000
set_option exponentiation.threshold 300000

theorem narrow_head (n : ℕ) (f : ℕ → ℤ) :
    narrow (n+1) f = f 0 + (2:ℤ)^384*narrow n (fun j ↦ f (j+1)) := by
  unfold narrow
  rw [sum_range_succ',mul_sum]
  simp only [Nat.mul_zero,pow_zero,mul_one]
  rw [add_comm]
  congr 1
  apply sum_congr rfl
  intro i _
  rw [Nat.mul_succ,pow_add]
  ring

theorem narrow_add (n : ℕ) (f g : ℕ → ℤ) :
    narrow n (fun i ↦ f i + g i) = narrow n f + narrow n g := by
  simp [narrow,add_mul,sum_add_distrib]

theorem narrow_sub (n : ℕ) (f g : ℕ → ℤ) :
    narrow n (fun i ↦ f i - g i) = narrow n f - narrow n g := by
  simp [narrow,sub_mul,sum_sub_distrib]

theorem narrow_scale (n : ℕ) (c : ℤ) (f : ℕ → ℤ) :
    narrow n (fun i ↦ c*f i) = c*narrow n f := by
  simp [narrow,mul_assoc,mul_sum]

theorem narrow_zero (n : ℕ) : narrow n (fun _ ↦ 0) = 0 := by simp [narrow]

theorem narrow_move (m : ℕ) (f : ℕ → ℤ) (le : m≤16) :
    advance (narrow 60 f) m =
      narrow 132 (fun k ↦ if 4*m ≤ k ∧ k < 4*m+60 then f (k-4*m) else 0) := by
  have e : ((1 <<< (1536*m) : ℕ):ℤ) = 2^(384*(4*m)) := by
    rw [Nat.shiftLeft_eq,one_mul,Int.natCast_pow,show 1536*m=384*(4*m) by omega]
    rfl
  let a := (range 132).filter (fun k ↦ 4*m ≤ k ∧ k<4*m+60)
  have eq : advance (narrow 60 f) m =
      ∑ k ∈ a, f (k-4*m) * (2:ℤ)^(384*k) := by
    rw [advance,e,narrow,sum_mul]
    refine sum_bij (fun i _ ↦ 4*m+i) ?_ ?_ ?_ ?_
    · intro i hi
      simp only [a,mem_filter,mem_range] at *
      omega
    · exact fun _ _ _ _ h ↦ Nat.add_left_cancel h
    · intro j hj
      refine ⟨j-4*m,?_,?_⟩ <;> simp only [a,mem_filter,mem_range] at * <;> omega
    · intro i _
      rw [Nat.add_sub_cancel_left,Nat.mul_add,pow_add]
      ring
  rw [eq,narrow]
  unfold a
  rw [sum_filter]
  simp only [ite_mul,zero_mul]

theorem pad_exact : (pad:ℤ) = narrow 132 (fun _ ↦ 2^376) := by
  have eq (n : ℕ) : (2:ℤ)^(384*n) - 1 = narrow n (fun _ ↦ 1) * (2^384 - 1) := by
    induction n with
    | zero => simp [narrow]
    | succ n ih =>
      rw [narrow_head,Nat.mul_succ,pow_add]
      calc
        _ = ((2:ℤ)^(384*n) - 1)*2^384 + (2^384-1) := by ring
        _ = _ := by rw [ih]; ring
  have val : (((2^(384*132)-1)/(2^384-1):ℕ):ℤ) = narrow 132 (fun _ ↦ 1) := by
    rw [Int.natCast_ediv,Int.ofNat_sub (by exact Nat.one_le_two_pow),Int.ofNat_sub (by decide),
      Int.natCast_pow,Int.natCast_pow]
    simp only [Nat.cast_ofNat,Nat.cast_one]
    rw [eq,Int.mul_ediv_cancel _ (by decide)]
  rw [pad,Int.natCast_mul,val,mul_comm]
  simpa only [mul_one,Int.natCast_pow,Nat.cast_ofNat] using
    (narrow_scale 132 (2^376) (fun _ ↦ 1)).symm

theorem narrow_pos (n : ℕ) (f : ℕ → ℤ) (h : ∀ i<n, 0 ≤ f i) :
    0 ≤ narrow n f := by
  unfold narrow
  exact sum_nonneg fun i hi ↦ mul_nonneg (h i (mem_range.mp hi)) (by positivity)

theorem read_slot (n : ℕ) (f : ℕ → ℤ) (h : ∀ i<n, 0 ≤ f i ∧ f i < 2^384)
    (k : ℕ) (lt : k<n) :
    ((narrow n f).toNat >>> (384*k)) % 2^384 = (f k).toNat := by
  induction n generalizing f k with
  | zero => omega
  | succ n ih =>
    have lo := h 0 (by omega)
    have hi : (f 0).toNat < 2^384 := by omega
    have tail (i : ℕ) (q : i<n) := h (i+1) (by omega)
    have non := narrow_pos n (fun i ↦ f (i+1)) (fun i hi ↦ (tail i hi).1)
    rw [narrow_head,Int.toNat_add lo.1 (mul_nonneg (by decide) non),
      Int.toNat_mul (by decide) non,show ((2:ℤ)^384).toNat = 2^384 by decide,
      Nat.shiftRight_eq_div_pow]
    cases k with
    | zero =>
      rw [Nat.mul_zero,pow_zero,Nat.div_one,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hi]
    | succ k =>
      rw [Nat.mul_succ,pow_add,mul_comm (2^(384*k)),← Nat.div_div_eq_div_mul,
        Nat.add_mul_div_left _ _ (by decide),Nat.div_eq_of_lt hi,Nat.zero_add,
        ← Nat.shiftRight_eq_div_pow]
      exact ih _ tail k (by omega)

theorem signed_slot (f : ℕ → ℤ) (h : ∀ i<132, |f i| < 2^376)
    (k : ℕ) (lt : k<132) :
    slot (narrow 132 f + pad).toNat k = f k := by
  let g := fun i ↦ f i + 2^376
  have bounded (i : ℕ) (hi : i<132) : 0 ≤ g i ∧ g i < 2^384 := by
    have q := abs_lt.mp (h i hi)
    unfold g
    omega
  rw [slot,pad_exact,← narrow_add,Nat.and_two_pow_sub_one_eq_mod,
    read_slot _ g bounded k lt,Int.toNat_of_nonneg (bounded k lt).1]
  exact add_sub_cancel_right _ _

end EdenQuad.Raw
#print axioms EdenQuad.Raw.narrow_move
#print axioms EdenQuad.Raw.signed_slot
