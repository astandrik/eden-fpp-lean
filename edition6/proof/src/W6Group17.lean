import W6Row17U00
import W6Row17U01
import W6Row17U02
import W6Row17U03
import W6Row17U04
import W6Row17U05
import W6Row17U06
import W6Row17U07
import W6Row17U08
import W6Row17U09
import W6Row17U10

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem gap17 (u v : Nat) (hu : u < 11) (hv : v < 11) (hs : 17=0 → u≤v) : run 17 u v = true := by
  have casesAll : u = 0 ∨ u = 1 ∨ u = 2 ∨ u = 3 ∨ u = 4 ∨ u = 5 ∨ u = 6 ∨ u = 7 ∨ u = 8 ∨ u = 9 ∨ u = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact row17_00 v hv hs
  · exact row17_01 v hv hs
  · exact row17_02 v hv hs
  · exact row17_03 v hv hs
  · exact row17_04 v hv hs
  · exact row17_05 v hv hs
  · exact row17_06 v hv hs
  · exact row17_07 v hv hs
  · exact row17_08 v hv hs
  · exact row17_09 v hv hs
  · exact row17_10 v hv hs

#print axioms Serial1184.Grid.gap17
end Serial1184.Grid
