import RimE
import PriceBox
namespace EdenStencil
open Wide EdenBaseFast LatticeNums
set_option maxHeartbeats 1500000
variable {k a i x t s j : Nat}

theorem band_sm (k a x : Nat) : band k a x < 2 ^ (80*stride k 0) := by
  unfold band EdenReads.trim
  rw [Nat.shiftLeft_eq,Nat.one_mul]
  exact Nat.mod_lt _ (Nat.two_pow_pos _)

theorem index_lt (ha : a ≤ cut k) (hi : i < stride k 0) :
    a * stride k 0 + i < count k := by
  have hh : count k = (cut k + 1) * stride k 0 := by
    rw [count,stride,Nat.sub_zero,show 6+k=(5+k)+1 by omega,Nat.pow_succ']
  have r := Nat.mul_le_mul_right (stride k 0) (show a+1 ≤ cut k + 1 by omega)
  rw [Nat.succ_mul,← hh] at r
  omega

theorem last_digit (k a i : Nat) :
    digit k (a*stride k 0+i) (5+k) = i%(cut k+1) := by
  have h := rest_digit k a i (4+k) (by omega)
  rwa [show 4+k+1=5+k by omega,show 5+k-1-(4+k)=0 by omega,Nat.pow_zero,Nat.div_one] at h

theorem nested_lane {B d : Nat} (x j : Nat) (hd : d < B) :
    lane (Width.lane (80*B-1) x j) d = lane x (B*j+d) := by
  apply EdenReads.lane_ext
  intro r hr
  have e : 80*B-1+1 = 80*B := by omega
  have u : 80*d+r < 80*B := by omega
  rw [Width.lane,e,Nat.testBit_mod_two_pow,decide_eq_true u,Bool.true_and,Nat.testBit_shiftRight]
  congr 1
  ring

theorem live_lane (hi : i < stride k 0) (hs : s ≤ cut k) :
    lane (live k s) i = if s ≤ i%(cut k+1) then full else 0 := by
  let B := cut k+1
  have hb : 0 < B := Nat.succ_pos _
  have small : ((1 <<< (80*(B-s))) - 1) <<< (80*s) < Width.radix (80*B-1) := by
    rw [Width.radix,Nat.shiftLeft_eq,Nat.shiftLeft_eq,Nat.one_mul]
    have h := Nat.mul_lt_mul_of_pos_right (show 2^(80*(B-s))-1 < 2^(80*(B-s)) from
      Nat.sub_lt (Nat.two_pow_pos _) (by decide)) (Nat.two_pow_pos (80*s))
    rw [← Nat.pow_add] at h
    exact Nat.lt_of_lt_of_le h (Nat.pow_le_pow_right (by decide) (by unfold B;omega))
  have hi' : i/B < B^(4+k) := by
    rw [Nat.div_lt_iff_lt_mul hb, ← Nat.pow_succ, show (4+k).succ=5+k by omega]
    exact hi
  have hd := Nat.mod_lt i hb
  have aux := nested_lane (live k s) (i/B) hd
  rw [Nat.div_add_mod] at aux
  rw [← aux]
  change lane (Width.lane (80*B-1) (Width.splat (80*B-1) (B^(4+k))
    (((1 <<< (80*(B-s))) - 1) <<< (80*s))) (i/B)) (i%B) = if s ≤ i%B then full else 0
  rw [Width.lane_splat small hi']
  split
  next h =>
    rw [lane_shift_left _ _ _ h, Nat.shiftLeft_eq,Nat.one_mul]
    change EdenReads.lane (2 ^ (80 * (B - s)) - 1) (i % B - s) = full
    apply Nat.eq_of_testBit_eq
    intro r
    unfold full
    rw [Nat.testBit_two_pow_sub_one]
    by_cases hr : r < 80
    · simp [EdenReads.bit,hr,show 80*(i%B-s)+r < 80*(B-s) by omega]
    · simp [EdenReads.bit,hr]
  next h => exact lane_shift_left_zero _ _ _ (by omega)

def firstAdd (x k t s : Nat) := (x <<< (80*s)) &&& live k (t+s)
def firstSub (x k t s : Nat) := x &&& live k (t+s)

theorem add_lane (hi : i < stride k 0) (hs : t+s ≤ cut k) (x : Nat) :
    lane (firstAdd x k t s) i =
    if t+s ≤ i%(cut k+1) then lane x (i-s) else 0 := by
  rw [firstAdd,lane_and,live_lane hi hs]
  split
  next h =>
    have := Nat.mod_le i (cut k+1)
    rw [lane_shift_left _ _ _ (by omega), maskSelf _ (lane_lt ..)]
  next => simp

theorem sub_lane (hi : i < stride k 0) (hs : t+s ≤ cut k) (x : Nat) :
    lane (firstSub x k t s) i =
    if t+s ≤ i%(cut k+1) then lane x i else 0 := by
  rw [firstSub,lane_and,live_lane hi hs]
  split
  · rw [maskSelf _ (lane_lt ..)]
  · simp

theorem gband (hk : k < 6) (ha : a ≤ cut k) (hi : i < stride k 0) :
    2^46-2^38 ≤ lane (band k a (G k)) i ∧ lane (band k a (G k)) i ≤ 2^46+2^38 := by
  rw [band_lane hi]; exact gsmall hk (index_lt ha hi)

def safe (k y m : Nat) := ∀ i < stride k 0,
    2^46-2^42-2^40*m ≤ lane y i ∧ lane y i ≤ 2^46+2^42+2^40*m

theorem max_cut (hk : k < 6) : cut k ≤ 13 := by
  match k with
  | 0 | 1 | 2 | 3 | 4 | 5 => decide
  | _+6 => omega

theorem bump {v : Nat} (hk : k < 6) (ha : a ≤ cut k)
    (hs : t+(j+1) ≤ cut k) (h : safe k v j) :
    let l := firstAdd (band k a (G k)) k t (j+1)
    let r := firstSub (band k a (G k)) k t (j+1)
    let z := v+2*l-2*r
    safe k z (j+1) ∧ ∀ i < stride k 0,
      (lane z i:Int) = (lane v i:Int) + 2*((lane l i:Int) - (lane r i:Int)) := by
  let n := stride k 0
  let x := band k a (G k)
  let l := firstAdd x k t (j+1)
  let r := firstSub x k t (j+1)
  have cutBound := max_cut hk
  have lr (i) (hi : i<n) :
      lane l i ≤ 2^46+2^38 ∧ lane r i ≤ 2^46+2^38 ∧
      lane l i ≤ lane r i+2^39 ∧ lane r i ≤ lane l i+2^39 := by
    rw [show l = firstAdd x k t (j+1) from rfl,show r = firstSub x k t (j+1) from rfl,
      add_lane hi hs,sub_lane hi hs]
    have h₁ := gband hk ha hi
    have h₂ := gband hk ha (show i-(j+1) < stride k 0 from Nat.lt_of_le_of_lt (Nat.sub_le ..) hi)
    unfold x
    split <;> omega
  have l2 (i) (hi : i<n) : lane (2*l) i = 2*lane l i :=
    lane_mul (n:=n) (fun u hu => by have := lr u hu;omega) hi
  have r2 (i) (hi : i<n) : lane (2*r) i = 2*lane r i :=
    lane_mul (n:=n) (fun u hu => by have := lr u hu;omega) hi
  have plus (i) (hi : i<n) : lane (v+2*l) i = lane v i + 2*lane l i := by
    rw [lane_add (n:=n) _ hi,l2 i hi]
    intro u hu
    rw [l2 u hu]
    have := h u hu
    have := lr u hu
    omega
  have rhs : 2*r < 2^(80*n) := by
    have rs : r < 2^(80*n) :=
      Nat.lt_of_le_of_lt Nat.and_le_left (band_sm k a (G k))
    exact ((Rep.of_small rs).mul (a:=2) (fun i hi => by have := lr i hi;omega)).small
  have le (i) (hi : i<n) : lane (2*r) i ≤ lane (v+2*l) i := by
    rw [r2 i hi,plus i hi]
    have := lr i hi
    have := h i hi
    omega
  have sub (i) (hi : i<n) :
      lane (v+2*l-2*r) i = lane v i+2*lane l i-2*lane r i := by
    rw [lane_sub (le_of_lanes rhs le) le hi,r2 i hi,plus i hi]
  constructor
  · intro i hi
    change 2^46-2^42-2^40*(j+1) ≤ lane (v+2*l-2*r) i ∧
        lane (v+2*l-2*r) i ≤ 2^46+2^42+2^40*(j+1)
    rw [sub i hi]
    have := lr i hi
    have := h i hi
    omega
  · intro i hi
    change (lane (v+2*l-2*r) i:Int) = (lane v i:Int) + 2*((lane l i:Int) - (lane r i:Int))
    rw [sub i hi]
    have := lr i hi
    have := h i hi
    omega
#print axioms EdenStencil.bump
end EdenStencil
