import MoreMemoShift0
import MoreMemoShift1
import MoreMemoShift2
import MoreMemoShift3
import MoreMemoShift4
import MoreMemoShift5

namespace Memo897
open Arithmetic897
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

abbrev Choice := Int → Nat → Sig

def moveFallback (t : Int) (m : Nat) : Sig :=
  if t ≤ 0 then cacheB m else displacedP t m

theorem moveFallback_eq : moveFallback = displacedP := by
  funext t m
  unfold moveFallback
  split
  next h => exact no_shift t m h
  · rfl

def patch (tick : Int) (index : Nat) (row : Sig) (tail : Choice) (t : Int) (m : Nat) : Sig :=
  if t = tick ∧ m = index then row else tail t m

theorem patch_eq {tick : Int} {index : Nat} {row : Sig} {tail : Choice}
    (hr : row = displacedP tick index) (ht : tail = displacedP) :
    patch tick index row tail = displacedP := by
  funext t m
  unfold patch
  split
  next h =>
    rw [h.1,h.2]
    exact hr
  · rw [ht]

def cachePart0 := patch 20 7 pk20_7 moveFallback
theorem cachePart0_eq : cachePart0 = displacedP :=
  patch_eq pk20_7_eq moveFallback_eq

def cachePart1 := patch 19 7 pk19_7 cachePart0
theorem cachePart1_eq : cachePart1 = displacedP :=
  patch_eq pk19_7_eq cachePart0_eq

def cachePart2 := patch 18 7 pk18_7 cachePart1
theorem cachePart2_eq : cachePart2 = displacedP :=
  patch_eq pk18_7_eq cachePart1_eq

def cachePart3 := patch 17 7 pk17_7 cachePart2
theorem cachePart3_eq : cachePart3 = displacedP :=
  patch_eq pk17_7_eq cachePart2_eq

def cachePart4 := patch 16 7 pk16_7 cachePart3
theorem cachePart4_eq : cachePart4 = displacedP :=
  patch_eq pk16_7_eq cachePart3_eq

def cachePart5 := patch 15 7 pk15_7 cachePart4
theorem cachePart5_eq : cachePart5 = displacedP :=
  patch_eq pk15_7_eq cachePart4_eq

def cachePart6 := patch 14 7 pk14_7 cachePart5
theorem cachePart6_eq : cachePart6 = displacedP :=
  patch_eq pk14_7_eq cachePart5_eq

def cachePart7 := patch 13 7 pk13_7 cachePart6
theorem cachePart7_eq : cachePart7 = displacedP :=
  patch_eq pk13_7_eq cachePart6_eq

def cachePart8 := patch 12 7 pk12_7 cachePart7
theorem cachePart8_eq : cachePart8 = displacedP :=
  patch_eq pk12_7_eq cachePart7_eq

def cachePart9 := patch 11 7 pk11_7 cachePart8
theorem cachePart9_eq : cachePart9 = displacedP :=
  patch_eq pk11_7_eq cachePart8_eq

def cachePart10 := patch 10 7 pk10_7 cachePart9
theorem cachePart10_eq : cachePart10 = displacedP :=
  patch_eq pk10_7_eq cachePart9_eq

def cachePart11 := patch 9 7 pk9_7 cachePart10
theorem cachePart11_eq : cachePart11 = displacedP :=
  patch_eq pk9_7_eq cachePart10_eq

def cachePart12 := patch 8 7 pk8_7 cachePart11
theorem cachePart12_eq : cachePart12 = displacedP :=
  patch_eq pk8_7_eq cachePart11_eq

def cachePart13 := patch 7 7 pk7_7 cachePart12
theorem cachePart13_eq : cachePart13 = displacedP :=
  patch_eq pk7_7_eq cachePart12_eq

def cachePart14 := patch 6 7 pk6_7 cachePart13
theorem cachePart14_eq : cachePart14 = displacedP :=
  patch_eq pk6_7_eq cachePart13_eq

def cachePart15 := patch 5 7 pk5_7 cachePart14
theorem cachePart15_eq : cachePart15 = displacedP :=
  patch_eq pk5_7_eq cachePart14_eq

def cachePart16 := patch 4 7 pk4_7 cachePart15
theorem cachePart16_eq : cachePart16 = displacedP :=
  patch_eq pk4_7_eq cachePart15_eq

def cachePart17 := patch 3 3 pk3_3 cachePart16
theorem cachePart17_eq : cachePart17 = displacedP :=
  patch_eq pk3_3_eq cachePart16_eq

def cachePart18 := patch 2 5 pk2_5 cachePart17
theorem cachePart18_eq : cachePart18 = displacedP :=
  patch_eq pk2_5_eq cachePart17_eq

def cachePart19 := patch 2 1 pk2_1 cachePart18
theorem cachePart19_eq : cachePart19 = displacedP :=
  patch_eq pk2_1_eq cachePart18_eq

def cachePart20 := patch 1 6 pk1_6 cachePart19
theorem cachePart20_eq : cachePart20 = displacedP :=
  patch_eq pk1_6_eq cachePart19_eq

def cachePart21 := patch 1 4 pk1_4 cachePart20
theorem cachePart21_eq : cachePart21 = displacedP :=
  patch_eq pk1_4_eq cachePart20_eq

def cachePart22 := patch 1 2 pk1_2 cachePart21
theorem cachePart22_eq : cachePart22 = displacedP :=
  patch_eq pk1_2_eq cachePart21_eq

def cacheMove := patch 1 0 pk1_0 cachePart22
theorem cacheMove_eq : cacheMove = displacedP :=
  patch_eq pk1_0_eq cachePart22_eq

#print axioms cacheMove_eq
end Memo897
