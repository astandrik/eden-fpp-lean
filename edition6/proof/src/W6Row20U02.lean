import W6Grid20U02V00
import W6Grid20U02V04
import W6Grid20U02V08

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem row20_02 (v : Nat) (hv : v < 11) (_hs : 20=0 → 2≤v) : run 20 2 v = true := by
  have casesAll : v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact key20_02_00
  · exact key20_02_01
  · exact key20_02_02
  · exact key20_02_03
  · exact key20_02_04
  · exact key20_02_05
  · exact key20_02_06
  · exact key20_02_07
  · exact key20_02_08
  · exact key20_02_09
  · exact key20_02_10

#print axioms Serial1184.Grid.row20_02
end Serial1184.Grid
