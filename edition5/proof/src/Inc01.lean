import Glue01

/-! Exact scaled increments, covariance under translations and strict tail reductions. -/
namespace EdenForty
set_option autoImplicit false
set_option maxHeartbeats 2500000
set_option maxRecDepth 8192

def incInt01 (i k : ℤ) (a b : Atm) : ℤ :=
  score01 (raw01 k b) (fun p ↦ joinInt01 a (some p)) -
  score01 (raw01 i b) (fun p ↦ joinInt01 a (some p))

theorem inc01_eq (i k : ℤ) (a b : Atm) :
    inc g01 join01 i k a b = (incInt01 i k a b : ℝ) / ((den01 : ℝ) * joinDen01) := by
  apply (eq_div_iff (mul_ne_zero den01_real_pos.ne' joinDen01_ne)).2
  unfold inc g01 incInt01
  rw [mul_comm (den01 : ℝ), ← mul_assoc, sub_mul, sub_mul, act_join01, act_join01,
    Int.cast_sub]

theorem incInt01_shift (s i k : ℤ) (a b : Atm) :
    incInt01 (s+i) (s+k) (shiftAtm01 s a) (shiftAtm01 s b) = incInt01 i k a b := by
  unfold incInt01
  rw [raw01_shift, raw01_shift, Join.join_shift, Join.join_shift,
    (raw01_checked k b).1, (raw01_checked i b).1, add_sub_add_left_eq_sub]

theorem inc01_shift (s i k : ℤ) (a b : Atm) :
    inc g01 join01 (s+i) (s+k) (shiftAtm01 s a) (shiftAtm01 s b) =
      inc g01 join01 i k a b := by
  rw [inc01_eq, incInt01_shift, inc01_eq]

theorem inc01_symm (i k : ℤ) (a b : Atm) :
    inc g01 join01 i k a b = inc g01 join01 i k b a := by
  unfold inc
  rw [glue01.step k a b, glue01.step i a b]

theorem inc01_raw_low (i x : ℤ) (t : Fin 4) (hx : x ≤ i-12) :
    raw01 i (some (x,t)) = raw01 i none := by
  change shiftRow01 i (table01 (some (-i+x,t))) = shiftRow01 i blank01
  rw [table01, if_pos (by omega)]

theorem inc01_raw_high (i x : ℤ) (t : Fin 4) (hx : i+12 < x) :
    raw01 i (some (x,t)) = shiftRow01 x (free01 t) := by
  change shiftRow01 i (table01 (some (-i+x,t))) = shiftRow01 x (free01 t)
  rw [Join.table_free _ _ (by omega), shiftRow01_add, show i+(-i+x) = x by omega]

theorem inc01_low_right (i k x : ℤ) (t : Fin 4) (a : Atm) (hik : i ≤ k) (hx : x ≤ i-12) :
    inc g01 join01 i k a (some (x,t)) = inc g01 join01 i k a none := by
  unfold inc g01
  rw [inc01_raw_low k x t (by omega), inc01_raw_low i x t hx]

theorem inc01_low_left (i k x : ℤ) (t : Fin 4) (b : Atm) (hik : i ≤ k) (hx : x ≤ i-12) :
    inc g01 join01 i k (some (x,t)) b = inc g01 join01 i k none b := by
  rw [inc01_symm i k _ b, inc01_low_right i k x t b hik hx, inc01_symm i k b none]

theorem inc01_high_right (i k x : ℤ) (t : Fin 4) (a : Atm) (hik : i ≤ k) (hx : k+12 < x) :
    inc g01 join01 i k a (some (x,t)) = 0 := by
  unfold inc g01
  rw [inc01_raw_high k x t hx, inc01_raw_high i x t (by omega), sub_self]

theorem inc01_high_left (i k x : ℤ) (t : Fin 4) (b : Atm) (hik : i ≤ k) (hx : k+12 < x) :
    inc g01 join01 i k (some (x,t)) b = 0 := by
  rw [inc01_symm i k _ b, inc01_high_right i k x t b hik hx]

end EdenForty
#print axioms EdenForty.inc01_eq
#print axioms EdenForty.incInt01_shift
#print axioms EdenForty.inc01_shift
#print axioms EdenForty.inc01_symm
#print axioms EdenForty.inc01_raw_low
#print axioms EdenForty.inc01_raw_high
#print axioms EdenForty.inc01_low_right
#print axioms EdenForty.inc01_low_left
#print axioms EdenForty.inc01_high_right
#print axioms EdenForty.inc01_high_left
