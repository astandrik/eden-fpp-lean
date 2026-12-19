import W6Row09U00
import W6Row09U01
import W6Row09U02
import W6Row09U03
import W6Row09U04
import W6Row09U05
import W6Row09U06
import W6Row09U07
import W6Row09U08
import W6Row09U09
import W6Row09U10

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem gap09 (u v : Nat) (hu : u < 11) (hv : v < 11) (hs : 9=0 → u≤v) : run 9 u v = true := by
  have casesAll : u = 0 ∨ u = 1 ∨ u = 2 ∨ u = 3 ∨ u = 4 ∨ u = 5 ∨ u = 6 ∨ u = 7 ∨ u = 8 ∨ u = 9 ∨ u = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact row09_00 v hv hs
  · exact row09_01 v hv hs
  · exact row09_02 v hv hs
  · exact row09_03 v hv hs
  · exact row09_04 v hv hs
  · exact row09_05 v hv hs
  · exact row09_06 v hv hs
  · exact row09_07 v hv hs
  · exact row09_08 v hv hs
  · exact row09_09 v hv hs
  · exact row09_10 v hv hs

#print axioms Serial1184.Grid.gap09
end Serial1184.Grid
