import CostAddress

/-! Equal gaps can be evaluated by fixing the two exterior digits a ≤ t.
One permutation of the middle digits is shared by all such pairs. -/
namespace EdenLowWire
open EdenBaseFast
open EdenLower (Word Good)
open EdenLower.IntScan (valid_iff checkAll)
open EdenLower.IntScan.Blocks (addrMSB wordMSB tableMSB)
open EdenLower.IntScan.Split (cellMin supported_back)

variable {k n a y j : ℕ}

theorem stride_pos (k j : ℕ) : 0 < stride k j := Nat.pow_pos (Nat.succ_pos _)

theorem split_count (k : ℕ) : count k = (cut k + 1) * stride k 0 := by
  rw [count, stride, Nat.sub_zero, show 6+k = (5+k)+1 by omega, pow_succ']

theorem split_address (hn : n < count k) :
    digit k n 0 * stride k 0 + n % stride k 0 = n := by
  have ha : n / stride k 0 < cut k + 1 := by
    rwa [Nat.div_lt_iff_lt_mul (stride_pos _ _), ← split_count]
  rw [digit, Nat.mod_eq_of_lt ha, Nat.mul_comm, Nat.div_add_mod]

theorem keep_digit (k a y : ℕ) (h : 0 < j) (hj : j < 6+k) :
    digit k (a * stride k 0 + y) j = digit k y j := by
  let b := cut k + 1
  have mul : a * stride k 0 = stride k j * (b * (a * b^(j-1))) := by
    unfold stride
    rw [Nat.sub_zero]
    change a * b^(5+k) = b^(5+k-j) * (b * (a * b^(j-1)))
    calc
      _ = a * b^(5+k-j + 1 + (j-1)) := by
        rw [show 5+k-j + 1 + (j-1) = 5+k by omega]
      _ = _ := by rw [pow_add, pow_succ]; ring
  rw [digit, digit, mul, Nat.mul_add_div (stride_pos _ _)]
  exact Nat.mul_add_mod b _ _

theorem pack_head (b t : ℕ) (X : ℕ → ℕ) (m : ℕ) :
    packDigits b (fun j ↦ if j = 0 then t else X j) (m+1) =
      t * b^m + packDigits b (fun j ↦ if j = 0 then 0 else X j) (m+1) := by
  induction m with
  | zero => simp [packDigits]
  | succ m ih =>
    conv_lhs => rw [packDigits, ih]
    conv_rhs => rhs; rw [packDigits]
    simp only [Nat.succ_ne_zero, if_false, pow_succ]
    ring

theorem encode_ok_congr (k : ℕ) {X Y : ℕ → ℕ} (h : ∀ i : Fin (6+k), X i.val = Y i.val) :
    encode k X = encode k Y := by
  let x : Word k := fun i ↦ Y i.val
  exact (encode_ok x X h).trans (encode_ok x Y (fun _ ↦ rfl)).symm

theorem flip_bands (k a y t : ℕ) :
    flip k (a * stride k 0 + y) t = t * stride k 0 + flip k y 0 := by
  have e : flip k (a * stride k 0 + y) t = flip k y t := by
    unfold flip
    apply encode_ok_congr
    intro i
    split
    · rfl
    next hi => exact keep_digit _ _ _ (by omega) (by omega)
  rw [e, flip, flip, encode, encode, stride, Nat.sub_zero]
  rw [show 6+k = (5+k)+1 by omega]
  exact pack_head _ _ _ _

def Middle (k y : ℕ) : Bool := hasZero (cut k + 1) y (5+k)

theorem middle_support (hk : k < 6) (hn : n < count k)
    (hv : valid k n = true) {t : ℕ} (ht : t ≤ cut k) (hb : valid k (flip k n t) = true) :
    t = 0 ∨ Middle k (n % stride k 0) = true := by
  have hx : Good (wordMSB k n) := (valid_iff _).mp ((valid_ok hk hn).symm.trans hv)
  have he : flip k n t = addrMSB (EdenLower.back (wordMSB k n) t) := by
    have h := flip_eq hx t
    rw [EdenLower.IntScan.Blocks.addrMSB_wordMSB (by rwa [← count_ok])] at h
    exact h
  have hcut : t ≤ EdenLower.cut k := by rwa [← cut_ok]
  have bounded : ∀ i, EdenLower.back (wordMSB k n) t i ≤ EdenLower.cut k := by
    intro i
    rw [EdenLower.back]
    split
    · exact hcut
    · rw [EdenLower.digit, dif_pos (by omega)]
      exact hx.1 _
  rw [he, at_address hk bounded, valid_iff] at hb
  rcases (supported_back hx hcut).mp hb with hz | ⟨i,hi,hzero⟩
  · exact Or.inl hz
  · right
    rw [Middle, hasZero_iff]
    refine ⟨⟨5+k-i.val, by omega⟩, ?_⟩
    change digit k (n % stride k 0) i.val = 0
    rw [← keep_digit k (digit k n 0) _ (by omega) i.isLt, split_address hn, digit_ok hk hn]
    exact hzero

/-- Each vector is indexed by the middle address y. Only (0,0) needs every y.
The other vectors may mask all middle words with no zero. -/
def Bands (g R u : Data) (k : ℕ) : Prop :=
  ∀ t ≤ cut k, ∀ a ≤ t, ∀ y < stride k 0, (t = 0 ∨ Middle k y = true) →
    rim g u k (a * stride k 0 + y) t + rim g u k (t * stride k 0 + flip k y 0) a ≤
      equalCap R k (a * stride k 0 + y) t

theorem pair_of_bands {g R u : Data} (hk : k < 6) (h : Bands g R u k)
    (t : ℕ) (ht : t ≤ cut k) (n : ℕ) (hn : n < count k) (hv : valid k n = true)
    (ha : digit k n 0 ≤ t) (hb : valid k (flip k n t) = true) : PairOK g R u k n t := by
  have test := h t ht _ ha _ (Nat.mod_lt n (stride_pos k 0)) (middle_support hk hn hv ht hb)
  rw [← flip_bands k (digit k n 0), split_address hn] at test
  exact test.trans (equalCap_le ..)

end EdenLowWire
