import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_22_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 18 113 0x640000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 18 120 0x640000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 18 121 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 18 128 0x100000000000000000000))
private theorem set3_22_00_ok : set3_22_00 = true := by decide +kernel

private def set3_22_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 19 2 0x2000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 19 3 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 19 19 0x3a0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 19 26 0x1008000000000000000000))
private theorem set3_22_01_ok : set3_22_01 = true := by decide +kernel

private def set3_22_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 19 27 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 19 28 0x300000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 19 31 0x4e0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 19 32 0x100000000000000000000))
private theorem set3_22_02_ok : set3_22_02 = true := by decide +kernel

private def set3_22_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 19 49 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 19 67 0x460000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 19 69 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 19 86 0x60000000000000000000))
private theorem set3_22_03_ok : set3_22_03 = true := by decide +kernel

private def set3_22_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 19 88 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 19 112 0x30000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 19 120 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 26 4 0x40000000000000000000))
private theorem set3_22_04_ok : set3_22_04 = true := by decide +kernel

private def set3_22_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 26 7 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 26 19 0x2a0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 26 20 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 26 23 0x100000000000000000000))
private theorem set3_22_05_ok : set3_22_05 = true := by decide +kernel

private def set3_22_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 26 27 0x1018000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 26 31 0x440000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 26 32 0xa0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 26 33 0x100000000000000000000))
private theorem set3_22_06_ok : set3_22_06 = true := by decide +kernel

private def set3_22_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 26 34 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 26 49 0xa0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 26 50 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 26 51 0x300000000000000000000))
private theorem set3_22_07_ok : set3_22_07 = true := by decide +kernel

private def set3_22_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 26 66 0x1008000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 26 67 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 26 70 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 26 71 0x100000000000000000000))
private theorem set3_22_08_ok : set3_22_08 = true := by decide +kernel

private def set3_22_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 26 86 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 26 87 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 26 88 0x340000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 26 112 0x30000000000000000000))
private theorem set3_22_09_ok : set3_22_09 = true := by decide +kernel

private def set3_22_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 26 120 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 27 2 0x2000000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 27 28 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 27 67 0x440000000000000000000))
private theorem set3_22_10_ok : set3_22_10 = true := by decide +kernel

private def set3_22_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 27 69 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 66 2 0x2000000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 66 28 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 66 67 0x440000000000000000000))
private theorem set3_22_11_ok : set3_22_11 = true := by decide +kernel

private def set3_22_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 66 69 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 105 0 0xe000000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 105 2 0x7800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 105 3 0xff8000000000000000000))
private theorem set3_22_12_ok : set3_22_12 = true := by decide +kernel

private def set3_22_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 105 10 0x1008000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 105 11 0xff0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 105 18 0x810000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 105 19 0x7e0000000000000000000))
private theorem set3_22_13_ok : set3_22_13 = true := by decide +kernel

private def set3_22_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 105 26 0x460000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 105 27 0x180000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 105 28 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 105 31 0x200000000000000000000))
private theorem set3_22_14_ok : set3_22_14 = true := by decide +kernel

private def set3_22_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 105 66 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 105 67 0x200000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 105 86 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 105 105 0x7ff000000000000000000))
private theorem set3_22_15_ok : set3_22_15 = true := by decide +kernel

private def set3_22_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 105 112 0xfff800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 112 0 0xe000000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 112 2 0x3800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 112 3 0xffc000000000000000000))
private theorem set3_22_16_ok : set3_22_16 = true := by decide +kernel

private def set3_22_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 112 10 0x100c000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 112 11 0xff0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 112 18 0x810000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 112 19 0x7e0000000000000000000))
private theorem set3_22_17_ok : set3_22_17 = true := by decide +kernel

private def set3_22_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 112 26 0x420000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 112 27 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 112 28 0x380000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 112 31 0x380000000000000000000))
private theorem set3_22_18_ok : set3_22_18 = true := by decide +kernel

private def set3_22_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 112 67 0x3c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 112 86 0x3c0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 112 105 0x7ff800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 112 112 0xfff800000000000000000))
private theorem set3_22_19_ok : set3_22_19 = true := by decide +kernel

private def set3_22_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 0 0 0xfffffffffffffffffc0003fffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 86 0 1 0x400000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 0 2 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 0 3 0x1807000000000000000000))
private theorem set3_22_20_ok : set3_22_20 = true := by decide +kernel

private def set3_22_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 0 10 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 0 105 0x1c07800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 0 112 0x1001c00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 2 3 0x8000000000000000000))
private theorem set3_22_21_ok : set3_22_21 = true := by decide +kernel

private def set3_22_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 2 11 0xe000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 2 18 0x2000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 2 19 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 2 68 0x180000000000000000000))
private theorem set3_22_22_ok : set3_22_22 = true := by decide +kernel

private def set3_22_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 2 105 0x1f8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 2 112 0x802000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 2 113 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 3 0 0x2000000000000000000000))
private theorem set3_22_23_ok : set3_22_23 = true := by decide +kernel

private theorem join3_22 : ((((set3_22_00 &&
    (set3_22_01 &&
    set3_22_02)) &&
    (set3_22_03 &&
    (set3_22_04 &&
    set3_22_05))) &&
    ((set3_22_06 &&
    (set3_22_07 &&
    set3_22_08)) &&
    (set3_22_09 &&
    (set3_22_10 &&
    set3_22_11)))) &&
    (((set3_22_12 &&
    (set3_22_13 &&
    set3_22_14)) &&
    (set3_22_15 &&
    (set3_22_16 &&
    set3_22_17))) &&
    ((set3_22_18 &&
    (set3_22_19 &&
    set3_22_20)) &&
    (set3_22_21 &&
    (set3_22_22 &&
    set3_22_23))))) = true := by
  simp only [set3_22_00_ok, set3_22_01_ok, set3_22_02_ok, set3_22_03_ok, set3_22_04_ok, set3_22_05_ok, set3_22_06_ok, set3_22_07_ok, set3_22_08_ok, set3_22_09_ok, set3_22_10_ok, set3_22_11_ok, set3_22_12_ok, set3_22_13_ok, set3_22_14_ok, set3_22_15_ok, set3_22_16_ok, set3_22_17_ok, set3_22_18_ok, set3_22_19_ok, set3_22_20_ok, set3_22_21_ok, set3_22_22_ok, set3_22_23_ok, Bool.and_true]

theorem verified3_22 : sliceCheck 3 matrixRows3 group3_22 = true := by
  rw [← quickCheck_eq]
  have h := join3_22
  simp only [set3_22_00, set3_22_01, set3_22_02, set3_22_03, set3_22_04, set3_22_05, set3_22_06, set3_22_07, set3_22_08, set3_22_09, set3_22_10, set3_22_11, set3_22_12, set3_22_13, set3_22_14, set3_22_15, set3_22_16, set3_22_17, set3_22_18, set3_22_19, set3_22_20, set3_22_21, set3_22_22, set3_22_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_22, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_22
