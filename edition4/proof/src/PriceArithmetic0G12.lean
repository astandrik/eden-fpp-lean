import PriceWindow
import PriceData0
import PricePlan0

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set0_12_00 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 85 2 27 0x700000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 85 2 66 0x700000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 85 105 18 0xe80000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 85 105 26 0x100000000000000000000))
private theorem set0_12_00_ok : set0_12_00 = true := by decide +kernel

private def set0_12_01 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 85 112 18 0xfc0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 86 0 0 0xffffffffffffffffff803ffffffffffffffffff) &&
    (quickJob 0 (fromRows matrixRows0) 86 0 1 0x4000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 86 0 2 0x18000000000000000000))
private theorem set0_12_01_ok : set0_12_01 = true := by decide +kernel

private def set0_12_02 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 86 0 3 0x7e0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 86 0 10 0x60000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 86 0 11 0x780000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 86 0 18 0x780000000000000000000))
private theorem set0_12_02_ok : set0_12_02 = true := by decide +kernel

private def set0_12_03 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 86 0 105 0x7f8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 86 0 112 0x7fc000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 87 0 0 0xffffffffffffffffff807ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 87 0 2 0x438000000000000000000))
private theorem set0_12_03_ok : set0_12_03 = true := by decide +kernel

private def set0_12_04 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 87 0 3 0x3c0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 87 0 10 0x3c0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 87 0 105 0x7f8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 87 0 112 0x7f8000000000000000000))
private theorem set0_12_04_ok : set0_12_04 = true := by decide +kernel

private def set0_12_05 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 88 0 0 0xffffffffffffffffffc07ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 88 0 2 0x38000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 88 0 3 0x3c0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 88 0 10 0x3c0000000000000000000))
private theorem set0_12_05_ok : set0_12_05 = true := by decide +kernel

private def set0_12_06 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 88 0 105 0x3f8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 88 0 112 0x3f8000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 89 0 0 0xffffffffffffffffffc07ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 89 0 2 0x38000000000000000000))
private theorem set0_12_06_ok : set0_12_06 = true := by decide +kernel

private def set0_12_07 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 89 0 3 0x3c0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 89 0 10 0x3c0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 89 0 105 0x3f8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 89 0 112 0x3f8000000000000000000))
private theorem set0_12_07_ok : set0_12_07 = true := by decide +kernel

private def set0_12_08 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 90 0 0 0xffffffffffffffffffc07ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 90 0 2 0x238000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 90 0 3 0x1c0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 90 0 10 0x1c0000000000000000000))
private theorem set0_12_08_ok : set0_12_08 = true := by decide +kernel

private def set0_12_09 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 90 0 105 0x3f8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 90 0 112 0x3f8000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 91 0 0 0xffffffffffffffffffc07ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 91 0 2 0x238000000000000000000))
private theorem set0_12_09_ok : set0_12_09 = true := by decide +kernel

private def set0_12_10 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 91 0 3 0x1c0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 91 0 10 0x1c0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 91 0 105 0x3f8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 91 0 112 0x3f8000000000000000000))
private theorem set0_12_10_ok : set0_12_10 = true := by decide +kernel

private def set0_12_11 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 92 0 0 0xffffffffffffffffffe07ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 92 0 2 0x38000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 92 0 3 0x1c0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 92 0 10 0x1c0000000000000000000))
private theorem set0_12_11_ok : set0_12_11 = true := by decide +kernel

private def set0_12_12 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 92 0 105 0x1f8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 92 0 112 0x1f8000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 93 0 0 0xffffffffffffffffffe07ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 93 0 2 0x38000000000000000000))
private theorem set0_12_12_ok : set0_12_12 = true := by decide +kernel

private def set0_12_13 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 93 0 3 0x1c0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 93 0 10 0x1c0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 93 0 105 0x1f8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 93 0 112 0x1f8000000000000000000))
private theorem set0_12_13_ok : set0_12_13 = true := by decide +kernel

private def set0_12_14 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 94 0 0 0xffffffffffffffffffe07ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 94 0 2 0x138000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 94 0 3 0xc0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 94 0 10 0xc0000000000000000000))
private theorem set0_12_14_ok : set0_12_14 = true := by decide +kernel

private def set0_12_15 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 94 0 105 0x1f8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 94 0 112 0x1f8000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 95 0 0 0xffffffffffffffffffe07ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 95 0 2 0x138000000000000000000))
private theorem set0_12_15_ok : set0_12_15 = true := by decide +kernel

private def set0_12_16 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 95 0 3 0xc0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 95 0 10 0xc0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 95 0 105 0x1f8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 95 0 112 0x1f8000000000000000000))
private theorem set0_12_16_ok : set0_12_16 = true := by decide +kernel

private def set0_12_17 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 96 0 0 0xffffffffffffffffffe07ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 96 0 2 0x138000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 96 0 3 0xc0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 96 0 10 0xc0000000000000000000))
private theorem set0_12_17_ok : set0_12_17 = true := by decide +kernel

private def set0_12_18 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 96 0 105 0x1f8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 96 0 112 0x1f8000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 97 0 0 0xfffffffffffffffffff07ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 97 0 2 0x38000000000000000000))
private theorem set0_12_18_ok : set0_12_18 = true := by decide +kernel

private def set0_12_19 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 97 0 3 0xc0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 97 0 10 0xc0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 97 0 105 0xf8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 97 0 112 0xf8000000000000000000))
private theorem set0_12_19_ok : set0_12_19 = true := by decide +kernel

private def set0_12_20 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 98 0 0 0xfffffffffffffffffff07ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 98 0 2 0xb8000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 98 0 3 0x40000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 98 0 10 0x40000000000000000000))
private theorem set0_12_20_ok : set0_12_20 = true := by decide +kernel

private def set0_12_21 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 98 0 105 0xf8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 98 0 112 0xf8000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 99 0 0 0xfffffffffffffffffff07ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 99 0 2 0xf8000000000000000000))
private theorem set0_12_21_ok : set0_12_21 = true := by decide +kernel

private def set0_12_22 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 99 0 105 0xf8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 99 0 112 0xf8000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 100 0 0 0xfffffffffffffffffff07ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 100 0 2 0xf8000000000000000000))
private theorem set0_12_22_ok : set0_12_22 = true := by decide +kernel

private def set0_12_23 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 100 0 105 0xf8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 100 0 112 0xf8000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 101 0 0 0xfffffffffffffffffff07ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 101 0 2 0xf8000000000000000000))
private theorem set0_12_23_ok : set0_12_23 = true := by decide +kernel

private theorem join0_12 : ((((set0_12_00 &&
    (set0_12_01 &&
    set0_12_02)) &&
    (set0_12_03 &&
    (set0_12_04 &&
    set0_12_05))) &&
    ((set0_12_06 &&
    (set0_12_07 &&
    set0_12_08)) &&
    (set0_12_09 &&
    (set0_12_10 &&
    set0_12_11)))) &&
    (((set0_12_12 &&
    (set0_12_13 &&
    set0_12_14)) &&
    (set0_12_15 &&
    (set0_12_16 &&
    set0_12_17))) &&
    ((set0_12_18 &&
    (set0_12_19 &&
    set0_12_20)) &&
    (set0_12_21 &&
    (set0_12_22 &&
    set0_12_23))))) = true := by
  simp only [set0_12_00_ok, set0_12_01_ok, set0_12_02_ok, set0_12_03_ok, set0_12_04_ok, set0_12_05_ok, set0_12_06_ok, set0_12_07_ok, set0_12_08_ok, set0_12_09_ok, set0_12_10_ok, set0_12_11_ok, set0_12_12_ok, set0_12_13_ok, set0_12_14_ok, set0_12_15_ok, set0_12_16_ok, set0_12_17_ok, set0_12_18_ok, set0_12_19_ok, set0_12_20_ok, set0_12_21_ok, set0_12_22_ok, set0_12_23_ok, Bool.and_true]

theorem verified0_12 : sliceCheck 0 matrixRows0 group0_12 = true := by
  rw [← quickCheck_eq]
  have h := join0_12
  simp only [set0_12_00, set0_12_01, set0_12_02, set0_12_03, set0_12_04, set0_12_05, set0_12_06, set0_12_07, set0_12_08, set0_12_09, set0_12_10, set0_12_11, set0_12_12, set0_12_13, set0_12_14, set0_12_15, set0_12_16, set0_12_17, set0_12_18, set0_12_19, set0_12_20, set0_12_21, set0_12_22, set0_12_23, Bool.and_assoc] at h
  simp only [quickCheck, group0_12, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified0_12
