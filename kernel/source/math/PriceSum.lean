import PriceWeight
namespace EdenPay
open WideGeo
open Wide (lane)
open EdenCap (price)
set_option maxHeartbeats 2600000
set_option exponentiation.threshold 1024
set_option maxRecDepth 8192

variable {n src len i m : ℕ} {groups dst : ℕ → ℕ}

def shiftPrice (s g m : Nat) :=
  price s m + (if adv g then 434953314 else 0)

def charge (w g m : Nat) :=
  price w (move g m)

def loCost (s g m : Nat) := rate g m * shiftPrice s g m
def hiCost (w g m : Nat) := rate g m * charge w g m

theorem shiftPrice_lt (s g m : Nat) : shiftPrice s g m < 2^32 := by
  have := price_lt s m
  unfold shiftPrice
  split <;> omega

theorem move_adv (g : Nat) : adv g = g.testBit 83 := by
  apply Bool.eq_iff_iff.mpr
  simp [adv,Nat.testBit_eq_decide_div_mod_eq,Nat.shiftRight_eq_div_pow]

theorem pack_ok (n s g d : Nat) :
    Under n (packed n s g d) (2^72) ∧
    ∀ i < n, ∀ m < 8, lane (packed n s g d) (8*i+m) =
      shiftPrice (item s i) (item g i) m + 2^40*charge (item d i) (item g i) m := by
  let z := mux n g 83 (Wide.splat (8*n) 434953314) 0
  have zval (i) (hi : i<n) (m) (hm : m<8) :
      lane z (8*i+m) = if adv (item g i) then 434953314 else 0 := by
    unfold z
    rw [sub_mux hi hm _ _ _ (by decide : 83<640),Wide.lane_splat (by decide)
      (by omega : 8*i+m < 8*n),zero_at,move_adv]
  have zbound : Under n z 434953314 := by
    apply under_all
    intro i hi m hm
    rw [zval i hi m hm]
    split <;> omega
  have source : Under n (selfPrice n s) (2^31) := by
    apply under_all
    intro i hi m hm
    rw [self_at hi hm]; exact (price_lt ..).le
  have dest : Under n (route n d g) (2^31) := by
    apply under_all
    intro i hi m hm
    rw [route_at hi hm];exact (price_lt ..).le
  have left := under_add source zbound (by decide)
  have right := under_mul (b:=2^40) dest (by decide)
  have total := under_add left.1 right.1 (by decide)
  constructor
  · intro j hj
    exact Nat.le_trans (total.1 _ hj) (by decide)
  · intro i hi m hm
    have hj : 8*i+m < 8*n := by omega
    exact (total.2 _ hj).trans (by
      rw [left.2 _ hj,right.2 _ hj,zval i hi m hm,self_at hi hm,route_at hi hm];rfl)

theorem term_ok (n s g d : Nat) :
    Under n (term n s g d) (10*2^72) ∧
    ∀ i < n, ∀ m < 8, lane (term n s g d) (8*i+m) =
      loCost (item s i) (item g i) m + 2^40*hiCost (item d i) (item g i) m := by
  have z := pack_ok n s g d
  have w := weighted_ok (g:=g) z.1
  refine ⟨w.1,?_⟩
  intro i hi m hm
  rw [term,w.2 i hi m hm,z.2 i hi m hm,loCost,hiCost]
  ring

def lowSum (src len : Nat) (groups : Nat → Nat) (m : Nat) :=
  ∑ j ∈ Finset.range len, loCost src (groups j) m
def highSum (len : Nat) (groups dst : Nat → Nat) (m : Nat) :=
  ∑ j ∈ Finset.range len, hiCost (dst j) (groups j) m

def entry (t : Nat → Nat) (i j : Nat) := item (t j) i
theorem total_ok (n src : Nat) (groups dst : Nat → Nat) (hl : len ≤ 32) :
    Under n (total n src groups dst len) (len*(10*(2^31*2^40 + 2^32))) ∧
    ∀ i < n, ∀ m < 8, lane (total n src groups dst len) (8*i+m) =
      lowSum (item src i) len (entry groups i) m +
      2^40*highSum len (entry groups i) (entry dst i) m := by
  induction len with
  | zero =>
    simp [total,lowSum,highSum,Under,zero_at]
  | succ k ih =>
    obtain ⟨h0,h1⟩ := ih (by omega)
    have t := term_ok n src (groups k) (dst k)
    have v : Under n (term n src (groups k) (dst k)) (10*(2^31*2^40 + 2^32)) := by
      apply under_all
      intro i hi m hm
      rw [t.2 _ hi _ hm,loCost,hiCost]
      have r := rate_bound (item (groups k) i) m
      have l := Nat.mul_le_mul r (shiftPrice_lt (item src i) (item (groups k) i) m).le
      have h := Nat.mul_le_mul r (price_lt (item (dst k) i) (move (item (groups k) i) m)).le
      unfold charge
      omega
    have q := under_add h0 v (by omega)
    constructor
    · rw [Nat.succ_mul]
      exact q.1
    · intro i hi m hm
      rw [total,q.2 (8*i+m) (by omega),h1 i hi m hm,t.2 i hi m hm,lowSum,highSum,lowSum,highSum,
        Finset.sum_range_succ,Finset.sum_range_succ]
      simp only [entry,Nat.mul_add]
      omega

theorem bounds (s m : Nat) (groups dst : Nat → Nat) (hl : len ≤ 32) :
    lowSum s len groups m < 2^40 ∧ highSum len groups dst m + 1000000000 < 2^40 := by
  induction len with
  | zero => simp [lowSum, highSum]
  | succ len _ =>
    have l : ∀ k, lowSum s k groups m ≤ k*(10*(2^31+434953314)) := by
      intro k
      induction k with
      | zero => simp [lowSum]
      | succ k ih =>
        rw [lowSum,Finset.sum_range_succ,Nat.succ_mul]
        apply Nat.add_le_add ih
        apply Nat.mul_le_mul (rate_bound ..)
        have := price_lt s m
        unfold shiftPrice
        split <;> omega
    have h : ∀ k, highSum k groups dst m ≤ k*(10*2^31) := by
      intro k
      induction k with
      | zero => simp [highSum]
      | succ k ih =>
        rw [highSum,Finset.sum_range_succ,Nat.succ_mul]
        exact Nat.add_le_add ih (Nat.mul_le_mul (rate_bound ..) (price_lt ..).le)
    specialize h (len+1)
    specialize l (len+1)
    omega

#print axioms EdenPay.term_ok
#print axioms EdenPay.total_ok
#print axioms EdenPay.bounds
end EdenPay
