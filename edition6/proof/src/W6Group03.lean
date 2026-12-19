import W6Row03U00
import W6Row03U01
import W6Row03U02
import W6Row03U03
import W6Row03U04
import W6Row03U05
import W6Row03U06
import W6Row03U07
import W6Row03U08
import W6Row03U09
import W6Row03U10

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem gap03 (u v : Nat) (hu : u < 11) (hv : v < 11) (hs : 3=0 → u≤v) : run 3 u v = true := by
  have casesAll : u = 0 ∨ u = 1 ∨ u = 2 ∨ u = 3 ∨ u = 4 ∨ u = 5 ∨ u = 6 ∨ u = 7 ∨ u = 8 ∨ u = 9 ∨ u = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact row03_00 v hv hs
  · exact row03_01 v hv hs
  · exact row03_02 v hv hs
  · exact row03_03 v hv hs
  · exact row03_04 v hv hs
  · exact row03_05 v hv hs
  · exact row03_06 v hv hs
  · exact row03_07 v hv hs
  · exact row03_08 v hv hs
  · exact row03_09 v hv hs
  · exact row03_10 v hv hs

#print axioms Serial1184.Grid.gap03
end Serial1184.Grid
