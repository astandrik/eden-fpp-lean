import W7Row07U00
import W7Row07U01
import W7Row07U02
import W7Row07U03
import W7Row07U04
import W7Row07U05
import W7Row07U06
import W7Row07U07
import W7Row07U08
import W7Row07U09
import W7Row07U10

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 22000000
namespace Serial1329.Grid
open Signed1329.Layout

theorem gap07 (u v : Nat) (hu : u < 11) (hv : v < 11) (hs : 7=0 → u≤v) : run 7 u v = true := by
  have casesAll : u = 0 ∨ u = 1 ∨ u = 2 ∨ u = 3 ∨ u = 4 ∨ u = 5 ∨ u = 6 ∨ u = 7 ∨ u = 8 ∨ u = 9 ∨ u = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact row07_00 v hv hs
  · exact row07_01 v hv hs
  · exact row07_02 v hv hs
  · exact row07_03 v hv hs
  · exact row07_04 v hv hs
  · exact row07_05 v hv hs
  · exact row07_06 v hv hs
  · exact row07_07 v hv hs
  · exact row07_08 v hv hs
  · exact row07_09 v hv hs
  · exact row07_10 v hv hs

#print axioms Serial1329.Grid.gap07
end Serial1329.Grid
