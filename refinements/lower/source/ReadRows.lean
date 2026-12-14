import ReadMirror

/-! Split a reflected table by its most significant digit. A fixed outer
column becomes a row by extracting one lane in each B-lane chunk. -/
namespace EdenReads

def subRow (B w x a : Nat) := trim (B^(w+1)) (x >>> (80*(B^(w+1)*a)))

theorem subRow_lane {B w x a i : Nat} (hi : i < B^(w+1)) :
    Wide.lane (subRow B w x a) i = Wide.lane x (B^(w+1)*a+i) :=
  (trim_lane _ hi).trans (Wide.lane_shift_right ..)

def colMask (B n b : Nat) :=
  Wide.Width.splat (80*B-1) n ((2^80-1) <<< (80*b))

private theorem nested {B b : Nat} (x j : Nat) (hb : b < B) :
    lane (Wide.Width.lane (80*B-1) x j) b = lane x (B*j+b) := by
  apply lane_ext
  intro r hr
  have e : 80*B-1+1 = 80*B := by omega
  have u : 80*b+r < 80*B := by omega
  rw [Wide.Width.lane, e, Nat.testBit_mod_two_pow, decide_eq_true u, Bool.true_and,
    Nat.testBit_shiftRight]
  congr 1
  ring

theorem colMask_lane {B n d b j : Nat} (hd : d < B) (hb : b < B) (hj : j < n) :
    Wide.lane (colMask B n b) (B*j+d) = if d = b then 2^80-1 else 0 := by
  have small : ((2^80-1) <<< (80*b)) < Wide.Width.radix (80*B-1) := by
    rw [Wide.Width.radix,Nat.shiftLeft_eq]
    have h := Nat.mul_lt_mul_of_pos_right (show 2^80-1 < 2^80 by decide)
      (Nat.two_pow_pos (80*b))
    rw [← Nat.pow_add] at h
    exact Nat.lt_of_lt_of_le h (Nat.pow_le_pow_right (by decide) (by omega))
  change lane (Wide.Width.splat (80*B-1) n ((2^80-1) <<< (80*b))) (B*j+d) = _
  rw [← nested _ _ hd,Wide.Width.lane_splat small hj,lane_wide]
  rcases Nat.lt_trichotomy d b with h|h|h
  · rw [Wide.lane_shift_left_zero _ _ _ h,if_neg (by omega)]
  · subst d
    rw [Wide.lane_shift_left _ _ _ (by omega),Nat.sub_self,if_pos rfl]
    rfl
  · rw [Wide.lane_shift_left _ _ _ (by omega),if_neg (by omega)]
    exact Wide.lane_high (n := 1) (by decide) (by omega)

def colPart (B w x a b : Nat) :=
  ((subRow B w x b >>> (80*a)) <<< (80*b)) &&& colMask B (B^w) b

theorem colPart_lane {B w x a b d j : Nat}
    (ha : a < B) (hb : b < B) (hd : d < B) (hj : j < B^w) :
    Wide.lane (colPart B w x a b) (B*j+d) =
      if d = b then Wide.lane x (B^(w+1)*d+(B*j+a)) else 0 := by
  rw [colPart,Wide.lane_and,colMask_lane hd hb hj]
  split
  next eq =>
    subst d
    have h : B*j + a < B^(w+1) := by
      have u := Nat.mul_le_mul_left B hj
      rw [Nat.mul_succ] at u
      rw [Nat.pow_succ']
      omega
    rw [Nat.and_two_pow_sub_one_of_lt_two_pow (Wide.lane_lt ..),
      Wide.lane_shift_left _ _ _ (by omega),Nat.add_sub_cancel,
      Wide.lane_shift_right,Nat.add_comm a,subRow_lane h]
  · simp

def gatherCol (B w x a : Nat) : Nat → Nat
  | 0 => 0
  | s+1 => gatherCol B w x a s ||| colPart B w x a s

theorem gatherCol_lane {B w x a d j s : Nat}
    (ha : a < B) (hd : d < B) (hj : j < B^w) (hs : s ≤ B) :
    Wide.lane (gatherCol B w x a s) (B*j+d) =
      if d < s then Wide.lane x (B^(w+1)*d+(B*j+a)) else 0 := by
  induction s with
  | zero => simp [gatherCol,Wide.lane]
  | succ s ih =>
    rw [gatherCol,Wide.lane_or,ih (by omega),colPart_lane ha (by omega) hd hj]
    rcases Nat.lt_trichotomy d s with h|h|h
    · simp [h,show d ≠ s by omega,show d < s+1 by omega]
    · subst d; simp
    · simp [show ¬d < s by omega,show d ≠ s by omega,show ¬d < s+1 by omega]

def oppRow (B w x a : Nat) :=
  trim (B^(w+1)) (route (midOps B w) (gatherCol B w x a B))

theorem oppRow_lane {B w p x a i : Nat}
    (ok : midCheck B w p = true) (ha : a < B) (hi : i < B^(w+1)) :
    Wide.lane (oppRow B w x a) i =
      Wide.lane x (revDigits B (w+2) (B^(w+1)*a+i)) := by
  have hB : 0 < B := by omega
  have q : i/B < B^w := (Nat.div_lt_iff_lt_mul hB).mpr (by rwa [← Nat.pow_succ])
  rw [oppRow,(mid_rep hB ok _).atLane i hi, Nat.mul_comm _ B,
    gatherCol_lane ha (Nat.mod_lt i hB) (revDigits_lt hB q) (Nat.le_refl B),
    if_pos (Nat.mod_lt i hB),revDigits_outer hB hi a,Nat.mul_comm B]

end EdenReads
#check EdenReads.oppRow_lane
#print axioms EdenReads.oppRow_lane
