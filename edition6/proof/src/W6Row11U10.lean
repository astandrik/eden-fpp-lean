import W6Grid11U10V00
import W6Grid11U10V04
import W6Grid11U10V08

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem row11_10 (v : Nat) (hv : v < 11) (_hs : 11=0 → 10≤v) : run 11 10 v = true := by
  have casesAll : v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact key11_10_00
  · exact key11_10_01
  · exact key11_10_02
  · exact key11_10_03
  · exact key11_10_04
  · exact key11_10_05
  · exact key11_10_06
  · exact key11_10_07
  · exact key11_10_08
  · exact key11_10_09
  · exact key11_10_10

#print axioms Serial1184.Grid.row11_10
end Serial1184.Grid
