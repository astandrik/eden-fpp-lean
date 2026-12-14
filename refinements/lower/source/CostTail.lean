import BaseFast
import LowerCached

/-! A stricter test at the first saturated gap pays for all later signed steps6.
Both floors and ceilings are the original Euclidean integer operations. -/
namespace EdenLower.IntScan.Split
open Blocks
open Quinn

variable {g f R u : ITables} {k m : ℕ} {x : Word k}

/-- Sufficient lower bound6 at the one saturated cell on each level. -/
def cellMin : Nat → Int
  | 0 => 33893059
  | 1 => 3235655
  | 2 => -224351
  | 3 => -71083
  | 4 => -6216
  | _ => -28

def reserve (k m : ℕ) : ℤ :=
  if m = cut k then
    match k with
    | 2 => 187335
    | 3 => 41749
    | _ => 0
  else 0

def cell (R : ITables) (k : ℕ) : ℤ :=
  if k < 5 then R (k+1) (lastTip (k+1)) else -28

def minDiscount (k : ℕ) : ℕ → ℤ
  | 0 => lowerZ k
  | i+1 => 59 * minDiscount k i / 100

/-- All residual transitions after explicit tests are scalar arithmetic independent of x.
The bound6 at the saturated cell also implies the original threshold test. -/
theorem constants : ∀ j : Fin 6,
    ceilingZ j ≤ cellMin j ∧ cut j < 16 ∧ lastGap j < 16 ∧ 0 < cut j ∧
    ∀ i : Fin 16, EdenBaseFast.stop j ≤ i.val → i.val < lastGap j →
      rawTip j - 200 * minDiscount j (i.val+1) + 100 * reserve j (i.val+1) ≤
        41 * cellMin j + 59 * reserve j i.val := by
  decide +kernel

theorem scalar (hk : k < 6) (hd : EdenBaseFast.stop k ≤ m) (hm : m < lastGap k) :
    rawTip k - 200 * minDiscount k (m+1) + 100 * reserve k (m+1) ≤
      41 * cellMin k + 59 * reserve k m :=
  (constants ⟨k,hk⟩).2.2.2.2 ⟨m, hm.trans (constants ⟨k,hk⟩).2.2.1⟩ hd hm

theorem reserve_nonneg (k m : ℕ) : 0 ≤ reserve k m := by
  unfold reserve
  split
  · split <;> decide
  · exact le_rfl

theorem cell_eq (R : ITables) (hk : k < 6) (x : Word k) (hm : cut k ≤ m) :
    bound6 R x m 0 = cell R k := by
  have hh : group x m 0 = lastTip (k+1) := by
    funext j
    have mono : cut (k+1) ≤ cut k := by interval_cases k <;> decide
    have le := mono.trans hm
    unfold group lastTip
    rw [show 5+(k+1) = 6+k by omega]
    split <;> omega
  rw [bound6, cell, hh]

def state (g u : ITables) {k : ℕ} (x : Word k) : ℕ → ℤ × ℤ
  | 0 => (g k x, cachedCost g u x 0)
  | i+1 => advance g x (i+1) (state g u x i)

/-- The only strengthened comparison is at m = cut k. -/
def Gap (g R u : ITables) {k : ℕ} (x : Word k) (m : ℕ) : Prop :=
  (state g u x m).2 + cachedCost g u (high x m) (min (cut k) (digit x 0 + m)) +
    reserve k m ≤ bound6 R x m 0

theorem state_discount (u : ITables) (floor : lowerZ k ≤ g k x) (m : ℕ) :
    minDiscount k m ≤ (state g u x m).1 := by
  induction m with
  | zero => exact floor
  | succ m ih =>
    rw [minDiscount, state, advance]
    dsimp only
    omega

theorem state_eq (hk : k < 6) (bases : Bases g f R u k) (hx : Good x) (m : ℕ) :
    state g u x m = steps6 (pad6 g) (pad6 f) (pad6 R) x m := by
  induction m with
  | zero =>
    rw [state, steps6, pad_good6 g hk hx, cachedCost_eq hk bases hx]
  | succ m ih => rw [state, ih, advance_eq g f R hk]

theorem saturated (g R u : ITables) (hk : k < 6) (x : Word k) (hd : cut k ≤ m) :
    Gap g R u x m ↔ (state g u x m).2 + u k (firstTip k) + reserve k m ≤ cell R k := by
  have hh : high x m = firstTip k := by
    funext i
    unfold high firstTip
    split <;> omega
  rw [Gap, hh, min_eq_left (show cut k ≤ digit x 0 + m by omega), cell_eq R hk x hd,
    cachedCost, vertical_eq g hk (good_firstTip k), vert_cut _ (good_firstTip k), mul_zero,
    add_zero]

theorem tip_eq (hk : k < 6) (bases : Bases g f R u k) (ht : checkTip6 g f R k = true) :
    41 * u k (firstTip k) + 200 * g k (lastTip k) = rawTip k := by
  rw [checkTip6, decide_eq_true_eq, tip6, pad_good6 g hk (good_lastTip k),
    ← bases _ (good_firstTip k)] at ht
  exact ht

/-- No sign restriction on either charge, the discount, the cap, or the tail. -/
theorem signed_step (p a b d lo U G T B C : ℤ)
    (previous : p + U + a ≤ B) (ht : 41 * U + 200 * G = T)
    (hd : lo ≤ d) (hc : C ≤ B) (h : T - 200 * lo + 100 * b ≤ 41 * C + 59 * a) :
    (59 * p + 99) / 100 + 2 * (G - d) + U + b ≤ B := by
  omega

theorem cutoff_stop (k : ℕ) (hk : k < 6) : cut k ≤ EdenBaseFast.stop k := by
  interval_cases k <;> decide

theorem next_gap (hk : k < 6) (hd : EdenBaseFast.stop k ≤ m) (hm : m < lastGap k)
    (floor : lowerZ k ≤ g k x) (hc : cellMin k ≤ cell R k)
    (ht : 41 * u k (firstTip k) + 200 * g k (lastTip k) = rawTip k)
    (before : Gap g R u x m) : Gap g R u x (m+1) := by
  have hd' := (cutoff_stop k hk).trans hd
  rw [saturated g R u hk x hd'] at before
  rw [saturated g R u hk x (by omega : cut k ≤ m+1)]
  have step := signed_step _ _ _ _ _ _ _ _ _ _ before ht
    (state_discount u floor (m+1)) hc (scalar hk hd hm)
  rw [state, advance, fixed_raised x _ (by omega : cut k ≤ m+1)]
  exact step

theorem through_tail (hk : k < 6) (floor : lowerZ k ≤ g k x) (hc : cellMin k ≤ cell R k)
    (ht : 41 * u k (firstTip k) + 200 * g k (lastTip k) = rawTip k)
    (early : ∀ i, 0 < i → i ≤ EdenBaseFast.stop k → Gap g R u x i)
    (pos : 0 < m) (hm : m ≤ lastGap k) : Gap g R u x m := by
  have hp : 0 < cut k := (constants ⟨k,hk⟩).2.2.2.1
  have hd := cutoff_stop k hk
  induction m with
  | zero => omega
  | succ m ih =>
    rcases Nat.lt_or_ge m (EdenBaseFast.stop k) with lt | ge
    · exact early _ pos lt
    · exact next_gap hk ge hm floor hc ht (ih (by omega) (by omega))

theorem different_of_gap (hk : k < 6) (bases : Bases g f R u k) (hx : Good x)
    (h : Gap g R u x m) :
    different6 (pad6 g) (pad6 f) (pad6 R) x m ≤ bound6 (pad6 R) x m 0 := by
  rw [Gap, state_eq hk bases hx, cachedCost_eq hk bases (good_high x _),
    bound_unpad R hx _ _ (.inr rfl)] at h
  exact (le_add_of_nonneg_right (reserve_nonneg k m)).trans h

end EdenLower.IntScan.Split
