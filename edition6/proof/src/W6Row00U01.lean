import W6Grid00U01V01
import W6Grid00U01V05
import W6Grid00U01V09

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem row00_01 (v : Nat) (hv : v < 11) (hs : 0=0 → 1≤v) : run 0 1 v = true := by
  have lower := hs rfl
  have casesAll : v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact key00_01_01
  · exact key00_01_02
  · exact key00_01_03
  · exact key00_01_04
  · exact key00_01_05
  · exact key00_01_06
  · exact key00_01_07
  · exact key00_01_08
  · exact key00_01_09
  · exact key00_01_10

#print axioms Serial1184.Grid.row00_01
end Serial1184.Grid
