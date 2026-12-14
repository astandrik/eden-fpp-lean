import BandConnect
import BandAll0
import BandAll1
import BandAll2
import BandAll3
import BandAll4
import BandAll5

/-! All upper-base obligations of the six-level scanner on the concrete article data.
The equality tests, the positive-gap tests and reflection are separate obligations. -/
namespace LatticeNums
open EdenBaseFast EdenBands

theorem upperBases : ∀ k < 6, ∀ n < count k, valid k n = true →
    base 13728492 (read G) (read F) (read R) k n ≤ read U k n := by
  intro k hk
  apply all_bands hk
  match k with
  | 0 => exact all0
  | 1 => exact all1
  | 2 => exact all2
  | 3 => exact all3
  | 4 => exact all4
  | 5 => exact all5
  | _+6 => omega

end LatticeNums

open EdenBaseFast LatticeNums

example : ∀ k < 6, ∀ n < count k, valid k n = true →
    base 13728492 (read G) (read F) (read R) k n ≤ read U k n := LatticeNums.upperBases

#print axioms LatticeNums.upperBases
