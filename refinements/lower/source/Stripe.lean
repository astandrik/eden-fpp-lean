import ReadDigits
import BaseFast

namespace EdenStencil
open Wide
open EdenReads (tagsMap mapAddr)
open EdenBaseFast
set_option maxHeartbeats 1500000
abbrev full : Nat := 2^80 - 1

variable {B w p i n a : Nat}

theorem lane_zero (i : Nat) : lane 0 i = 0 := by simp [lane]
theorem maskSelf (x : Nat) (h : x < 2^80) : x &&& full = x := by
  rw [Nat.and_two_pow_sub_one_eq_mod, Nat.mod_eq_of_lt h]

def field (B w p : Nat) (f : Nat → Nat) :=
  tagsMap B w fun j d ↦ if j = p then f d else 0

theorem digit_mod {r : Nat} (_hB : 0 < B) (hp : p < r) (i : Nat) :
    i % B^r / B^p % B = i / B^p % B := by
  have div : B^p * B ∣ B^r := by rw [← Nat.pow_succ];exact Nat.pow_dvd_pow _ hp
  rw [← Nat.mod_mul_right_div_self (i%B^r) (B^p) B, ← Nat.mod_mul_right_div_self i (B^p) B]
  rw [Nat.mod_mod_of_dvd _ div]

theorem one_term (B p : Nat) (hB : 0 < B) (f : Nat → Nat) (hi : i < B^w) :
    mapAddr B w (fun j d ↦ if j = p then f d else 0) i =
      if p < w then f (i / B^p % B) else 0 := by
  induction w generalizing i with
  | zero => simp [mapAddr]
  | succ w ih =>
    rw [mapAddr,ih (Nat.mod_lt _ (Nat.pow_pos hB))]
    by_cases hw : p < w
    · rw [if_pos hw, if_neg (by omega : w ≠ p), if_pos (by omega : p < w+1),Nat.add_zero,digit_mod hB hw]
    rw [if_neg hw, Nat.zero_add]
    by_cases e : w = p
    · subst p
      have bound : i / B^w < B := by
        rw [Nat.div_lt_iff_lt_mul (Nat.pow_pos hB),Nat.mul_comm,← Nat.pow_succ]
        exact hi
      simp only [if_true, Nat.lt_succ_self, Nat.mod_eq_of_lt bound]
    rw [if_neg e, if_neg (by omega : ¬p < w+1)]

theorem field_lane (hB : 0 < B) (hp : p < w) (hi : i < B^w) (f : Nat → Nat)
    (hf : ∀ d < B, f d < 2^80) : lane (field B w p f) i = f (i / B^p % B) := by
  have ha (j) (hj : j < B^w) :
      mapAddr B w (fun k d ↦ if k = p then f d else 0) j < 2^80 := by
    rw [one_term B p hB _ hj,if_pos hp]; exact hf _ (Nat.mod_lt _ hB)
  rw [field,(EdenReads.tagsMap_rep hB ha).atLane _ hi,one_term B p hB f hi,if_pos hp]

def test (B w p : Nat) (pred : Nat → Bool) := field B w p fun d ↦ if pred d then full else 0
theorem test_lane (hB : 0 < B) (hp : p < w) (hi : i < B^w) (f : Nat → Bool) :
    lane (test B w p f) i = if f (i / B^p % B) then full else 0 := by
  exact field_lane hB hp hi _ (fun d _ ↦ by split <;> decide)

def zeros (B w : Nat) : Nat → Nat
  | 0 => 0
  | j+1 => zeros B w j ||| test B w j (· == 0)

def active (k : Nat) := zeros (cut k+1) (6+k) (6+k)
def middle (k : Nat) := zeros (cut k+1) (5+k) (5+k)

theorem has_succ (B i z : Nat) : hasZero B i (z+1) =
    (hasZero B i z || (i / B^z % B == 0)) := by
  induction z generalizing i with
  | zero => simp [hasZero]
  | succ z ih =>
    rw [hasZero,ih,hasZero,Nat.div_div_eq_div_mul,
      ← Nat.pow_succ',Bool.or_assoc]

theorem zeros_lane (hB : 0 < B) (hp : p ≤ w) (hi : i < B^w) :
    lane (zeros B w p) i = if hasZero B i p then full else 0 := by
  induction p with
  | zero => simp [zeros,lane_zero,hasZero]
  | succ p ih =>
    rw [zeros,lane_or,ih (by omega),test_lane hB hp hi,has_succ]
    cases hasZero B i p <;> cases (i / B^p % B == 0) <;> decide

theorem active_lane {k : Nat} (_hk : k < 6) (hn : n < count k) :
    lane (active k) n = if valid k n then full else 0 :=
  zeros_lane (Nat.succ_pos _) le_rfl hn

theorem middle_lane {k : Nat} (hn : n < stride k 0) :
    lane (middle k) n = if hasZero (cut k+1) n (5+k) then full else 0 :=
  zeros_lane (Nat.succ_pos _) le_rfl hn

#print axioms EdenStencil.active_lane
end EdenStencil
