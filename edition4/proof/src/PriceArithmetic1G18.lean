import PriceWindow
import PriceData1
import PricePlan1

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set1_18_00 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 11 86 0x380000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 11 112 0x6fe000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 11 120 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 18 0 0x4000000000000000000000))
private theorem set1_18_00_ok : set1_18_00 = true := by decide +kernel

private def set1_18_01 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 18 3 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 18 10 0x2000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 18 11 0xf44000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 18 18 0x4000000000000000000))
private theorem set1_18_01_ok : set1_18_01 = true := by decide +kernel

private def set1_18_02 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 18 19 0x1ee8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 18 26 0x18000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 18 28 0xf60000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 18 31 0xc60000000000000000000))
private theorem set1_18_02_ok : set1_18_02 = true := by decide +kernel

private def set1_18_03 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 18 32 0x300000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 18 67 0x860000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 18 68 0x280000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 18 69 0x380000000000000000000))
private theorem set1_18_03_ok : set1_18_03 = true := by decide +kernel

private def set1_18_04 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 18 86 0x860000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 18 87 0x780000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 18 88 0x780000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 18 105 0x2000000000000000000000))
private theorem set1_18_04_ok : set1_18_04 = true := by decide +kernel

private def set1_18_05 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 18 112 0x203e000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 18 113 0x4c0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 18 120 0x5c0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 19 2 0x2000000000000000000000))
private theorem set1_18_05_ok : set1_18_05 = true := by decide +kernel

private def set1_18_06 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 19 11 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 19 19 0x100000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 19 26 0x1000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 19 31 0x80000000000000000000))
private theorem set1_18_06_ok : set1_18_06 = true := by decide +kernel

private def set1_18_07 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 19 49 0x300000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 19 67 0x400000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 19 112 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 26 12 0x80000000000000000000))
private theorem set1_18_07_ok : set1_18_07 = true := by decide +kernel

private def set1_18_08 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 26 15 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 26 27 0x1000000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 26 31 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 26 49 0x300000000000000000000))
private theorem set1_18_08_ok : set1_18_08 = true := by decide +kernel

private def set1_18_09 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 26 66 0x1000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 26 67 0x400000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 26 113 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 26 120 0x200000000000000000000))
private theorem set1_18_09_ok : set1_18_09 = true := by decide +kernel

private def set1_18_10 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 27 2 0x2000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 27 19 0x100000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 66 2 0x2000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 66 19 0x100000000000000000000))
private theorem set1_18_10_ok : set1_18_10 = true := by decide +kernel

private def set1_18_11 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 105 0 0xe000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 105 2 0x7000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 105 3 0xff8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 105 10 0x1038000000000000000000))
private theorem set1_18_11_ok : set1_18_11 = true := by decide +kernel

private def set1_18_12 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 105 11 0xfc0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 105 18 0x840000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 105 19 0x780000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 105 26 0x480000000000000000000))
private theorem set1_18_12_ok : set1_18_12 = true := by decide +kernel

private def set1_18_13 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 105 27 0x300000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 105 66 0x300000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 105 105 0x7fc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 105 112 0xfff800000000000000000))
private theorem set1_18_13_ok : set1_18_13 = true := by decide +kernel

private def set1_18_14 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 112 0 0xe000400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 112 2 0x7800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 112 3 0xff8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 112 10 0x1008000000000000000000))
private theorem set1_18_14_ok : set1_18_14 = true := by decide +kernel

private def set1_18_15 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 112 11 0xff0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 112 18 0x810000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 112 19 0x7e0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 112 26 0x460000000000000000000))
private theorem set1_18_15_ok : set1_18_15 = true := by decide +kernel

private def set1_18_16 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 112 27 0x380000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 112 66 0x380000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 112 105 0x7fc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 112 112 0xfff800000000000000000))
private theorem set1_18_16_ok : set1_18_16 = true := by decide +kernel

private def set1_18_17 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 84 0 0 0xfffffffffffffffffc0007fffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 84 0 2 0x800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 84 0 3 0x180f000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 0 10 0x1000000000000000000))
private theorem set1_18_17_ok : set1_18_17 = true := by decide +kernel

private def set1_18_18 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 84 0 105 0x1dff800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 0 112 0x1003800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 84 1 11 0x8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 2 3 0x1b0000000000000000000))
private theorem set1_18_18_ok : set1_18_18 = true := by decide +kernel

private def set1_18_19 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 84 2 10 0x2000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 2 11 0x14000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 84 2 18 0x4000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 2 19 0x10000000000000000000))
private theorem set1_18_19_ok : set1_18_19 = true := by decide +kernel

private def set1_18_20 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 84 2 105 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 2 112 0x800000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 84 3 0 0x2000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 3 3 0x640000000000000000000))
private theorem set1_18_20_ok : set1_18_20 = true := by decide +kernel

private def set1_18_21 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 84 3 10 0x1000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 3 11 0xfe0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 84 3 18 0x8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 3 19 0xfe0000000000000000000))
private theorem set1_18_21_ok : set1_18_21 = true := by decide +kernel

private def set1_18_22 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 84 3 26 0xc10000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 3 27 0xe0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 84 3 28 0x300000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 3 31 0x300000000000000000000))
private theorem set1_18_22_ok : set1_18_22 = true := by decide +kernel

private def set1_18_23 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 84 3 66 0x60000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 3 67 0x380000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 84 3 86 0x380000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 3 112 0x7fc000000000000000000))
private theorem set1_18_23_ok : set1_18_23 = true := by decide +kernel

private theorem join1_18 : ((((set1_18_00 &&
    (set1_18_01 &&
    set1_18_02)) &&
    (set1_18_03 &&
    (set1_18_04 &&
    set1_18_05))) &&
    ((set1_18_06 &&
    (set1_18_07 &&
    set1_18_08)) &&
    (set1_18_09 &&
    (set1_18_10 &&
    set1_18_11)))) &&
    (((set1_18_12 &&
    (set1_18_13 &&
    set1_18_14)) &&
    (set1_18_15 &&
    (set1_18_16 &&
    set1_18_17))) &&
    ((set1_18_18 &&
    (set1_18_19 &&
    set1_18_20)) &&
    (set1_18_21 &&
    (set1_18_22 &&
    set1_18_23))))) = true := by
  simp only [set1_18_00_ok, set1_18_01_ok, set1_18_02_ok, set1_18_03_ok, set1_18_04_ok, set1_18_05_ok, set1_18_06_ok, set1_18_07_ok, set1_18_08_ok, set1_18_09_ok, set1_18_10_ok, set1_18_11_ok, set1_18_12_ok, set1_18_13_ok, set1_18_14_ok, set1_18_15_ok, set1_18_16_ok, set1_18_17_ok, set1_18_18_ok, set1_18_19_ok, set1_18_20_ok, set1_18_21_ok, set1_18_22_ok, set1_18_23_ok, Bool.and_true]

theorem verified1_18 : sliceCheck 1 matrixRows1 group1_18 = true := by
  rw [← quickCheck_eq]
  have h := join1_18
  simp only [set1_18_00, set1_18_01, set1_18_02, set1_18_03, set1_18_04, set1_18_05, set1_18_06, set1_18_07, set1_18_08, set1_18_09, set1_18_10, set1_18_11, set1_18_12, set1_18_13, set1_18_14, set1_18_15, set1_18_16, set1_18_17, set1_18_18, set1_18_19, set1_18_20, set1_18_21, set1_18_22, set1_18_23, Bool.and_assoc] at h
  simp only [quickCheck, group1_18, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified1_18
