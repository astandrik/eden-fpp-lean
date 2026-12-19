import W6Row02U00
import W6Row02U01
import W6Row02U02
import W6Row02U03
import W6Row02U04
import W6Row02U05
import W6Row02U06
import W6Row02U07
import W6Row02U08
import W6Row02U09
import W6Row02U10

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem gap02 (u v : Nat) (hu : u < 11) (hv : v < 11) (hs : 2=0 → u≤v) : run 2 u v = true := by
  have casesAll : u = 0 ∨ u = 1 ∨ u = 2 ∨ u = 3 ∨ u = 4 ∨ u = 5 ∨ u = 6 ∨ u = 7 ∨ u = 8 ∨ u = 9 ∨ u = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact row02_00 v hv hs
  · exact row02_01 v hv hs
  · exact row02_02 v hv hs
  · exact row02_03 v hv hs
  · exact row02_04 v hv hs
  · exact row02_05 v hv hs
  · exact row02_06 v hv hs
  · exact row02_07 v hv hs
  · exact row02_08 v hv hs
  · exact row02_09 v hv hs
  · exact row02_10 v hv hs

#print axioms Serial1184.Grid.gap02
end Serial1184.Grid
