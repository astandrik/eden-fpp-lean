import W6Grid19U09V00
import W6Grid19U09V04
import W6Grid19U09V08

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem row19_09 (v : Nat) (hv : v < 11) (_hs : 19=0 → 9≤v) : run 19 9 v = true := by
  have casesAll : v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact key19_09_00
  · exact key19_09_01
  · exact key19_09_02
  · exact key19_09_03
  · exact key19_09_04
  · exact key19_09_05
  · exact key19_09_06
  · exact key19_09_07
  · exact key19_09_08
  · exact key19_09_09
  · exact key19_09_10

#print axioms Serial1184.Grid.row19_09
end Serial1184.Grid
