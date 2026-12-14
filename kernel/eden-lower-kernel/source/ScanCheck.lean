import IntegerScan

/-! A bounded Boolean scanner. The verifier checks the two orientations
and the arithmetic inequalities at each supported word. Outside these
words we extend the input functions by zero. No table data is postulated. -/

namespace EdenLower.IntScan

def valid {k : ℕ} (x : Word k) : Bool :=
  decide ((∀ j, x j ≤ cut k) ∧ ∃ j, x j = 0)

theorem valid_iff {k : ℕ} (x : Word k) : valid x = true ↔ Good x := by
  simp only [valid, decide_eq_true_eq, Good]

/-- Invalid padded entries in a packed array need not have any particular value. -/
def pad (g : ITables) : ITables :=
  fun k x ↦ if k < 5 ∧ valid x = true then g k x else 0

noncomputable def asReal (g : ITables) : Tables := castTables (pad g)

theorem pad_good (g : ITables) {k : ℕ} (hk : k < 5) {x : Word k} (hx : Good x) :
    pad g k x = g k x := if_pos ⟨hk, (valid_iff x).mpr hx⟩

/-- Per-level endpoint test against the signed tail control. -/
def checkTip (g f R : ITables) (k : ℕ) : Bool :=
  decide (tip (pad g) (pad f) (pad R) k = tailZ k)

/-- All checks at one address, without constructing its full surrounding level. -/
def checkWord (g f R : ITables) (k : ℕ) (x : Word k) : Bool :=
  if valid x then
    let G := pad g
    let F := pad f
    let S := pad R
    decide (g k (rev x) = g k x ∧ f k (rev x) = -f k x ∧ R k (rev x) = R k x ∧
      minZ k ≤ G k x ∧ thresholdZ k ≤ bound S x (lastGap k) 0) &&
      ((List.range (cut k + 1)).all (fun t ↦
        if valid (back x t) then decide (same G F S x t ≤ bound S x 0 t) else true) &&
      (List.range (lastGap k)).all (fun i ↦
        decide (different G F S x (i+1) ≤ bound S x (i+1) 0)))
  else true

/-- Enumerate digits from the first to the last. At most one branch of
the prefix tree has to be retained at each recursive call. -/
def allWords (B : ℕ) : (n : ℕ) → ((Fin n → ℕ) → Bool) → Bool
  | 0, p => p Fin.elim0
  | n+1, p => (List.range B).all fun d ↦
      allWords B n (fun tail ↦ p (Fin.cons d tail))

theorem allWords_iff (B n : ℕ) (p : (Fin n → ℕ) → Bool) :
    allWords B n p = true ↔ ∀ x, (∀ j, x j < B) → p x = true := by
  induction n with
  | zero =>
    rw [allWords]
    constructor
    · intro h x _
      have hx : x = Fin.elim0 := funext (fun i ↦ Fin.elim0 i)
      rwa [hx]
    · exact fun h ↦ h _ (fun i ↦ Fin.elim0 i)
  | succ n ih =>
    rw [allWords, List.all_eq_true]
    constructor
    · intro h x hx
      specialize h (x 0) (List.mem_range.mpr (hx 0))
      have ht := (ih _).mp h (Fin.tail x) (fun j ↦ hx j.succ)
      rwa [Fin.cons_self_tail] at ht
    · intro h d hd
      apply (ih _).mpr
      intro tail ht
      apply h
      intro i
      cases i using Fin.cases with
      | zero => simpa using List.mem_range.mp hd
      | succ j => simpa using ht j

def checkLevel (g f R : ITables) (k : ℕ) : Bool :=
  checkTip g f R k && allWords (cut k + 1) (6+k) (checkWord g f R k)

def checkAll (g f R : ITables) : Bool :=
  (List.range 5).all (checkLevel g f R)

/-- An alternative interface for splitting a verification across levels
and individual supported words, with explicit full coverage. -/
structure Series (g f R : ITables) : Prop where
  tips : ∀ k < 5, checkTip g f R k = true
  words : ∀ k < 5, ∀ x : Word k, Good x → checkWord g f R k x = true

theorem checkAll_iff (g f R : ITables) : checkAll g f R = true ↔ Series g f R := by
  simp only [checkAll, List.all_eq_true, List.mem_range, checkLevel, Bool.and_eq_true,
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
    · simp [checkWord, valid_iff, hx]

variable {g f R : ITables}

/-- Individual test outcomes, including the exact range of positive gaps. -/
theorem Series.atWord (ok : Series g f R) {k : ℕ} (hk : k < 5) {x : Word k} (hx : Good x) :
    (g k (rev x) = g k x ∧ f k (rev x) = -f k x ∧ R k (rev x) = R k x ∧
      minZ k ≤ pad g k x ∧ thresholdZ k ≤ bound (pad R) x (lastGap k) 0) ∧
    (∀ t ≤ cut k, Good (back x t) →
      same (pad g) (pad f) (pad R) x t ≤ bound (pad R) x 0 t) ∧
    (∀ m, 0 < m → m ≤ lastGap k →
      different (pad g) (pad f) (pad R) x m ≤ bound (pad R) x m 0) := by
  have h := ok.words k hk x hx
  simp only [checkWord, valid_iff, hx, if_true, Bool.and_eq_true, decide_eq_true_eq,
    List.all_eq_true, List.mem_range] at h
  refine ⟨h.1, ?_, ?_⟩
  · intro t ht hb
    simpa [(valid_iff _).mpr hb] using h.2.1 t (by omega)
  · rintro (_|m) hm hl
    · omega
    · exact h.2.2 m (by omega)

theorem Series.conditions (ok : Series g f R) : Conditions (pad g) (pad f) (pad R) where
  floors := fun _ hk _ hx ↦ (ok.atWord hk hx).1.2.2.2.1
  equal := fun _ hk _ hx ↦ (ok.atWord hk hx).2.1
  unequal := fun _ hk _ hx ↦ (ok.atWord hk hx).2.2
  endValue := fun k hk ↦ of_decide_eq_true (ok.tips k hk)
  cell := fun _ hk _ hx ↦ (ok.atWord hk hx).1.2.2.2.2

private theorem pad_flip (A : ITables) (s : ℤ)
    (sym : ∀ k < 5, ∀ x : Word k, Good x → A k (rev x) = s * A k x)
    (k : ℕ) (x : Word k) :
    asReal A k (rev x) = (s:ℝ) * asReal A k x := by
  have hr : Good (rev x) ↔ Good x := by
    refine ⟨fun hx ↦ ?_, good_rev x⟩
    simpa only [flip_twice] using good_rev (rev x) hx
  have hv : valid (rev x) = valid x := by
    apply Bool.eq_iff_iff.mpr
    rw [valid_iff, valid_iff, hr]
  simp only [asReal, castTables, pad, hv]
  split
  next h => rw [sym k h.1 x ((valid_iff x).mp h.2), Int.cast_mul]
  next => simp

theorem Series.even_g (ok : Series g f R) : evenTable (asReal g) = asReal g := by
  funext k x
  have sym : ∀ k < 5, ∀ x : Word k, Good x → g k (rev x) = 1 * g k x := by
    intro k hk x hx
    rw [one_mul]
    exact (ok.atWord hk hx).1.1
  rw [evenTable, pad_flip g 1 sym, Int.cast_one]
  ring

theorem Series.even_R (ok : Series g f R) : evenTable (asReal R) = asReal R := by
  funext k x
  have sym : ∀ k < 5, ∀ x : Word k, Good x → R k (rev x) = 1 * R k x := by
    intro k hk x hx
    rw [one_mul]
    exact (ok.atWord hk hx).1.2.2.1
  rw [evenTable, pad_flip R 1 sym, Int.cast_one]
  ring

theorem Series.odd_f (ok : Series g f R) : oddTable (asReal f) = asReal f := by
  funext k x
  have sym : ∀ k < 5, ∀ x : Word k, Good x → f k (rev x) = -1 * f k x := by
    intro k hk x hx
    rw [neg_one_mul]
    exact (ok.atWord hk hx).1.2.1
  rw [oddTable, pad_flip f (-1) sym, Int.cast_neg, Int.cast_one]
  ring

theorem Series.scan (ok : Series g f R) :
    Scan (evenTable (asReal g)) (evenTable (asReal R))
      (costOf (evenTable (asReal g)) (oddTable (asReal f)) (evenTable (asReal R))) := by
  rw [ok.even_g, ok.odd_f, ok.even_R]
  exact ok.conditions.scan

/-- A successful full integer check gives exactly the input to the physical comparison. -/
theorem scan_of_check (g f R : ITables) (ok : checkAll g f R = true) :
    Scan (evenTable (asReal g)) (evenTable (asReal R))
      (costOf (evenTable (asReal g)) (oddTable (asReal f)) (evenTable (asReal R))) :=
  ((checkAll_iff g f R).mp ok).scan

end EdenLower.IntScan
