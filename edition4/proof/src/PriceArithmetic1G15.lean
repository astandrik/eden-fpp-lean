import PriceWindow
import PriceData1
import PricePlan1

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set1_15_00 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 18 88 0x780000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 18 105 0x2000000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 18 112 0x2030000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 18 113 0x240000000000000000000))
private theorem set1_15_00_ok : set1_15_00 = true := by decide +kernel

private def set1_15_01 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 18 120 0x240000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 18 121 0x100000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 18 128 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 19 2 0x2000000000000000000000))
private theorem set1_15_01_ok : set1_15_01 = true := by decide +kernel

private def set1_15_02 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 19 3 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 19 11 0x80000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 19 19 0x300000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 19 28 0x300000000000000000000))
private theorem set1_15_02_ok : set1_15_02 = true := by decide +kernel

private def set1_15_03 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 19 31 0xe0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 19 32 0x100000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 19 49 0x300000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 19 67 0x60000000000000000000))
private theorem set1_15_03_ok : set1_15_03 = true := by decide +kernel

private def set1_15_04 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 19 69 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 19 86 0x60000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 19 105 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 19 120 0x80000000000000000000))
private theorem set1_15_04_ok : set1_15_04 = true := by decide +kernel

private def set1_15_05 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 26 2 0x2000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 26 12 0x80000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 26 15 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 26 19 0x200000000000000000000))
private theorem set1_15_05_ok : set1_15_05 = true := by decide +kernel

private def set1_15_06 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 26 28 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 26 31 0x60000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 26 49 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 26 67 0x60000000000000000000))
private theorem set1_15_06_ok : set1_15_06 = true := by decide +kernel

private def set1_15_07 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 26 69 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 26 86 0x20000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 26 87 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 26 88 0x40000000000000000000))
private theorem set1_15_07_ok : set1_15_07 = true := by decide +kernel

private def set1_15_08 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 27 3 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 27 19 0x100000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 27 31 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 27 32 0x100000000000000000000))
private theorem set1_15_08_ok : set1_15_08 = true := by decide +kernel

private def set1_15_09 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 27 49 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 27 69 0x80000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 27 105 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 27 120 0x80000000000000000000))
private theorem set1_15_09_ok : set1_15_09 = true := by decide +kernel

private def set1_15_10 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 28 28 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 31 28 0x100000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 66 3 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 66 19 0x100000000000000000000))
private theorem set1_15_10_ok : set1_15_10 = true := by decide +kernel

private def set1_15_11 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 66 32 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 66 49 0x280000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 66 69 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 66 105 0x40000000000000000000))
private theorem set1_15_11_ok : set1_15_11 = true := by decide +kernel

private def set1_15_12 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 66 120 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 67 28 0x100000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 86 28 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 105 0 0x1ffe001c00000000000000000))
private theorem set1_15_12_ok : set1_15_12 = true := by decide +kernel

private def set1_15_13 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 105 2 0x6000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 105 3 0xff8000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 105 10 0x1008000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 105 11 0xff0000000000000000000))
private theorem set1_15_13_ok : set1_15_13 = true := by decide +kernel

private def set1_15_14 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 105 18 0x830000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 105 19 0x7c0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 105 26 0x440000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 105 27 0x80000000000000000000))
private theorem set1_15_14_ok : set1_15_14 = true := by decide +kernel

private def set1_15_15 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 105 28 0x300000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 105 31 0x300000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 105 67 0x380000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 105 86 0x380000000000000000000))
private theorem set1_15_15_ok : set1_15_15 = true := by decide +kernel

private def set1_15_16 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 105 105 0x3fe000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 105 112 0x1efe000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 105 113 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 105 120 0x100000000000000000000))
private theorem set1_15_16_ok : set1_15_16 = true := by decide +kernel

private def set1_15_17 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 112 0 0x1ffe000600000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 112 2 0x3800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 112 3 0xffc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 112 10 0x100c000000000000000000))
private theorem set1_15_17_ok : set1_15_17 = true := by decide +kernel

private def set1_15_18 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 112 11 0xff0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 112 18 0x10000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 112 19 0xfe0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 112 26 0x820000000000000000000))
private theorem set1_15_18_ok : set1_15_18 = true := by decide +kernel

private def set1_15_19 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 112 27 0x440000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 112 28 0x380000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 112 31 0x380000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 112 66 0x440000000000000000000))
private theorem set1_15_19_ok : set1_15_19 = true := by decide +kernel

private def set1_15_20 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 112 67 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 112 68 0x180000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 112 69 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 112 86 0x380000000000000000000))
private theorem set1_15_20_ok : set1_15_20 = true := by decide +kernel

private def set1_15_21 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 81 112 105 0x3ff800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 112 112 0x1eff800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 81 112 113 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 81 112 120 0x100000000000000000000))
private theorem set1_15_21_ok : set1_15_21 = true := by decide +kernel

private def set1_15_22 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 0 0 0xffffffffffffffff000003fffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 82 0 105 0x1800000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 1 3 0x1000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 2 0 0xc0000000000000000000000))
private theorem set1_15_22_ok : set1_15_22 = true := by decide +kernel

private def set1_15_23 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 82 2 1 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 2 3 0x800000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 82 2 105 0x58e000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 82 2 112 0x1000400000000000000000))
private theorem set1_15_23_ok : set1_15_23 = true := by decide +kernel

private theorem join1_15 : ((((set1_15_00 &&
    (set1_15_01 &&
    set1_15_02)) &&
    (set1_15_03 &&
    (set1_15_04 &&
    set1_15_05))) &&
    ((set1_15_06 &&
    (set1_15_07 &&
    set1_15_08)) &&
    (set1_15_09 &&
    (set1_15_10 &&
    set1_15_11)))) &&
    (((set1_15_12 &&
    (set1_15_13 &&
    set1_15_14)) &&
    (set1_15_15 &&
    (set1_15_16 &&
    set1_15_17))) &&
    ((set1_15_18 &&
    (set1_15_19 &&
    set1_15_20)) &&
    (set1_15_21 &&
    (set1_15_22 &&
    set1_15_23))))) = true := by
  simp only [set1_15_00_ok, set1_15_01_ok, set1_15_02_ok, set1_15_03_ok, set1_15_04_ok, set1_15_05_ok, set1_15_06_ok, set1_15_07_ok, set1_15_08_ok, set1_15_09_ok, set1_15_10_ok, set1_15_11_ok, set1_15_12_ok, set1_15_13_ok, set1_15_14_ok, set1_15_15_ok, set1_15_16_ok, set1_15_17_ok, set1_15_18_ok, set1_15_19_ok, set1_15_20_ok, set1_15_21_ok, set1_15_22_ok, set1_15_23_ok, Bool.and_true]

theorem verified1_15 : sliceCheck 1 matrixRows1 group1_15 = true := by
  rw [← quickCheck_eq]
  have h := join1_15
  simp only [set1_15_00, set1_15_01, set1_15_02, set1_15_03, set1_15_04, set1_15_05, set1_15_06, set1_15_07, set1_15_08, set1_15_09, set1_15_10, set1_15_11, set1_15_12, set1_15_13, set1_15_14, set1_15_15, set1_15_16, set1_15_17, set1_15_18, set1_15_19, set1_15_20, set1_15_21, set1_15_22, set1_15_23, Bool.and_assoc] at h
  simp only [quickCheck, group1_15, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified1_15
