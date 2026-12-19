import W6Row10U00
import W6Row10U01
import W6Row10U02
import W6Row10U03
import W6Row10U04
import W6Row10U05
import W6Row10U06
import W6Row10U07
import W6Row10U08
import W6Row10U09
import W6Row10U10

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem gap10 (u v : Nat) (hu : u < 11) (hv : v < 11) (hs : 10=0 → u≤v) : run 10 u v = true := by
  have casesAll : u = 0 ∨ u = 1 ∨ u = 2 ∨ u = 3 ∨ u = 4 ∨ u = 5 ∨ u = 6 ∨ u = 7 ∨ u = 8 ∨ u = 9 ∨ u = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact row10_00 v hv hs
  · exact row10_01 v hv hs
  · exact row10_02 v hv hs
  · exact row10_03 v hv hs
  · exact row10_04 v hv hs
  · exact row10_05 v hv hs
  · exact row10_06 v hv hs
  · exact row10_07 v hv hs
  · exact row10_08 v hv hs
  · exact row10_09 v hv hs
  · exact row10_10 v hv hs

#print axioms Serial1184.Grid.gap10
end Serial1184.Grid
