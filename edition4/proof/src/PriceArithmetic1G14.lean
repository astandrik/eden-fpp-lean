import PriceWindow
import PriceData1
import PricePlan1

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set1_14_00 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 112 10 0xc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 112 11 0x1ff0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 112 18 0x1010000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 112 19 0xfe0000000000000000000))
private theorem set1_14_00_ok : set1_14_00 = true := by decide +kernel

private def set1_14_01 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 112 26 0x800000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 112 27 0x460000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 112 28 0x380000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 112 31 0x380000000000000000000))
private theorem set1_14_01_ok : set1_14_01 = true := by decide +kernel

private def set1_14_02 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 112 66 0x460000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 112 67 0x200000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 112 68 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 112 69 0x180000000000000000000))
private theorem set1_14_02_ok : set1_14_02 = true := by decide +kernel

private def set1_14_03 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 112 86 0x380000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 112 105 0x3f2000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 112 112 0xe7f800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 112 113 0x180000000000000000000))
private theorem set1_14_03_ok : set1_14_03 = true := by decide +kernel

private def set1_14_04 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 112 120 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 0 0 0xffffffffffffffe0000001fffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 81 0 3 0x1000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 0 105 0x1c00000000000000000000))
private theorem set1_14_04_ok : set1_14_04 = true := by decide +kernel

private def set1_14_05 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 1 1 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 1 112 0x200000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 2 0 0x1e00000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 2 3 0x81c000000000000000000))
private theorem set1_14_05_ok : set1_14_05 = true := by decide +kernel

private def set1_14_06 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 2 105 0x39f000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 2 112 0x1000000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 2 113 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 3 0 0x1fe000400000000000000000))
private theorem set1_14_06_ok : set1_14_06 = true := by decide +kernel

private def set1_14_07 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 3 1 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 3 2 0x3000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 3 3 0x7e0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 3 10 0xc000000000000000000))
private theorem set1_14_07_ok : set1_14_07 = true := by decide +kernel

private def set1_14_08 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 3 11 0x1ff0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 3 18 0x1010000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 3 19 0xfe0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 3 26 0x840000000000000000000))
private theorem set1_14_08_ok : set1_14_08 = true := by decide +kernel

private def set1_14_09 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 3 27 0x4a0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 3 28 0x300000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 3 31 0x300000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 3 66 0x420000000000000000000))
private theorem set1_14_09_ok : set1_14_09 = true := by decide +kernel

private def set1_14_10 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 3 67 0x280000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 3 68 0x100000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 3 69 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 3 86 0x380000000000000000000))
private theorem set1_14_10_ok : set1_14_10 = true := by decide +kernel

private def set1_14_11 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 3 105 0x60000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 3 112 0xe7f800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 3 120 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 10 0 0x1f8000000000000000000000))
private theorem set1_14_11_ok : set1_14_11 = true := by decide +kernel

private def set1_14_12 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 10 1 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 10 2 0x800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 10 3 0x723000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 10 10 0x1000000000000000000))
private theorem set1_14_12_ok : set1_14_12 = true := by decide +kernel

private def set1_14_13 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 10 11 0x183c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 10 19 0x1c58000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 10 28 0xa0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 10 68 0x180000000000000000000))
private theorem set1_14_13_ok : set1_14_13 = true := by decide +kernel

private def set1_14_14 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 10 87 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 10 105 0x20800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 10 112 0x80fc00000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 10 113 0x400000000000000000000))
private theorem set1_14_14_ok : set1_14_14 = true := by decide +kernel

private def set1_14_15 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 10 120 0x400000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 11 0 0x6000000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 11 3 0xc0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 11 10 0x2000000000000000000))
private theorem set1_14_15_ok : set1_14_15 = true := by decide +kernel

private def set1_14_16 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 11 11 0x7c0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 11 18 0x4000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 11 19 0x3a0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 11 26 0x1008000000000000000000))
private theorem set1_14_16_ok : set1_14_16 = true := by decide +kernel

private def set1_14_17 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 11 27 0xc50000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 11 28 0x300000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 11 31 0x3a0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 11 66 0x810000000000000000000))
private theorem set1_14_17_ok : set1_14_17 = true := by decide +kernel

private def set1_14_18 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 11 67 0x660000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 11 69 0x180000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 11 86 0x5e0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 11 88 0x200000000000000000000))
private theorem set1_14_18_ok : set1_14_18 = true := by decide +kernel

private def set1_14_19 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 11 105 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 11 112 0x270000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 11 120 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 18 0 0x4000000000000000000000))
private theorem set1_14_19_ok : set1_14_19 = true := by decide +kernel

private def set1_14_20 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 18 3 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 18 10 0x2000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 18 11 0x740000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 18 18 0x4000000000000000000))
private theorem set1_14_20_ok : set1_14_20 = true := by decide +kernel

private def set1_14_21 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 18 19 0xa0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 18 26 0x8000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 18 27 0x1010000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 18 28 0xc40000000000000000000))
private theorem set1_14_21_ok : set1_14_21 = true := by decide +kernel

private def set1_14_22 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 18 31 0xc00000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 18 32 0x200000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 18 66 0x1010000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 18 67 0xc00000000000000000000))
private theorem set1_14_22_ok : set1_14_22 = true := by decide +kernel

private def set1_14_23 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 18 68 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 18 69 0x200000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 18 86 0x800000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 18 87 0x580000000000000000000))
private theorem set1_14_23_ok : set1_14_23 = true := by decide +kernel

private theorem join1_14 : ((((set1_14_00 &&
    (set1_14_01 &&
    set1_14_02)) &&
    (set1_14_03 &&
    (set1_14_04 &&
    set1_14_05))) &&
    ((set1_14_06 &&
    (set1_14_07 &&
    set1_14_08)) &&
    (set1_14_09 &&
    (set1_14_10 &&
    set1_14_11)))) &&
    (((set1_14_12 &&
    (set1_14_13 &&
    set1_14_14)) &&
    (set1_14_15 &&
    (set1_14_16 &&
    set1_14_17))) &&
    ((set1_14_18 &&
    (set1_14_19 &&
    set1_14_20)) &&
    (set1_14_21 &&
    (set1_14_22 &&
    set1_14_23))))) = true := by
  simp only [set1_14_00_ok, set1_14_01_ok, set1_14_02_ok, set1_14_03_ok, set1_14_04_ok, set1_14_05_ok, set1_14_06_ok, set1_14_07_ok, set1_14_08_ok, set1_14_09_ok, set1_14_10_ok, set1_14_11_ok, set1_14_12_ok, set1_14_13_ok, set1_14_14_ok, set1_14_15_ok, set1_14_16_ok, set1_14_17_ok, set1_14_18_ok, set1_14_19_ok, set1_14_20_ok, set1_14_21_ok, set1_14_22_ok, set1_14_23_ok, Bool.and_true]

theorem verified1_14 : sliceCheck 1 matrixRows1 group1_14 = true := by
  rw [← quickCheck_eq]
  have h := join1_14
  simp only [set1_14_00, set1_14_01, set1_14_02, set1_14_03, set1_14_04, set1_14_05, set1_14_06, set1_14_07, set1_14_08, set1_14_09, set1_14_10, set1_14_11, set1_14_12, set1_14_13, set1_14_14, set1_14_15, set1_14_16, set1_14_17, set1_14_18, set1_14_19, set1_14_20, set1_14_21, set1_14_22, set1_14_23, Bool.and_assoc] at h
  simp only [quickCheck, group1_14, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified1_14
