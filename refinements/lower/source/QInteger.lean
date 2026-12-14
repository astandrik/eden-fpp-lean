import QTransfer

/-! Integer forms of the six costs and the outward-rounded scanner.
The old integer east and vertical terms do not depend on the drift rate. -/
namespace Quinn
open EdenLower EdenLower.IntScan

theorem floor_rate6 (z : ℤ) :
    ⌊test * (z:ℝ)⌋ = 13728492 * z / 10000000 := by
  have h := floor_div (13728492*z) 10000000
  norm_num only [Int.cast_mul, Int.cast_ofNat, Nat.cast_ofNat] at h
  rw [test, div_mul_eq_mul_div, h]

def carry6 (R : ITables) (k : ℕ) (x : Word k) : ℤ :=
  if 0 < k ∧ k < 6 then (R k x + 1) / 2 else 0

theorem carry_eq6 (R : ITables) (k : ℕ) (x : Word k) :
    ⌈chargeIn6 (castTables R) k x⌉ = carry6 R k x := by
  unfold chargeIn6 castTables carry6
  split
  · exact ceil_half _
  · simp

/-- The one-sided bound6 W, using the test rate 13728492 / 10000000. -/
def cost6 (g f R : ITables) (k : ℕ) (x : Word k) (t : ℕ) : ℤ :=
  (∑ j, row g k x j) + f k x - (13728492 * g k x / 10000000) + carry6 R k x +
    2 * vert g k x (atRim k) t

theorem cost_eq6 (g f R : ITables) (k : ℕ) (x : Word k) (t : ℕ) :
    costOf6 (castTables g) (castTables f) (castTables R) k x t = (cost6 g f R k x t:ℝ) := by
  simp only [costOf6, row_eq, carry_eq6, vert_eq, cost6, Int.cast_add, Int.cast_sub,
    Int.cast_mul, Int.cast_ofNat, Int.cast_sum]
  simp only [castTables, floor_rate6]

/-- Discounted lower price and upper charge at each positive gap.
The second component uses the newly rounded first component. -/
def steps6 (g f R : ITables) {k : ℕ} (x : Word k) : ℕ → ℤ × ℤ
  | 0 => (g k x, cost6 g f R k x 0)
  | m+1 =>
    let p := steps6 g f R x m
    let d := 59 * p.1 / 100
    (d, (59 * p.2 + 99) / 100 + 2 * (g k (raised x (m+1)) - d))

noncomputable def realCost6 (g f R : ITables) : Costs :=
  costOf6 (castTables g) (castTables f) (castTables R)

theorem steps_eq6 (g f R : ITables) {k : ℕ} (x : Word k) (m : ℕ) :
    discount (castTables g) x m = ((steps6 g f R x m).1:ℝ) ∧
    rounded (realCost6 g f R) (castTables g) x m = ((steps6 g f R x m).2:ℝ) := by
  induction m with
  | zero => exact ⟨rfl, cost_eq6 g f R k x 0⟩
  | succ m ih =>
    rw [rounded, discount, ih.1, ih.2, steps6, floor_q, ceil_q]
    simp only [castTables, Int.cast_add, Int.cast_sub, Int.cast_mul, Int.cast_ofNat, and_self]

def bound6 (R : ITables) {k : ℕ} (x : Word k) (m t : ℕ) : ℤ :=
  if k < 5 then R (k+1) (group x m t) else -28

def same6 (g f R : ITables) {k : ℕ} (x : Word k) (t : ℕ) : ℤ :=
  cost6 g f R k x t + cost6 g f R k (back x t) (digit x 0)

def different6 (g f R : ITables) {k : ℕ} (x : Word k) (m : ℕ) : ℤ :=
  (steps6 g f R x m).2 + cost6 g f R k (high x m) (min (cut k) (digit x 0 + m))

def tip6 (g f R : ITables) (k : ℕ) : ℤ :=
  41 * cost6 g f R k (firstTip k) (cut k) + 200 * g k (lastTip k)

theorem bound_eq6 (R : ITables) {k : ℕ} (x : Word k) (m t : ℕ) :
    cap6 (castTables R) x m t = (bound6 R x m t:ℝ) := by
  simp [cap6, castTables, bound6]

theorem same_eq6 (g f R : ITables) {k : ℕ} (x : Word k) (t : ℕ) :
    equalCost (realCost6 g f R) x t = (same6 g f R x t:ℝ) := by
  simp only [same6, equalCost, realCost6, cost_eq6, Int.cast_add]

theorem different_eq6 (g f R : ITables) {k : ℕ} (x : Word k) (m : ℕ) :
    rounded (realCost6 g f R) (castTables g) x m + otherCost (realCost6 g f R) x m =
      (different6 g f R x m:ℝ) := by
  rw [(steps_eq6 g f R x m).2]
  simp only [otherCost, realCost6, cost_eq6, different6, Int.cast_add]

theorem tip_eq6 (g f R : ITables) (k : ℕ) :
    41 * realCost6 g f R k (firstTip k) (cut k) + 200 * castTables g k (lastTip k) =
      (tip6 g f R k:ℝ) := by
  rw [realCost6, cost_eq6]
  simp only [tip6, castTables, Int.cast_add, Int.cast_mul, Int.cast_ofNat]

structure Conditions6 (g f R : ITables) : Prop where
  range : ∀ k < 6, ∀ x : Word k, Good x → lowerZ k ≤ g k x ∧ g k x ≤ upperZ k
  equal : ∀ k < 6, ∀ x : Word k, Good x → ∀ t ≤ cut k, Good (back x t) →
    same6 g f R x t ≤ bound6 R x 0 t
  unequal : ∀ k < 6, ∀ x : Word k, Good x → ∀ m, 0 < m → m ≤ lastGap k →
    different6 g f R x m ≤ bound6 R x m 0
  endValue : ∀ k < 6, tip6 g f R k = rawTip k
  cell : ∀ k < 6, ∀ x : Word k, Good x → ceilingZ k ≤ bound6 R x (lastGap k) 0

theorem Conditions6.scan {g f R : ITables} (ok : Conditions6 g f R) :
    Scan6 (castTables g) (castTables R) (realCost6 g f R) := by
  constructor
  · intro k hk x hx
    exact ⟨Int.cast_le.mpr (ok.range k hk x hx).1,Int.cast_le.mpr (ok.range k hk x hx).2⟩
  · intro k hk x hx t ht hb
    rw [same_eq6, bound_eq6, Int.cast_le]
    exact ok.equal k hk x hx t ht hb
  · intro k hk x hx m hm hl
    rw [different_eq6, bound_eq6, Int.cast_le]
    exact ok.unequal k hk x hx m hm hl
  · intro k hk
    rw [tip_eq6,scaledTail6,ok.endValue k hk]
  · intro k hk x hx
    rw [threshold6,bound_eq6,Int.cast_le]
    exact ok.cell k hk x hx

end Quinn
#print axioms Quinn.floor_rate6
#print axioms Quinn.steps_eq6
#print axioms Quinn.Conditions6.scan
