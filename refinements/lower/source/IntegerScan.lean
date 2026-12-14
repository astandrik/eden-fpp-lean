import IntegerCost

/-! The two signed integer recurrences and a finite purely integer
certificate sufficient for the real-valued scanner. -/

namespace EdenLower.IntScan

theorem floor_q (z : ℤ) : ⌊q * (z:ℝ)⌋ = 59 * z / 100 := by
  have h := floor_div (59*z) 100
  norm_num only [Int.cast_mul, Int.cast_ofNat, Nat.cast_ofNat] at h
  rw [q, div_mul_eq_mul_div, h]

theorem ceil_q (z : ℤ) : ⌈q * (z:ℝ)⌉ = (59*z + 99) / 100 := by
  have h := ceil_div (59*z) 100 (by decide)
  norm_num only [Int.cast_mul, Int.cast_ofNat, Nat.cast_ofNat] at h
  rw [q, div_mul_eq_mul_div, h]
  congr 1
  omega

/-- Discounted lower price and upper charge at each positive gap.
The second component uses the newly rounded first component. -/
def steps (g f R : ITables) {k : ℕ} (x : Word k) : ℕ → ℤ × ℤ
  | 0 => (g k x, cost g f R k x 0)
  | m+1 =>
    let p := steps g f R x m
    let d := 59 * p.1 / 100
    (d, (59 * p.2 + 99) / 100 + 2 * (g k (raised x (m+1)) - d))

noncomputable def realCost (g f R : ITables) : Costs :=
  costOf (castTables g) (castTables f) (castTables R)

theorem steps_eq (g f R : ITables) {k : ℕ} (x : Word k) (m : ℕ) :
    discount (castTables g) x m = ((steps g f R x m).1:ℝ) ∧
    rounded (realCost g f R) (castTables g) x m = ((steps g f R x m).2:ℝ) := by
  induction m with
  | zero => exact ⟨rfl, cost_eq g f R k x 0⟩
  | succ m ih =>
    rw [rounded, discount, ih.1, ih.2, steps, floor_q, ceil_q]
    simp only [castTables, Int.cast_add, Int.cast_sub, Int.cast_mul, Int.cast_ofNat, and_self]

def bound (R : ITables) {k : ℕ} (x : Word k) (m t : ℕ) : ℤ :=
  if k < 4 then R (k+1) (group x m t) else 0

def same (g f R : ITables) {k : ℕ} (x : Word k) (t : ℕ) : ℤ :=
  cost g f R k x t + cost g f R k (back x t) (digit x 0)

def different (g f R : ITables) {k : ℕ} (x : Word k) (m : ℕ) : ℤ :=
  (steps g f R x m).2 + cost g f R k (high x m) (min (cut k) (digit x 0 + m))

def tip (g f R : ITables) (k : ℕ) : ℤ :=
  41 * cost g f R k (firstTip k) (cut k) + 200 * g k (lastTip k)

theorem bound_eq (R : ITables) {k : ℕ} (x : Word k) (m t : ℕ) :
    cap (castTables R) x m t = (bound R x m t:ℝ) := by
  simp only [cap, castTables, bound, Int.cast_ite, Int.cast_zero]

theorem same_eq (g f R : ITables) {k : ℕ} (x : Word k) (t : ℕ) :
    equalCost (realCost g f R) x t = (same g f R x t:ℝ) := by
  simp only [same, equalCost, realCost, cost_eq, Int.cast_add]

theorem different_eq (g f R : ITables) {k : ℕ} (x : Word k) (m : ℕ) :
    rounded (realCost g f R) (castTables g) x m + otherCost (realCost g f R) x m =
      (different g f R x m:ℝ) := by
  rw [(steps_eq g f R x m).2]
  simp only [otherCost, realCost, cost_eq, different, Int.cast_add]

theorem tip_eq (g f R : ITables) (k : ℕ) :
    41 * realCost g f R k (firstTip k) (cut k) + 200 * castTables g k (lastTip k) =
      (tip g f R k:ℝ) := by
  rw [realCost, cost_eq]
  simp only [tip, castTables, Int.cast_add, Int.cast_mul, Int.cast_ofNat]

def minZ : ℕ → ℤ
  | 0 => 3174609244
  | 1 => -1000000015
  | 2 => -99999998
  | 3 => -48000002
  | _ => -211336

def tailZ : ℕ → ℤ
  | 0 => 1003096008
  | 1 => -1600019319
  | 2 => -841798329
  | 3 => -686813830
  | _ => -5142185

def thresholdZ : ℕ → ℤ
  | 0 => 24465757
  | 1 => 3233656
  | 2 => -20426499
  | 3 => -16665997
  | _ => -124780

theorem constants_eq (k : ℕ) (hk : k < 5) :
    minimum k = (minZ k:ℝ) ∧ scaledTail k = (tailZ k:ℝ) ∧ threshold k = (thresholdZ k:ℝ) := by
  interval_cases k <;> norm_num [minimum, minZ, scaledTail, tailZ, threshold, thresholdZ]

/-- Every arithmetic field is a comparison of integers. In particular,
the cell condition can have a positive threshold even for a negative tail. -/
structure Conditions (g f R : ITables) : Prop where
  floors : ∀ k < 5, ∀ x : Word k, Good x → minZ k ≤ g k x
  equal : ∀ k < 5, ∀ x : Word k, Good x → ∀ t ≤ cut k, Good (back x t) →
    same g f R x t ≤ bound R x 0 t
  unequal : ∀ k < 5, ∀ x : Word k, Good x → ∀ m, 0 < m → m ≤ lastGap k →
    different g f R x m ≤ bound R x m 0
  endValue : ∀ k < 5, tip g f R k = tailZ k
  cell : ∀ k < 5, ∀ x : Word k, Good x → thresholdZ k ≤ bound R x (lastGap k) 0

theorem Conditions.scan {g f R : ITables} (ok : Conditions g f R) :
    Scan (castTables g) (castTables R) (realCost g f R) := by
  constructor
  · intro k hk x hx hzero
    rw [(constants_eq k hk).1]
    exact Int.cast_le.mpr (ok.floors k hk x ⟨hx, hzero⟩)
  · intro k hk x hx t ht hb
    rw [same_eq, bound_eq, Int.cast_le]
    exact ok.equal k hk x hx t ht hb
  · intro k hk x hx m hm hl
    rw [different_eq, bound_eq, Int.cast_le]
    exact ok.unequal k hk x hx m hm hl
  · intro k hk
    rw [tip_eq, (constants_eq k hk).2.1, ok.endValue k hk]
  · intro k hk x hx
    rw [(constants_eq k hk).2.2, bound_eq, Int.cast_le]
    exact ok.cell k hk x hx

end EdenLower.IntScan
