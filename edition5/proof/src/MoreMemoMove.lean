import MoreMemoB
import MoreMemoF
import MoreMemoZ
namespace Memo897
open Arithmetic897
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000

def displaced (t : Int) (m : Nat) (i : Int) : Int :=
  let a := 3*max t 0
  site m (fun j => cacheP (j+a)) (i-a)

def displacedP (t : Int) (m : Nat) : Sig := kernel (displaced t m)

theorem no_shift (t : Int) (m : Nat) (h : t ≤ 0) : cacheB m = displacedP t m := by
  have hz : max t 0 = 0 := by omega
  simp only [cacheB_local, memoBTarget, cacheK_local, memoKTarget, displacedP]
  apply congrArg kernel
  funext i
  simp only [displaced, hz, Int.mul_zero, Int.add_zero, Int.sub_zero]

def localCore (u : Nat) (i : Int) : Int :=
  if -33 ≤ i ∧ i < 45 then cacheF u i else 0

def baseFirst (u : Nat) (x : Int) : Int :=
  kernel (localCore u) x - cacheZ u x

end Memo897
