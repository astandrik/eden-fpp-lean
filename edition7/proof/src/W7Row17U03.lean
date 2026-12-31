import W7Grid17U03V00
import W7Grid17U03V04
import W7Grid17U03V08

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 22000000
namespace Serial1329.Grid
open Signed1329.Layout

theorem row17_03 (v : Nat) (hv : v < 11) (_hs : 17=0 → 3≤v) : run 17 3 v = true := by
  have casesAll : v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact key17_03_00
  · exact key17_03_01
  · exact key17_03_02
  · exact key17_03_03
  · exact key17_03_04
  · exact key17_03_05
  · exact key17_03_06
  · exact key17_03_07
  · exact key17_03_08
  · exact key17_03_09
  · exact key17_03_10

#print axioms Serial1329.Grid.row17_03
end Serial1329.Grid
