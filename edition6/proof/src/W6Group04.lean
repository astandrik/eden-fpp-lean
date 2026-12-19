import W6Row04U00
import W6Row04U01
import W6Row04U02
import W6Row04U03
import W6Row04U04
import W6Row04U05
import W6Row04U06
import W6Row04U07
import W6Row04U08
import W6Row04U09
import W6Row04U10

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 21000000
namespace Serial1184.Grid
open Signed1184.Layout

theorem gap04 (u v : Nat) (hu : u < 11) (hv : v < 11) (hs : 4=0 → u≤v) : run 4 u v = true := by
  have casesAll : u = 0 ∨ u = 1 ∨ u = 2 ∨ u = 3 ∨ u = 4 ∨ u = 5 ∨ u = 6 ∨ u = 7 ∨ u = 8 ∨ u = 9 ∨ u = 10 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact row04_00 v hv hs
  · exact row04_01 v hv hs
  · exact row04_02 v hv hs
  · exact row04_03 v hv hs
  · exact row04_04 v hv hs
  · exact row04_05 v hv hs
  · exact row04_06 v hv hs
  · exact row04_07 v hv hs
  · exact row04_08 v hv hs
  · exact row04_09 v hv hs
  · exact row04_10 v hv hs

#print axioms Serial1184.Grid.gap04
end Serial1184.Grid
