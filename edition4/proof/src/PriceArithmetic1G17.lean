import PriceWindow
import PriceData1
import PricePlan1

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set1_17_00 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 27 19 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 27 28 0x100000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 27 32 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 27 49 0x100000000000000000000))
private theorem set1_17_00_ok : set1_17_00 = true := by decide +kernel

private def set1_17_01 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 66 2 0x2000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 66 19 0x100000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 66 28 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 66 32 0x100000000000000000000))
private theorem set1_17_01_ok : set1_17_01 = true := by decide +kernel

private def set1_17_02 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 66 49 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 105 0 0xfe001c00000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 105 2 0x2000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 105 3 0xffc000000000000000000))
private theorem set1_17_02_ok : set1_17_02 = true := by decide +kernel

private def set1_17_03 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 105 10 0x100c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 105 11 0xff0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 105 18 0x810000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 105 19 0x7e0000000000000000000))
private theorem set1_17_03_ok : set1_17_03 = true := by decide +kernel

private def set1_17_04 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 105 26 0x420000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 105 27 0x1c0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 105 28 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 105 31 0x200000000000000000000))
private theorem set1_17_04_ok : set1_17_04 = true := by decide +kernel

private def set1_17_05 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 105 66 0x340000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 105 67 0x80000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 105 86 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 105 105 0x7fe000000000000000000))
private theorem set1_17_05_ok : set1_17_05 = true := by decide +kernel

private def set1_17_06 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 105 112 0x1efe000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 105 113 0x100000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 105 120 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 112 0 0xfe000400000000000000000))
private theorem set1_17_06_ok : set1_17_06 = true := by decide +kernel

private def set1_17_07 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 112 2 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 112 3 0x1fff000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 112 10 0x1001000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 112 11 0xffe000000000000000000))
private theorem set1_17_07_ok : set1_17_07 = true := by decide +kernel

private def set1_17_08 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 112 18 0x80e000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 112 19 0x7f0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 112 26 0x10000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 112 27 0x420000000000000000000))
private theorem set1_17_08_ok : set1_17_08 = true := by decide +kernel

private def set1_17_09 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 112 28 0x3c0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 112 31 0x340000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 112 32 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 112 49 0x80000000000000000000))
private theorem set1_17_09_ok : set1_17_09 = true := by decide +kernel

private def set1_17_10 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 112 66 0x400000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 112 67 0x260000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 112 68 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 112 69 0x180000000000000000000))
private theorem set1_17_10_ok : set1_17_10 = true := by decide +kernel

private def set1_17_11 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 112 86 0x3e0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 112 105 0x7ff800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 112 112 0x1fff800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 0 0 0xfffffffffffffffff00003fffffffffffffffff))
private theorem set1_17_11_ok : set1_17_11 = true := by decide +kernel

private def set1_17_12 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 0 3 0x1000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 0 105 0x1803800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 0 112 0x1000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 1 1 0x400000000000000000))
private theorem set1_17_12_ok : set1_17_12 = true := by decide +kernel

private def set1_17_13 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 1 2 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 1 112 0x400000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 2 0 0x8000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 2 3 0x804000000000000000000))
private theorem set1_17_13_ok : set1_17_13 = true := by decide +kernel

private def set1_17_14 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 2 105 0x59c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 2 113 0x100000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 3 0 0x6000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 3 2 0x3000000000000000000))
private theorem set1_17_14_ok : set1_17_14 = true := by decide +kernel

private def set1_17_15 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 3 3 0x7f8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 3 10 0x100c000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 3 11 0xff0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 3 18 0x10000000000000000000))
private theorem set1_17_15_ok : set1_17_15 = true := by decide +kernel

private def set1_17_16 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 3 19 0xfe0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 3 26 0xc60000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 3 27 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 3 28 0x200000000000000000000))
private theorem set1_17_16_ok : set1_17_16 = true := by decide +kernel

private def set1_17_17 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 3 31 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 3 66 0x100000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 3 67 0x280000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 3 86 0x280000000000000000000))
private theorem set1_17_17_ok : set1_17_17 = true := by decide +kernel

private def set1_17_18 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 3 105 0x260000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 3 112 0xeff800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 3 120 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 10 3 0x7bb000000000000000000))
private theorem set1_17_18_ok : set1_17_18 = true := by decide +kernel

private def set1_17_19 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 10 10 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 10 11 0x1038000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 10 19 0x10000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 10 28 0x80000000000000000000))
private theorem set1_17_19_ok : set1_17_19 = true := by decide +kernel

private def set1_17_20 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 10 68 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 10 105 0x260000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 10 112 0x801800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 11 0 0x6000000000000000000000))
private theorem set1_17_20_ok : set1_17_20 = true := by decide +kernel

private def set1_17_21 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 11 3 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 11 10 0x6000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 11 11 0xfc0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 11 18 0x1008000000000000000000))
private theorem set1_17_21_ok : set1_17_21 = true := by decide +kernel

private def set1_17_22 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 11 19 0xfe0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 11 26 0x10000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 11 27 0xc60000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 11 28 0x300000000000000000000))
private theorem set1_17_22_ok : set1_17_22 = true := by decide +kernel

private def set1_17_23 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 83 11 31 0x380000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 11 66 0xc60000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 83 11 67 0x280000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 83 11 69 0x100000000000000000000))
private theorem set1_17_23_ok : set1_17_23 = true := by decide +kernel

private theorem join1_17 : ((((set1_17_00 &&
    (set1_17_01 &&
    set1_17_02)) &&
    (set1_17_03 &&
    (set1_17_04 &&
    set1_17_05))) &&
    ((set1_17_06 &&
    (set1_17_07 &&
    set1_17_08)) &&
    (set1_17_09 &&
    (set1_17_10 &&
    set1_17_11)))) &&
    (((set1_17_12 &&
    (set1_17_13 &&
    set1_17_14)) &&
    (set1_17_15 &&
    (set1_17_16 &&
    set1_17_17))) &&
    ((set1_17_18 &&
    (set1_17_19 &&
    set1_17_20)) &&
    (set1_17_21 &&
    (set1_17_22 &&
    set1_17_23))))) = true := by
  simp only [set1_17_00_ok, set1_17_01_ok, set1_17_02_ok, set1_17_03_ok, set1_17_04_ok, set1_17_05_ok, set1_17_06_ok, set1_17_07_ok, set1_17_08_ok, set1_17_09_ok, set1_17_10_ok, set1_17_11_ok, set1_17_12_ok, set1_17_13_ok, set1_17_14_ok, set1_17_15_ok, set1_17_16_ok, set1_17_17_ok, set1_17_18_ok, set1_17_19_ok, set1_17_20_ok, set1_17_21_ok, set1_17_22_ok, set1_17_23_ok, Bool.and_true]

theorem verified1_17 : sliceCheck 1 matrixRows1 group1_17 = true := by
  rw [← quickCheck_eq]
  have h := join1_17
  simp only [set1_17_00, set1_17_01, set1_17_02, set1_17_03, set1_17_04, set1_17_05, set1_17_06, set1_17_07, set1_17_08, set1_17_09, set1_17_10, set1_17_11, set1_17_12, set1_17_13, set1_17_14, set1_17_15, set1_17_16, set1_17_17, set1_17_18, set1_17_19, set1_17_20, set1_17_21, set1_17_22, set1_17_23, Bool.and_assoc] at h
  simp only [quickCheck, group1_17, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified1_17
