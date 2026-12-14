import SharpUpper
import Negative
import Zone0635

/-! Optimality within the two-parameter family that leaves the recorded W
unchanged up to multiplication and an additive constant. This concerns
these fixed rows, not optimization over other potentials or other policies. -/
namespace Tight
open WideRoute EdenWorld EdenBatch WideGeo EdenPay
set_option maxHeartbeats 60000000
set_option maxRecDepth 8192
set_option exponentiation.threshold 1024

theorem tight1 : measurements 5082 Bundle0635.v2 (8*1841) = (1,11) := by decide +kernel

/-- The scan reports a nonnegative difference in the second coordinate.
A positive result determines the exact signed difference as well. -/
theorem unpack_measurement (k x i m a s : ℕ) (hi : i < size k) (hm : m < 8)
    (hs : 0 < s) (h : measurements k x (8*i+m) = (a,s)) :
    advSum 32 (entry (groups x) i) m = a ∧
    lowSum (item (block k) i) 32 (entry (groups x) i) m =
      highSum 32 (entry (groups x) i) (entry (deliver x) i) m + 1000000000 + s := by
  have hr := (bounds (len:=32) (item (block k) i) m (entry (groups x) i)
    (entry (deliver x) i) le_rfl).1
  unfold measurements at h
  simp only [Prod.mk.injEq] at h
  have ha := (advances_ok (size k) (groups x) (len:=32) le_rfl).2 _ hi _ hm
  obtain ⟨hl,hd⟩ := h
  rw [ha] at hl
  rw [(total_ok (len:=32) (size k) (block k) (groups x) (deliver x) le_rfl).2 _ hi _ hm,
    Nat.add_mul_div_left _ _ (by decide),Nat.div_eq_of_lt hr,Nat.zero_add,
    Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hr] at hd
  exact ⟨hl, by omega⟩

/-- Here q is the extra advance discount and r the addition to the time unit.
Normalize the common coefficient of W to one. -/
theorem optimum (q r : ℝ) (pos : 0 < 1000000000+r)
    (lo : r+q ≤ 11) (hi : r+13*q ≤ 14) :
    1739813255/4000000043 ≤ (434953314-q)/(1000000000+r) := by
  rw [div_le_div_iff₀ (by norm_num) pos]
  linarith only [lo,hi]

noncomputable def trial (q r : ℝ) (k x i m : ℕ) : Prop :=
  r + q * advSum 32 (entry (groups x) i) m +
      highSum 32 (entry (groups x) i) (entry (deliver x) i) m + 1000000000 ≤
    (lowSum (item (block k) i) 32 (entry (groups x) i) m : ℝ)

theorem table_optimum (q r : ℝ) (pos : 0 < 1000000000+r)
    (row1 : trial q r 5082 Bundle0635.v2 1841 0)
    (row13 : trial q r 0 Bundle0000.v0 0 0) :
    1739813255/4000000043 ≤ (434953314-q)/(1000000000+r) := by
  have first := unpack_measurement 5082 Bundle0635.v2 1841 0 1 11 (by decide)
    (by decide) (by decide) tight1
  have last := unpack_measurement 0 Bundle0000.v0 0 0 13 14 (by decide)
    (by decide) (by decide) tight13
  unfold trial at row1 row13
  rw [first.1,first.2] at row1
  rw [last.1,last.2] at row13
  push_cast at row1 row13
  exact optimum q r pos (by linarith only [row1]) (by linarith only [row13])

theorem comparison :
    ((434953314:ℝ)-1/4)/(1000000000+43/4) = 1739813255/4000000043 ∧
    (1739813255:ℝ)/4000000043 < 434953314/1000000011 ∧
    (434953314:ℝ)/1000000011 < (434953314-14/13)/1000000000 ∧
    ((434953314:ℝ)-14/13)/1000000000 < 983429442953/2261000000000 ∧
    (983429442953:ℝ)/2261000000000 < 434953314/1000000000 := by norm_num
end Tight

#print axioms Tight.tight1
#print axioms Tight.unpack_measurement
#print axioms Tight.table_optimum
#print axioms Tight.comparison
