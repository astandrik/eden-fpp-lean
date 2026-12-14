import LowerBlocks
import GoodMoves

/-! A checked base cost for each supported word. Only the vertical cost at the
right rim depends on the external digit. Consecutive positive gaps are visited
in a single forward pass. Array entries and all intermediate values are integers. -/

namespace EdenLower.IntScan.Blocks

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

theorem vertical_eq (g : ITables) (hk : k < 5) (hx : Good x) (j : Fin (6+k)) (t : ℕ) :
    vertical g x j t = vert (pad g) k x j t := by
  rw [vertical, down_eq, vert_sum]
  apply Finset.sum_congr rfl
  intro b hb
  rw [pad_good g hk hx, pad_good g hk (good_decrease x hx j b (Finset.mem_Ico.mp hb).2)]

theorem vert_cut (g : ITables) (hx : Good x) :
    vert g k x (atRim k) (cut k) = 0 := by
  rw [vert_sum, Finset.Ico_eq_empty_of_le (hx.1 _), Finset.sum_empty]

/-- The extra table is a witness. Every relevant entry is checked against the
original expression, so its provenance is immaterial. -/
def baseWord (g f R u : ITables) (k : ℕ) (x : Word k) : Bool :=
  if valid x then decide (u k x = cost (pad g) (pad f) (pad R) k x (cut k)) else true

def Bases (g f R u : ITables) (k : ℕ) : Prop :=
  ∀ x : Word k, Good x → u k x = cost (pad g) (pad f) (pad R) k x (cut k)

def cachedCost (g u : ITables) {k : ℕ} (x : Word k) (t : ℕ) : ℤ :=
  u k x + 2 * vertical g x (atRim k) t

theorem cachedCost_eq (hk : k < 5) (bases : Bases g f R u k) (hx : Good x) (t : ℕ) :
    cachedCost g u x t = cost (pad g) (pad f) (pad R) k x t := by
  rw [cachedCost, bases x hx, vertical_eq g hk hx, cost, cost, vert_cut _ hx, mul_zero,
    add_zero]

theorem bound_unpad (R : ITables) (hx : Good x) (m t : ℕ) (h : m = 0 ∨ t = 0) :
    bound R x m t = bound (pad R) x m t := by
  unfold bound
  split
  next hk => rw [pad_good R (by omega) (good_group x hx m t h)]
  next => rfl

/-- One step of the old recurrence with the same signed divisions and new discount. -/
def advance (g : ITables) {k : ℕ} (x : Word k) (m : ℕ) (p : ℤ × ℤ) : ℤ × ℤ :=
  let d := 59 * p.1 / 100
  (d, (59 * p.2 + 99) / 100 + 2 * (g k (raised x m) - d))

theorem advance_eq (g f R : ITables) (hk : k < 5) (x : Word k) (i : ℕ) :
    advance g x (i+1) (steps (pad g) (pad f) (pad R) x i) =
      steps (pad g) (pad f) (pad R) x (i+1) := by
  conv_rhs => rw [steps]
  rw [advance, pad_good g hk (good_raised x _)]

/-- Check each m in (i,i+left] once. The seed stores the discount and cost at i. -/
def gaps (g R u : ITables) {k : ℕ} (x : Word k) : ℕ → (ℤ × ℤ) → ℕ → Bool
  | _, _, 0 => true
  | i, p, left+1 =>
    let m := i+1
    let next := advance g x m p
    decide (next.2 + cachedCost g u (high x m) (min (cut k) (digit x 0 + m)) ≤
      bound R x m 0) && gaps g R u x m next left

theorem gaps_iff (hk : k < 5) (bases : Bases g f R u k) (hx : Good x) (i left : ℕ) :
    gaps g R u x i (steps (pad g) (pad f) (pad R) x i) left = true ↔
      ∀ j, i ≤ j → j < i + left →
        different (pad g) (pad f) (pad R) x (j+1) ≤ bound (pad R) x (j+1) 0 := by
  induction left generalizing i with
  | zero =>
    rw [gaps]
    exact iff_of_true rfl (fun j hj hj' ↦ by omega)
  | succ n ih =>
    rw [gaps]
    rw [Bool.and_eq_true, decide_eq_true_eq, advance_eq g f R hk, ih,
      cachedCost_eq hk bases (good_high x _), bound_unpad R hx _ _ (.inr rfl)]
    constructor
    · rintro ⟨hl, hr⟩ j hj hj'
      rcases eq_or_lt_of_le hj with rfl | lt
      · exact hl
      · exact hr j lt (by omega)
    · intro h
      exact ⟨h i le_rfl (by omega), fun j hj hj' ↦ h j (by omega) (by omega)⟩

def sameTests (g R u : ITables) {k : ℕ} (x : Word k) : Bool :=
  (List.range (cut k + 1)).all fun t ↦
    if valid (back x t) then
      decide (cachedCost g u x t + cachedCost g u (back x t) (digit x 0) ≤ bound R x 0 t)
    else true

theorem sameTests_eq (hk : k < 5) (bases : Bases g f R u k) (hx : Good x) :
    sameTests g R u x =
      (List.range (cut k + 1)).all (fun t ↦
        if valid (back x t) then
          decide (same (pad g) (pad f) (pad R) x t ≤ bound (pad R) x 0 t)
        else true) := by
  apply List.all_congr rfl
  intro t
  split
  next hb =>
    apply Bool.eq_iff_iff.mpr
    rw [decide_eq_true_eq, decide_eq_true_eq, cachedCost_eq hk bases hx,
      cachedCost_eq hk bases ((valid_iff _).mp hb), bound_unpad R hx _ _ (.inl rfl), same]
  next => rfl

def cachedWord (g f R u : ITables) (k : ℕ) (x : Word k) : Bool :=
  if valid x then
    decide (g k (rev x) = g k x ∧ f k (rev x) = -f k x ∧ R k (rev x) = R k x ∧
      minZ k ≤ g k x ∧ thresholdZ k ≤ bound R x (lastGap k) 0) &&
      (sameTests g R u x && gaps g R u x 0 (g k x, cachedCost g u x 0) (lastGap k))
  else true

theorem cachedWord_eq (hk : k < 5) (bases : Bases g f R u k) (x : Word k) :
    cachedWord g f R u k x = checkWord g f R k x := by
  rw [cachedWord, checkWord]
  split
  next hv =>
    have hx := (valid_iff _).mp hv
    have seed : (g k x, cachedCost g u x 0) = steps (pad g) (pad f) (pad R) x 0 := by
      rw [steps, pad_good g hk hx, cachedCost_eq hk bases hx]
    dsimp only
    rw [sameTests_eq hk bases hx, seed]
    apply Bool.eq_iff_iff.mpr
    simp only [Bool.and_eq_true, decide_eq_true_eq]
    rw [pad_good g hk hx, bound_unpad R hx _ _ (.inr rfl)]
    apply and_congr_right'
    apply and_congr_right'
    rw [gaps_iff hk bases hx]
    simp only [zero_add, Nat.zero_le, forall_const, List.all_eq_true, List.mem_range,
      decide_eq_true_eq]
  next => rfl

/-- A common enumerator for either phase. Only source addresses are segmented. -/
def interval (p : ℕ → Bool) (lo hi : ℕ) : Bool :=
  (List.range' lo (hi-lo)).all p

def baseBlock (g f R u : ITables) (k lo hi : ℕ) : Bool :=
  interval (fun i ↦ baseWord g f R u k (word k i)) lo hi

def cachedBlock (g f R u : ITables) (k lo hi : ℕ) : Bool :=
  interval (fun i ↦ cachedWord g f R u k (word k i)) lo hi

variable {p : ℕ → Bool} {lo mid hi : ℕ}

theorem interval_iff :
    interval p lo hi = true ↔ ∀ i, lo ≤ i → i < hi → p i = true := by
  rw [interval, List.all_eq_true]
  constructor
  · intro h i h₁ h₂
    exact h i (List.mem_range'_1.mpr ⟨h₁, by omega⟩)
  · intro h i hmem
    have hm := List.mem_range'_1.mp hmem
    exact h i hm.1 (by omega)

theorem interval_merge (h₁ : interval p lo mid = true) (h₂ : interval p mid hi = true) :
    interval p lo hi = true := by
  apply interval_iff.mpr
  intro i hi₁ hi₂
  rcases Nat.lt_or_ge i mid with h | h
  · exact interval_iff.mp h₁ i hi₁ h
  · exact interval_iff.mp h₂ i h hi₂

theorem merge_base (h₁ : baseBlock g f R u k lo mid = true)
    (h₂ : baseBlock g f R u k mid hi = true) : baseBlock g f R u k lo hi = true :=
  interval_merge h₁ h₂

theorem merge_cached (h₁ : cachedBlock g f R u k lo mid = true)
    (h₂ : cachedBlock g f R u k mid hi = true) : cachedBlock g f R u k lo hi = true :=
  interval_merge h₁ h₂

theorem baseBlock_iff :
    baseBlock g f R u k 0 (count k) = true ↔ Bases g f R u k := by
  rw [baseBlock, interval_iff]
  constructor
  · intro h x hx
    have he := h (addr x) (Nat.zero_le _) (addr_lt hx.1)
    rw [word_addr hx.1, baseWord, if_pos ((valid_iff _).mpr hx), decide_eq_true_eq] at he
    exact he
  · intro h i _ _
    rw [baseWord]
    split
    next hv => exact decide_eq_true (h _ ((valid_iff _).mp hv))
    next => rfl

/-- All base reads, including those outside the current block, must be certified
at the whole level. This explicitly binds every reflected and raised cost to u. -/
theorem cachedBlock_eq (hk : k < 5) (bases : Bases g f R u k) (lo hi : ℕ) :
    cachedBlock g f R u k lo hi = checkBlock g f R k lo hi := by
  unfold cachedBlock interval checkBlock
  exact List.all_congr rfl (fun i ↦ cachedWord_eq hk bases (word k i))

theorem checkAll_iff_cached (g f R u : ITables)
    (bases : ∀ k < 5, baseBlock g f R u k 0 (count k) = true) :
    checkAll g f R = true ↔ (∀ k < 5, checkTip g f R k = true) ∧
      (∀ k < 5, cachedBlock g f R u k 0 (count k) = true) := by
  rw [checkAll_iff_blocks]
  apply and_congr_right'
  refine forall_congr' (fun k ↦ forall_congr' (fun hk ↦ ?_))
  rw [cachedBlock_eq hk (baseBlock_iff.mp (bases k hk))]

theorem checkAll_of_cached (g f R u : ITables)
    (tips : ∀ k < 5, checkTip g f R k = true)
    (bases : ∀ k < 5, baseBlock g f R u k 0 (count k) = true)
    (blocks : ∀ k < 5, cachedBlock g f R u k 0 (count k) = true) :
    checkAll g f R = true :=
  (checkAll_iff_cached g f R u bases).mpr ⟨tips, blocks⟩

/-- Equivalence with no premise on the auxiliary table. -/
theorem checkAll_iff_exists_cache (g f R : ITables) :
    checkAll g f R = true ↔ ∃ u : ITables,
      (∀ k < 5, checkTip g f R k = true) ∧
      (∀ k < 5, baseBlock g f R u k 0 (count k) = true) ∧
      (∀ k < 5, cachedBlock g f R u k 0 (count k) = true) := by
  constructor
  · intro h
    let u : ITables := fun k x ↦ cost (pad g) (pad f) (pad R) k x (cut k)
    have bases : ∀ k < 5, baseBlock g f R u k 0 (count k) = true :=
      fun _ _ ↦ baseBlock_iff.mpr (fun _ _ ↦ rfl)
    obtain ⟨tips, blocks⟩ := (checkAll_iff_cached g f R u bases).mp h
    exact ⟨u, tips, bases, blocks⟩
  · rintro ⟨u, tips, bases, blocks⟩
    exact checkAll_of_cached g f R u tips bases blocks

end EdenLower.IntScan.Blocks
