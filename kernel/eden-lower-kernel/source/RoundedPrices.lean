import IntegerTransfer

/-! The integer solution for a fixed input price on the actual acyclic network.
The recursion uses every internal multiplicity, including fills, and reads only V at advances.
Euclidean division of the negated numerator works for signed prices. -/

namespace EdenInternal.Counts
variable {σ S : Type} [Fintype σ] [Fintype S] (T : Counts σ S) (V : S → ℤ)

def rounded (i : σ) : ℤ :=
  -((-((10^9 + ∑ t, T.q i t * V t) +
    ∑ j, if _h : T.rank j < T.rank i then T.r i j * rounded j else 0)) / T.degree i)
termination_by T.rank i

theorem rounded_eq (i : σ) :
    T.rounded V i = -((-T.numerator V (T.rounded V) i) / T.degree i) := by
  have full : (∑ j, if T.rank j < T.rank i then T.r i j * T.rounded V j else 0) =
      ∑ j, T.r i j * T.rounded V j := by
    apply Finset.sum_congr rfl
    intro j _
    by_cases earlier : T.rank j < T.rank i
    · simp [earlier]
    · have zero := le_antisymm (not_lt.mp (mt (T.earlier i j) earlier)) (T.r_nonneg i j)
      simp [zero]
  rw [rounded, numerator]
  simp only [dite_eq_ite, full]

/-- At the signed ceiling the exact residual is the nonnegative remainder of -C modulo d. -/
theorem rounded_slack (i : σ) :
    T.slack V (T.rounded V) i = (-T.numerator V (T.rounded V) i) % T.degree i := by
  rw [slack, rounded_eq, mul_neg]
  have := Int.mul_ediv_add_emod (-T.numerator V (T.rounded V) i) (T.degree i)
  omega

theorem rounded_range (i : σ) :
    0 ≤ T.slack V (T.rounded V) i ∧ T.slack V (T.rounded V) i < T.degree i := by
  have pos : 0 < T.degree i := T.positive i
  rw [rounded_slack]
  exact ⟨Int.emod_nonneg _ pos.ne', Int.emod_lt_of_pos _ pos⟩

theorem rounded_ceil (i : σ) :
    T.numerator V (T.rounded V) i ≤ T.degree i * T.rounded V i ∧
    T.degree i * T.rounded V i < T.numerator V (T.rounded V) i + T.degree i := by
  have := T.rounded_range V i
  unfold slack at this
  omega

private theorem ceil_unique {d c x y : ℤ} (pos : 0 < d)
    (hx : c ≤ d*x ∧ d*x < c+d) (hy : c ≤ d*y ∧ d*y < c+d) : x = y := by
  rcases lt_trichotomy x y with h | h | h
  · have := Int.mul_le_mul_of_nonneg_left (show x+1 ≤ y by omega) pos.le
    rw [mul_add, mul_one] at this
    omega
  · exact h
  · have := Int.mul_le_mul_of_nonneg_left (show y+1 ≤ x by omega) pos.le
    rw [mul_add, mul_one] at this
    omega

theorem unique_rounded (W : σ → ℤ)
    (ceil : ∀ i, T.numerator V W i ≤ T.degree i * W i ∧
      T.degree i * W i < T.numerator V W i + T.degree i) :
    W = T.rounded V := by
  funext i
  induction i using (measure T.rank).wf.induction with
  | h i ih =>
    have eq : T.numerator V W i = T.numerator V (T.rounded V) i := by
      unfold numerator
      congr 1
      apply Finset.sum_congr rfl
      intro j _
      rcases (T.r_nonneg i j).eq_or_lt with he | hp
      · simp [← he]
      · rw [ih j (T.earlier i j hp)]
    have h := ceil i
    rw [eq] at h
    exact ceil_unique (T.positive i) h (T.rounded_ceil V i)

theorem existsUnique_rounded :
    ∃! W : σ → ℤ, ∀ i, T.numerator V W i ≤ T.degree i * W i ∧
      T.degree i * W i < T.numerator V W i + T.degree i :=
  ⟨T.rounded V, T.rounded_ceil V, T.unique_rounded V⟩

/-- A bound on the degrees alone can suffice, independently of the prices. -/
theorem sl_of_degree (mass : ∀ i, T.degree i ≤ T.advance i * 33 + 1) (i : σ) :
    0 ≤ T.slack V (T.rounded V) i ∧ T.slack V (T.rounded V) i ≤ T.advance i * 33 := by
  have := T.rounded_range V i
  have := mass i
  omega

/-- For d ≤ 41 only single-advance rows of degree at least 35 require a residue test. -/
theorem sl_of_exceptions (mass : ∀ i, 1 ≤ T.advance i ∧ T.degree i ≤ 41)
    (exceptions : ∀ i, T.advance i = 1 → 35 ≤ T.degree i →
      (-T.numerator V (T.rounded V) i) % T.degree i ≤ 33) (i : σ) :
    0 ≤ T.slack V (T.rounded V) i ∧ T.slack V (T.rounded V) i ≤ T.advance i * 33 := by
  obtain ⟨ha, hd⟩ := mass i
  obtain ⟨lo, hi⟩ := T.rounded_range V i
  refine ⟨lo, ?_⟩
  by_cases big : T.advance i * 33 + 1 < T.degree i
  · have one : T.advance i = 1 := by omega
    rw [rounded_slack, one, one_mul]
    exact exceptions i one (by omega)
  · omega

end EdenInternal.Counts
