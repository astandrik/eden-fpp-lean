import WideOps
import Mathlib.Tactic.Ring

/-! Digit and carry lemmas, parametrised by the number of payload bits. The
arithmetic lemmas themselves can use the entire lane, including the guard bit. -/
namespace Wide.Width

variable {p n x y a i : Nat}

def radix (p : Nat) := 2^(p+1)
def tail (p x i : Nat) := x >>> ((p+1)*i)

theorem one_lt_radix (p : Nat) : 1 < radix p :=
  Nat.one_lt_pow (Nat.succ_ne_zero p) (by decide)

theorem radix_pos (p : Nat) : 0 < radix p := Nat.lt_trans (by decide) (one_lt_radix p)

theorem lane_lt (p x i : Nat) : lane p x i < radix p :=
  Nat.mod_lt _ (radix_pos p)

theorem tail_eq (p x i : Nat) : tail p x i = x / radix p ^ i := by
  rw [tail,Nat.shiftRight_eq_div_pow,Nat.pow_mul]
  rfl

theorem tail_succ (p x i : Nat) : tail p x (i+1) = tail p x i / radix p := by
  rw [tail_eq,tail_eq,Nat.div_div_eq_div_mul,Nat.pow_succ]

theorem tail_zero (p x : Nat) : tail p x 0 = x := by simp [tail_eq]

theorem tail_zero_iff (p x i : Nat) :
    tail p x i = 0 ↔ x < 2 ^ ((p+1)*i) := by
  rw [tail,Nat.shiftRight_eq_div_pow,Nat.div_eq_zero_iff]
  simp

theorem tail_split (p x i : Nat) :
    tail p x i = lane p x i + radix p * tail p x (i+1) := by
  rw [tail_succ]
  exact (Nat.mod_add_div _ _).symm

theorem lane_zero (p i : Nat) : lane p 0 i = 0 := by simp [lane]

theorem lane_shift_right (p x a i : Nat) :
    lane p (x >>> ((p+1)*a)) i = lane p x (a+i) := by
  simp only [lane,Nat.shiftRight_eq_div_pow,Nat.div_div_eq_div_mul,Nat.mul_add,Nat.pow_add]

theorem lane_shift_left (p x a i : Nat) (h : a ≤ i) :
    lane p (x <<< ((p+1)*a)) i = lane p x (i-a) := by
  have t := lane_shift_right p (x <<< ((p+1)*a)) a (i-a)
  rw [Nat.shiftLeft_shiftRight,Nat.add_sub_of_le h] at t
  exact t.symm

theorem lane_shift_left_zero (p x a i : Nat) (h : i < a) :
    lane p (x <<< ((p+1)*a)) i = 0 := by
  obtain ⟨b,hb⟩ := Nat.exists_eq_add_of_le (show i + 1 ≤ a from h)
  rw [hb]
  change ((x <<< ((p+1)*(i+1+b))) >>> ((p+1)*i)) % (2^(p+1)) = 0
  rw [show (p+1)*(i+1+b) = (p+1)*(1+b) + (p+1)*i by ring]
  rw [Nat.shiftLeft_add,Nat.shiftLeft_shiftRight,Nat.shiftLeft_eq,
    Nat.mul_add,Nat.mul_one,Nat.pow_add]
  rw [Nat.mul_comm (2^(p+1)),← Nat.mul_assoc,Nat.mul_mod_left]

theorem lane_and (p x y i : Nat) :
    lane p (x &&& y) i = (lane p x i &&& lane p y i) := by
  rw [lane,Nat.shiftRight_and_distrib,Nat.and_mod_two_pow]
  rfl

theorem lane_or (p x y i : Nat) :
    lane p (x ||| y) i = (lane p x i ||| lane p y i) := by
  rw [lane,Nat.shiftRight_or_distrib,Nat.or_mod_two_pow]
  rfl

theorem lane_xor (p x y i : Nat) :
    lane p (x ^^^ y) i = (lane p x i ^^^ lane p y i) := by
  rw [lane,Nat.shiftRight_xor_distrib,Nat.xor_mod_two_pow]
  rfl

theorem eq_of_lanes (p : Nat) (h : ∀ i, lane p x i = lane p y i) : x = y := by
  apply Nat.eq_of_testBit_eq
  intro j
  have e := congrArg (fun z : Nat ↦ z.testBit (j % (p+1))) (h (j/(p+1)))
  simp only [lane,Nat.testBit_mod_two_pow,Nat.mod_lt _ (Nat.succ_pos p),decide_true,
    Bool.true_and,Nat.testBit_shiftRight,Nat.div_add_mod] at e
  exact e

/-- Order in every lane implies order of the packed numbers, provided the left
operand has no further nonzero lanes beyond the compared range. -/
theorem le_of_lanes (small : x < 2 ^ ((p+1)*n))
    (h : ∀ j < n, lane p x j ≤ lane p y j) : x ≤ y := by
  have step (i : Nat) (hi : i ≤ n) : tail p x i ≤ tail p y i := by
    induction hi using Nat.decreasingInduction with
    | self =>
      rw [(tail_zero_iff _ _ _).mpr small]
      exact Nat.zero_le _
    | of_succ i hi ih =>
      rw [tail_split p x i,tail_split p y i]
      exact Nat.add_le_add (h i hi) (Nat.mul_le_mul_left _ ih)
  simpa only [tail_zero] using step 0 (Nat.zero_le _)

private theorem next_of_eq {p x i v q : Nat}
    (h : tail p x i = v + radix p * q) (hv : v < radix p) :
    tail p x (i+1) = q ∧ lane p x i = v := by
  rw [tail_succ]
  change tail p x i / radix p = q ∧ tail p x i % radix p = v
  rw [h,Nat.add_mul_div_left _ _ (radix_pos p),Nat.div_eq_of_lt hv,Nat.zero_add,
    Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hv]
  exact ⟨rfl,rfl⟩

private theorem next_add (he : tail p (x+y) i = tail p x i + tail p y i)
    (safe : lane p x i + lane p y i < radix p) :
    tail p (x+y) (i+1) = tail p x (i+1) + tail p y (i+1) ∧
    lane p (x+y) i = lane p x i + lane p y i := by
  apply next_of_eq _ safe
  rw [he,tail_split p x i,tail_split p y i,Nat.mul_add]
  omega

theorem tail_add (safe : ∀ j < n, lane p x j + lane p y j < radix p) :
    tail p (x+y) n = tail p x n + tail p y n := by
  induction n with
  | zero => simp [tail_zero]
  | succ k ih =>
    exact (next_add (ih (fun j hj ↦ safe j (by omega))) (safe k (by omega))).1

theorem lane_add (safe : ∀ j < n, lane p x j + lane p y j < radix p) (hi : i < n) :
    lane p (x+y) i = lane p x i + lane p y i :=
  (next_add (tail_add (fun j hj ↦ safe j (by omega))) (safe i hi)).2

private theorem next_mul (he : tail p (a*x) i = a * tail p x i)
    (safe : a * lane p x i < radix p) :
    tail p (a*x) (i+1) = a * tail p x (i+1) ∧ lane p (a*x) i = a * lane p x i := by
  apply next_of_eq _ safe
  rw [he,tail_split p x i]
  ring

theorem tail_mul (safe : ∀ j < n, a * lane p x j < radix p) :
    tail p (a*x) n = a * tail p x n := by
  induction n with
  | zero => simp [tail_zero]
  | succ k ih =>
    exact (next_mul (ih (fun j hj ↦ safe j (by omega))) (safe k (by omega))).1

theorem lane_mul (safe : ∀ j < n, a * lane p x j < radix p) (hi : i < n) :
    lane p (a*x) i = a * lane p x i :=
  (next_mul (tail_mul (fun j hj ↦ safe j (by omega))) (safe i hi)).2

private theorem next_sub (hxy : y ≤ x)
    (he : tail p (x-y) i = tail p x i - tail p y i) (safe : lane p y i ≤ lane p x i) :
    tail p (x-y) (i+1) = tail p x (i+1) - tail p y (i+1) ∧
    lane p (x-y) i = lane p x i - lane p y i := by
  apply next_of_eq _ (lt_of_le_of_lt (Nat.sub_le _ _) (lane_lt p x i))
  have hh : tail p y (i+1) ≤ tail p x (i+1) := by
    rw [tail_eq,tail_eq]
    exact Nat.div_le_div_right hxy
  have h := Nat.mul_le_mul_left (radix p) hh
  rw [he,tail_split p x i,tail_split p y i,Nat.mul_sub]
  omega

theorem tail_sub (hxy : y ≤ x) (safe : ∀ j < n, lane p y j ≤ lane p x j) :
    tail p (x-y) n = tail p x n - tail p y n := by
  induction n with
  | zero => simp [tail_zero]
  | succ k ih =>
    exact (next_sub hxy (ih (fun j hj ↦ safe j (by omega))) (safe k (by omega))).1

theorem lane_sub (hxy : y ≤ x) (safe : ∀ j < n, lane p y j ≤ lane p x j) (hi : i < n) :
    lane p (x-y) i = lane p x i - lane p y i :=
  (next_sub hxy (tail_sub hxy (fun j hj ↦ safe j (by omega))) (safe i hi)).2

end Wide.Width
