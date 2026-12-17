import MoreMemoLinear
import MoreMemoLeft
import MoreMemoMoves

namespace Memo897
open Arithmetic897 Accelerate897
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000

/- The index x is absolute. Only the mask of a newly inserted row and its
   displacement matter to the second term. Keep the occupied-neighbor tests. -/
def imageDelta (u : Nat) (t : Int) (x : Int) : Int :=
  if t ≤ -(depth:Int) || occupied u (-t) then 0
  else cacheB u x - cacheMove t (add u t) x

def imageVert (d u v : Nat) (x : Int) : Int :=
  tot (span 0 depth) fun j =>
    if occupied v j then imageDelta u ((d:Int)-j) x else 0

def factored (d u v : Nat) : Sig :=
  if d = 0 then first cacheZ hitFastD d u v
  else
    cut (-9) 75 (fun i =>
      let x := i + 3*(d:Int)
      cacheLeft u x + Lam*b*(4* (if 42 ≤ i then 0 else imageVert d u v x)))

def slabFactored : Run := runWith linearDiff hitK hitB factored
def slabFactoredOldRight : Run := test hitK hitB factored
def batchFactored := gather slabFactored
def batchFactoredOldRight := gather slabFactoredOldRight
end Memo897
