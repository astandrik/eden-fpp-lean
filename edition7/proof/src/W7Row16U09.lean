import W7Grid16U09V00
import W7Grid16U09V04
import W7Grid16U09V08

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 22000000
namespace Serial1329.Grid
open Signed1329.Layout

theorem row16_09 (v : Nat) (hv : v < 11) (_hs : 16=0 → 9≤v) : run 16 9 v = true := by
  have casesAll : v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact key16_09_00
  · exact key16_09_01
  · exact key16_09_02
  · exact key16_09_03
  · exact key16_09_04
  · exact key16_09_05
  · exact key16_09_06
  · exact key16_09_07
  · exact key16_09_08
  · exact key16_09_09
  · exact key16_09_10

#print axioms Serial1329.Grid.row16_09
end Serial1329.Grid
