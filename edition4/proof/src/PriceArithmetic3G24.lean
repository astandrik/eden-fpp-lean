import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_24_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 66 67 0x400000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 66 112 0x10000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 105 0 0x2000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 105 3 0x7f8000000000000000000))
private theorem set3_24_00_ok : set3_24_00 = true := by decide +kernel

private def set3_24_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 105 10 0x1006000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 105 11 0xff8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 105 18 0x818000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 105 19 0x7e0000000000000000000))
private theorem set3_24_01_ok : set3_24_01 = true := by decide +kernel

private def set3_24_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 105 26 0x460000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 105 27 0x180000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 105 28 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 105 31 0x200000000000000000000))
private theorem set3_24_02_ok : set3_24_02 = true := by decide +kernel

private def set3_24_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 105 67 0x380000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 105 86 0x380000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 105 105 0x3f8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 105 112 0xffe000000000000000000))
private theorem set3_24_03_ok : set3_24_03 = true := by decide +kernel

private def set3_24_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 112 0 0x2000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 112 3 0x7f8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 112 10 0x100e000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 112 11 0xff0000000000000000000))
private theorem set3_24_04_ok : set3_24_04 = true := by decide +kernel

private def set3_24_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 112 18 0x810000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 112 19 0x7e0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 112 26 0x460000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 112 27 0x180000000000000000000))
private theorem set3_24_05_ok : set3_24_05 = true := by decide +kernel

private def set3_24_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 112 28 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 112 31 0x200000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 112 66 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 112 67 0x300000000000000000000))
private theorem set3_24_06_ok : set3_24_06 = true := by decide +kernel

private def set3_24_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 112 86 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 112 105 0x3f8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 112 112 0xffe000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 0 0 0xfffffffffffffffffe0007fffffffffffffffff))
private theorem set3_24_07_ok : set3_24_07 = true := by decide +kernel

private def set3_24_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 87 0 2 0x1800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 0 3 0x1c0e000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 87 0 10 0x1002000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 0 11 0x80c000000000000000000))
private theorem set3_24_08_ok : set3_24_08 = true := by decide +kernel

private def set3_24_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 87 0 18 0x4000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 0 105 0x1fff800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 87 0 112 0x1803800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 1 19 0x10000000000000000000))
private theorem set3_24_09_ok : set3_24_09 = true := by decide +kernel

private def set3_24_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 87 2 3 0x3f0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 2 11 0x550000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 87 2 18 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 2 19 0x800000000000000000000))
private theorem set3_24_10_ok : set3_24_10 = true := by decide +kernel

private def set3_24_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 87 2 26 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 2 27 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 87 2 28 0x1c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 2 31 0x40000000000000000000))
private theorem set3_24_11_ok : set3_24_11 = true := by decide +kernel

private def set3_24_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 87 2 67 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 2 68 0x180000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 87 2 69 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 2 86 0x20000000000000000000))
private theorem set3_24_12_ok : set3_24_12 = true := by decide +kernel

private def set3_24_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 87 2 112 0x4000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 3 11 0x2a0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 87 3 19 0x7e0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 3 26 0x800000000000000000000))
private theorem set3_24_13_ok : set3_24_13 = true := by decide +kernel

private def set3_24_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 87 3 27 0x400000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 3 28 0x200000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 87 3 31 0x280000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 3 32 0x100000000000000000000))
private theorem set3_24_14_ok : set3_24_14 = true := by decide +kernel

private def set3_24_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 87 3 49 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 3 66 0x400000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 87 3 67 0x240000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 3 69 0x100000000000000000000))
private theorem set3_24_15_ok : set3_24_15 = true := by decide +kernel

private def set3_24_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 87 3 86 0x3c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 3 112 0x7f8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 87 10 11 0x2a0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 10 19 0x6e0000000000000000000))
private theorem set3_24_16_ok : set3_24_16 = true := by decide +kernel

private def set3_24_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 87 10 28 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 10 31 0x80000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 87 10 32 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 10 49 0x200000000000000000000))
private theorem set3_24_17_ok : set3_24_17 = true := by decide +kernel

private def set3_24_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 87 10 67 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 10 68 0x200000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 87 10 69 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 10 86 0x40000000000000000000))
private theorem set3_24_18_ok : set3_24_18 = true := by decide +kernel

private def set3_24_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 87 10 87 0x380000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 10 88 0x380000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 87 10 112 0x400000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 10 113 0x100000000000000000000))
private theorem set3_24_19_ok : set3_24_19 = true := by decide +kernel

private def set3_24_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 87 10 120 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 11 19 0x100000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 87 11 27 0xc00000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 11 49 0x100000000000000000000))
private theorem set3_24_20_ok : set3_24_20 = true := by decide +kernel

private def set3_24_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 87 11 66 0x800000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 11 67 0x400000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 87 11 69 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 11 86 0x400000000000000000000))
private theorem set3_24_21_ok : set3_24_21 = true := by decide +kernel

private def set3_24_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 87 11 112 0x2f8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 18 19 0x100000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 87 18 27 0x800000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 18 28 0x400000000000000000000))
private theorem set3_24_22_ok : set3_24_22 = true := by decide +kernel

private def set3_24_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 87 18 31 0x400000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 18 49 0x100000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 87 18 66 0x800000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 18 67 0x400000000000000000000))
private theorem set3_24_23_ok : set3_24_23 = true := by decide +kernel

private theorem join3_24 : ((((set3_24_00 &&
    (set3_24_01 &&
    set3_24_02)) &&
    (set3_24_03 &&
    (set3_24_04 &&
    set3_24_05))) &&
    ((set3_24_06 &&
    (set3_24_07 &&
    set3_24_08)) &&
    (set3_24_09 &&
    (set3_24_10 &&
    set3_24_11)))) &&
    (((set3_24_12 &&
    (set3_24_13 &&
    set3_24_14)) &&
    (set3_24_15 &&
    (set3_24_16 &&
    set3_24_17))) &&
    ((set3_24_18 &&
    (set3_24_19 &&
    set3_24_20)) &&
    (set3_24_21 &&
    (set3_24_22 &&
    set3_24_23))))) = true := by
  simp only [set3_24_00_ok, set3_24_01_ok, set3_24_02_ok, set3_24_03_ok, set3_24_04_ok, set3_24_05_ok, set3_24_06_ok, set3_24_07_ok, set3_24_08_ok, set3_24_09_ok, set3_24_10_ok, set3_24_11_ok, set3_24_12_ok, set3_24_13_ok, set3_24_14_ok, set3_24_15_ok, set3_24_16_ok, set3_24_17_ok, set3_24_18_ok, set3_24_19_ok, set3_24_20_ok, set3_24_21_ok, set3_24_22_ok, set3_24_23_ok, Bool.and_true]

theorem verified3_24 : sliceCheck 3 matrixRows3 group3_24 = true := by
  rw [← quickCheck_eq]
  have h := join3_24
  simp only [set3_24_00, set3_24_01, set3_24_02, set3_24_03, set3_24_04, set3_24_05, set3_24_06, set3_24_07, set3_24_08, set3_24_09, set3_24_10, set3_24_11, set3_24_12, set3_24_13, set3_24_14, set3_24_15, set3_24_16, set3_24_17, set3_24_18, set3_24_19, set3_24_20, set3_24_21, set3_24_22, set3_24_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_24, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_24
