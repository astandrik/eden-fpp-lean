import W6Grid00U04V04
import W6Grid00U04V08

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem row00_04 (v : Nat) (hv : v < 11) (hs : 0=0 → 4≤v) : run 0 4 v = true := by
  have lower := hs rfl
  have casesAll : v = 4 ∨ v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact key00_04_04
  · exact key00_04_05
  · exact key00_04_06
  · exact key00_04_07
  · exact key00_04_08
  · exact key00_04_09
  · exact key00_04_10

#print axioms Serial1184.Grid.row00_04
end Serial1184.Grid
