import TiltOps
import PriceSound

namespace EdenMoment
open WideGeo
open EdenPay (Under under_add under_mul under_all weighted_ok move_adv zero_at
  price_lt rate_bound entry sub_mux route_at self_at hi_lane)
open Wide (lane)
open EdenCap (price)
set_option maxHeartbeats 2600000
set_option exponentiation.threshold 1024
set_option maxRecDepth 8192

variable {n src len i m : ℕ} {groups dst : ℕ → ℕ}

theorem top_lane (z : ℕ) {n j : ℕ} (hj : j < n) :
    lane ((z >>> 79) &&& Wide.ones n) j = lane z j / 2^79 := by
  rw [Wide.lane_and,Wide.lane_ones hj,show (1:ℕ) = 2^1-1 by decide,
    Nat.and_two_pow_sub_one_eq_mod,Wide.lane,Wide.lane,
    Nat.shiftRight_eq_div_pow,Nat.shiftRight_eq_div_pow,Nat.shiftRight_eq_div_pow,
    Nat.mod_mod_of_dvd _ (Nat.pow_dvd_pow _ (by decide : 1 ≤ 80)),
    show (2:Nat)^80 = 2^79*2^1 by decide,Nat.mod_mul_right_div_self,
    Nat.div_div_eq_div_mul,Nat.div_div_eq_div_mul,Nat.mul_comm (2^79)]

theorem plus_at {x y j : ℕ} (hx : Under n x (2^31)) (hy : Under n y (2^31))
    (hj : j < 8*n) :
    lane (plusPart (8*n) x y) j = lane x j - lane y j := by
  let t := WideRoute.part 80 0 (8*n) y
  have ht (r : Nat) (hr : r < 8*n) : lane t r = lane y r := by
    change WideRoute.lane 80 (WideRoute.part 80 0 (8*n) y) r = WideRoute.lane 80 y r
    rw [WideRoute.part_lane _ hr,Nat.zero_add]
  have tx : Wide.fits (8*n) x = true :=
    (Wide.fits_iff ..).mpr (fun r hr ↦ lt_of_le_of_lt (hx r hr) (by decide))
  have ty : Wide.fits (8*n) t = true := (Wide.fits_iff ..).mpr (by
    intro r hr
    rw [ht r hr]
    exact lt_of_le_of_lt (hy r hr) (by decide))
  have small : t < 2^(80*(8*n)) := by
    unfold t WideRoute.part WideRoute.trim
    rw [Nat.shiftLeft_eq 1,Nat.one_mul]
    exact Nat.mod_lt _ (Nat.two_pow_pos _)
  have le : t ≤ x ||| Wide.guard (8*n) := by
    apply Wide.le_of_lanes small
    intro r hr
    rw [ht _ hr,Wide.lane_or,Wide.lane_guard hr]
    exact Nat.le_trans ((hy r hr).trans (by decide : 2^31 ≤ 2^79)) Nat.right_le_or
  let z := (x ||| Wide.guard (8*n))-t
  have hz : lane z j = lane x j + 2^79 - lane y j := by
    unfold z
    rw [Wide.guarded_sub ty tx le hj,ht _ hj]
  have bit_bound (r : Nat) (hr : r < 8*n) :
      (2^79-1) * lane ((z >>> 79) &&& Wide.ones (8*n)) r < 2^80 := by
    rw [top_lane z hr]
    have := Wide.lane_lt z r
    omega
  change lane (z &&& ((2^79-1) * ((z >>> 79) &&& Wide.ones (8*n)))) j = _
  rw [Wide.lane_and,Wide.lane_mul bit_bound hj,top_lane z hj,hz]
  have h1 := hx j hj
  have h2 := hy j hj
  by_cases test : lane y j ≤ lane x j
  · rw [show (lane x j + 2^79 - lane y j)/2^79 = 1 by omega,Nat.mul_one,
      Nat.and_two_pow_sub_one_eq_mod]
    omega
  · rw [show (lane x j + 2^79 - lane y j)/2^79 = 0 by omega,Nat.mul_zero,Nat.and_zero]
    omega

def low (s w g m : Nat) := if adv g then price s m + 434002860
  else price s m - price w (move g m)
def high (w g m : Nat) := if adv g then price w (move g m) else 0
def loCost (s w g m : Nat) := rate g m * low s w g m
def hiCost (w g m : Nat) := rate g m * high w g m
def loSum (src len : Nat) (groups dst : Nat → Nat) (m : Nat) :=
  ∑ j ∈ Finset.range len, loCost src (dst j) (groups j) m
def hiSum (len : Nat) (groups dst : Nat → Nat) (m : Nat) :=
  ∑ j ∈ Finset.range len, hiCost (dst j) (groups j) m

theorem low_lt (s w g m : Nat) : low s w g m < 2^31+434002860 := by
  have := price_lt s m
  unfold low
  split <;> omega
theorem high_lt (w g m : Nat) : high w g m < 2^31 := by
  have := price_lt w (move g m)
  unfold high
  split <;> omega

theorem pack_ok (n s g d : Nat) :
    Under n (packed n s g d) (2^72) ∧
    ∀ i < n, ∀ m < 8, lane (packed n s g d) (8*i+m) =
      low (item s i) (item d i) (item g i) m +
      2^40 * high (item d i) (item g i) m := by
  have source : Under n (EdenPay.selfPrice n s) (2^31) := by
    apply under_all
    intro i hi m hm
    rw [self_at hi hm]; exact (price_lt ..).le
  have dest : Under n (EdenPay.route n d g) (2^31) := by
    apply under_all
    intro i hi m hm
    rw [route_at hi hm];exact (price_lt ..).le
  have credit : Under n (Wide.splat (8*n) 434002860) 434002860 :=
    fun _ hj ↦ (Wide.lane_splat (by decide) hj).le
  have left := under_add source credit (by decide)
  have right := under_mul (b:=2^40) dest (by decide)
  have total := under_add left.1 right.1 (by decide)
  have eq (i) (hi : i<n) (m) (hm : m<8) :
      lane (packed n s g d) (8*i+m) =
      low (item s i) (item d i) (item g i) m +
      2^40 * high (item d i) (item g i) m := by
    have hj : 8*i+m < 8*n := by omega
    unfold packed low high
    rw [sub_mux hi hm _ _ _ (by decide : 83<640),total.2 _ hj,
      left.2 _ hj,right.2 _ hj,plus_at source dest hj,Wide.lane_splat (by decide) hj,
      self_at hi hm,route_at hi hm,move_adv]
    split <;> simp
  refine ⟨?_,eq⟩
  apply under_all
  intro i hi m hm
  rw [eq i hi m hm]
  have h1 := low_lt (item s i) (item d i) (item g i) m
  have h2 := high_lt (item d i) (item g i) m
  omega

theorem term_ok (n s g d : Nat) :
    Under n (term n s g d) (10*2^72) ∧
    ∀ i < n, ∀ m < 8, lane (term n s g d) (8*i+m) =
      loCost (item s i) (item d i) (item g i) m +
      2^40*hiCost (item d i) (item g i) m := by
  have z := pack_ok n s g d
  have w := weighted_ok (g:=g) z.1
  refine ⟨w.1,?_⟩
  intro i hi m hm
  rw [term,w.2 i hi m hm,z.2 i hi m hm,loCost,hiCost]
  ring

theorem total_ok (n src : Nat) (groups dst : Nat → Nat) (hl : len ≤ 32) :
    Under n (total n src groups dst len) (len*(10*(2^31*2^40 + 2^32))) ∧
    ∀ i < n, ∀ m < 8, lane (total n src groups dst len) (8*i+m) =
      loSum (item src i) len (entry groups i) (entry dst i) m +
      2^40*hiSum len (entry groups i) (entry dst i) m := by
  induction len with
  | zero => simp [total,loSum,hiSum,Under,zero_at]
  | succ k ih =>
    obtain ⟨h0,h1⟩ := ih (by omega)
    have t := term_ok n src (groups k) (dst k)
    have v : Under n (term n src (groups k) (dst k)) (10*(2^31*2^40 + 2^32)) := by
      apply under_all
      intro i hi m hm
      rw [t.2 _ hi _ hm,loCost,hiCost]
      have r := rate_bound (item (groups k) i) m
      have l := Nat.mul_le_mul r (low_lt (item src i) (item (dst k) i) (item (groups k) i) m).le
      have h := Nat.mul_le_mul r (high_lt (item (dst k) i) (item (groups k) i) m).le
      omega
    have q := under_add h0 v (by omega)
    constructor
    · rw [Nat.succ_mul]
      exact q.1
    · intro i hi m hm
      rw [total,q.2 (8*i+m) (by omega),h1 i hi m hm,t.2 i hi m hm,loSum,hiSum,loSum,hiSum,
        Finset.sum_range_succ,Finset.sum_range_succ]
      simp only [entry,Nat.mul_add]
      omega

theorem bounds (s m : Nat) (groups dst : Nat → Nat) (hl : len ≤ 32) :
    loSum s len groups dst m < 2^40 := by
  have l : ∀ k, loSum s k groups dst m ≤ k*(10*(2^31+434002860)) := by
    intro k
    induction k with
    | zero => simp [loSum]
    | succ k ih =>
      rw [loSum,Finset.sum_range_succ,Nat.succ_mul]
      apply Nat.add_le_add ih
      exact Nat.mul_le_mul (rate_bound ..) (low_lt ..).le
  specialize l len
  omega

end EdenMoment
#print axioms EdenMoment.plus_at
#print axioms EdenMoment.total_ok
