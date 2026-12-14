import CostSplit
import LowSound

/-! Address-oriented sufficient conditions. The first digit is most significant.
The checks for each t and each m have separate quantifiers. -/
namespace EdenLowWire
open EdenBaseFast
open EdenLower (Word Good)
open EdenLower.IntScan (valid_iff)
open Quinn
open EdenLower.IntScan.Blocks (addrMSB tableMSB)
open EdenLower.IntScan.Split (reserve cellMin leading checkAll_of_split)

variable {k n : ℕ} {x : Word k}

def RowOK (g f R : Data) (k n : ℕ) : Prop :=
  g k (mirror k n) = g k n ∧ f k (mirror k n) = -f k n ∧
  R k (mirror k n) = R k n ∧ bottom k ≤ g k n ∧ g k n ≤ topPrice k

def PairOK (g R u : Data) (k n t : ℕ) : Prop :=
  rim g u k n t + rim g u k (flip k n t) (digit k n 0) ≤ cap R k n 0 t

def lane (g u : Data) (k n : ℕ) : ℕ → ℤ × ℤ
  | 0 => (g k n, rim g u k n 0)
  | m+1 => plus g k n (m+1) (lane g u k n m)

def GapOK (g R u : Data) (k n m : ℕ) : Prop :=
  (lane g u k n m).2 + rim g u k (top k n m) (min (cut k) (digit k n 0 + m)) +
    reserve k m ≤ cap R k n m 0

def saturatedCell (R : Data) (k : ℕ) : ℤ :=
  if k < 5 then R (k+1) (EdenBaseFast.last (k+1)) else -28

theorem lane_ok (g u : Data) (hx : Good x) (m : ℕ) :
    lane g u k (addrMSB x) m =
    EdenLower.IntScan.Split.state (tableMSB g) (tableMSB u) x m := by
  induction m with
  | zero =>
    rw [lane, rim_eq g u hx, EdenLower.IntScan.Split.state]
    rfl
  | succ m ih => rw [lane, ih, plus_eq g hx, EdenLower.IntScan.Split.state]

theorem good_input (hk : k < 6) (hx : Good x) :
    addrMSB x < count k ∧ valid k (addrMSB x) = true := by
  rw [count_ok, at_address hk hx.1]
  exact ⟨EdenLower.IntScan.Blocks.addrMSB_lt hx.1, (valid_iff _).mpr hx⟩

/-- All operations are comparisons on values at natural addresses. The upper bases
are one-sided, while the six tip identities refer to the unmodified costs. -/
theorem checkAll_of_addresses (g f R u : Data)
    (ht : ∀ k < 6, tip 13728492 g f R k = tipLimit k)
    (hu : ∀ k < 6, ∀ n < count k, valid k n = true → base 13728492 g f R k n ≤ u k n)
    (hr : ∀ k < 6, ∀ n < count k, valid k n = true → RowOK g f R k n)
    (hc : ∀ k < 6, cellMin k ≤ saturatedCell R k)
    (he : ∀ k < 6, ∀ t ≤ cut k, ∀ n < count k, valid k n = true →
      digit k n 0 ≤ t → valid k (flip k n t) = true → PairOK g R u k n t)
    (hd : ∀ k < 6, ∀ m, 0 < m → m ≤ EdenBaseFast.stop k → ∀ n < count k, valid k n = true →
      GapOK g R u k n m) :
    checkAll6 (tableMSB g) (tableMSB f) (tableMSB R) = true := by
  apply checkAll_of_split _ _ _ (tableMSB u) leading
  · intro j hj
    have h := ht j hj
    rw [tip_ok correct_rate g f R hj, (limits j hj).2.1] at h
    exact decide_eq_true h
  · intro j hj y hy
    obtain ⟨hn, hv⟩ := good_input hj hy
    have h := hu j hj _ hn hv
    rw [base_ok correct_rate g f R hj hy] at h
    exact h
  · intro j hj y hy
    obtain ⟨hn, hv⟩ := good_input hj hy
    have h := hr j hj _ hn hv
    rw [RowOK, mirror_eq hy, (limits j hj).1, ceiling_ok j hj] at h
    exact h
  · intro j hj
    have h := hc j hj
    rw [saturatedCell, last_ok] at h
    exact h
  · intro j hj y hy t ht hb hs
    obtain ⟨hn, hv⟩ := good_input hj hy
    rw [EdenLower.IntScan.Split.leading_order] at hs
    have h := he j hj t (by rwa [cut_ok]) _ hn hv
      (by rwa [digit_nat hy (by omega)]) (by rw [flip_eq hy]; exact (good_input hj hb).2)
    rw [PairOK, flip_eq hy, digit_nat hy (by omega), rim_eq g u hy, rim_eq g u hb,
      cap_eq R hy] at h
    exact h
  · intro j hj m hp hm y hy
    obtain ⟨hn, hv⟩ := good_input hj hy
    have h := hd j hj m hp hm _ hn hv
    rw [GapOK, lane_ok g u hy, top_eq hy, cut_ok, digit_nat hy (by omega),
      rim_eq g u (EdenLower.IntScan.good_high y m), cap_eq R hy] at h
    exact h

end EdenLowWire
