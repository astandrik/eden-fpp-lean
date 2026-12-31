import W7Canonical

/-! A local anchor connecting a bare packed digit to the exact unrounded
physical contact. In particular this can detect a stale input operator. -/
namespace Rim7
open Signed1329
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 50000
set_option exponentiation.threshold 22000000

theorem origin_digit (d u v : ℕ) (hd : d < 21) (hu : u < 11) (hv : v < 11) :
    ((Serial1329.Fast1329.packet d u v % 2^bits : ℕ) : ℤ) - 2^(bits-1) =
      cBase d u v 0 0 := by
  rw [Bridge1329.packet_id, Fast1329.packet_eq d u v hd hu hv]
  let data := Series.expansion (nx d) ny bits _ (by unfold nx; omega) (cBase d u v)
    (fun i _ j _ => abs_cBase d u v i j hd hu hv)
    (packetBase_correct d u v hu hv)
  have small : 0 < nx d * ny := Nat.mul_pos (by unfold nx; omega) (by decide)
  have r := Carry.decode (by decide : 0 < bits) data.coeff data.bounded 0 small
  rw [← data.eq,Nat.mul_zero,Nat.shiftRight_zero] at r
  have z : data.coeff 0 = cBase d u v 0 0 := by
    change cBase d u v (0 % nx d) (0 / nx d) = _
    rw [Nat.zero_mod, Nat.zero_div]
  have p : 0 ≤ data.coeff 0 + 2^(bits-1) := by
    have := (abs_lt.mp (data.bounded 0 small)).1
    omega
  rw [r,Int.toNat_of_nonneg p,add_sub_cancel_right,z]

#check origin_digit
#print axioms origin_digit
end Rim7
