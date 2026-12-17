import MoreMemoInputPacket
import MoreMemoB
import MoreMemoF
import MoreMemoZ

namespace Memo897
open Arithmetic897 Accelerate897
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

def hitK (d u : Nat) : Sig :=
  cut (-9) (75+3*d) (cacheK u)

def hitB (d u : Nat) : Sig :=
  cut (-33) 78 (fun i => cacheB u (i + 3*(d:Int)))

def hitD (d u v : Nat) (i : Int) : Int :=
  let f := lowWindow cacheP d
  let variablePart := Lam*b*(4*vert u v (d:Int) f i)
  if i ≤ 41 then cacheF u i + variablePart
  else if 45 ≤ i then variablePart
  else originalD cacheP d u v i

def slabKB : Run :=
  test hitK hitB (first (originalZ cacheA) (originalD cacheP))
def slabKBZ : Run :=
  test hitK hitB (first cacheZ (originalD cacheP))
def slabShared : Run :=
  test hitK hitB (first cacheZ hitD)
def batchKB := gather slabKB
def batchKBZ := gather slabKBZ
def batchShared := gather slabShared

end Memo897
