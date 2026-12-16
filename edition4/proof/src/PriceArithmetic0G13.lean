import PriceWindow
import PriceData0
import PricePlan0

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set0_13_00 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 101 0 105 0xf8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 101 0 112 0xf8000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 102 0 0 0xfffffffffffffffffff87ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 102 0 2 0x78000000000000000000))
private theorem set0_13_00_ok : set0_13_00 = true := by decide +kernel

private def set0_13_01 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 102 0 105 0x78000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 102 0 112 0x78000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 103 0 0 0xfffffffffffffffffff87ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 103 0 2 0x78000000000000000000))
private theorem set0_13_01_ok : set0_13_01 = true := by decide +kernel

private def set0_13_02 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 103 0 105 0x78000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 103 0 112 0x78000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 104 0 0 0xfffffffffffffffffff87ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 104 0 2 0x78000000000000000000))
private theorem set0_13_02_ok : set0_13_02 = true := by decide +kernel

private def set0_13_03 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 104 0 105 0x78000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 104 0 112 0x78000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 105 0 0 0xfffffffffffffffffff87ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 105 0 2 0x78000000000000000000))
private theorem set0_13_03_ok : set0_13_03 = true := by decide +kernel

private def set0_13_04 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 105 0 105 0x78000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 105 0 112 0x78000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 106 0 0 0xfffffffffffffffffffc7ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 106 0 2 0x38000000000000000000))
private theorem set0_13_04_ok : set0_13_04 = true := by decide +kernel

private def set0_13_05 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 106 0 105 0x38000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 106 0 112 0x38000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 107 0 0 0xfffffffffffffffffffc7ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 107 0 2 0x38000000000000000000))
private theorem set0_13_05_ok : set0_13_05 = true := by decide +kernel

private def set0_13_06 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 107 0 105 0x38000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 107 0 112 0x38000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 108 0 0 0xfffffffffffffffffffc7ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 108 0 2 0x38000000000000000000))
private theorem set0_13_06_ok : set0_13_06 = true := by decide +kernel

private def set0_13_07 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 108 0 105 0x38000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 108 0 112 0x38000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 109 0 0 0xfffffffffffffffffffc7ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 109 0 2 0x38000000000000000000))
private theorem set0_13_07_ok : set0_13_07 = true := by decide +kernel

private def set0_13_08 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 109 0 105 0x38000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 109 0 112 0x38000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 110 0 0 0xfffffffffffffffffffc7ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 110 0 1 0x20000000000000000000))
private theorem set0_13_08_ok : set0_13_08 = true := by decide +kernel

private def set0_13_09 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 110 0 2 0x18000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 110 0 105 0x18000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 110 0 112 0x38000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 111 0 0 0xfffffffffffffffffffe7ffffffffffffffffff))
private theorem set0_13_09_ok : set0_13_09 = true := by decide +kernel

private def set0_13_10 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 111 0 2 0x18000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 111 0 105 0x18000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 111 0 112 0x18000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 112 0 0 0xfffffffffffffffffffe7ffffffffffffffffff))
private theorem set0_13_10_ok : set0_13_10 = true := by decide +kernel

private def set0_13_11 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 112 0 2 0x18000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 112 0 105 0x18000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 112 0 112 0x18000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 113 0 0 0xfffffffffffffffffffe7ffffffffffffffffff))
private theorem set0_13_11_ok : set0_13_11 = true := by decide +kernel

private def set0_13_12 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 113 0 1 0x10000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 113 0 2 0x8000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 113 0 105 0x8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 113 0 112 0x18000000000000000000))
private theorem set0_13_12_ok : set0_13_12 = true := by decide +kernel

private def set0_13_13 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 114 0 0 0xffffffffffffffffffff7ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 114 0 2 0x8000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 114 0 105 0x8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 114 0 112 0x8000000000000000000))
private theorem set0_13_13_ok : set0_13_13 = true := by decide +kernel

private def set0_13_14 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 115 0 0 0xffffffffffffffffffff7ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 115 0 2 0x8000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 115 0 105 0x8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 115 0 112 0x8000000000000000000))
private theorem set0_13_14_ok : set0_13_14 = true := by decide +kernel

private def set0_13_15 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 116 0 0 0xffffffffffffffffffff3ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 116 0 1 0x4000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 116 0 2 0x8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 116 0 105 0x8000000000000000000))
private theorem set0_13_15_ok : set0_13_15 = true := by decide +kernel

private def set0_13_16 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 116 0 112 0xc000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 117 0 0 0xffffffffffffffffffff3ffffffffffffffffff) &&
    (quickJob 0 (fromRows matrixRows0) 117 0 1 0x8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 117 0 2 0x4000000000000000000))
private theorem set0_13_16_ok : set0_13_16 = true := by decide +kernel

private def set0_13_17 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 117 0 105 0x4000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 117 0 112 0xc000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 118 0 0 0xffffffffffffffffffff9ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 118 0 1 0x2000000000000000000))
private theorem set0_13_17_ok : set0_13_17 = true := by decide +kernel

private def set0_13_18 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 118 0 2 0x4000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 118 0 105 0x4000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 118 0 112 0x6000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 119 0 0 0xffffffffffffffffffff9ffffffffffffffffff))
private theorem set0_13_18_ok : set0_13_18 = true := by decide +kernel

private def set0_13_19 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 119 0 2 0x6000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 119 0 105 0x6000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 119 0 112 0x6000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 120 0 0 0xffffffffffffffffffff8ffffffffffffffffff))
private theorem set0_13_19_ok : set0_13_19 = true := by decide +kernel

private def set0_13_20 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 120 0 2 0x7000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 120 0 105 0x7000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 120 0 112 0x7000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 121 0 0 0xffffffffffffffffffffc7fffffffffffffffff))
private theorem set0_13_20_ok : set0_13_20 = true := by decide +kernel

private def set0_13_21 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 121 0 2 0x2000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 121 0 105 0x2000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 121 0 112 0x3000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 121 1 2 0x1000000000000000000))
private theorem set0_13_21_ok : set0_13_21 = true := by decide +kernel

private def set0_13_22 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 121 1 105 0x1000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 121 2 0 0x800000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 121 105 0 0x800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 121 112 0 0x800000000000000000))
private theorem set0_13_22_ok : set0_13_22 = true := by decide +kernel

private def set0_13_23 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 121 112 1 0x1000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 122 0 0 0xffffffffffffffffffffe3fffffffffffffffff) &&
    (quickJob 0 (fromRows matrixRows0) 122 1 0 0x400000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 122 2 0 0x1800000000000000000))
private theorem set0_13_23_ok : set0_13_23 = true := by decide +kernel

private theorem join0_13 : ((((set0_13_00 &&
    (set0_13_01 &&
    set0_13_02)) &&
    (set0_13_03 &&
    (set0_13_04 &&
    set0_13_05))) &&
    ((set0_13_06 &&
    (set0_13_07 &&
    set0_13_08)) &&
    (set0_13_09 &&
    (set0_13_10 &&
    set0_13_11)))) &&
    (((set0_13_12 &&
    (set0_13_13 &&
    set0_13_14)) &&
    (set0_13_15 &&
    (set0_13_16 &&
    set0_13_17))) &&
    ((set0_13_18 &&
    (set0_13_19 &&
    set0_13_20)) &&
    (set0_13_21 &&
    (set0_13_22 &&
    set0_13_23))))) = true := by
  simp only [set0_13_00_ok, set0_13_01_ok, set0_13_02_ok, set0_13_03_ok, set0_13_04_ok, set0_13_05_ok, set0_13_06_ok, set0_13_07_ok, set0_13_08_ok, set0_13_09_ok, set0_13_10_ok, set0_13_11_ok, set0_13_12_ok, set0_13_13_ok, set0_13_14_ok, set0_13_15_ok, set0_13_16_ok, set0_13_17_ok, set0_13_18_ok, set0_13_19_ok, set0_13_20_ok, set0_13_21_ok, set0_13_22_ok, set0_13_23_ok, Bool.and_true]

theorem verified0_13 : sliceCheck 0 matrixRows0 group0_13 = true := by
  rw [← quickCheck_eq]
  have h := join0_13
  simp only [set0_13_00, set0_13_01, set0_13_02, set0_13_03, set0_13_04, set0_13_05, set0_13_06, set0_13_07, set0_13_08, set0_13_09, set0_13_10, set0_13_11, set0_13_12, set0_13_13, set0_13_14, set0_13_15, set0_13_16, set0_13_17, set0_13_18, set0_13_19, set0_13_20, set0_13_21, set0_13_22, set0_13_23, Bool.and_assoc] at h
  simp only [quickCheck, group0_13, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified0_13
