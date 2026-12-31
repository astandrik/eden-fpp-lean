import Series

/-! Exact base-2 digit arithmetic independent of either numerical witness. -/
namespace EdenQuad.GridFee
open Finset
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 24000
set_option exponentiation.threshold 25000000

def place (w a n : ℕ) : ℕ := Carry.packed (2^w) n (fun _ ↦ a)

theorem place_size (w a n : ℕ) (h : a < 2^w) : place w a n < 2^(w*n) := by
  induction n with
  | zero => simp [place,Carry.packed]
  | succ n ih =>
    rw [place,Carry.first,Nat.mul_succ,pow_add,Nat.mul_comm (2^(w*n))]
    have e := Nat.mul_le_mul_left (2^w) (Nat.succ_le_of_lt ih)
    rw [Nat.mul_succ] at e
    exact lt_of_lt_of_le (Nat.add_lt_add_right h _ |>.trans_eq (Nat.add_comm _ _)) e

theorem place_sum (w a n : ℕ) :
    (place w a n:ℤ) = ∑ i ∈ range n, (a:ℤ) * ((2:ℤ)^w)^i := by
  simp [place,Carry.packed]

theorem placeNext (w a n : ℕ) :
    place w a (n+1) = place w a n * 2^w + a := by
  rw [place,Carry.first,Nat.mul_comm,Nat.add_comm]
  rfl

def rep (w a n : ℕ) : ℕ :=
  ((a <<< (w*n)) - a) / ((1 <<< w)-1)

theorem rep_eq {w a : ℕ} (hw : 0 < w) (_ha : a < 2^w) (n : ℕ) :
    rep w a n = place w a n := by
  have p : 0 < 2^w - 1 := Nat.sub_pos_of_lt (one_lt_pow₀ (by decide) hw.ne')
  have e : place w a n * (2^w-1) + a = a <<< (w*n) := by
    induction n with
    | zero => simp [place,Carry.packed]
    | succ n ih =>
      rw [placeNext,add_mul,add_assoc]
      have aux : a*(2^w-1)+a = a*2^w := by
        rw [Nat.mul_sub,Nat.mul_one,Nat.sub_add_cancel]
        exact Nat.le_mul_of_pos_right _ (Nat.pow_pos (by decide))
      rw [aux, mul_right_comm (place w a n),← add_mul, ih]
      simp only [Nat.shiftLeft_eq, Nat.mul_succ, pow_add,mul_assoc]
  rw [rep, ← e, Nat.add_sub_cancel,Nat.shiftLeft_eq,one_mul,Nat.mul_div_cancel _ p]

theorem high_bit {p mask w i : ℕ} (hw : 0 < w)
    (hit : p &&& mask = mask) (flag : mask.testBit (w*i + (w-1)) = true) :
    2^(w-1) ≤ ((p >>> (w*i)) % 2^w) := by
  have h := congrArg (fun m ↦ Nat.testBit m (w*i+(w-1))) hit
  rw [Nat.testBit_and,flag,Bool.and_true] at h
  have hh : ((p >>> (w*i)) % 2^w).testBit (w-1) = true := by
    rw [Nat.testBit_mod_two_pow,Nat.testBit_shiftRight]
    simp [h,show w-1<w by omega]
  exact Nat.le_of_not_gt (fun lt ↦ Bool.false_ne_true ((Nat.testBit_lt_two_pow lt).symm.trans hh))

def digit (w v i : ℕ) : ℕ := (v >>> (w*i)) % 2^w

theorem as_digits (w n v : ℕ) (hv : v < 2^(w*n)) :
    v = Carry.packed (2^w) n (digit w v) := by
  induction n generalizing v with
  | zero =>
    simp only [Nat.mul_zero,pow_zero] at hv
    simp [Carry.packed,show v=0 by omega]
  | succ n ih =>
    have hp : 0 < 2^w := by positivity
    have h : v / 2^w < 2^(w*n) := by
      rw [Nat.div_lt_iff_lt_mul hp,← pow_add,← Nat.mul_succ]
      exact hv
    rw [Carry.first]
    have aux : (fun i ↦ digit w v (i+1)) = digit w (v/2^w) := by
      funext i
      simp only [digit,Nat.shiftRight_eq_div_pow, Nat.div_div_eq_div_mul,← pow_add]
      rw [Nat.mul_succ,Nat.add_comm]
    rw [aux,← ih _ h]
    simpa [digit] using (Nat.mod_add_div v (2^w)).symm


theorem place_digit {w a n i : ℕ} (ha : a < 2^w) (hi : i < n) :
    digit w (place w a n) i = a := by
  rw [digit,place,Nat.shiftRight_eq_div_pow,Nat.pow_mul]
  exact Carry.extract (by positivity) (fun _ ↦ a) (fun _ _ ↦ ha) _ hi

theorem rep_bit {w a n i j : ℕ} (hw : 0 < w) (ha : a < 2^w) (hi : i < n) (hj : j < w) :
    (rep w a n).testBit (w*i+j) = a.testBit j := by
  rw [rep_eq hw ha]
  have eq := congrArg (fun x : ℕ ↦ x.testBit j) (place_digit ha hi)
  simp only [digit,Nat.testBit_mod_two_pow,Nat.testBit_shiftRight,decide_eq_true hj,
    Bool.true_and] at eq
  exact eq

theorem masked_size {w a : ℕ} (hw : 0 < w) (ha : a < 2^w) (n v : ℕ) :
    v &&& rep w a n < 2^(w*n) := by
  rw [rep_eq hw ha]
  exact Nat.and_le_right.trans_lt (place_size _ _ _ ha)

theorem masked_digit {w a n i : ℕ} (hw : 0 < w) (ha : a < 2^w)
    (v : ℕ) (hi : i < n) : digit w (v &&& rep w a n) i ≤ a := by
  rw [rep_eq hw ha, digit, Nat.shiftRight_and_distrib, Nat.and_mod_two_pow]
  exact Nat.and_le_right.trans_eq (place_digit ha hi)

theorem as_plane {w v m n : ℕ} (hv : v < 2^(w*(m*n))) :
    (v : ℤ) = Series.grid m n (2^w) (fun s t ↦ digit w v (m*t+s)) := by
  calc
    _ = (Carry.packed (2^w) (m*n) (digit w v) : ℤ) :=
      congrArg (fun (k : ℕ) ↦ (k:ℤ)) (as_digits w (m*n) v hv)
    _ = _ := by
      rw [Carry.packed, Nat.cast_sum, Series.flatten]
      simp only [Series.grid,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat]

theorem place_plane {w a : ℕ} (_ha : a < 2^w) (m n : ℕ) :
    (place w a (m*n) : ℤ) = Series.grid m n (2^w) (fun _ _ ↦ (a:ℤ)) := by
  rw [place_sum _ _ _,Series.flatten]
  rfl

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.rep_eq
#print axioms EdenQuad.GridFee.rep_bit
#print axioms EdenQuad.GridFee.high_bit
#print axioms EdenQuad.GridFee.as_digits
#print axioms EdenQuad.GridFee.masked_size
#print axioms EdenQuad.GridFee.masked_digit
#print axioms EdenQuad.GridFee.as_plane
#print axioms EdenQuad.GridFee.place_plane
