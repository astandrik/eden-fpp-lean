import PriceSum

namespace EdenPay
open WideGeo
open Wide (lane)
open EdenCap (price PriceOK)
set_option maxHeartbeats 2600000
set_option exponentiation.threshold 1024
set_option maxRecDepth 8192

variable {n src len i m : ℕ} {groups dst : ℕ → ℕ}

theorem hi_lane (v j : ℕ) :
    lane (v >>> 40) j % 2^40 = lane v j / 2^40 := by
  rw [Wide.lane,Wide.lane,Nat.shiftRight_eq_div_pow,Nat.shiftRight_eq_div_pow,
    Nat.shiftRight_eq_div_pow,Nat.mod_mod_of_dvd _ (Nat.pow_dvd_pow _ (by decide : 40 ≤ 80)),
    show (2:Nat)^80 = 2^40*2^40 by decide,Nat.mod_mul_right_div_self,
    Nat.div_div_eq_div_mul,Nat.div_div_eq_div_mul,Nat.mul_comm (2^40)]

theorem cost_of_nat (s m len : ℕ) (g d : ℕ → ℕ)
    (test : highSum len g d m + 1000000000 ≤ lowSum s len g m) :
    PriceOK s len g d m := by
  have each (j : ℕ) : (rate (g j) m : ℤ) *
      ((price (d j) (move (g j) m) : ℤ) -
        (if adv (g j) then (434953314 : ℤ) else 0) - (price s m : ℤ)) =
      (hiCost (d j) (g j) m : ℤ) - (loCost s (g j) m : ℤ) := by
    unfold loCost hiCost charge shiftPrice
    split <;> push_cast <;> ring
  have z : ((highSum len g d m + 1000000000 : ℕ) : ℤ) ≤
      (lowSum s len g m : ℤ) := Int.ofNat_le.mpr test
  unfold highSum lowSum at z
  have cast (f : Nat → Nat) (k : Nat) : ((∑ j ∈ Finset.range k, f j : Nat):Int) =
      ∑ j ∈ Finset.range k, (f j : Int) := by
    induction k with
    | zero => simp
    | succ k ih => rw [Finset.sum_range_succ, Finset.sum_range_succ, Nat.cast_add, ih]
  simp only [Nat.cast_add,Nat.cast_ofNat,cast] at z
  unfold PriceOK
  simp only [each,Finset.sum_sub_distrib]
  omega

theorem paid_ok {n src len i m : Nat} {groups dst : Nat → Nat}
    (h : paid n src groups dst len = true) (hi : i<n) (hm : m<8) :
    EdenCap.PriceOK (item src i) len (fun j => item (groups j) i) (fun j => item (dst j) i) m := by
  simp only [paid,Bool.and_eq_true,decide_eq_true_eq] at h
  have hl := h.1
  let v := total n src groups dst len
  let r := Wide.splat (8*n) (2^40-1)
  have size (j) (hj : j < 8*n) : lane r j = 2^40-1 :=
    Wide.lane_splat (by decide) hj
  have upper (j) (hj : j < 8*n) :
      lane ((v >>> 40) &&& r) j = lane v j / 2^40 := by
    rw [Wide.lane_and,size _ hj,Nat.and_two_pow_sub_one_eq_mod,hi_lane]
  have lower (j) (hj : j < 8*n) :
      lane (v &&& r) j = lane v j % 2^40 := by
    rw [Wide.lane_and,size _ hj,Nat.and_two_pow_sub_one_eq_mod]
  have usmall (j) (hj : j < 8*n) : lane ((v >>> 40) &&& r) j ≤ 2^40 := by
    rw [Wide.lane_and,size _ hj]
    exact Nat.le_trans Nat.and_le_right (Nat.sub_le ..)
  have plus := under_add (n:=n) usmall
    (show Under n (Wide.splat (8*n) 1000000000) 1000000000 from
      fun _ hj ↦ (Wide.lane_splat (by decide) hj).le) (by decide)
  have hf : Wide.fits (8*n) (((v >>> 40) &&& r) + Wide.splat (8*n) 1000000000) = true :=
    (Wide.fits_iff ..).mpr (fun j hj => lt_of_le_of_lt (plus.1 j hj) (by decide))
  have hg : Wide.fits (8*n) (v &&& r) = true := by
    apply (Wide.fits_iff ..).mpr
    intro j hj
    rw [lower j hj]
    exact lt_trans (Nat.mod_lt _ (by decide)) (by decide)
  have hv : 8*i+m < 8*n := by omega
  have bound := Wide.leAll_sound hf hg h.2 _ hv
  rw [plus.2 _ hv,upper _ hv,lower _ hv,Wide.lane_splat (by decide) hv] at bound
  have hr := (bounds (item src i) m (entry groups i) (entry dst i) hl).1
  unfold v at bound
  rw [(total_ok n src groups dst hl).2 _ hi _ hm,Nat.add_mul_div_left _ _ (by decide),
    Nat.div_eq_of_lt hr,Nat.zero_add,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hr] at bound
  exact cost_of_nat _ _ _ _ _ bound

#check EdenPay.paid_ok
#print axioms EdenPay.hi_lane
#print axioms EdenPay.cost_of_nat
#print axioms EdenPay.paid_ok
end EdenPay
