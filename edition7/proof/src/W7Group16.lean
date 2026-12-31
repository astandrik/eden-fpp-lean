import W7Row16U00
import W7Row16U01
import W7Row16U02
import W7Row16U03
import W7Row16U04
import W7Row16U05
import W7Row16U06
import W7Row16U07
import W7Row16U08
import W7Row16U09
import W7Row16U10

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 22000000
namespace Serial1329.Grid
open Signed1329.Layout

theorem gap16 (u v : Nat) (hu : u < 11) (hv : v < 11) (hs : 16=0 → u≤v) : run 16 u v = true := by
  have casesAll : u = 0 ∨ u = 1 ∨ u = 2 ∨ u = 3 ∨ u = 4 ∨ u = 5 ∨ u = 6 ∨ u = 7 ∨ u = 8 ∨ u = 9 ∨ u = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact row16_00 v hv hs
  · exact row16_01 v hv hs
  · exact row16_02 v hv hs
  · exact row16_03 v hv hs
  · exact row16_04 v hv hs
  · exact row16_05 v hv hs
  · exact row16_06 v hv hs
  · exact row16_07 v hv hs
  · exact row16_08 v hv hs
  · exact row16_09 v hv hs
  · exact row16_10 v hv hs

#print axioms Serial1329.Grid.gap16
end Serial1329.Grid
