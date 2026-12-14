import ScanCheck

/-! Address intervals split the source words only. Each invocation of the original
checker has all three global tables, including the next level. Endpoints are exclusive.
The default order uses the first digit as the least significant digit. -/

namespace EdenLower.IntScan.Blocks

/-- Least significant digit first. The recursive argument is the number of digits. -/
def pack (b : ℕ) : (l : ℕ) → (Fin l → ℕ) → ℕ
  | 0, _ => 0
  | l+1, x => x 0 + b * pack b l (Fin.tail x)

variable {b l : ℕ}

theorem pack_div (hb : 0 < b) (x : Fin (l+1) → ℕ) (h : x 0 < b) :
    pack b (l+1) x / b = pack b l (Fin.tail x) := by
  rw [pack, Nat.add_mul_div_left _ _ hb, Nat.div_eq_of_lt h, zero_add]

theorem pack_lt (hb : 0 < b) (x : Fin l → ℕ) (hx : ∀ i, x i < b) :
    pack b l x < b^l := by
  induction l with
  | zero => simp [pack]
  | succ l ih =>
    rw [pow_succ, ← Nat.div_lt_iff_lt_mul hb, pack_div hb x (hx 0)]
    exact ih _ (fun j ↦ hx j.succ)

theorem read_pack (hb : 0 < b) (x : Fin l → ℕ) (hx : ∀ i, x i < b) (i : Fin l) :
    pack b l x / b^i.val % b = x i := by
  induction l with
  | zero => exact Fin.elim0 i
  | succ l ih =>
    cases i using Fin.cases with
    | zero =>
      rw [Fin.val_zero, pow_zero, Nat.div_one, pack, Nat.add_mul_mod_self_left,
        Nat.mod_eq_of_lt (hx 0)]
    | succ i =>
      rw [Fin.val_succ, pow_succ', ← Nat.div_div_eq_div_mul, pack_div hb x (hx 0)]
      exact ih _ (fun j ↦ hx j.succ) i

theorem pack_read (hb : 0 < b) {n : ℕ} (hn : n < b^l) :
    pack b l (fun i ↦ n / b^i.val % b) = n := by
  induction l generalizing n with
  | zero => simp only [pow_zero] at hn; rw [pack]; omega
  | succ l ih =>
    have h : n / b < b^l := by rwa [Nat.div_lt_iff_lt_mul hb, ← pow_succ]
    have ht : Fin.tail (fun i : Fin (l+1) ↦ n / b^i.val % b) =
        (fun i : Fin l ↦ n / b / b^i.val % b) := by
      funext i
      simp only [Fin.tail, Fin.val_succ, pow_succ', Nat.div_div_eq_div_mul]
    rw [pack, ht, ih h, Fin.val_zero, pow_zero, Nat.div_one, Nat.mod_add_div]

/-- Count includes words with no zero. These pass trivially by the original checker. -/
def count (k : ℕ) : ℕ := (cut k + 1)^(6+k)

def word (k n : ℕ) : Word k := fun i ↦ n / (cut k + 1)^i.val % (cut k + 1)
def addr {k : ℕ} (x : Word k) : ℕ := pack (cut k + 1) (6+k) x
def wordMSB (k n : ℕ) : Word k := rev (word k n)
def addrMSB {k : ℕ} (x : Word k) : ℕ := addr (rev x)

/-- Tables read an absolute address. They have no information about block boundaries. -/
def table (data : ℕ → ℕ → ℤ) : ITables := fun k x ↦ data k (addr x)
def tableMSB (data : ℕ → ℕ → ℤ) : ITables := fun k x ↦ data k (addrMSB x)

variable {k n : ℕ}

theorem addr_lt {x : Word k} (hx : ∀ i, x i ≤ cut k) : addr x < count k :=
  pack_lt (Nat.succ_pos _) x (fun i ↦ Nat.lt_succ_of_le (hx i))

theorem addrMSB_lt {x : Word k} (hx : ∀ i, x i ≤ cut k) : addrMSB x < count k :=
  addr_lt (x := rev x) (fun i ↦ hx i.rev)

theorem word_addr {x : Word k} (hx : ∀ i, x i ≤ cut k) : word k (addr x) = x :=
  funext (read_pack (Nat.succ_pos _) x (fun i ↦ Nat.lt_succ_of_le (hx i)))

theorem addr_word (hn : n < count k) : addr (word k n) = n :=
  pack_read (Nat.succ_pos _) hn

theorem wordMSB_addrMSB {x : Word k} (hx : ∀ i, x i ≤ cut k) :
    wordMSB k (addrMSB x) = x := by
  rw [wordMSB, addrMSB, word_addr (x := rev x) (fun i ↦ hx i.rev), flip_twice]

theorem addrMSB_wordMSB (hn : n < count k) : addrMSB (wordMSB k n) = n := by
  rw [addrMSB, wordMSB, flip_twice, addr_word hn]

theorem table_word (data : ℕ → ℕ → ℤ) (hn : n < count k) :
    table data k (word k n) = data k n := by rw [table, addr_word hn]

theorem tableMSB_wordMSB (data : ℕ → ℕ → ℤ) (hn : n < count k) :
    tableMSB data k (wordMSB k n) = data k n := by rw [tableMSB, addrMSB_wordMSB hn]

theorem pack_fold (b : ℕ) (u : ℕ → ℕ) (m : ℕ) :
    pack b m (fun i ↦ u i.rev.val) =
      (List.range m).foldl (fun a j ↦ a * b + u j) 0 := by
  induction m with
  | zero => rfl
  | succ m ih =>
    have ht : Fin.tail (fun i : Fin (m+1) ↦ u i.rev.val) =
        (fun i : Fin m ↦ u i.rev.val) := by
      funext i
      change u i.succ.rev.val = u i.rev.val
      rw [Fin.val_rev, Fin.val_rev, Fin.val_succ]
      congr 1
      omega
    rw [pack, ht, ih, Fin.val_rev, Fin.val_zero, List.range_succ, List.foldl_append]
    rw [show m + 1 - (0 + 1) = m by omega, add_comm, mul_comm b]
    rfl

/-- This expression is the input format of the archived RealBook scanner. -/
theorem addrMSB_eq_fold (x : Word k) :
    addrMSB x = (List.range (6+k)).foldl (fun a j ↦ a * (cut k + 1) + digit x j) 0 := by
  rw [← pack_fold]
  unfold addrMSB addr rev
  congr 1
  funext i
  unfold digit
  rw [dif_pos i.rev.isLt]

theorem wordMSB_digit (k n : ℕ) (i : Fin (6+k)) :
    wordMSB k n i = n / (cut k + 1)^(5+k-i.val) % (cut k + 1) := by
  unfold wordMSB rev word
  rw [Fin.val_rev, show 6+k-(i.val+1) = 5+k-i.val by omega]

/-- Source addresses in [lo, hi). Use `range'` so no prefix below lo is allocated. -/
def checkBlock (g f R : ITables) (k lo hi : ℕ) : Bool :=
  (List.range' lo (hi-lo)).all fun i ↦ checkWord g f R k (word k i)

variable {g f R : ITables} {lo mid hi : ℕ}

theorem checkBlock_iff :
    checkBlock g f R k lo hi = true ↔
      ∀ i, lo ≤ i → i < hi → checkWord g f R k (word k i) = true := by
  rw [checkBlock, List.all_eq_true]
  have mem (i : ℕ) : i ∈ List.range' lo (hi-lo) ↔ lo ≤ i ∧ i < hi := by
    rw [List.mem_range']
    simp only [one_mul]
    constructor
    · rintro ⟨j, hj, rfl⟩
      omega
    · intro h
      exact ⟨i-lo, by omega, by omega⟩
  simp only [mem, and_imp]

/-- Two adjacent leaves or two subtrees can be joined using just their endpoints. -/
theorem merge (left : checkBlock g f R k lo mid = true)
    (right : checkBlock g f R k mid hi = true) : checkBlock g f R k lo hi = true := by
  apply checkBlock_iff.mpr
  intro i h₁ h₂
  rcases Nat.lt_or_ge i mid with h | h
  · exact checkBlock_iff.mp left i h₁ h
  · exact checkBlock_iff.mp right i h h₂

/-- Arbitrary intervals are legal if each valid address has a successful witness. -/
theorem of_cover
    (cover : ∀ i < count k, ∃ l r, l ≤ i ∧ i < r ∧ checkBlock g f R k l r = true) :
    checkBlock g f R k 0 (count k) = true := by
  apply checkBlock_iff.mpr
  intro i _ hi
  obtain ⟨_, _, h₁, h₂, ok⟩ := cover i hi
  exact checkBlock_iff.mp ok i h₁ h₂

/-- The final segment may be short. Its right endpoint is exactly the level size. -/
theorem of_chunks {width : ℕ} (hw : 0 < width)
    (chunks : ∀ j, j * width < count k →
      checkBlock g f R k (j * width) (min ((j+1) * width) (count k)) = true) :
    checkBlock g f R k 0 (count k) = true := by
  apply of_cover
  intro i hi
  have h₁ := Nat.div_mul_le_self i width
  have h₂ : i < (i / width + 1) * width :=
    (Nat.div_lt_iff_lt_mul hw).mp (Nat.lt_succ_self _)
  exact ⟨_, _, h₁, lt_min h₂ hi, chunks _ (lt_of_le_of_lt h₁ hi)⟩

theorem checkAll_of_blocks (g f R : ITables)
    (tips : ∀ k < 5, checkTip g f R k = true)
    (blocks : ∀ k < 5, checkBlock g f R k 0 (count k) = true) :
    checkAll g f R = true := by
  apply (checkAll_iff g f R).mpr
  refine ⟨tips, ?_⟩
  intro k hk x hx
  have h := checkBlock_iff.mp (blocks k hk) (addr x) (Nat.zero_le _) (addr_lt hx.1)
  rwa [word_addr hx.1] at h

/-- Exact characterization. It is also sufficient to build the full checks in a tree. -/
theorem checkAll_iff_blocks (g f R : ITables) :
    checkAll g f R = true ↔ (∀ k < 5, checkTip g f R k = true) ∧
      (∀ k < 5, checkBlock g f R k 0 (count k) = true) := by
  constructor
  · intro h
    have ok := (checkAll_iff g f R).mp h
    refine ⟨ok.tips, ?_⟩
    intro k hk
    apply checkBlock_iff.mpr
    intro i _ _
    by_cases hx : Good (word k i)
    · exact ok.words k hk _ hx
    · simp [checkWord, valid_iff, hx]
  · exact fun h ↦ checkAll_of_blocks g f R h.1 h.2

theorem checkAll_of_chunks (g f R : ITables) (width : ℕ → ℕ)
    (hw : ∀ k < 5, 0 < width k)
    (tips : ∀ k < 5, checkTip g f R k = true)
    (chunks : ∀ k < 5, ∀ j, j * width k < count k →
      checkBlock g f R k (j * width k) (min ((j+1) * width k) (count k)) = true) :
    checkAll g f R = true :=
  checkAll_of_blocks g f R tips (fun k hk ↦ of_chunks (hw k hk) (chunks k hk))

end EdenLower.IntScan.Blocks
