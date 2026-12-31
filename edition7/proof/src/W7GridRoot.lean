import W7Group00
import W7Group01
import W7Group02
import W7Group03
import W7Group04
import W7Group05
import W7Group06
import W7Group07
import W7Group08
import W7Group09
import W7Group10
import W7Group11
import W7Group12
import W7Group13
import W7Group14
import W7Group15
import W7Group16
import W7Group17
import W7Group18
import W7Group19
import W7Group20

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 22000000
namespace Serial1329.Grid
open Signed1329.Layout

theorem checked (d u v : Nat) (hd : d < 21) (hu : u < 11) (hv : v < 11) (hs : d=0 → u≤v) : run d u v = true := by
  have casesAll : d = 0 ∨ d = 1 ∨ d = 2 ∨ d = 3 ∨ d = 4 ∨ d = 5 ∨ d = 6 ∨ d = 7 ∨ d = 8 ∨ d = 9 ∨ d = 10 ∨ d = 11 ∨ d = 12 ∨ d = 13 ∨ d = 14 ∨ d = 15 ∨ d = 16 ∨ d = 17 ∨ d = 18 ∨ d = 19 ∨ d = 20 := by omega
  rcases casesAll with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact gap00 u v hu hv hs
  · exact gap01 u v hu hv hs
  · exact gap02 u v hu hv hs
  · exact gap03 u v hu hv hs
  · exact gap04 u v hu hv hs
  · exact gap05 u v hu hv hs
  · exact gap06 u v hu hv hs
  · exact gap07 u v hu hv hs
  · exact gap08 u v hu hv hs
  · exact gap09 u v hu hv hs
  · exact gap10 u v hu hv hs
  · exact gap11 u v hu hv hs
  · exact gap12 u v hu hv hs
  · exact gap13 u v hu hv hs
  · exact gap14 u v hu hv hs
  · exact gap15 u v hu hv hs
  · exact gap16 u v hu hv hs
  · exact gap17 u v hu hv hs
  · exact gap18 u v hu hv hs
  · exact gap19 u v hu hv hs
  · exact gap20 u v hu hv hs

#print axioms Serial1329.Grid.checked
end Serial1329.Grid
