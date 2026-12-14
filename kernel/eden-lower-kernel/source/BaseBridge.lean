import BaseFast
import LowerCached

/-! Address compatibility for the standalone scanner. All indices use the
most significant digit first. The subtraction in edit_ok is exact. -/
namespace EdenBaseFast
open EdenLower (Word Good rev good_rev flip_twice)
open EdenLower.IntScan (valid_iff)
open EdenLower.IntScan.Blocks (addrMSB wordMSB)

variable {k n : ℕ}

theorem cut_ok (k : ℕ) : cut k = EdenLower.cut k := by
  match k with
  | 0 | 1 | 2 | 3 | _+4 => rfl

theorem count_ok (k : ℕ) : count k = EdenLower.IntScan.Blocks.count k := by
  rw [count, cut_ok, EdenLower.IntScan.Blocks.count]

theorem digit_ok (_hk : k < 5) (_hn : n < count k) (i : Fin (6+k)) :
    digit k n i.val = wordMSB k n i := by
  rw [digit, stride, cut_ok, EdenLower.IntScan.Blocks.wordMSB_digit]

theorem digit_addr {x : Word k} (hx : Good x) (j : Fin (6+k)) :
    digit k (addrMSB x) j.val = x j := by
  rw [digit, stride, cut_ok, ← EdenLower.IntScan.Blocks.wordMSB_digit k _ j,
    EdenLower.IntScan.Blocks.wordMSB_addrMSB hx.1]

theorem hasZero_iff (b n len : ℕ) :
    hasZero b n len = true ↔ ∃ i : Fin len, n / b^i.val % b = 0 := by
  induction len generalizing n with
  | zero => simp [hasZero]
  | succ len ih =>
    rw [hasZero, Bool.or_eq_true, beq_iff_eq, ih]
    constructor
    · rintro (h | ⟨i, hi⟩)
      · exact ⟨0, by simpa using h⟩
      · exact ⟨i.succ, by rw [Fin.val_succ, pow_succ', ← Nat.div_div_eq_div_mul]; exact hi⟩
    · rintro ⟨i, hi⟩
      cases i using Fin.cases with
      | zero => exact Or.inl (by simpa using hi)
      | succ i =>
        rw [Fin.val_succ, pow_succ', ← Nat.div_div_eq_div_mul] at hi
        exact Or.inr ⟨i, hi⟩

theorem valid_ok (_hk : k < 5) (_hn : n < count k) :
    valid k n = EdenLower.IntScan.valid (wordMSB k n) := by
  apply Bool.eq_iff_iff.mpr
  rw [valid, hasZero_iff, cut_ok, valid_iff, wordMSB]
  constructor
  · intro h
    exact good_rev _ ⟨fun i ↦ Nat.le_of_lt_succ (Nat.mod_lt _ (Nat.succ_pos _)), h⟩
  · intro h
    have hh := good_rev _ h
    rw [flip_twice] at hh
    exact hh.2

theorem packDigits_fold (b : ℕ) (X : ℕ → ℕ) (len : ℕ) :
    packDigits b X len = (List.range len).foldl (fun a j ↦ a * b + X j) 0 := by
  induction len with
  | zero => rfl
  | succ len ih =>
    rw [packDigits, ih, List.range_succ, List.foldl_append]
    rfl

theorem encode_ok (x : Word k) (X : ℕ → ℕ) (h : ∀ i, X i.val = x i) :
    encode k X = addrMSB x := by
  rw [encode, cut_ok, packDigits_fold, ← EdenLower.IntScan.Blocks.pack_fold]
  unfold addrMSB EdenLower.IntScan.Blocks.addr rev
  congr 1
  funext i
  exact h i.rev

open EdenLower.IntScan.Blocks (pack)

theorem pack_edit {len : ℕ} (b : ℕ) (x : Fin len → ℕ) (j : Fin len) (m : ℕ) (hm : m ≤ x j) :
    pack b len (Function.update x j m) + (x j - m) * b^j.val = pack b len x := by
  induction len with
  | zero => exact Fin.elim0 j
  | succ len ih =>
    cases j using Fin.cases with
    | zero =>
      have ht : Fin.tail (Function.update x 0 m) = Fin.tail x := by
        funext i
        simp [Fin.tail]
      rw [pack, ht, Function.update_self, pack, Fin.val_zero, pow_zero, mul_one]
      omega
    | succ j =>
      have ht : Fin.tail (Function.update x j.succ m) = Function.update (Fin.tail x) j m := by
        funext i
        by_cases e : i = j
        · subst i
          simp [Fin.tail]
        · simp [Fin.tail, e]
      have h := ih (Fin.tail x) j hm
      change pack b len (Function.update (Fin.tail x) j m) +
        (x j.succ - m) * b^j.val = pack b len (Fin.tail x) at h
      rw [pack, ht, Function.update_of_ne (Ne.symm (Fin.succ_ne_zero j)), pack,
        Fin.val_succ, pow_succ, ← h]
      ring

theorem edit_le {x : Word k} (j : Fin (6+k)) (m : ℕ) (hm : m ≤ x j) :
    addrMSB (Function.update x j m) = addrMSB x - (x j - m) * stride k j.val := by
  have hr : rev (Function.update x j m) = Function.update (rev x) j.rev m := by
    funext i
    by_cases h : i = j.rev
    · subst i
      simp [rev]
    · have h' : i.rev ≠ j := by
        intro e
        have := congrArg Fin.rev e
        simp only [Fin.rev_rev] at this
        exact h this
      simp only [rev, Function.update_of_ne h, Function.update_of_ne h']
  have hh : rev x j.rev = x j := by simp [rev]
  have h := pack_edit (EdenLower.cut k + 1) (rev x) j.rev m (by rwa [hh])
  rw [hh, Fin.val_rev, show 6+k-(j.val+1) = 5+k-j.val by omega] at h
  unfold addrMSB EdenLower.IntScan.Blocks.addr stride
  rw [hr, cut_ok, ← h, Nat.add_sub_cancel]

theorem edit_ok {x : Word k} (_hx : Good x) (j : Fin (6+k)) (m : ℕ) (hm : m < x j) :
    addrMSB (Function.update x j m) = addrMSB x - (x j - m) * stride k j.val :=
  edit_le j m hm.le

end EdenBaseFast
