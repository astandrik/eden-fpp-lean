import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_19_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 105 67 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 105 68 0x180000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 105 69 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 105 86 0x380000000000000000000))
private theorem set3_19_00_ok : set3_19_00 = true := by decide +kernel

private def set3_19_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 105 105 0x3fe000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 105 112 0x1e7e800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 105 113 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 105 120 0x180000000000000000000))
private theorem set3_19_01_ok : set3_19_01 = true := by decide +kernel

private def set3_19_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 112 0 0x1ffe000400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 112 2 0x800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 112 3 0xfff000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 112 10 0x1007000000000000000000))
private theorem set3_19_02_ok : set3_19_02 = true := by decide +kernel

private def set3_19_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 112 11 0xff8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 112 18 0x18000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 112 19 0xfe0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 112 26 0x800000000000000000000))
private theorem set3_19_03_ok : set3_19_03 = true := by decide +kernel

private def set3_19_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 112 27 0x460000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 112 28 0x380000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 112 31 0x280000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 112 32 0x100000000000000000000))
private theorem set3_19_04_ok : set3_19_04 = true := by decide +kernel

private def set3_19_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 112 49 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 112 66 0x420000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 112 67 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 112 68 0x380000000000000000000))
private theorem set3_19_05_ok : set3_19_05 = true := by decide +kernel

private def set3_19_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 112 69 0x380000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 112 86 0xc0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 112 87 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 112 88 0x300000000000000000000))
private theorem set3_19_06_ok : set3_19_06 = true := by decide +kernel

private def set3_19_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 112 105 0x3ff800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 112 112 0x1e7f800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 112 113 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 112 120 0x180000000000000000000))
private theorem set3_19_07_ok : set3_19_07 = true := by decide +kernel

private def set3_19_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 0 0 0xffffffffffffffff000003fffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 84 0 105 0x1800000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 2 0 0xc0000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 2 1 0x400000000000000000))
private theorem set3_19_08_ok : set3_19_08 = true := by decide +kernel

private def set3_19_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 2 3 0x1800000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 2 68 0x100000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 2 105 0x58c000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 2 112 0x1000400000000000000000))
private theorem set3_19_09_ok : set3_19_09 = true := by decide +kernel

private def set3_19_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 2 113 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 3 0 0x3e000000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 3 2 0x3800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 3 3 0x7fc000000000000000000))
private theorem set3_19_10_ok : set3_19_10 = true := by decide +kernel

private def set3_19_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 3 10 0x100c000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 3 11 0xff0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 3 18 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 3 19 0xfe0000000000000000000))
private theorem set3_19_11_ok : set3_19_11 = true := by decide +kernel

private def set3_19_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 3 26 0x800000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 3 27 0x460000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 3 28 0x380000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 3 31 0x380000000000000000000))
private theorem set3_19_12_ok : set3_19_12 = true := by decide +kernel

private def set3_19_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 3 66 0x460000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 3 67 0x200000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 3 68 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 3 69 0x180000000000000000000))
private theorem set3_19_13_ok : set3_19_13 = true := by decide +kernel

private def set3_19_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 3 86 0x380000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 3 105 0x273800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 3 112 0xe7f800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 3 113 0x80000000000000000000))
private theorem set3_19_14_ok : set3_19_14 = true := by decide +kernel

private def set3_19_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 3 120 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 10 0 0x38000000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 10 2 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 10 3 0x73f000000000000000000))
private theorem set3_19_15_ok : set3_19_15 = true := by decide +kernel

private def set3_19_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 10 11 0x182c000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 10 19 0x1040000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 10 28 0x480000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 10 68 0x280000000000000000000))
private theorem set3_19_16_ok : set3_19_16 = true := by decide +kernel

private def set3_19_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 10 87 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 10 105 0x233800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 10 112 0x808000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 10 113 0x4c0000000000000000000))
private theorem set3_19_17_ok : set3_19_17 = true := by decide +kernel

private def set3_19_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 10 120 0x440000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 11 0 0x6000000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 11 3 0xc0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 11 10 0x3000000000000000000))
private theorem set3_19_18_ok : set3_19_18 = true := by decide +kernel

private def set3_19_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 11 11 0x7d0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 11 18 0xc000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 11 19 0xfb0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 11 26 0x1010000000000000000000))
private theorem set3_19_19_ok : set3_19_19 = true := by decide +kernel

private def set3_19_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 11 27 0x840000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 11 28 0x320000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 11 31 0x4a0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 11 32 0x300000000000000000000))
private theorem set3_19_20_ok : set3_19_20 = true := by decide +kernel

private def set3_19_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 11 49 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 11 66 0x800000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 11 67 0x460000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 11 69 0x380000000000000000000))
private theorem set3_19_21_ok : set3_19_21 = true := by decide +kernel

private def set3_19_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 11 86 0x4e0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 11 88 0x300000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 11 105 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 11 112 0x237800000000000000000))
private theorem set3_19_22_ok : set3_19_22 = true := by decide +kernel

private def set3_19_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 11 120 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 18 0 0x4000000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 18 3 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 18 4 0x40000000000000000000))
private theorem set3_19_23_ok : set3_19_23 = true := by decide +kernel

private theorem join3_19 : ((((set3_19_00 &&
    (set3_19_01 &&
    set3_19_02)) &&
    (set3_19_03 &&
    (set3_19_04 &&
    set3_19_05))) &&
    ((set3_19_06 &&
    (set3_19_07 &&
    set3_19_08)) &&
    (set3_19_09 &&
    (set3_19_10 &&
    set3_19_11)))) &&
    (((set3_19_12 &&
    (set3_19_13 &&
    set3_19_14)) &&
    (set3_19_15 &&
    (set3_19_16 &&
    set3_19_17))) &&
    ((set3_19_18 &&
    (set3_19_19 &&
    set3_19_20)) &&
    (set3_19_21 &&
    (set3_19_22 &&
    set3_19_23))))) = true := by
  simp only [set3_19_00_ok, set3_19_01_ok, set3_19_02_ok, set3_19_03_ok, set3_19_04_ok, set3_19_05_ok, set3_19_06_ok, set3_19_07_ok, set3_19_08_ok, set3_19_09_ok, set3_19_10_ok, set3_19_11_ok, set3_19_12_ok, set3_19_13_ok, set3_19_14_ok, set3_19_15_ok, set3_19_16_ok, set3_19_17_ok, set3_19_18_ok, set3_19_19_ok, set3_19_20_ok, set3_19_21_ok, set3_19_22_ok, set3_19_23_ok, Bool.and_true]

theorem verified3_19 : sliceCheck 3 matrixRows3 group3_19 = true := by
  rw [← quickCheck_eq]
  have h := join3_19
  simp only [set3_19_00, set3_19_01, set3_19_02, set3_19_03, set3_19_04, set3_19_05, set3_19_06, set3_19_07, set3_19_08, set3_19_09, set3_19_10, set3_19_11, set3_19_12, set3_19_13, set3_19_14, set3_19_15, set3_19_16, set3_19_17, set3_19_18, set3_19_19, set3_19_20, set3_19_21, set3_19_22, set3_19_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_19, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_19
