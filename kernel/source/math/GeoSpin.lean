import GeoQuad

/-! Interpretation of the lane-parallel reflection and rotation. -/
namespace WideGeo
set_option exponentiation.threshold 1024
set_option maxHeartbeats 1500000

variable {n x y a b c d i j k : Nat}

def exch (x k a : Nat) := ((x &&& a) <<< k) ||| ((x >>> k) &&& a)

def mirror (x : Nat) :=
  let a := exch x 1 12296327999322933930
  let b := exch a 2 7377796799593760358
  exch b 8 135124483509043230 ||| (b &&& 2161991736144691680) ||| (x &&& 4504149450301441)

def rotate (x k : Nat) :=
  let low := ((1 <<< k) - 1) * 4504149450301441
  let high := m65 - low
  ((x <<< k) &&& high) ||| ((x >>> (13-k)) &&& low)

theorem exchange_item (x : Nat) (hk : k ≤ 80) (ha : a < 2^(80-k)) (hi : i < 8*n) :
    Wide.lane (exchange n x k a) i = exch (Wide.lane x i) k a := by
  simp only [exchange,Wide.lane_or,sub_left x hk ha hi,sub_right x ha hi,exch]

theorem reflect_item (x : Nat) (hi : i < 8*n) :
    Wide.lane (reflect n x) i = mirror (Wide.lane x i) := by
  simp only [reflect,Wide.lane_or,Wide.lane_and,Wide.lane_splat (by decide :
    2161991736144691680 < (2:Nat)^80) hi,
    Wide.lane_splat (by decide : 4504149450301441 < (2:Nat)^80) hi,
    exchange_item _ (by decide : 1 ≤ 80) (by decide : 12296327999322933930 < (2:Nat)^(80-1)) hi,
    exchange_item _ (by decide : 2 ≤ 80) (by decide : 7377796799593760358 < (2:Nat)^(80-2)) hi,
    exchange_item _ (by decide : 8 ≤ 80) (by decide : 135124483509043230 < (2:Nat)^(80-8)) hi,
    mirror]

private theorem masks :
    ∀ q : Fin 13,
      let k := q.val
      let low := ((1 <<< k) - 1) * 4504149450301441
      let high := m65 - low
      (high >>> k) < 2^(80-k) ∧ low < 2^(80-(13-k)) ∧ (high >>> k <<< k) = high ∧
        low < 2^65 ∧ high < 2^65 := by
  decide +kernel

theorem roll_item (x : Nat) (hk : k < 13) (hi : i < 8*n) :
    Wide.lane (roll n x k) i = rotate (Wide.lane x i) k := by
  have a := masks ⟨k,hk⟩
  dsimp only at a
  simp only [roll,Wide.lane_or,sub_left x (by omega : k ≤ 80) a.1 hi,
    sub_right x a.2.1 hi,rotate]
  rw [Nat.shiftLeft_and_distrib,a.2.2.1]

theorem rotate_lt (x : Nat) (hk : k < 13) : rotate x k < 2^65 := by
  have a := masks ⟨k,hk⟩
  dsimp only at a
  exact Nat.or_lt_two_pow (lt_of_le_of_lt Nat.and_le_right a.2.2.2.2)
    (lt_of_le_of_lt Nat.and_le_right a.2.2.2.1)

theorem rotate_zero (k : Nat) : rotate 0 k = 0 := by simp [rotate]

theorem item_roll (hx : ∀ l < n, item x l < 2^80) (hk : k < 13) (hi : i < n) :
    item (roll n x k) i = rotate (item x i) k := by
  apply Wide.eq_of_lanes
  intro r
  by_cases hr : r<8
  · rw [lane_item _ _ hr,roll_item x hk (by omega : 8*i+r < 8*n),← lane_item _ _ hr]
    by_cases hz : r = 0
    · subst r
      simp only [Wide.lane,Nat.mul_zero,Nat.shiftRight_zero,Nat.mod_eq_of_lt (hx i hi),
        Nat.mod_eq_of_lt ((rotate_lt (item x i) hk).trans (by decide : 2^65 < (2:Nat)^80))]
    · rw [Wide.lane_high (n:=1) (hx i hi) (by omega),rotate_zero,
        Wide.lane_high (n:=1) ((rotate_lt _ hk).trans (by decide)) (by omega)]
  · rw [Wide.lane_high (n:=8) (item_lt ..) (by omega),
      Wide.lane_high (n:=1) ((rotate_lt _ hk).trans (by decide)) (by omega)]

def turn (g p k x : Nat) := if g.testBit p then rotate x k else x

def spin (g x : Nat) :=
  let a := if g.testBit 82 then mirror x else x
  turn g 81 8 (turn g 80 4 (turn g 79 2 (turn g 78 1 a)))

theorem sub_align (g x : Nat) (hi : i<n) (hj : j<8) :
    Wide.lane (align n g x) (8*i+j) = spin (item g i) (Wide.lane x (8*i+j)) := by
  have small : 8*i+j < 8*n := by omega
  simp only [align,sub_mux _ _ _ _ _ (by decide : 81 < 640) hi hj,
    sub_mux _ _ _ _ _ (by decide : 80 < 640) hi hj,
    sub_mux _ _ _ _ _ (by decide : 79 < 640) hi hj,
    sub_mux _ _ _ _ _ (by decide : 78 < 640) hi hj,
    sub_mux _ _ _ _ _ (by decide : 82 < 640) hi hj,
    roll_item _ (by decide : 8 < 13) small,roll_item _ (by decide : 4 < 13) small,
    roll_item _ (by decide : 2 < 13) small,roll_item _ (by decide : 1 < 13) small,
    reflect_item _ small,spin,turn]

def required (g x : Nat) :=
  if g.testBit 83 then spin g x else (spin g x &&& m65) <<< 13

theorem sub_need (g t : Nat) (hi : i<n) (hj : j<4) :
    Wide.lane (need n g t) (8*i+j) = required (item g i) (part (item t i) j) := by
  have hj' : j < 8 := by omega
  rw [need,sub_mux _ _ _ _ _ (by decide : 83 < 640) hi hj',
    sub_left _ (by decide : 13 ≤ 80) (by decide : m65 < 2^(80-13)) (by omega : 8*i+j < 8*n),
    sub_align _ _ hi hj',sub_pack _ hi hj]
  rfl

end WideGeo
