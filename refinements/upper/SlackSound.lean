import ScaledLink
import SlackOps

/-! No assumption on actual multiplicities or prices. The masks use all
eight lanes per word. Both 40-bit fields are separated before scaling. -/
namespace Tight
open WideGeo EdenPay
open Wide (lane)
open EdenCap (price)
set_option maxHeartbeats 2600000
set_option exponentiation.threshold 1024
set_option maxRecDepth 8192

def marked (g m : ℕ) := rate g m * (if adv g then 1 else 0)
def advSum (len : ℕ) (g : ℕ → ℕ) (m : ℕ) :=
  ∑ j ∈ Finset.range len, marked (g j) m

theorem bonus_ok (n g : ℕ) :
    Under n (bonus n g) 10 ∧
    ∀ i < n, ∀ m < 8, lane (bonus n g) (8*i+m) = marked (item g i) m := by
  let z := mux n g 83 (Wide.splat (8*n) 1) 0
  have zval (i) (hi : i<n) (m) (hm : m<8) :
      lane z (8*i+m) = if adv (item g i) then 1 else 0 := by
    unfold z
    rw [sub_mux hi hm _ _ _ (by decide : 83<640),Wide.lane_splat (by decide)
      (by omega : 8*i+m < 8*n),zero_at,move_adv]
  have zbound : Under n z (2^72) := by
    apply under_all
    intro i hi m hm
    rw [zval i hi m hm]
    split <;> omega
  have w := weighted_ok (g:=g) zbound
  have eq (i) (hi : i<n) (m) (hm : m<8) :
      lane (bonus n g) (8*i+m) = marked (item g i) m := by
    change lane (weighted n g z) _ = _
    rw [w.2 i hi m hm, zval i hi m hm, marked]
  refine ⟨?_,eq⟩
  apply under_all
  intro i hi m hm
  rw [eq i hi m hm,marked]
  have := rate_bound (item g i) m
  split <;> simp [this]

theorem advances_ok (n : ℕ) (g : ℕ → ℕ) {len : ℕ} (hl : len ≤ 32) :
    Under n (advances n g len) (len*10) ∧
    ∀ i < n, ∀ m < 8, lane (advances n g len) (8*i+m) = advSum len (entry g i) m := by
  induction len with
  | zero => simp [advances, advSum, Under, zero_at]
  | succ k ih =>
    obtain ⟨b,h⟩ := ih (by omega)
    have t := bonus_ok n (g k)
    have v := under_add b t.1 (by omega)
    constructor
    · rw [Nat.succ_mul]
      exact v.1
    · intro i hi m hm
      rw [advances,v.2 (8*i+m) (by omega),h i hi m hm,t.2 i hi m hm,
        advSum,advSum,Finset.sum_range_succ]
      rfl

theorem price_of_nat (s m len : ℕ) (g d : ℕ → ℕ)
    (test : 4*highSum len g d m + 4000000043 + advSum len g m ≤ 4*lowSum s len g m) :
    PriceOK s len g d m := by
  have each (j : ℕ) : (rate (g j) m : ℤ) *
      (4 * (price (d j) (move (g j) m) : ℤ) -
        (if adv (g j) then (1739813255 : ℤ) else 0) - 4 * (price s m : ℤ)) =
      4 * (hiCost (d j) (g j) m : ℤ) - 4 * (loCost s (g j) m : ℤ)
        + (marked (g j) m : ℤ) := by
    unfold loCost hiCost charge shiftPrice marked
    split <;> push_cast <;> ring
  have z : ((4*highSum len g d m + 4000000043 + advSum len g m : ℕ) : ℤ) ≤
      ((4*lowSum s len g m : ℕ) : ℤ) := Int.ofNat_le.mpr test
  unfold highSum lowSum advSum at z
  have cast (f : Nat → Nat) (k : Nat) : ((∑ j ∈ Finset.range k, f j : Nat):Int) =
      ∑ j ∈ Finset.range k, (f j : Int) := by
    induction k with
    | zero => simp
    | succ k ih => rw [Finset.sum_range_succ, Finset.sum_range_succ, Nat.cast_add, ih]
  simp only [Nat.cast_add,Nat.cast_ofNat,Nat.cast_mul,cast] at z
  unfold PriceOK
  simp only [each,Finset.sum_add_distrib,Finset.sum_sub_distrib,← Finset.mul_sum]
  omega

theorem extra_ok {n src i m : Nat} {groups dst : Nat → Nat}
    (h : extra n src groups dst = true) (hi : i<n) (hm : m<8) :
    PriceOK (item src i) 32 (fun j => item (groups j) i) (fun j => item (dst j) i) m := by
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
  have high := under_mul (b:=4) (small (v >>> 40)) (by decide)
  have low := under_mul (b:=4) (small v) (by decide)
  have plus := under_add high.1
    (show Under n (Wide.splat (8*n) 4000000043) 4000000043 from
      fun _ hj ↦ (Wide.lane_splat (by decide) hj).le) (by decide)
  have c := advances_ok n groups (len:=32) le_rfl
  have lhs := under_add plus.1 c.1 (by decide)
  have hf : Wide.fits (8*n)
      (4*((v >>> 40) &&& r) + Wide.splat (8*n) 4000000043 + advances n groups 32) = true :=
    (Wide.fits_iff ..).mpr (fun j hj => lt_of_le_of_lt (lhs.1 j hj) (by decide))
  have hg : Wide.fits (8*n) (4*(v &&& r)) = true :=
    (Wide.fits_iff ..).mpr (fun j hj => lt_of_le_of_lt (low.1 j hj) (by decide))
  have hv : 8*i+m < 8*n := by omega
  have bound := Wide.leAll_sound hf hg h _ hv
  rw [lhs.2 _ hv,plus.2 _ hv,high.2 _ hv,low.2 _ hv,upper _ hv,lower _ hv,
      Wide.lane_splat (by decide) hv,c.2 _ hi _ hm] at bound
  have hr := (bounds (len:=32) (item src i) m (entry groups i) (entry dst i) le_rfl).1
  unfold v at bound
  rw [(total_ok (len:=32) n src groups dst le_rfl).2 _ hi _ hm,
    Nat.add_mul_div_left _ _ (by decide),Nat.div_eq_of_lt hr,Nat.zero_add,
    Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hr] at bound
  exact price_of_nat _ _ _ _ _ bound
end Tight

#print axioms Tight.bonus_ok
#print axioms Tight.advances_ok
#print axioms Tight.price_of_nat
#print axioms Tight.extra_ok
