import X6Image
import W6FastSeries
/-! Integer packing used for the shifted projection checks. -/

namespace Signed1184.Digits
open Packed1184 Finset
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 24000
set_option exponentiation.threshold 25000000

def rep (w a n : ℕ) : ℕ :=
  ((a <<< (w*n)) - a) / ((1 <<< w)-1)

theorem rep_eq {w a : ℕ} (hw : 0 < w) (ha : a < 2^w) (n : ℕ) :
    rep w a n = place w a n := by
  have p : 0 < 2^w - 1 := Nat.sub_pos_of_lt (one_lt_pow₀ (by decide) hw.ne')
  have e : place w a n * (2^w-1) + a = a <<< (w*n) := by
    induction n with
    | zero => simp [place]
    | succ n ih =>
      rw [Fast1184.placeNext _ _ _ ha,add_mul,add_assoc]
      have aux : a*(2^w-1)+a = a*2^w := by
        rw [Nat.mul_sub,Nat.mul_one,Nat.sub_add_cancel]
        exact Nat.le_mul_of_pos_right _ (Nat.pow_pos (by decide))
      rw [aux, mul_right_comm (place w a n),← add_mul, ih]
      simp only [Nat.shiftLeft_eq, Nat.mul_succ, pow_add,mul_assoc]
  rw [rep, ← e, Nat.add_sub_cancel,Nat.shiftLeft_eq,one_mul,Nat.mul_div_cancel _ p]

theorem has (w seed n i j : ℕ) (hi : i < n) (hj : seed.testBit j = true) :
    (place w seed n).testBit (w*i + j) = true := by
  induction n generalizing i with
  | zero => omega
  | succ n ih =>
    rw [place, Nat.testBit_or]
    cases i with
    | zero => simp [hj]
    | succ i =>
      rw [Nat.testBit_shiftLeft, Nat.mul_succ]
      rw [show w*i+w+j-w=w*i+j by omega, ih i (by omega),
        decide_eq_true (by omega : w*i+w+j ≥ w)]
      simp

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
  have eq : place w a n = Carry.packed (2^w) n (fun _ ↦ a) := by
    apply Int.ofNat_inj.mp
    rw [place_sum _ _ _ ha, Carry.packed, Nat.cast_sum]
    simp
  rw [digit,eq,Nat.shiftRight_eq_div_pow,Nat.pow_mul]
  exact Carry.extract (by positivity) (fun _ ↦ a) (fun _ _ ↦ ha) _ hi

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

theorem place_plane {w a : ℕ} (ha : a < 2^w) (m n : ℕ) :
    (place w a (m*n) : ℤ) = Series.grid m n (2^w) (fun _ _ ↦ (a:ℤ)) := by
  rw [place_sum _ _ _ ha,Series.flatten]
  rfl

end Signed1184.Digits
#print axioms Signed1184.Digits.rep_eq
#print axioms Signed1184.Digits.has
#print axioms Signed1184.Digits.high_bit
#print axioms Signed1184.Digits.as_digits
#print axioms Signed1184.Digits.masked_size
#print axioms Signed1184.Digits.masked_digit
#print axioms Signed1184.Digits.as_plane
#print axioms Signed1184.Digits.place_plane
