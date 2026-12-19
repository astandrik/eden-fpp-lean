import W6Grid00U02V02
import W6Grid00U02V06
import W6Grid00U02V10

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem row00_02 (v : Nat) (hv : v < 11) (hs : 0=0 → 2≤v) : run 0 2 v = true := by
  have lower := hs rfl
  have casesAll : v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact key00_02_02
  · exact key00_02_03
  · exact key00_02_04
  · exact key00_02_05
  · exact key00_02_06
  · exact key00_02_07
  · exact key00_02_08
  · exact key00_02_09
  · exact key00_02_10

#print axioms Serial1184.Grid.row00_02
end Serial1184.Grid
