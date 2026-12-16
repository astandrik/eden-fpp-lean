import PriceWindow
import PriceData1
import PricePlan1

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set1_19_00 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 84 10 3 0x640000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 10 11 0x1f60000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 84 10 18 0x8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 10 19 0xee0000000000000000000))
private theorem set1_19_00_ok : set1_19_00 = true := by decide +kernel

private def set1_19_01 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 84 10 26 0x10000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 10 27 0x20000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 84 10 28 0x380000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 10 67 0x60000000000000000000))
private theorem set1_19_01_ok : set1_19_01 = true := by decide +kernel

private def set1_19_02 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 84 10 68 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 10 69 0x180000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 84 10 86 0x60000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 10 87 0x200000000000000000000))
private theorem set1_19_02_ok : set1_19_02 = true := by decide +kernel

private def set1_19_03 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 84 10 88 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 10 112 0xc000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 84 10 113 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 10 120 0x100000000000000000000))
private theorem set1_19_03_ok : set1_19_03 = true := by decide +kernel

private def set1_19_04 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 84 11 0 0x2000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 11 11 0x80000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 84 11 18 0x1000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 11 19 0x100000000000000000000))
private theorem set1_19_04_ok : set1_19_04 = true := by decide +kernel

private def set1_19_05 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 84 11 27 0xc40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 11 31 0x380000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 84 11 66 0x800000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 11 67 0x600000000000000000000))
private theorem set1_19_05_ok : set1_19_05 = true := by decide +kernel

private def set1_19_06 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 84 11 86 0x580000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 11 112 0x6f0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 84 18 1 0x2000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 18 11 0x80000000000000000000))
private theorem set1_19_06_ok : set1_19_06 = true := by decide +kernel

private def set1_19_07 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 84 18 19 0x1100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 18 26 0x1000000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 84 18 27 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 18 28 0xc00000000000000000000))
private theorem set1_19_07_ok : set1_19_07 = true := by decide +kernel

private def set1_19_08 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 84 18 31 0xc80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 18 32 0x300000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 84 18 49 0x300000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 18 68 0x200000000000000000000))
private theorem set1_19_08_ok : set1_19_08 = true := by decide +kernel

private def set1_19_09 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 84 18 69 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 18 87 0x580000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 84 18 88 0x580000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 18 112 0x2070000000000000000000))
private theorem set1_19_09_ok : set1_19_09 = true := by decide +kernel

private def set1_19_10 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 84 18 113 0x480000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 18 120 0x480000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 84 19 66 0x800000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 19 67 0x400000000000000000000))
private theorem set1_19_10_ok : set1_19_10 = true := by decide +kernel

private def set1_19_11 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 84 19 112 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 26 67 0xc00000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 84 26 86 0x800000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 27 112 0x200000000000000000000))
private theorem set1_19_11_ok : set1_19_11 = true := by decide +kernel

private def set1_19_12 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 84 66 112 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 105 0 0x2000000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 84 105 3 0x7f0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 105 10 0x1006000000000000000000))
private theorem set1_19_12_ok : set1_19_12 = true := by decide +kernel

private def set1_19_13 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 84 105 11 0xff0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 105 18 0x858000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 84 105 19 0x7a0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 105 26 0x420000000000000000000))
private theorem set1_19_13_ok : set1_19_13 = true := by decide +kernel

private def set1_19_14 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 84 105 27 0x380000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 105 66 0x380000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 84 105 105 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 105 112 0xffc000000000000000000))
private theorem set1_19_14_ok : set1_19_14 = true := by decide +kernel

private def set1_19_15 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 84 112 0 0x2000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 112 3 0x7f0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 84 112 10 0x100e000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 112 11 0xff0000000000000000000))
private theorem set1_19_15_ok : set1_19_15 = true := by decide +kernel

private def set1_19_16 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 84 112 18 0x850000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 112 19 0x7a0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 84 112 26 0x4a0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 112 27 0x300000000000000000000))
private theorem set1_19_16_ok : set1_19_16 = true := by decide +kernel

private def set1_19_17 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 84 112 66 0x300000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 84 112 105 0x200000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 84 112 112 0xffc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 0 0 0xfffffffffffffffffe0007fffffffffffffffff))
private theorem set1_19_17_ok : set1_19_17 = true := by decide +kernel

private def set1_19_18 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 85 0 1 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 0 2 0x1000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 85 0 3 0x1ffe000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 0 10 0x1006000000000000000000))
private theorem set1_19_18_ok : set1_19_18 = true := by decide +kernel

private def set1_19_19 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 85 0 11 0xd78000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 0 18 0x8000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 85 0 19 0xe0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 0 105 0x1fff000000000000000000))
private theorem set1_19_19_ok : set1_19_19 = true := by decide +kernel

private def set1_19_20 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 85 0 112 0x1807800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 1 11 0x80000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 85 1 19 0x810000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 1 26 0x10000000000000000000))
private theorem set1_19_20_ok : set1_19_20 = true := by decide +kernel

private def set1_19_21 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 85 1 27 0x20000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 1 28 0x200000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 85 1 66 0x20000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 2 11 0x200000000000000000000))
private theorem set1_19_21_ok : set1_19_21 = true := by decide +kernel

private def set1_19_22 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 85 2 19 0x700000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 2 27 0x40000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 85 2 28 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 2 31 0x80000000000000000000))
private theorem set1_19_22_ok : set1_19_22 = true := by decide +kernel

private def set1_19_23 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 85 2 32 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 2 49 0x100000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 85 2 66 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 2 67 0x80000000000000000000))
private theorem set1_19_23_ok : set1_19_23 = true := by decide +kernel

private theorem join1_19 : ((((set1_19_00 &&
    (set1_19_01 &&
    set1_19_02)) &&
    (set1_19_03 &&
    (set1_19_04 &&
    set1_19_05))) &&
    ((set1_19_06 &&
    (set1_19_07 &&
    set1_19_08)) &&
    (set1_19_09 &&
    (set1_19_10 &&
    set1_19_11)))) &&
    (((set1_19_12 &&
    (set1_19_13 &&
    set1_19_14)) &&
    (set1_19_15 &&
    (set1_19_16 &&
    set1_19_17))) &&
    ((set1_19_18 &&
    (set1_19_19 &&
    set1_19_20)) &&
    (set1_19_21 &&
    (set1_19_22 &&
    set1_19_23))))) = true := by
  simp only [set1_19_00_ok, set1_19_01_ok, set1_19_02_ok, set1_19_03_ok, set1_19_04_ok, set1_19_05_ok, set1_19_06_ok, set1_19_07_ok, set1_19_08_ok, set1_19_09_ok, set1_19_10_ok, set1_19_11_ok, set1_19_12_ok, set1_19_13_ok, set1_19_14_ok, set1_19_15_ok, set1_19_16_ok, set1_19_17_ok, set1_19_18_ok, set1_19_19_ok, set1_19_20_ok, set1_19_21_ok, set1_19_22_ok, set1_19_23_ok, Bool.and_true]

theorem verified1_19 : sliceCheck 1 matrixRows1 group1_19 = true := by
  rw [← quickCheck_eq]
  have h := join1_19
  simp only [set1_19_00, set1_19_01, set1_19_02, set1_19_03, set1_19_04, set1_19_05, set1_19_06, set1_19_07, set1_19_08, set1_19_09, set1_19_10, set1_19_11, set1_19_12, set1_19_13, set1_19_14, set1_19_15, set1_19_16, set1_19_17, set1_19_18, set1_19_19, set1_19_20, set1_19_21, set1_19_22, set1_19_23, Bool.and_assoc] at h
  simp only [quickCheck, group1_19, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified1_19
