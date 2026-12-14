import QInteger

/-! A finite Boolean criterion, with no external oracle and no infinite
tail, stochastic model, regularity or convergence hypotheses remaining. -/
namespace Quinn
open EdenLower EdenLower.IntScan OAI.PlanarFPP

def pad6 (g : ITables) : ITables :=
  fun k x ↦ if k < 6 ∧ valid x = true then g k x else 0

noncomputable def asReal6 (g : ITables) : Tables := castTables (pad6 g)

theorem pad_good6 (g : ITables) {k : ℕ} (hk : k < 6) {x : Word k} (hx : Good x) :
    pad6 g k x = g k x := if_pos ⟨hk, (valid_iff x).mpr hx⟩

/-- Per-level endpoint test against the signed tail control. -/
def checkTip6 (g f R : ITables) (k : ℕ) : Bool :=
  decide (tip6 (pad6 g) (pad6 f) (pad6 R) k = rawTip k)

/-- All checks at one address, without constructing its full surrounding level. -/
def checkWord6 (g f R : ITables) (k : ℕ) (x : Word k) : Bool :=
  if valid x then
    let G := pad6 g
    let F := pad6 f
    let S := pad6 R
    decide (g k (rev x) = g k x ∧ f k (rev x) = -f k x ∧ R k (rev x) = R k x ∧
      (lowerZ k ≤ G k x ∧ G k x ≤ upperZ k) ∧ ceilingZ k ≤ bound6 S x (lastGap k) 0) &&
      ((List.range (cut k + 1)).all (fun t ↦
        if valid (back x t) then decide (same6 G F S x t ≤ bound6 S x 0 t) else true) &&
      (List.range (lastGap k)).all (fun i ↦
        decide (different6 G F S x (i+1) ≤ bound6 S x (i+1) 0)))
  else true

def checkLevel6 (g f R : ITables) (k : ℕ) : Bool :=
  checkTip6 g f R k && allWords (cut k + 1) (6+k) (checkWord6 g f R k)

def checkAll6 (g f R : ITables) : Bool :=
  (List.range 6).all (checkLevel6 g f R)

/-- An alternative interface for splitting a verification across levels
and individual supported words, with explicit full coverage. -/
structure Series6 (g f R : ITables) : Prop where
  tips : ∀ k < 6, checkTip6 g f R k = true
  words : ∀ k < 6, ∀ x : Word k, Good x → checkWord6 g f R k x = true

theorem checkAll_iff6 (g f R : ITables) : checkAll6 g f R = true ↔ Series6 g f R := by
  simp only [checkAll6, List.all_eq_true, List.mem_range, checkLevel6, Bool.and_eq_true,
    allWords_iff]
  constructor
  · intro h
    exact ⟨fun k hk ↦ (h k hk).1,
      fun k hk x hx ↦ (h k hk).2 x (fun i ↦ Nat.lt_succ_of_le (hx.1 i))⟩
  · intro h k hk
    refine ⟨h.tips k hk, ?_⟩
    intro x _
    by_cases hx : Good x
    · exact h.words k hk x hx
    · simp [checkWord6, valid_iff, hx]

variable {g f R : ITables}

/-- Individual test outcomes, including the exact range of positive gaps. -/
theorem Series6.atWord (ok : Series6 g f R) {k : ℕ} (hk : k < 6) {x : Word k} (hx : Good x) :
    (g k (rev x) = g k x ∧ f k (rev x) = -f k x ∧ R k (rev x) = R k x ∧
      (lowerZ k ≤ pad6 g k x ∧ pad6 g k x ≤ upperZ k) ∧ ceilingZ k ≤ bound6 (pad6 R) x (lastGap k) 0) ∧
    (∀ t ≤ cut k, Good (back x t) →
      same6 (pad6 g) (pad6 f) (pad6 R) x t ≤ bound6 (pad6 R) x 0 t) ∧
    (∀ m, 0 < m → m ≤ lastGap k →
      different6 (pad6 g) (pad6 f) (pad6 R) x m ≤ bound6 (pad6 R) x m 0) := by
  have h := ok.words k hk x hx
  simp only [checkWord6, valid_iff, hx, if_true, Bool.and_eq_true, decide_eq_true_eq,
    List.all_eq_true, List.mem_range] at h
  refine ⟨h.1, ?_, ?_⟩
  · intro t ht hb
    simpa [(valid_iff _).mpr hb] using h.2.1 t (by omega)
  · rintro (_|m) hm hl
    · omega
    · exact h.2.2 m (by omega)

theorem Series6.conditions (ok : Series6 g f R) : Conditions6 (pad6 g) (pad6 f) (pad6 R) where
  range := fun _ hk _ hx ↦ (ok.atWord hk hx).1.2.2.2.1
  equal := fun _ hk _ hx ↦ (ok.atWord hk hx).2.1
  unequal := fun _ hk _ hx ↦ (ok.atWord hk hx).2.2
  endValue := fun k hk ↦ of_decide_eq_true (ok.tips k hk)
  cell := fun _ hk _ hx ↦ (ok.atWord hk hx).1.2.2.2.2

private theorem pad_flip6 (A : ITables) (s : ℤ)
    (sym : ∀ k < 6, ∀ x : Word k, Good x → A k (rev x) = s * A k x)
    (k : ℕ) (x : Word k) :
    asReal6 A k (rev x) = (s:ℝ) * asReal6 A k x := by
  have hr : Good (rev x) ↔ Good x := by
    refine ⟨fun hx ↦ ?_, good_rev x⟩
    simpa only [flip_twice] using good_rev (rev x) hx
  have hv : valid (rev x) = valid x := by
    apply Bool.eq_iff_iff.mpr
    rw [valid_iff, valid_iff, hr]
  simp only [asReal6, castTables, pad6, hv]
  split
  next h => rw [sym k h.1 x ((valid_iff x).mp h.2), Int.cast_mul]
  next => simp

theorem Series6.even_g (ok : Series6 g f R) : evenTable (asReal6 g) = asReal6 g := by
  funext k x
  have sym : ∀ k < 6, ∀ x : Word k, Good x → g k (rev x) = 1 * g k x := by
    intro k hk x hx
    rw [one_mul]
    exact (ok.atWord hk hx).1.1
  rw [evenTable, pad_flip6 g 1 sym, Int.cast_one]
  ring

theorem Series6.even_R (ok : Series6 g f R) : evenTable (asReal6 R) = asReal6 R := by
  funext k x
  have sym : ∀ k < 6, ∀ x : Word k, Good x → R k (rev x) = 1 * R k x := by
    intro k hk x hx
    rw [one_mul]
    exact (ok.atWord hk hx).1.2.2.1
  rw [evenTable, pad_flip6 R 1 sym, Int.cast_one]
  ring

theorem Series6.odd_f (ok : Series6 g f R) : oddTable (asReal6 f) = asReal6 f := by
  funext k x
  have sym : ∀ k < 6, ∀ x : Word k, Good x → f k (rev x) = -1 * f k x := by
    intro k hk x hx
    rw [neg_one_mul]
    exact (ok.atWord hk hx).1.2.1
  rw [oddTable, pad_flip6 f (-1) sym, Int.cast_neg, Int.cast_one]
  ring

theorem Series6.scan (ok : Series6 g f R) :
    Scan6 (evenTable (asReal6 g)) (evenTable (asReal6 R))
      (costOf6 (evenTable (asReal6 g)) (oddTable (asReal6 f)) (evenTable (asReal6 R))) := by
  rw [ok.even_g, ok.odd_f, ok.even_R]
  exact ok.conditions.scan

/-- A successful full integer check gives exactly the input to the physical comparison. -/
theorem scan_of_check6 (g f R : ITables) (ok : checkAll6 g f R = true) :
    Scan6 (evenTable (asReal6 g)) (evenTable (asReal6 R))
      (costOf6 (evenTable (asReal6 g)) (oddTable (asReal6 f)) (evenTable (asReal6 R))) :=
  ((checkAll_iff6 g f R).mp ok).scan

theorem verified (g f R : ITables) (ok : checkAll6 g f R = true) :
    Real.log (100/59) / (12963743746408643/9442948102500000) ≤
      actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) := by
  rw [← rate_eq]
  exact cutoff_of_scan _ _ _ (scan_of_check6 g f R ok)

theorem lower_fine (g f R : ITables) (ok : checkAll6 g f R = true) :
    (38433408574925:ℝ)/100000000000000 <
      actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) := by
  have h := verified g f R ok
  rw [← rate_eq] at h
  exact logarithm.1.trans_le h

theorem lower (g f R : ITables) (ok : checkAll6 g f R = true) :
    (38433408574:ℝ)/100000000000 ≤ actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) :=
  le_trans (by norm_num) (lower_fine g f R ok).le

end Quinn
#check Quinn.verified
#check Quinn.lower_fine
#check Quinn.lower
#print axioms Quinn.scan_of_check6
#print axioms Quinn.verified
#print axioms Quinn.lower_fine
#print axioms Quinn.lower
