import W6Grid06U01V00
import W6Grid06U01V04
import W6Grid06U01V08

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem row06_01 (v : Nat) (hv : v < 11) (_hs : 6=0 → 1≤v) : run 6 1 v = true := by
  have casesAll : v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact key06_01_00
  · exact key06_01_01
  · exact key06_01_02
  · exact key06_01_03
  · exact key06_01_04
  · exact key06_01_05
  · exact key06_01_06
  · exact key06_01_07
  · exact key06_01_08
  · exact key06_01_09
  · exact key06_01_10

#print axioms Serial1184.Grid.row06_01
end Serial1184.Grid
