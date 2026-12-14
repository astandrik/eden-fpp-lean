import ReadRegular

/-! A coordinate replacement moves an entire collection of equal-size intervals
inside fixed-stride blocks. No data-dependent or witness-dependent reads remain. -/
namespace EdenReads

theorem at_small {stride x : Nat} (h : x < 2^(80*stride)) (s : Nat) :
    repeatAt stride x s < 2^(80*(stride*s)) := by
  induction s with
  | zero => simp [repeatAt]
  | succ s ih =>
    rw [repeatAt,Nat.mul_succ]
    have u := join_small (x := x) (n := stride) ih
    rw [Nat.add_comm (stride*s)]
    simpa [join,Nat.shiftLeft_eq 1,Nat.mod_eq_of_lt h] using u

theorem at_lane {n x k j i : Nat} (hx : x < 2^(80*n)) (hj : j < k) (hi : i < n) :
    lane (repeatAt n x k) (n*j+i) = lane x i := by
  induction k generalizing j with
  | zero => omega
  | succ k ih =>
    have eq : repeatAt n x (k+1) = join n x (repeatAt n x k) := by
      simp [repeatAt,join,Nat.shiftLeft_eq 1,Nat.mod_eq_of_lt hx]
    rw [eq]
    cases j with
    | zero => simpa using join_left x (repeatAt n x k) hi
    | succ j =>
      rw [show n*j.succ+i = n+(n*j+i) by rw [Nat.mul_succ]; omega,join_right]
      exact ih (by omega)

theorem power_small {n x : Nat} (B w : Nat) (hx : x < 2^(80*n)) :
    repeatPower B n x w < 2^(80*(n*B^w)) := by
  induction w with
  | zero => simpa [repeatPower] using hx
  | succ w ih =>
    rw [repeatPower,Nat.pow_succ,← Nat.mul_assoc n]
    exact at_small ih B

theorem power_lane {B n x w j i : Nat} (hB : 0 < B) (hx : x < 2^(80*n))
    (hj : j < B^w) (hi : i < n) :
    lane (repeatPower B n x w) (n*j+i) = lane x i := by
  induction w generalizing j with
  | zero =>
    have : j = 0 := by simpa using hj
    simp [this,repeatPower]
  | succ w ih =>
    have hp : 0 < B^w := Nat.pow_pos hB
    have qa : j/B^w < B := (Nat.div_lt_iff_lt_mul hp).mpr (by rwa [← Nat.pow_succ'])
    have qb := Nat.mod_lt j hp
    have u := Nat.mul_le_mul_left n qb
    rw [Nat.mul_succ] at u
    have whole : n*j+i = (n*B^w)*(j/B^w)+(n*(j%B^w)+i) := by
      calc
        _ = n*(B^w*(j/B^w)+j%B^w)+i := by rw [Nat.div_add_mod]
        _ = _ := by ring
    rw [repeatPower,whole,at_lane (power_small B w hx) qa (by omega),ih qb]

def fieldMask (B h stride width off : Nat) :=
  repeatPower B stride (((1 <<< (80*width))-1) <<< (80*off)) h

private theorem field_at {B h stride width off j y : Nat}
    (hB : 0 < B) (hoff : off+width ≤ stride) (hj : j < B^h) (hy : y < stride) :
    Wide.lane (fieldMask B h stride width off) (stride*j+y) =
      if off ≤ y ∧ y < off+width then 2^80-1 else 0 := by
  have sm : (((1 <<< (80*width))-1) <<< (80*off)) < 2^(80*stride) := by
    rw [Nat.shiftLeft_eq,Nat.shiftLeft_eq,Nat.one_mul]
    have u := Nat.mul_lt_mul_of_pos_right (show 2^(80*width)-1 < 2^(80*width) by
      have := Nat.two_pow_pos (80*width); omega) (Nat.two_pow_pos (80*off))
    rw [← Nat.pow_add] at u
    exact Nat.lt_of_lt_of_le u (Nat.pow_le_pow_right (by decide) (by omega))
  change lane (fieldMask B h stride width off) _ = _
  rw [fieldMask,power_lane hB sm hj hy]
  apply Nat.eq_of_testBit_eq
  intro r
  by_cases e : r < 80
  · rw [bit,decide_eq_true e,Bool.true_and,Nat.testBit_shiftLeft,Nat.shiftLeft_eq,
      Nat.one_mul,Nat.testBit_two_pow_sub_one]
    split
    next h =>
      rw [Nat.testBit_two_pow_sub_one,decide_eq_true e,
        decide_eq_true (show 80*y+r ≥ 80*off by omega),
        decide_eq_true (show 80*y+r-80*off < 80*width by omega)]
      rfl
    next h =>
      by_cases a : off ≤ y
      · simp [show ¬ 80*y+r-80*off < 80*width by omega]
      · simp [show ¬ 80*y+r ≥ 80*off by omega]
  · split <;> simp only [bit, Nat.testBit_two_pow_sub_one,decide_eq_false e,
      Nat.zero_testBit,Bool.false_and]

theorem shift_repeat (stride x k s : Nat) :
    repeatAt stride x s <<< k = repeatAt stride (x <<< k) s := by
  induction s with
  | zero => simp [repeatAt]
  | succ s ih =>
    rw [repeatAt,repeatAt,Nat.shiftLeft_or_distrib,← ih,← Nat.shiftLeft_add,
      ← Nat.shiftLeft_add,Nat.add_comm (80*stride)]

theorem shift_power (B stride x k h : Nat) :
    repeatPower B stride x h <<< k = repeatPower B stride (x <<< k) h := by
  induction h with
  | zero => rfl
  | succ h ih => rw [repeatPower,repeatPower,shift_repeat,ih]

theorem shift_field (B h stride width d : Nat) :
    fieldMask B h stride width 0 <<< (80*d) = fieldMask B h stride width d := by
  simp [fieldMask,shift_power]

def takePart (B h stride D width off d x : Nat) :=
  ((x >>> (80*off)) &&& fieldMask B h stride width 0) <<< (80*(D*d))

theorem takePart_lane {B h stride D width off d i x j y : Nat}
    (hB : 0 < B) (hD : width ≤ D) (hs : D*B ≤ stride) (hd : d < B)
    (hj : j < B^h) (hi : i < B) (hy : y < width) :
    Wide.lane (takePart B h stride D width off d x) (stride*j+(D*i+y)) =
    if i = d then Wide.lane x (stride*j+(off+y)) else 0 := by
  have a := Nat.mul_le_mul_left D hd
  have b := Nat.mul_le_mul_left D hi
  rw [Nat.mul_succ] at a b
  have e : D*d ≤ D*i+y ∧ D*i+y < D*d+width ↔ i = d := by
    rcases Nat.lt_trichotomy i d with v|v|v
    · have u := Nat.mul_le_mul_left D v
      rw [Nat.mul_succ] at u
      omega
    · rw [v]; omega
    · have u := Nat.mul_le_mul_left D v
      rw [Nat.mul_succ] at u
      omega
  rw [takePart,Nat.shiftLeft_and_distrib,shift_field,Wide.lane_and,field_at hB (by omega) hj (by omega)]
  simp only [e]
  split
  next v =>
    subst i
    rw [Nat.and_two_pow_sub_one_of_lt_two_pow (Wide.lane_lt ..),
      Wide.lane_shift_left _ _ _ (by omega),Wide.lane_shift_right]
    congr 1
    omega
  · simp

def scatter (B h stride D width : Nat) (off : Nat → Nat) (x : Nat) : Nat → Nat
  | 0 => 0
  | d+1 => scatter B h stride D width off x d ||| takePart B h stride D width (off d) d x

theorem scatter_lane {B h stride D width i x j y : Nat} {off : Nat → Nat}
    (hB : 0 < B) (hD : width ≤ D) (hs : D*B ≤ stride)
    (hj : j < B^h) (hi : i < B) (hy : y < width) :
    Wide.lane (scatter B h stride D width off x B) (stride*j+(D*i+y)) =
      Wide.lane x (stride*j+(off i+y)) := by
  have aux (s : Nat) (hsB : s ≤ B) :
      Wide.lane (scatter B h stride D width off x s) (stride*j+(D*i+y)) =
        if i < s then Wide.lane x (stride*j+(off i+y)) else 0 := by
    induction s with
    | zero => simp [scatter,Wide.lane]
    | succ s ih =>
      rw [scatter,Wide.lane_or,ih (by omega),takePart_lane hB hD hs (by omega) hj hi hy]
      rcases Nat.lt_trichotomy i s with u|u|u
      · simp [u,show i ≠ s by omega,show i < s+1 by omega]
      · subst i; simp
      · simp [show ¬i < s by omega,show i ≠ s by omega,show ¬i < s+1 by omega]
  simpa only [if_pos hi] using aux B (Nat.le_refl B)

end EdenReads
