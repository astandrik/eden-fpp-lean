import TraceParts
import CostBands

/-! Address-oriented criterion for a verified positive-gap band. The leading
digit is fixed and only valid source words must be selected by the trace. -/
namespace Wide.Trace
open Wide.Affine EdenBaseFast
open EdenLowWire (GapOK rim cap top raised split_address stride_pos)
open EdenLower.IntScan.Split (reserve)

/-- Each named view has to read the indicated value at the same address.
The cap at the last level and all reserves remain part of the proof. -/
structure Address (g R u : Data) (k n : Nat) (t : Band) (i : Nat) : Prop where
  range : i < t.size
  active : Wide.lane t.active i = 2^80 - 1
  initial : value t.initial i = g k n
  first : value t.first i = rim g u k n 0
  lifted : ∀ j, 0 < j → j ≤ EdenBaseFast.stop k → value (t.raised j) i = g k (raised k n j)
  other : ∀ j, 0 < j → j ≤ EdenBaseFast.stop k →
    value (t.other j) i = rim g u k (top k n j) (min (cut k) (digit k n 0+j))
  ceiling : ∀ j, 0 < j → j ≤ EdenBaseFast.stop k → value (t.cap j) i = cap R k n j 0
  extra : ∀ j, 0 < j → j ≤ EdenBaseFast.stop k → t.reserve j = reserve k j

variable {g R u : Data} {k n i m : Nat} {t : Band}

theorem Address.scalar_eq (h : Address g R u k n t i) (hm : m ≤ EdenBaseFast.stop k) :
    scalar t i m = EdenLowWire.lane g u k n m := by
  induction m with
  | zero =>
    rw [scalar,EdenLowWire.lane,← h.initial,← h.first]
    rfl
  | succ m ih =>
    rw [scalar,EdenLowWire.lane,ih (by omega),EdenLowWire.plus,
      ← h.lifted (m+1) (by omega) hm]
    rfl

theorem Address.gap (h : Address g R u k n t i) (ok : Done t (EdenBaseFast.stop k))
    (hp : 0 < m) (hm : m ≤ EdenBaseFast.stop k) : GapOK g R u k n m := by
  have check := ok i h.range h.active m hp hm
  rw [h.scalar_eq hm,h.other m hp hm,h.ceiling m hp hm,h.extra m hp hm] at check
  exact check

/-- Sufficient coverage for a fixed first digit, with the original validity test. -/
def BandGap (g R u : Data) (k a : Nat) : Prop :=
  ∀ i < stride k 0, valid k (a*stride k 0+i) = true →
    ∀ m, 0 < m → m ≤ EdenBaseFast.stop k → GapOK g R u k (a*stride k 0+i) m

theorem band_of_trace {a : Nat} (ok : Done t (EdenBaseFast.stop k))
    (addresses : ∀ i < stride k 0, valid k (a*stride k 0+i) = true →
      Address g R u k (a*stride k 0+i) t i) : BandGap g R u k a := by
  intro i hi hv m hp hm
  exact (addresses i hi hv).gap ok hp hm

theorem gaps_of_bands (all : ∀ a ≤ cut k, BandGap g R u k a)
    (m : Nat) (hp : 0 < m) (hm : m ≤ EdenBaseFast.stop k) (n : Nat) (hn : n < count k)
    (hv : valid k n = true) : GapOK g R u k n m := by
  have hd : digit k n 0 ≤ cut k := Nat.le_of_lt_succ (Nat.mod_lt _ (Nat.succ_pos _))
  have h := all _ hd _ (Nat.mod_lt n (stride_pos k 0))
  rw [split_address hn] at h
  exact h hv m hp hm

end Wide.Trace
