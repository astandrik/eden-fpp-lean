import SymG0
import SymF0
import SymG1
import SymF1
import SymR1
import SymG2
import SymF2
import SymR2
import SymG3
import SymF3
import SymR3
import SymG4
import SymG5
import SymF4
import SymF5
import SymR4
import SymR5
import Grid

/-! Complete signed-table symmetries including all padded addresses. -/
namespace EdenReads

theorem R0_even : EvenAt 0 (LatticeNums.R 0) := by
  intro i hi
  have hm : EdenLowWire.mirror 0 i < EdenBaseFast.count 0 := by
    rw [mirror_eq hi]
    exact revDigits_lt (Nat.succ_pos _) hi
  change Wide.lane (Wide.splat _ (2^46)) _ = Wide.lane (Wide.splat _ (2^46)) _
  rw [Wide.lane_splat (by decide) hi,Wide.lane_splat (by decide) hm]

theorem allG (k : Nat) (hk : k < 6) : EvenAt k (LatticeNums.G k) := by
  have h : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 := by omega
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl
  · exact g0_even
  · exact g1_even
  · exact g2_even
  · exact g3_even
  · exact g4_even
  · exact g5_even

theorem allR (k : Nat) (hk : k < 6) : EvenAt k (LatticeNums.R k) := by
  have h : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 := by omega
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl
  · exact R0_even
  · exact R1_even
  · exact R2_even
  · exact R3_even
  · exact R4_even
  · exact R5_even

theorem allF (k : Nat) (hk : k < 6) : OddSafe k (LatticeNums.F k) := by
  have h : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 := by omega
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl
  · exact f0_safe
  · exact f1_safe
  · exact f2_safe
  · exact f3_safe
  · exact f4_safe
  · exact f5_safe

theorem evenG (k : Nat) (hk : k < 6) (i : Nat) (hi : i < EdenBaseFast.count k) :
    LatticeNums.read LatticeNums.G k (EdenLowWire.mirror k i) =
      LatticeNums.read LatticeNums.G k i := by
  unfold LatticeNums.read
  rw [allG k hk i hi]

theorem evenR (k : Nat) (hk : k < 6) (i : Nat) (hi : i < EdenBaseFast.count k) :
    LatticeNums.read LatticeNums.R k (EdenLowWire.mirror k i) =
      LatticeNums.read LatticeNums.R k i := by
  unfold LatticeNums.read
  rw [allR k hk i hi]

theorem oddF (k : Nat) (hk : k < 6) (i : Nat) (hi : i < EdenBaseFast.count k) :
    LatticeNums.read LatticeNums.F k (EdenLowWire.mirror k i) =
      -LatticeNums.read LatticeNums.F k i := by
  unfold LatticeNums.read
  have h := (allF k hk i hi).1
  omega

end EdenReads
#check EdenReads.evenG
#check EdenReads.evenR
#check EdenReads.oddF
#print axioms EdenReads.evenG
#print axioms EdenReads.evenR
#print axioms EdenReads.oddF
#print axioms EdenReads.allF
