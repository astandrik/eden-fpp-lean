import W7Row15U00
import W7Row15U01
import W7Row15U02
import W7Row15U03
import W7Row15U04
import W7Row15U05
import W7Row15U06
import W7Row15U07
import W7Row15U08
import W7Row15U09
import W7Row15U10

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 22000000
namespace Serial1329.Grid
open Signed1329.Layout

theorem gap15 (u v : Nat) (hu : u < 11) (hv : v < 11) (hs : 15=0 → u≤v) : run 15 u v = true := by
  have casesAll : u = 0 ∨ u = 1 ∨ u = 2 ∨ u = 3 ∨ u = 4 ∨ u = 5 ∨ u = 6 ∨ u = 7 ∨ u = 8 ∨ u = 9 ∨ u = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact row15_00 v hv hs
  · exact row15_01 v hv hs
  · exact row15_02 v hv hs
  · exact row15_03 v hv hs
  · exact row15_04 v hv hs
  · exact row15_05 v hv hs
  · exact row15_06 v hv hs
  · exact row15_07 v hv hs
  · exact row15_08 v hv hs
  · exact row15_09 v hv hs
  · exact row15_10 v hv hs

#print axioms Serial1329.Grid.gap15
end Serial1329.Grid
