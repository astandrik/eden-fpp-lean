import W6Row01U00
import W6Row01U01
import W6Row01U02
import W6Row01U03
import W6Row01U04
import W6Row01U05
import W6Row01U06
import W6Row01U07
import W6Row01U08
import W6Row01U09
import W6Row01U10

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem gap01 (u v : Nat) (hu : u < 11) (hv : v < 11) (hs : 1=0 → u≤v) : run 1 u v = true := by
  have casesAll : u = 0 ∨ u = 1 ∨ u = 2 ∨ u = 3 ∨ u = 4 ∨ u = 5 ∨ u = 6 ∨ u = 7 ∨ u = 8 ∨ u = 9 ∨ u = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact row01_00 v hv hs
  · exact row01_01 v hv hs
  · exact row01_02 v hv hs
  · exact row01_03 v hv hs
  · exact row01_04 v hv hs
  · exact row01_05 v hv hs
  · exact row01_06 v hv hs
  · exact row01_07 v hv hs
  · exact row01_08 v hv hs
  · exact row01_09 v hv hs
  · exact row01_10 v hv hs

#print axioms Serial1184.Grid.gap01
end Serial1184.Grid
