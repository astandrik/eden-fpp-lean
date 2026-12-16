import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_28_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 107 0 10 0x38000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 107 0 105 0x3e000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 107 0 112 0x3e000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 108 0 0 0xfffffffffffffffffffc1ffffffffffffffffff))
private theorem set3_28_00_ok : set3_28_00 = true := by decide +kernel

private def set3_28_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 108 0 2 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 108 0 3 0x38000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 108 0 10 0x38000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 108 0 105 0x3e000000000000000000))
private theorem set3_28_01_ok : set3_28_01 = true := by decide +kernel

private def set3_28_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 108 0 112 0x3e000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 109 0 0 0xfffffffffffffffffffc1ffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 109 0 2 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 109 0 3 0x38000000000000000000))
private theorem set3_28_02_ok : set3_28_02 = true := by decide +kernel

private def set3_28_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 109 0 10 0x38000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 109 0 105 0x3e000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 109 0 112 0x3e000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 110 0 0 0xfffffffffffffffffffc1ffffffffffffffffff))
private theorem set3_28_03_ok : set3_28_03 = true := by decide +kernel

private def set3_28_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 110 0 2 0x26000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 110 0 3 0x18000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 110 0 10 0x18000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 110 0 105 0x3e000000000000000000))
private theorem set3_28_04_ok : set3_28_04 = true := by decide +kernel

private def set3_28_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 110 0 112 0x3e000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 111 0 0 0xfffffffffffffffffffe1ffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 111 0 2 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 111 0 3 0x18000000000000000000))
private theorem set3_28_05_ok : set3_28_05 = true := by decide +kernel

private def set3_28_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 111 0 10 0x18000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 111 0 105 0x1e000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 111 0 112 0x1e000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 112 0 0 0xfffffffffffffffffffe1ffffffffffffffffff))
private theorem set3_28_06_ok : set3_28_06 = true := by decide +kernel

private def set3_28_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 112 0 2 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 112 0 3 0x18000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 112 0 10 0x18000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 112 0 105 0x1e000000000000000000))
private theorem set3_28_07_ok : set3_28_07 = true := by decide +kernel

private def set3_28_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 112 0 112 0x1e000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 113 0 0 0xfffffffffffffffffffe1ffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 113 0 2 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 113 0 3 0x18000000000000000000))
private theorem set3_28_08_ok : set3_28_08 = true := by decide +kernel

private def set3_28_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 113 0 10 0x18000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 113 0 105 0x1e000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 113 0 112 0x1e000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 114 0 0 0xfffffffffffffffffffe1ffffffffffffffffff))
private theorem set3_28_09_ok : set3_28_09 = true := by decide +kernel

private def set3_28_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 114 0 2 0x16000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 114 0 3 0x8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 114 0 10 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 114 0 105 0x1e000000000000000000))
private theorem set3_28_10_ok : set3_28_10 = true := by decide +kernel

private def set3_28_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 114 0 112 0x1e000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 115 0 0 0xfffffffffffffffffffe1ffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 115 0 1 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 115 0 2 0x6000000000000000000))
private theorem set3_28_11_ok : set3_28_11 = true := by decide +kernel

private def set3_28_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 115 0 3 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 115 0 10 0x8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 115 0 105 0xe000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 115 0 112 0x1e000000000000000000))
private theorem set3_28_12_ok : set3_28_12 = true := by decide +kernel

private def set3_28_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 116 0 0 0xffffffffffffffffffff1ffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 116 0 2 0x6000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 116 0 3 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 116 0 10 0x8000000000000000000))
private theorem set3_28_13_ok : set3_28_13 = true := by decide +kernel

private def set3_28_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 116 0 105 0xe000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 116 0 112 0xe000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 117 0 0 0xffffffffffffffffffff1ffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 117 0 2 0x6000000000000000000))
private theorem set3_28_14_ok : set3_28_14 = true := by decide +kernel

private def set3_28_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 117 0 3 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 117 0 10 0x8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 117 0 105 0xe000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 117 0 112 0xe000000000000000000))
private theorem set3_28_15_ok : set3_28_15 = true := by decide +kernel

private def set3_28_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 118 0 0 0xffffffffffffffffffff1ffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 118 0 2 0xe000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 118 0 105 0xe000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 118 0 112 0xe000000000000000000))
private theorem set3_28_16_ok : set3_28_16 = true := by decide +kernel

private def set3_28_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 119 0 0 0xffffffffffffffffffff1ffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 119 0 1 0x8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 119 0 2 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 119 0 105 0x6000000000000000000))
private theorem set3_28_17_ok : set3_28_17 = true := by decide +kernel

private def set3_28_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 119 0 112 0xe000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 120 0 0 0xffffffffffffffffffff8ffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 120 0 1 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 120 0 2 0x6000000000000000000))
private theorem set3_28_18_ok : set3_28_18 = true := by decide +kernel

private def set3_28_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 120 0 105 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 120 0 112 0x7000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 121 0 0 0xffffffffffffffffffff8ffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 121 0 2 0x7000000000000000000))
private theorem set3_28_19_ok : set3_28_19 = true := by decide +kernel

private def set3_28_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 121 0 105 0x7000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 121 0 112 0x7000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 122 0 0 0xffffffffffffffffffff8ffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 122 0 2 0x7000000000000000000))
private theorem set3_28_20_ok : set3_28_20 = true := by decide +kernel

private def set3_28_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 122 0 105 0x7000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 122 0 112 0x7000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 123 0 0 0xffffffffffffffffffffc7fffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 123 0 1 0x800000000000000000))
private theorem set3_28_21_ok : set3_28_21 = true := by decide +kernel

private def set3_28_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 123 0 2 0x3000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 123 0 105 0x3000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 123 0 112 0x3800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 124 0 0 0xffffffffffffffffffffe7fffffffffffffffff))
private theorem set3_28_22_ok : set3_28_22 = true := by decide +kernel

private def set3_28_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 124 0 2 0x1800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 124 0 105 0x1800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 124 0 112 0x1800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 125 0 0 0xffffffffffffffffffffe3fffffffffffffffff))
private theorem set3_28_23_ok : set3_28_23 = true := by decide +kernel

private theorem join3_28 : ((((set3_28_00 &&
    (set3_28_01 &&
    set3_28_02)) &&
    (set3_28_03 &&
    (set3_28_04 &&
    set3_28_05))) &&
    ((set3_28_06 &&
    (set3_28_07 &&
    set3_28_08)) &&
    (set3_28_09 &&
    (set3_28_10 &&
    set3_28_11)))) &&
    (((set3_28_12 &&
    (set3_28_13 &&
    set3_28_14)) &&
    (set3_28_15 &&
    (set3_28_16 &&
    set3_28_17))) &&
    ((set3_28_18 &&
    (set3_28_19 &&
    set3_28_20)) &&
    (set3_28_21 &&
    (set3_28_22 &&
    set3_28_23))))) = true := by
  simp only [set3_28_00_ok, set3_28_01_ok, set3_28_02_ok, set3_28_03_ok, set3_28_04_ok, set3_28_05_ok, set3_28_06_ok, set3_28_07_ok, set3_28_08_ok, set3_28_09_ok, set3_28_10_ok, set3_28_11_ok, set3_28_12_ok, set3_28_13_ok, set3_28_14_ok, set3_28_15_ok, set3_28_16_ok, set3_28_17_ok, set3_28_18_ok, set3_28_19_ok, set3_28_20_ok, set3_28_21_ok, set3_28_22_ok, set3_28_23_ok, Bool.and_true]

theorem verified3_28 : sliceCheck 3 matrixRows3 group3_28 = true := by
  rw [← quickCheck_eq]
  have h := join3_28
  simp only [set3_28_00, set3_28_01, set3_28_02, set3_28_03, set3_28_04, set3_28_05, set3_28_06, set3_28_07, set3_28_08, set3_28_09, set3_28_10, set3_28_11, set3_28_12, set3_28_13, set3_28_14, set3_28_15, set3_28_16, set3_28_17, set3_28_18, set3_28_19, set3_28_20, set3_28_21, set3_28_22, set3_28_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_28, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_28
