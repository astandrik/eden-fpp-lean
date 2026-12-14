import PriceOps
import GeoLanes
import CapPrice

namespace EdenPay
open WideGeo
open EdenCap (price)
open Wide (lane)
set_option exponentiation.threshold 1024
set_option maxHeartbeats 2500000
set_option maxRecDepth 8192

variable {n i m j d : ℕ}

theorem joinLane (hm : m < 8) (x i : ℕ) :
    lane (item x i) m = lane x (8*i+m) := by
  apply Nat.eq_of_testBit_eq
  intro r
  simp only [Wide.lane, Nat.testBit_mod_two_pow,Nat.testBit_shiftRight,item_bit]
  by_cases hr : r < 80
  · rw [show 80*(8*i+m)+r=640*i+(80*m+r) by omega]
    simp [hr,show 80*m+r < 640 by omega]
  · simp [hr]

theorem sub_mux (hi : i < n) (hm : m < 8) (g x y : ℕ) (hj : j < 640) :
    lane (mux n g j x y) (8*i+m) =
      if (item g i).testBit j then lane x (8*i+m) else lane y (8*i+m) := by
  rw [← joinLane hm,item_mux g x y hj hi, ← joinLane hm x i, ← joinLane hm y i]
  split <;> rfl

theorem stripe_small (hj : j < 3) : stripe j < 2^640 := by
  exact (show ∀ j : Fin 3, stripe j.val < 2^640 from by decide +kernel) ⟨j,hj⟩

theorem stripe_at (hj : j < 3) (hm : m < 8) :
    lane (stripe j) m = (if m.testBit j then (2^80-1) else 0) := by
  exact (show ∀ j : Fin 3, ∀ m : Fin 8,
    lane (stripe j.val) m.val = (if m.val.testBit j.val then (2^80-1) else 0)
      from by decide +kernel) ⟨j,hj⟩ ⟨m,hm⟩

theorem mark (hi : i < n) (hm : m < 8) (hj : j < 3) :
    lane (rep n (stripe j)) (8*i+m) =
      if m.testBit j then (2^80-1) else 0 := by
  rw [← joinLane hm,item_rep (stripe_small hj) hi,stripe_at hj hm]

theorem full_at (hi : i < n) (hm : m < 8) :
    lane (rep n m640) (8*i+m) = 2^80-1 := by
  rw [← joinLane hm,item_rep (by decide : m640 < 2^640) hi]
  exact (show ∀ a : Fin 8, lane m640 a.val = 2^80-1 from by decide +kernel) ⟨m,hm⟩

theorem flag_at (x a width r : ℕ) (hr : r < width) :
    x.testBit (a+r) = (extract x a width).testBit r := by
  simp [extract,Nat.testBit_mod_two_pow,Nat.testBit_shiftRight,hr]

def truth (m c : Nat) :=
  if c.testBit 2 then
    if c.testBit 1 then 0 else if c.testBit 0 then 0 else if m.testBit 2 then 2^80-1 else 0
  else if c.testBit 1 then
    if c.testBit 0 then (if m.testBit 1 then 2^80-1 else 0) else (if m.testBit 0 then 2^80-1 else 0)
  else if c.testBit 0 then 2^80-1 else 0

theorem truth_ok : ∀ c m : Fin 8, truth m.val c.val =
    if copy c.val m.val then 2^80-1 else 0 := by decide +kernel

theorem zero_at (i : ℕ) : lane 0 i = 0 := by simp [Wide.lane]

theorem signal_at (hi : i < n) (hm : m < 8) (g : ℕ) (hj : j < 3) :
    lane (signal n g j) (8*i+m) =
      if copy (origin (item g i) j) m then 2^80-1 else 0 := by
  have hc : origin (item g i) j < 8 := extract_lt _ _ _
  rw [← show truth m (origin (item g i) j) = _ from truth_ok ⟨_,hc⟩ ⟨_,hm⟩]
  let p := 84+3*j
  have rel (r) (hr : r < 3) : (item g i).testBit (p+r) = (origin (item g i) j).testBit r :=
    flag_at _ _ _ _ hr
  have lower : (item g i).testBit p = (origin (item g i) j).testBit 0 := rel 0 (by decide)
  have f0 : p < 640 := by unfold p;omega
  have f1 : p+1 < 640 := by unfold p;omega
  have f2 : p+2 < 640 := by unfold p;omega
  dsimp only [p] at f0 f1 f2 rel lower
  unfold signal
  dsimp only
  simp only [sub_mux hi hm _ _ _ f0,sub_mux hi hm _ _ _ f1,sub_mux hi hm _ _ _ f2,
    mark hi hm (by decide : 0 < 3),mark hi hm (by decide : 1 < 3),
    mark hi hm (by decide : 2 < 3),zero_at,full_at hi hm,
    rel 2 (by decide),rel 1 (by decide),lower,truth]

theorem pick_lane {f : Nat} {b : Bool} (k x y : Nat)
    (h : lane f k = if b then 2^80-1 else 0) :
    lane (pick f x y) k = if b then lane x k else lane y k := by
  rw [pick,Wide.lane_xor,Wide.lane_and,Wide.lane_xor,h]
  split
  · rw [Nat.and_two_pow_sub_one_of_lt_two_pow (Nat.xor_lt_two_pow (Wide.lane_lt ..)
          (Wide.lane_lt ..)),Nat.xor_comm (lane x k) (lane y k),
        ← Nat.xor_assoc,Nat.xor_self,Nat.zero_xor]
  · simp

theorem price_lt (w m : Nat) : price w m < 2^31 := Nat.mod_lt _ (Nat.two_pow_pos _)

theorem spread_at (hi : i < n) (hm : m < 8) (w : Nat) (hd : d < 8) :
    lane (spread n w d) (8*i+m) = price (item w i) d := by
  have width : 320+40*d+31 ≤ 640 := by omega
  have safe (a) (ha : a<n) :
      Wide.ones 8 * item (fields n w (320+40*d) 31) a < 2^640 := by
    rw [item_fields w width ha]
    have lt := extract_lt (item w a) (320+40*d) 31
    have z := (Wide.Rep.const 8 (show extract (item w a) (320+40*d) 31 < 2^80 by omega)).small
    rw [Nat.mul_comm]
    exact z
  rw [← joinLane hm,spread,item_mul safe hi,item_fields w width hi,Nat.mul_comm]
  exact Wide.lane_splat (show price (item w i) d < 2^80 from
    Nat.lt_trans (price_lt ..) (by decide)) hm

theorem route_at (hi : i < n) (hm : m < 8) (w g : Nat) :
    lane (route n w g) (8*i+m) = price (item w i) (move (item g i) m) := by
  have f0 := signal_at hi hm g (by decide : 0<3)
  have f1 := signal_at hi hm g (by decide : 1<3)
  have f2 := signal_at hi hm g (by decide : 2<3)
  simp only [route, pick_lane _ _ _ f2, pick_lane _ _ _ f1, pick_lane _ _ _ f0]
  cases a : copy (origin (item g i) 0) m <;>
    cases b : copy (origin (item g i) 1) m <;>
    cases c : copy (origin (item g i) 2) m <;>
    simp only [move,a,b,c,if_true,Bool.false_eq_true,if_false] <;>
    exact spread_at hi hm w (by decide)

theorem identity_ok : ∀ m : Fin 8, move identityCode m.val = m.val := by decide +kernel

theorem self_at (hi : i < n) (hm : m < 8) (w : Nat) :
    lane (selfPrice n w) (8*i+m) = price (item w i) m := by
  rw [selfPrice,route_at hi hm,item_rep (by decide : identityCode < 2^640) hi]
  exact congrArg (price (item w i)) (identity_ok ⟨m,hm⟩)

#print axioms EdenPay.route_at
#print axioms EdenPay.self_at
end EdenPay
