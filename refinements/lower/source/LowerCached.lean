import QScan
import LowerBlocks
import GoodMoves

/-! A checked base cost6 for each supported word. Only the vertical cost6 at the
right rim depends on the external digit. Consecutive positive gaps are visited
in a single forward pass. Array entries and all intermediate values are integers. -/

namespace EdenLower.IntScan.Blocks
open Quinn

variable {g f R u : ITables} {k : ℕ} {x : Word k}

/-- Sum over [t,n) without evaluating cancelling prefixes. -/
def down (g : ITables) {k : ℕ} (x : Word k) (j : Fin (6+k)) (t : ℕ) : ℕ → ℤ
  | 0 => 0
  | n+1 => if t ≤ n then down g x j t n + (g k (Function.update x j n) - g k x) else 0

def vertical (g : ITables) {k : ℕ} (x : Word k) (j : Fin (6+k)) (t : ℕ) : ℤ :=
  down g x j t (x j)

theorem down_eq (g : ITables) (x : Word k) (j : Fin (6+k)) (t n : ℕ) :
    down g x j t n = ∑ b ∈ Finset.Ico t n, (g k (Function.update x j b) - g k x) := by
  induction n with
  | zero => rw [down, Finset.Ico_eq_empty_of_le (Nat.zero_le _), Finset.sum_empty]
  | succ n ih =>
    rw [down]
    split
    next ht => rw [Finset.sum_Ico_succ_top ht, ih]
    next ht => rw [Finset.Ico_eq_empty_of_le (by omega), Finset.sum_empty]

theorem vertical_eq (g : ITables) (hk : k < 6) (hx : Good x) (j : Fin (6+k)) (t : ℕ) :
    vertical g x j t = vert (pad6 g) k x j t := by
  rw [vertical, down_eq, vert_sum]
  apply Finset.sum_congr rfl
  intro b hb
  rw [pad_good6 g hk hx, pad_good6 g hk (good_decrease x hx j b (Finset.mem_Ico.mp hb).2)]

theorem vert_cut (g : ITables) (hx : Good x) :
    vert g k x (atRim k) (cut k) = 0 := by
  rw [vert_sum, Finset.Ico_eq_empty_of_le (hx.1 _), Finset.sum_empty]

/-- The extra table is a witness. Every relevant entry is checked against the
original expression, so its provenance is immaterial. -/
def baseWord (g f R u : ITables) (k : ℕ) (x : Word k) : Bool :=
  if valid x then decide (u k x = cost6 (pad6 g) (pad6 f) (pad6 R) k x (cut k)) else true

def Bases (g f R u : ITables) (k : ℕ) : Prop :=
  ∀ x : Word k, Good x → u k x = cost6 (pad6 g) (pad6 f) (pad6 R) k x (cut k)

def cachedCost (g u : ITables) {k : ℕ} (x : Word k) (t : ℕ) : ℤ :=
  u k x + 2 * vertical g x (atRim k) t

theorem cachedCost_eq (hk : k < 6) (bases : Bases g f R u k) (hx : Good x) (t : ℕ) :
    cachedCost g u x t = cost6 (pad6 g) (pad6 f) (pad6 R) k x t := by
  rw [cachedCost, bases x hx, vertical_eq g hk hx, cost6, cost6, vert_cut _ hx, mul_zero,
    add_zero]

theorem bound_unpad (R : ITables) (hx : Good x) (m t : ℕ) (h : m = 0 ∨ t = 0) :
    bound6 R x m t = bound6 (pad6 R) x m t := by
  unfold bound6
  split
  next hk => rw [pad_good6 R (by omega) (good_group x hx m t h)]
  next => rfl

/-- One step of the old recurrence with the same signed divisions and new discount. -/
def advance (g : ITables) {k : ℕ} (x : Word k) (m : ℕ) (p : ℤ × ℤ) : ℤ × ℤ :=
  let d := 59 * p.1 / 100
  (d, (59 * p.2 + 99) / 100 + 2 * (g k (raised x m) - d))

theorem advance_eq (g f R : ITables) (hk : k < 6) (x : Word k) (i : ℕ) :
    advance g x (i+1) (steps6 (pad6 g) (pad6 f) (pad6 R) x i) =
      steps6 (pad6 g) (pad6 f) (pad6 R) x (i+1) := by
  conv_rhs => rw [steps6]
  rw [advance, pad_good6 g hk (good_raised x _)]

end EdenLower.IntScan.Blocks
