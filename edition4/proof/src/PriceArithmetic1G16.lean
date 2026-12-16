import PriceWindow
import PriceData1
import PricePlan1

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set1_16_00 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 2 113 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 3 0 0x3e000800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 3 1 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 3 2 0x2000000000000000000))
private theorem set1_16_00_ok : set1_16_00 = true := by decide +kernel

private def set1_16_01 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 3 3 0x7fc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 3 10 0x100c000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 3 11 0xff0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 3 18 0x10000000000000000000))
private theorem set1_16_01_ok : set1_16_01 = true := by decide +kernel

private def set1_16_02 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 3 19 0xfe0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 3 26 0xc60000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 3 27 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 3 28 0x300000000000000000000))
private theorem set1_16_02_ok : set1_16_02 = true := by decide +kernel

private def set1_16_03 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 3 31 0x300000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 3 67 0x280000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 3 68 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 3 69 0x100000000000000000000))
private theorem set1_16_03_ok : set1_16_03 = true := by decide +kernel

private def set1_16_04 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 3 86 0x380000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 3 105 0x270000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 3 112 0xeff000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 3 120 0x100000000000000000000))
private theorem set1_16_04_ok : set1_16_04 = true := by decide +kernel

private def set1_16_05 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 10 0 0x38000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 10 2 0x800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 10 3 0x7bf000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 10 10 0x1000000000000000000))
private theorem set1_16_05_ok : set1_16_05 = true := by decide +kernel

private def set1_16_06 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 10 11 0x183c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 10 19 0x1c50000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 10 28 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 10 68 0x180000000000000000000))
private theorem set1_16_06_ok : set1_16_06 = true := by decide +kernel

private def set1_16_07 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 10 87 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 10 105 0x231800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 10 112 0x809000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 10 113 0x480000000000000000000))
private theorem set1_16_07_ok : set1_16_07 = true := by decide +kernel

private def set1_16_08 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 10 120 0x400000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 11 0 0x6000000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 11 3 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 11 10 0x2000000000000000000))
private theorem set1_16_08_ok : set1_16_08 = true := by decide +kernel

private def set1_16_09 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 11 11 0x7c0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 11 18 0xc000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 11 19 0x3a0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 11 26 0x1010000000000000000000))
private theorem set1_16_09_ok : set1_16_09 = true := by decide +kernel

private def set1_16_10 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 11 27 0xc60000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 11 28 0x300000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 11 31 0x380000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 11 66 0x840000000000000000000))
private theorem set1_16_10_ok : set1_16_10 = true := by decide +kernel

private def set1_16_11 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 11 67 0x620000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 11 69 0x180000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 11 86 0x5a0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 11 88 0x200000000000000000000))
private theorem set1_16_11_ok : set1_16_11 = true := by decide +kernel

private def set1_16_12 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 11 105 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 11 112 0x276800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 11 120 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 18 0 0x4000000000000000000000))
private theorem set1_16_12_ok : set1_16_12 = true := by decide +kernel

private def set1_16_13 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 18 11 0x742000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 18 18 0x2000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 18 19 0x2ac000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 18 26 0x4000000000000000000))
private theorem set1_16_13_ok : set1_16_13 = true := by decide +kernel

private def set1_16_14 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 18 27 0x1010000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 18 28 0xe60000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 18 31 0xc40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 18 32 0x200000000000000000000))
private theorem set1_16_14_ok : set1_16_14 = true := by decide +kernel

private def set1_16_15 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 18 66 0x1010000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 18 67 0xc20000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 18 68 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 18 69 0x200000000000000000000))
private theorem set1_16_15_ok : set1_16_15 = true := by decide +kernel

private def set1_16_16 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 18 86 0x820000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 18 87 0x580000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 18 88 0x780000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 18 105 0x2040000000000000000000))
private theorem set1_16_16_ok : set1_16_16 = true := by decide +kernel

private def set1_16_17 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 18 112 0x2036800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 18 113 0x240000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 18 120 0x2c0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 18 121 0x100000000000000000000))
private theorem set1_16_17_ok : set1_16_17 = true := by decide +kernel

private def set1_16_18 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 18 128 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 19 2 0x2000000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 19 3 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 19 11 0x80000000000000000000))
private theorem set1_16_18_ok : set1_16_18 = true := by decide +kernel

private def set1_16_19 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 19 19 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 19 26 0x8000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 19 28 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 19 31 0xa0000000000000000000))
private theorem set1_16_19_ok : set1_16_19 = true := by decide +kernel

private def set1_16_20 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 19 32 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 19 49 0x300000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 19 67 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 19 69 0x180000000000000000000))
private theorem set1_16_20_ok : set1_16_20 = true := by decide +kernel

private def set1_16_21 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 19 86 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 26 3 0x40000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 26 12 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 26 15 0x80000000000000000000))
private theorem set1_16_21_ok : set1_16_21 = true := by decide +kernel

private def set1_16_22 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 26 26 0x8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 26 31 0x20000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 26 32 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 26 49 0x280000000000000000000))
private theorem set1_16_22_ok : set1_16_22 = true := by decide +kernel

private def set1_16_23 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 26 67 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 26 69 0x180000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 26 86 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 27 2 0x2000000000000000000000))
private theorem set1_16_23_ok : set1_16_23 = true := by decide +kernel

private theorem join1_16 : ((((set1_16_00 &&
    (set1_16_01 &&
    set1_16_02)) &&
    (set1_16_03 &&
    (set1_16_04 &&
    set1_16_05))) &&
    ((set1_16_06 &&
    (set1_16_07 &&
    set1_16_08)) &&
    (set1_16_09 &&
    (set1_16_10 &&
    set1_16_11)))) &&
    (((set1_16_12 &&
    (set1_16_13 &&
    set1_16_14)) &&
    (set1_16_15 &&
    (set1_16_16 &&
    set1_16_17))) &&
    ((set1_16_18 &&
    (set1_16_19 &&
    set1_16_20)) &&
    (set1_16_21 &&
    (set1_16_22 &&
    set1_16_23))))) = true := by
  simp only [set1_16_00_ok, set1_16_01_ok, set1_16_02_ok, set1_16_03_ok, set1_16_04_ok, set1_16_05_ok, set1_16_06_ok, set1_16_07_ok, set1_16_08_ok, set1_16_09_ok, set1_16_10_ok, set1_16_11_ok, set1_16_12_ok, set1_16_13_ok, set1_16_14_ok, set1_16_15_ok, set1_16_16_ok, set1_16_17_ok, set1_16_18_ok, set1_16_19_ok, set1_16_20_ok, set1_16_21_ok, set1_16_22_ok, set1_16_23_ok, Bool.and_true]

theorem verified1_16 : sliceCheck 1 matrixRows1 group1_16 = true := by
  rw [← quickCheck_eq]
  have h := join1_16
  simp only [set1_16_00, set1_16_01, set1_16_02, set1_16_03, set1_16_04, set1_16_05, set1_16_06, set1_16_07, set1_16_08, set1_16_09, set1_16_10, set1_16_11, set1_16_12, set1_16_13, set1_16_14, set1_16_15, set1_16_16, set1_16_17, set1_16_18, set1_16_19, set1_16_20, set1_16_21, set1_16_22, set1_16_23, Bool.and_assoc] at h
  simp only [quickCheck, group1_16, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified1_16
