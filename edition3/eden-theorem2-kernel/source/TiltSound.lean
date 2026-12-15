import TiltArithmetic
import TiltPair

namespace EdenMoment
open WideGeo
open EdenPay (Under under_add under_mul under_all price_lt entry
   self_at hi_lane)
open Wide (lane)
open EdenCap (price)
set_option maxHeartbeats 2600000
set_option exponentiation.threshold 1024
set_option maxRecDepth 8192

variable {n src i m : ℕ} {groups dst : ℕ → ℕ}

def Paid (s len : Nat) (g d : Nat → Nat) (m : Nat) :=
  31250000000 * hiSum len g d m + 31441037 * (1000000000000 + 14 * price s m) ≤
    31441037000 * loSum s len g d m

theorem self_bound (n src : Nat) : Under n (EdenPay.selfPrice n src) (2^31) := by
  apply under_all
  intro i hi m hm
  rw [self_at hi hm]; exact (price_lt ..).le

theorem range_ok (h : range n src = true) (hi : i<n) (hm : m<8) :
    430000000 ≤ price (item src i) m ∧ price (item src i) m ≤ 1390000000 := by
  have fit : Wide.fits (8*n) (EdenPay.selfPrice n src) = true :=
    (Wide.fits_iff ..).mpr (fun j hj ↦ lt_of_le_of_lt (self_bound _ _ j hj) (by decide))
  have small (a : Nat) (ha : a < 2^79) : Wide.fits (8*n) (Wide.splat (8*n) a) = true := by
    apply (Wide.fits_iff ..).mpr
    intro j hj
    rw [Wide.lane_splat (by omega) hj]
    exact ha
  have hv : 8*i+m < 8*n := by omega
  rw [range,Bool.and_eq_true] at h
  have a := Wide.leAll_sound (small _ (by decide)) fit h.1 _ hv
  have b := Wide.leAll_sound fit (small _ (by decide)) h.2 _ hv
  rw [Wide.lane_splat (by decide) hv,self_at hi hm] at a b
  exact ⟨a,b⟩

theorem drift_ok (h : drift n src groups dst = true) (hi : i<n) (hm : m<8) :
    Paid (item src i) 32 (entry groups i) (entry dst i) m := by
  let v := total n src groups dst 32
  let r := Wide.splat (8*n) (2^40-1)
  have size (j) (hj : j < 8*n) : lane r j = 2^40-1 :=
    Wide.lane_splat (by decide) hj
  have upper (j) (hj : j < 8*n) :
      lane ((v >>> 40) &&& r) j = lane v j / 2^40 := by
    rw [Wide.lane_and,size _ hj,Nat.and_two_pow_sub_one_eq_mod,hi_lane]
  have lower (j) (hj : j < 8*n) :
      lane (v &&& r) j = lane v j % 2^40 := by
    rw [Wide.lane_and,size _ hj,Nat.and_two_pow_sub_one_eq_mod]
  have small (x : Nat) : Under n (x &&& r) (2^40) := by
    intro j hj
    rw [Wide.lane_and,size _ hj]
    exact Nat.le_trans Nat.and_le_right (Nat.sub_le ..)
  have ws := self_bound n src
  have weight := under_mul (b:=14) ws (by decide)
  have plus := under_add
    (show Under n (Wide.splat (8*n) 1000000000000) 1000000000000 from
      fun _ hj ↦ (Wide.lane_splat (by decide) hj).le) weight.1 (by decide)
  have charge := under_mul (b:=31441037) plus.1 (by decide)
  have a := under_mul (b:=31250000000) (small (v >>> 40)) (by decide)
  have b := under_mul (b:=31441037000) (small v) (by decide)
  have left := under_add a.1 charge.1 (by decide)
  have hf : Wide.fits (8*n)
      (31250000000 * ((v >>> 40) &&& r) + 31441037 *
       (Wide.splat (8*n) 1000000000000 + 14 * EdenPay.selfPrice n src)) = true :=
    (Wide.fits_iff ..).mpr (fun j hj => lt_of_le_of_lt (left.1 j hj) (by decide))
  have hg : Wide.fits (8*n) (31441037000 * (v &&& r)) = true :=
    (Wide.fits_iff ..).mpr (fun j hj => lt_of_le_of_lt (b.1 j hj) (by decide))
  have hv : 8*i+m < 8*n := by omega
  have bound := Wide.leAll_sound hf hg h _ hv
  rw [left.2 _ hv,a.2 _ hv,b.2 _ hv,upper _ hv,lower _ hv,charge.2 _ hv,plus.2 _ hv,
      Wide.lane_splat (by decide) hv,weight.2 _ hv,self_at hi hm] at bound
  have hr := bounds (len:=32) (item src i) m (entry groups i) (entry dst i) le_rfl
  unfold v at bound
  rw [(total_ok (len:=32) n src groups dst le_rfl).2 _ hi _ hm,
    Nat.add_mul_div_left _ _ (by decide),Nat.div_eq_of_lt hr,Nat.zero_add,
    Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hr] at bound
  exact bound

end EdenMoment
#print axioms EdenMoment.drift_ok
#print axioms EdenMoment.range_ok
