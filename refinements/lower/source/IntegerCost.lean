import RowCost

/-! Exact signed integer version of the five-level scanner's local cost.
All divisions in the executable expressions are Euclidean divisions by
positive integers, including for negative table entries. -/

namespace EdenLower.IntScan

abbrev ITables := ∀ k, Word k → ℤ

/-- Coerce without changing any address. -/
noncomputable def castTables (g : ITables) : Tables := fun k x ↦ g k x

theorem floor_div (z : ℤ) (d : ℕ) : ⌊(z:ℝ) / d⌋ = z / d := by
  rw [Int.floor_div_natCast, Int.floor_intCast]

/-- The ceiling formula with a positive denominator works on both sides of zero. -/
theorem ceil_div (z : ℤ) (d : ℕ) (hd : 0 < d) :
    ⌈(z:ℝ) / d⌉ = (z + d - 1) / d := by
  have pos : 0 < (d:ℤ) := by omega
  rw [show (z:ℝ) / d = -(((-z:ℤ):ℝ) / d) by simp [neg_div], Int.ceil_neg, floor_div]
  apply eq_of_forall_le_iff
  intro b
  rw [show b ≤ -((-z) / (d:ℤ)) ↔ (-z) / (d:ℤ) < -b + 1 by omega,
    Int.ediv_lt_iff_lt_mul pos, Int.le_ediv_iff_mul_le pos, add_mul, neg_mul, one_mul]
  omega

theorem floor_rate (z : ℤ) :
    ⌊EdenRational.rate * (z:ℝ)⌋ = 13728496 * z / 10000000 := by
  have h := floor_div (13728496*z) 10000000
  norm_num only [Int.cast_mul, Int.cast_ofNat, Nat.cast_ofNat] at h
  rw [EdenRational.rate, div_mul_eq_mul_div, h]

theorem ceil_half (z : ℤ) : ⌈(z:ℝ) / 2⌉ = (z + 1) / 2 := by
  have h := ceil_div z 2 (by decide)
  norm_num only [Int.cast_ofNat, Nat.cast_ofNat] at h
  rw [h]
  congr 1
  omega

theorem ceil_leader (z : ℤ) : ⌈(z:ℝ) / q⌉ = (100*z + 58) / 59 := by
  have h := ceil_div (100*z) 59 (by decide)
  norm_num only [Int.cast_mul, Int.cast_ofNat, Nat.cast_ofNat] at h
  rw [q, div_div_eq_mul_div, mul_comm, h]
  congr 1
  omega

/-- Integer east cost, in the order used by the verifier. -/
def east (g : ITables) (k : ℕ) (x : Word k) (j : Fin (6+k)) : ℤ :=
  if x j = 0 then (100 * g k (riseAt k x j 1) + 58) / 59 - g k x
  else
    let Δ := g k (Function.update x j (x j - 1)) - g k x
    if x j = cut k then max 0 Δ else Δ

theorem east_eq (g : ITables) (k : ℕ) (x : Word k) (j : Fin (6+k)) :
    ⌈eastCost (castTables g) k x j⌉ = east g k x j := by
  unfold eastCost east castTables
  split
  · rw [Int.ceil_sub_intCast, ceil_leader]
  · dsimp only
    rw [← Int.cast_sub]
    split
    · rw [← Int.cast_zero (R := ℝ), ← Int.cast_max, Int.ceil_intCast]
    · rw [Int.ceil_intCast]

/-- Prefix sum of the values obtained by varying one digit. -/
def partialSum (g : ITables) (k : ℕ) (x : Word k) (j : Fin (6+k)) (n : ℕ) : ℤ :=
  ∑ b ∈ Finset.range n, g k (Function.update x j b)

/-- Vertical arrivals evaluated by the same prefix differences as in the integer scan. -/
def vert (g : ITables) (k : ℕ) (x : Word k) (j : Fin (6+k)) (t : ℕ) : ℤ :=
  let d := x j - t
  partialSum g k x j (x j) - partialSum g k x j (x j - d) - (d:ℤ) * g k x

theorem vert_sum (g : ITables) (k : ℕ) (x : Word k) (j : Fin (6+k)) (t : ℕ) :
    vert g k x j t = ∑ b ∈ Finset.Ico t (x j), (g k (Function.update x j b) - g k x) := by
  unfold vert partialSum
  dsimp only
  by_cases le : t ≤ x j
  · rw [Nat.sub_sub_self le, Finset.sum_sub_distrib, Finset.sum_Ico_eq_sub _ le,
      Finset.sum_const, Nat.card_Ico, nsmul_eq_mul]
  · rw [Nat.sub_eq_zero_of_le (by omega : x j ≤ t), Finset.Ico_eq_empty_of_le (by omega)]
    simp

theorem vert_eq (g : ITables) (k : ℕ) (x : Word k) (j : Fin (6+k)) (t : ℕ) :
    vertCost (castTables g) k x j t = (vert g k x j t:ℝ) := by
  simp only [vertCost, castTables, vert_sum, Int.cast_sum, Int.cast_sub]

/-- All internal costs of a receiving row. -/
def row (g : ITables) (k : ℕ) (x : Word k) (j : Fin (6+k)) : ℤ :=
  east g k x j +
    (if j.val < 5+k then vert g k x j (digit x (j.val+1)) else 0) +
    (if 0 < j.val then vert g k x j (digit x (j.val-1)) else 0)

theorem row_eq (g : ITables) (k : ℕ) (x : Word k) (j : Fin (6+k)) :
    rowCost (castTables g) k x j = (row g k x j:ℝ) := by
  simp only [rowCost, row, east_eq, vert_eq, Int.cast_add, Int.cast_ite, Int.cast_zero]

/-- The previously computed envelope is split in two and rounded up. -/
def carry (R : ITables) (k : ℕ) (x : Word k) : ℤ :=
  if 0 < k ∧ k < 5 then (R k x + 1) / 2 else 0

theorem carry_eq (R : ITables) (k : ℕ) (x : Word k) :
    ⌈chargeIn (castTables R) k x⌉ = carry R k x := by
  unfold chargeIn castTables carry
  split
  · exact ceil_half _
  · simp

/-- The one-sided bound W, using the test rate 13728496 / 10000000. -/
def cost (g f R : ITables) (k : ℕ) (x : Word k) (t : ℕ) : ℤ :=
  (∑ j, row g k x j) + f k x - (13728496 * g k x / 10000000) + carry R k x +
    2 * vert g k x (atRim k) t

theorem cost_eq (g f R : ITables) (k : ℕ) (x : Word k) (t : ℕ) :
    costOf (castTables g) (castTables f) (castTables R) k x t = (cost g f R k x t:ℝ) := by
  simp only [costOf, row_eq, carry_eq, vert_eq, cost, Int.cast_add, Int.cast_sub,
    Int.cast_mul, Int.cast_ofNat, Int.cast_sum]
  simp only [castTables, floor_rate]

end EdenLower.IntScan
