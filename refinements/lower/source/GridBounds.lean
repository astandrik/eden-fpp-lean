import Grid
import LevelCert0
import LevelCert1
import LevelCert2
import LevelCert3
import LevelCert4
import LevelCert5
import CostAddress

/-! The article's packed tables satisfy all representation bounds, all floors
(including padded addresses), all six exact tips, and all saturated cell bounds. -/
namespace LatticeNums
open EdenBaseFast
open EdenLower.IntScan.Split (cellMin)
open EdenLowWire (bottom topPrice tipLimit saturatedCell)
set_option maxHeartbeats 1500000

theorem G_bound : ∀ k < 6, Bounded (count k) (G k) := by
  intro k hk
  interval_cases k
  · exact bg0
  · exact bg1
  · exact bg2
  · exact bg3
  · exact bg4
  · exact bg5

theorem F_bound : ∀ k < 6, Bounded (count k) (F k) := by
  intro k hk
  interval_cases k
  · exact bf0
  · exact bf1
  · exact bf2
  · exact bf3
  · exact bf4
  · exact bf5

theorem R_bound : ∀ k < 6, Bounded (count k) (R k) := by
  intro k hk
  interval_cases k
  · exact zero_bound (count 0)
  · exact bR1
  · exact bR2
  · exact bR3
  · exact bR4
  · exact bR5

theorem U_bound : ∀ k < 6, Bounded (count k) (U k) := by
  intro k hk
  interval_cases k
  · exact bu0
  · exact bu1
  · exact bu2
  · exact bu3
  · exact bu4
  · exact bu5

theorem bounded (k : ℕ) (hk : k < 6) :
    Bounded (count k) (G k) ∧ Bounded (count k) (F k) ∧
    Bounded (count k) (R k) ∧ Bounded (count k) (U k) :=
  ⟨G_bound k hk, F_bound k hk, R_bound k hk, U_bound k hk⟩

def Signed (A : ℕ → ℕ) (k n : ℕ) : Prop :=
  -(2^46:ℤ) ≤ read A k n ∧ read A k n < 2^46

theorem read_bounds (k : ℕ) (hk : k < 6) (n : ℕ) (hn : n < count k) :
    Signed G k n ∧ Signed F k n ∧ Signed R k n ∧ Signed U k n :=
  ⟨signed_of_bound (G_bound k hk) n hn, signed_of_bound (F_bound k hk) n hn,
   signed_of_bound (R_bound k hk) n hn, signed_of_bound (U_bound k hk) n hn⟩

theorem floors : ∀ k < 6, ∀ n < count k, bottom k ≤ read G k n := by
  intro k hk
  interval_cases k
  · exact fl0
  · exact fl1
  · exact fl2
  · exact fl3
  · exact fl4
  · exact fl5

theorem maxima : ∀ k < 6, ∀ n < count k, read G k n ≤ topPrice k := by
  intro k hk
  interval_cases k
  · exact mx0
  · exact mx1
  · exact mx2
  · exact mx3
  · exact mx4
  · exact mx5

theorem tip_on_level (g f r : ℕ → ℕ) (k : ℕ) :
    tip 13728492 (read g) (read f) (read r) k =
      tip 13728492 (single (g k)) (single (f k)) (single (r k)) k :=
  single_tip (g' := single (g k)) (f' := single (f k)) (R' := single (r k))
    (fun _ ↦ rfl) (fun _ ↦ rfl) (fun _ ↦ rfl)

theorem tips : ∀ k < 6, tip 13728492 (read G) (read F) (read R) k = tipLimit k := by
  intro k hk
  rw [tip_on_level]
  interval_cases k
  · exact tp0
  · exact tp1
  · exact tp2
  · exact tp3
  · exact tp4
  · exact tp5

def cellValue : Nat → Int
  | 0 => 33893059
  | 1 => 3235655
  | 2 => -224351
  | 3 => -71083
  | 4 => -6216
  | _ => -28

theorem cell_values (k : ℕ) (hk : k < 6) : saturatedCell (read R) k = cellValue k := by
  interval_cases k
  · exact cl1
  · exact cl2
  · exact cl3
  · exact cl4
  · exact cl5
  · rfl

theorem cells : ∀ k < 6, cellMin k ≤ saturatedCell (read R) k := by
  intro k hk
  rw [cell_values k hk]
  interval_cases k <;> decide +kernel

/-- Only per-address base prices, reflection and the two pair families remain. -/
theorem finish
    (hu : ∀ k < 6, ∀ n < count k, valid k n = true →
      base 13728492 (read G) (read F) (read R) k n ≤ read U k n)
    (hr : ∀ k < 6, ∀ n < count k, valid k n = true →
      read G k (EdenLowWire.mirror k n) = read G k n ∧
      read F k (EdenLowWire.mirror k n) = -read F k n ∧
      read R k (EdenLowWire.mirror k n) = read R k n)
    (he : ∀ k < 6, ∀ t ≤ cut k, ∀ n < count k, valid k n = true →
      digit k n 0 ≤ t → valid k (EdenLowWire.flip k n t) = true →
      EdenLowWire.PairOK (read G) (read R) (read U) k n t)
    (hd : ∀ k < 6, ∀ m, 0 < m → m ≤ EdenBaseFast.stop k → ∀ n < count k, valid k n = true →
      EdenLowWire.GapOK (read G) (read R) (read U) k n m) :
    Quinn.checkAll6 (EdenLower.IntScan.Blocks.tableMSB (read G))
      (EdenLower.IntScan.Blocks.tableMSB (read F))
      (EdenLower.IntScan.Blocks.tableMSB (read R)) = true := by
  refine EdenLowWire.checkAll_of_addresses _ _ _ (read U) tips hu ?_ cells he hd
  intro k hk n hn hv
  obtain ⟨hg, hf, hr⟩ := hr k hk n hn hv
  exact ⟨hg, hf, hr, floors k hk n hn, maxima k hk n hn⟩

end LatticeNums
