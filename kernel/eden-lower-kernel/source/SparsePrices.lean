import RoundedPrices

/-! Binding lists of internal and advance arrows to the ranked integer recurrence.
A repeated destination contributes its full multiplicity in its own list. -/
namespace EdenPrices

variable {α σ S : Type}

def mass (es : List (α × ℕ)) : ℤ := (es.map (fun p ↦ (p.2 : ℤ))).sum

def value (es : List (α × ℕ)) (f : α → ℤ) : ℤ :=
  (es.map (fun p ↦ (p.2 : ℤ) * f p.1)).sum

def rate [DecidableEq α] (es : List (α × ℕ)) (x : α) : ℤ :=
  (es.map (fun p ↦ if p.1 = x then (p.2 : ℤ) else 0)).sum

theorem rate_nonneg [DecidableEq α] (es : List (α × ℕ)) (x : α) : 0 ≤ rate es x := by
  induction es with
  | nil => simp [rate]
  | cons p tail ih =>
    simp only [rate, List.map_cons, List.sum_cons] at *
    exact add_nonneg (by split <;> simp) ih

theorem rate_pos_mem [DecidableEq α] (es : List (α × ℕ)) (x : α)
    (pos : 0 < rate es x) : ∃ n, (x,n) ∈ es ∧ 0 < n := by
  induction es with
  | nil => simp [rate] at pos
  | cons p tail ih =>
    by_cases h : 0 < rate tail x
    · obtain ⟨n, mem, hn⟩ := ih h
      exact ⟨n, List.mem_cons_of_mem _ mem, hn⟩
    rcases p with ⟨y,n⟩
    simp only [rate, List.map_cons, List.sum_cons] at h pos
    split at pos
    next eq => exact ⟨n, by simp [eq], by omega⟩
    next => omega

theorem sum_rate_mul [DecidableEq α] [Fintype α] (es : List (α × ℕ)) (f : α → ℤ) :
    ∑ x, rate es x * f x = value es f := by
  induction es with
  | nil => simp [rate, value]
  | cons p tail ih =>
    simp only [rate, value, List.map_cons, List.sum_cons, add_mul, Finset.sum_add_distrib] at *
    rw [ih]
    simp [ite_mul]

theorem sum_rate [DecidableEq α] [Fintype α] (es : List (α × ℕ)) :
    ∑ x, rate es x = mass es := by
  simpa [value, mass] using sum_rate_mul es (fun _ ↦ 1)

structure Rows (σ S : Type) where
  rank : σ → ℕ
  internal : σ → List (σ × ℕ)
  advance : σ → List (S × ℕ)
  earlier : ∀ i j n, (j,n) ∈ internal i → 0 < n → rank j < rank i
  positive : ∀ i, 0 < mass (internal i) + mass (advance i)

namespace Rows

variable [DecidableEq σ] [DecidableEq S] [Fintype σ] [Fintype S] (A : Rows σ S)

def counts : EdenInternal.Counts σ S where
  rank := A.rank
  r i := rate (A.internal i)
  q i := rate (A.advance i)
  r_nonneg i := rate_nonneg _
  q_nonneg i := rate_nonneg _
  earlier i j h := by
    obtain ⟨n, mem, pos⟩ := rate_pos_mem _ _ h
    exact A.earlier i j n mem pos
  positive i := by
    rw [sum_rate, sum_rate]
    exact A.positive i

theorem advance_eq (i : σ) : A.counts.advance i = mass (A.advance i) :=
  sum_rate _

theorem degree_eq (i : σ) :
    A.counts.degree i = mass (A.internal i) + mass (A.advance i) :=
  congrArg₂ (· + ·) (sum_rate _) (sum_rate _)

theorem numerator_eq (V : S → ℤ) (W : σ → ℤ) (i : σ) :
    A.counts.numerator V W i =
      (10^9 + value (A.advance i) V) + value (A.internal i) W := by
  simp only [EdenInternal.Counts.numerator, counts, sum_rate_mul]

/-- A checker can use the lists of live moves directly, without a dense matrix. -/
theorem eq_rounded (V : S → ℤ) (W : σ → ℤ)
    (rows : ∀ i,
      let c := (10^9 + value (A.advance i) V) + value (A.internal i) W
      let d := mass (A.internal i) + mass (A.advance i)
      c ≤ d * W i ∧ d * W i < c + d) :
    W = A.counts.rounded V := by
  apply A.counts.unique_rounded
  intro i
  rw [A.degree_eq, A.numerator_eq]
  exact rows i

theorem slack (V : S → ℤ)
    (degrees : ∀ i, mass (A.internal i) ≤ mass (A.advance i) * 32 + 1) (i : σ) :
    0 ≤ A.counts.slack V (A.counts.rounded V) i ∧
      A.counts.slack V (A.counts.rounded V) i ≤ A.counts.advance i * 33 := by
  apply A.counts.sl_of_degree
  intro j
  rw [A.degree_eq, A.advance_eq]
  have := degrees j
  omega

end Rows
end EdenPrices
