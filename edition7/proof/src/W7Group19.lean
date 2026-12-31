import W7Row19U00
import W7Row19U01
import W7Row19U02
import W7Row19U03
import W7Row19U04
import W7Row19U05
import W7Row19U06
import W7Row19U07
import W7Row19U08
import W7Row19U09
import W7Row19U10

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 22000000
namespace Serial1329.Grid
open Signed1329.Layout

theorem gap19 (u v : Nat) (hu : u < 11) (hv : v < 11) (hs : 19=0 → u≤v) : run 19 u v = true := by
  have casesAll : u = 0 ∨ u = 1 ∨ u = 2 ∨ u = 3 ∨ u = 4 ∨ u = 5 ∨ u = 6 ∨ u = 7 ∨ u = 8 ∨ u = 9 ∨ u = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact row19_00 v hv hs
  · exact row19_01 v hv hs
  · exact row19_02 v hv hs
  · exact row19_03 v hv hs
  · exact row19_04 v hv hs
  · exact row19_05 v hv hs
  · exact row19_06 v hv hs
  · exact row19_07 v hv hs
  · exact row19_08 v hv hs
  · exact row19_09 v hv hs
  · exact row19_10 v hv hs

#print axioms Serial1329.Grid.gap19
end Serial1329.Grid
