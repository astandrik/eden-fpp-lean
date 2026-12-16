import PriceWindow
import PriceData1
import PricePlan1

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set1_22_00 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 107 0 2 0x2c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 107 0 3 0x10000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 107 0 10 0x10000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 107 0 105 0x3c000000000000000000))
private theorem set1_22_00_ok : set1_22_00 = true := by decide +kernel

private def set1_22_01 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 107 0 112 0x3c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 108 0 0 0xfffffffffffffffffffc3ffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 108 0 2 0x2c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 108 0 3 0x10000000000000000000))
private theorem set1_22_01_ok : set1_22_01 = true := by decide +kernel

private def set1_22_02 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 108 0 10 0x10000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 108 0 105 0x3c000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 108 0 112 0x3c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 109 0 0 0xfffffffffffffffffffe1ffffffffffffffffff))
private theorem set1_22_02_ok : set1_22_02 = true := by decide +kernel

private def set1_22_03 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 109 0 1 0x2000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 109 0 2 0xc000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 109 0 3 0x10000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 109 0 10 0x10000000000000000000))
private theorem set1_22_03_ok : set1_22_03 = true := by decide +kernel

private def set1_22_04 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 109 0 105 0x1c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 109 0 112 0x1e000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 110 0 0 0xfffffffffffffffffffe1ffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 110 0 1 0x2000000000000000000))
private theorem set1_22_04_ok : set1_22_04 = true := by decide +kernel

private def set1_22_05 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 110 0 2 0x1c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 110 0 105 0x1c000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 110 0 112 0x1e000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 111 0 0 0xfffffffffffffffffffe1ffffffffffffffffff))
private theorem set1_22_05_ok : set1_22_05 = true := by decide +kernel

private def set1_22_06 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 111 0 1 0x2000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 111 0 2 0x1c000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 111 0 105 0x1c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 111 0 112 0x1e000000000000000000))
private theorem set1_22_06_ok : set1_22_06 = true := by decide +kernel

private def set1_22_07 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 112 0 0 0xfffffffffffffffffffe1ffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 112 0 1 0x2000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 112 0 2 0x1c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 112 0 105 0x1c000000000000000000))
private theorem set1_22_07_ok : set1_22_07 = true := by decide +kernel

private def set1_22_08 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 112 0 112 0x1e000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 113 0 0 0xfffffffffffffffffffe1ffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 113 0 1 0x12000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 113 0 2 0xc000000000000000000))
private theorem set1_22_08_ok : set1_22_08 = true := by decide +kernel

private def set1_22_09 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 113 0 105 0xc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 113 0 112 0x1e000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 114 0 0 0xffffffffffffffffffff1ffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 114 0 2 0xe000000000000000000))
private theorem set1_22_09_ok : set1_22_09 = true := by decide +kernel

private def set1_22_10 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 114 0 105 0xe000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 114 0 112 0xe000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 115 0 0 0xffffffffffffffffffff1ffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 115 0 2 0xe000000000000000000))
private theorem set1_22_10_ok : set1_22_10 = true := by decide +kernel

private def set1_22_11 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 115 0 105 0xe000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 115 0 112 0xe000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 116 0 0 0xffffffffffffffffffff1ffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 116 0 2 0xe000000000000000000))
private theorem set1_22_11_ok : set1_22_11 = true := by decide +kernel

private def set1_22_12 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 116 0 105 0xe000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 116 0 112 0xe000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 117 0 0 0xffffffffffffffffffff1ffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 117 0 2 0xe000000000000000000))
private theorem set1_22_12_ok : set1_22_12 = true := by decide +kernel

private def set1_22_13 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 117 0 105 0xe000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 117 0 112 0xe000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 118 0 0 0xffffffffffffffffffff9ffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 118 0 2 0x6000000000000000000))
private theorem set1_22_13_ok : set1_22_13 = true := by decide +kernel

private def set1_22_14 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 118 0 105 0x6000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 118 0 112 0x6000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 119 0 0 0xffffffffffffffffffff8ffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 119 0 1 0x1000000000000000000))
private theorem set1_22_14_ok : set1_22_14 = true := by decide +kernel

private def set1_22_15 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 119 0 2 0x6000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 119 0 105 0x6000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 119 0 112 0x7000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 120 0 0 0xffffffffffffffffffff8ffffffffffffffffff))
private theorem set1_22_15_ok : set1_22_15 = true := by decide +kernel

private def set1_22_16 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 120 0 2 0x7000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 120 0 105 0x7000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 120 0 112 0x7000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 121 0 0 0xffffffffffffffffffffc7fffffffffffffffff))
private theorem set1_22_16_ok : set1_22_16 = true := by decide +kernel

private def set1_22_17 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 121 0 1 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 121 0 2 0x3000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 121 0 105 0x3000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 121 0 112 0x3800000000000000000))
private theorem set1_22_17_ok : set1_22_17 = true := by decide +kernel

private def set1_22_18 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 122 0 0 0xffffffffffffffffffffc7fffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 122 0 1 0x2000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 122 0 2 0x1800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 122 0 105 0x1800000000000000000))
private theorem set1_22_18_ok : set1_22_18 = true := by decide +kernel

private def set1_22_19 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 122 0 112 0x3800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 123 0 0 0xffffffffffffffffffffe3fffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 123 0 1 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 123 0 112 0x1000000000000000000))
private theorem set1_22_19_ok : set1_22_19 = true := by decide +kernel

private def set1_22_20 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 123 1 0 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 123 1 1 0x800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 123 1 112 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 123 112 0 0xc00000000000000000))
private theorem set1_22_20_ok : set1_22_20 = true := by decide +kernel

private def set1_22_21 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 124 0 0 0xfffffffffffffffffffffbfffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 124 1 0 0x400000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 124 112 0 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 125 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_22_21_ok : set1_22_21 = true := by decide +kernel

private def set1_22_22 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 126 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 127 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 128 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 129 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_22_22_ok : set1_22_22 = true := by decide +kernel

private def set1_22_23 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 130 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 131 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 132 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 133 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_22_23_ok : set1_22_23 = true := by decide +kernel

private theorem join1_22 : ((((set1_22_00 &&
    (set1_22_01 &&
    set1_22_02)) &&
    (set1_22_03 &&
    (set1_22_04 &&
    set1_22_05))) &&
    ((set1_22_06 &&
    (set1_22_07 &&
    set1_22_08)) &&
    (set1_22_09 &&
    (set1_22_10 &&
    set1_22_11)))) &&
    (((set1_22_12 &&
    (set1_22_13 &&
    set1_22_14)) &&
    (set1_22_15 &&
    (set1_22_16 &&
    set1_22_17))) &&
    ((set1_22_18 &&
    (set1_22_19 &&
    set1_22_20)) &&
    (set1_22_21 &&
    (set1_22_22 &&
    set1_22_23))))) = true := by
  simp only [set1_22_00_ok, set1_22_01_ok, set1_22_02_ok, set1_22_03_ok, set1_22_04_ok, set1_22_05_ok, set1_22_06_ok, set1_22_07_ok, set1_22_08_ok, set1_22_09_ok, set1_22_10_ok, set1_22_11_ok, set1_22_12_ok, set1_22_13_ok, set1_22_14_ok, set1_22_15_ok, set1_22_16_ok, set1_22_17_ok, set1_22_18_ok, set1_22_19_ok, set1_22_20_ok, set1_22_21_ok, set1_22_22_ok, set1_22_23_ok, Bool.and_true]

theorem verified1_22 : sliceCheck 1 matrixRows1 group1_22 = true := by
  rw [← quickCheck_eq]
  have h := join1_22
  simp only [set1_22_00, set1_22_01, set1_22_02, set1_22_03, set1_22_04, set1_22_05, set1_22_06, set1_22_07, set1_22_08, set1_22_09, set1_22_10, set1_22_11, set1_22_12, set1_22_13, set1_22_14, set1_22_15, set1_22_16, set1_22_17, set1_22_18, set1_22_19, set1_22_20, set1_22_21, set1_22_22, set1_22_23, Bool.and_assoc] at h
  simp only [quickCheck, group1_22, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified1_22
