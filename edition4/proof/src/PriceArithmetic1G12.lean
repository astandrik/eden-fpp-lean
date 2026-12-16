import PriceWindow
import PriceData1
import PricePlan1

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set1_12_00 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 112 15 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 112 18 0x1004000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 112 19 0xff8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 112 27 0xc08000000000000000000))
private theorem set1_12_00_ok : set1_12_00 = true := by decide +kernel

private def set1_12_01 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 112 28 0x2f0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 112 29 0x100000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 112 30 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 112 31 0x10000000000000000000))
private theorem set1_12_01_ok : set1_12_01 = true := by decide +kernel

private def set1_12_02 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 112 32 0x3e0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 112 49 0x3e0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 112 66 0x818000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 112 67 0x640000000000000000000))
private theorem set1_12_02_ok : set1_12_02 = true := by decide +kernel

private def set1_12_03 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 112 68 0x1a0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 112 69 0x120000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 112 70 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 112 71 0x80000000000000000000))
private theorem set1_12_03_ok : set1_12_03 = true := by decide +kernel

private def set1_12_04 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 112 86 0x480000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 112 87 0x360000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 112 88 0x360000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 112 105 0x12e0800000000000000000))
private theorem set1_12_04_ok : set1_12_04 = true := by decide +kernel

private def set1_12_05 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 112 112 0x1e3fa00000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 112 113 0x1c0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 112 120 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 112 121 0x180000000000000000000))
private theorem set1_12_05_ok : set1_12_05 = true := by decide +kernel

private def set1_12_06 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 112 128 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 0 0 0xfffffffffffffc00000000fffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 80 0 1 0x100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 0 105 0x1c0d000000000000000000))
private theorem set1_12_06_ok : set1_12_06 = true := by decide +kernel

private def set1_12_07 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 0 112 0x1000300000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 1 0 0x20000000000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 2 0 0x1e000000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 2 1 0x200000000000000000))
private theorem set1_12_07_ok : set1_12_07 = true := by decide +kernel

private def set1_12_08 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 2 3 0x191f000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 2 11 0x3c000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 2 19 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 2 105 0x392800000000000000000))
private theorem set1_12_08_ok : set1_12_08 = true := by decide +kernel

private def set1_12_09 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 2 112 0xbc00000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 2 113 0x100000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 3 0 0x1ffe000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 3 1 0x400000000000000000))
private theorem set1_12_09_ok : set1_12_09 = true := by decide +kernel

private def set1_12_10 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 3 2 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 3 3 0x6e0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 3 10 0x3000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 3 11 0x1fc0000000000000000000))
private theorem set1_12_10_ok : set1_12_10 = true := by decide +kernel

private def set1_12_11 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 3 18 0x101c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 3 19 0xfa0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 3 26 0x800000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 3 27 0x460000000000000000000))
private theorem set1_12_11_ok : set1_12_11 = true := by decide +kernel

private def set1_12_12 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 3 28 0x380000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 3 31 0x380000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 3 66 0x440000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 3 67 0x220000000000000000000))
private theorem set1_12_12_ok : set1_12_12 = true := by decide +kernel

private def set1_12_13 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 3 68 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 3 69 0x180000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 3 86 0x3a0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 3 105 0x60000000000000000000))
private theorem set1_12_13_ok : set1_12_13 = true := by decide +kernel

private def set1_12_14 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 3 112 0xe74000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 3 113 0x80000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 3 120 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 10 0 0x1ffc000000000000000000000))
private theorem set1_12_14_ok : set1_12_14 = true := by decide +kernel

private def set1_12_15 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 10 1 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 10 2 0x800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 10 3 0x620000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 10 10 0x1000000000000000000))
private theorem set1_12_15_ok : set1_12_15 = true := by decide +kernel

private def set1_12_16 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 10 11 0x1e02000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 10 18 0x2000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 10 19 0xc38000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 10 28 0x80000000000000000000))
private theorem set1_12_16_ok : set1_12_16 = true := by decide +kernel

private def set1_12_17 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 10 105 0x20000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 10 112 0x834000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 10 113 0x480000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 10 120 0x400000000000000000000))
private theorem set1_12_17_ok : set1_12_17 = true := by decide +kernel

private def set1_12_18 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 11 0 0x2000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 11 3 0xc0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 11 11 0x1c0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 11 18 0x1004000000000000000000))
private theorem set1_12_18_ok : set1_12_18 = true := by decide +kernel

private def set1_12_19 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 11 19 0x380000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 11 26 0x18000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 11 27 0xc60000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 11 28 0x300000000000000000000))
private theorem set1_12_19_ok : set1_12_19 = true := by decide +kernel

private def set1_12_20 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 11 31 0x380000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 11 66 0x800000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 11 67 0x660000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 11 68 0x180000000000000000000))
private theorem set1_12_20_ok : set1_12_20 = true := by decide +kernel

private def set1_12_21 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 11 69 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 11 86 0x7e0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 11 105 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 11 112 0x240000000000000000000))
private theorem set1_12_21_ok : set1_12_21 = true := by decide +kernel

private def set1_12_22 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 11 120 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 18 2 0x2000000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 18 3 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 18 11 0x140000000000000000000))
private theorem set1_12_22_ok : set1_12_22 = true := by decide +kernel

private def set1_12_23 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 18 18 0x4000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 18 19 0x1080000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 18 26 0x1008000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 18 27 0x10000000000000000000))
private theorem set1_12_23_ok : set1_12_23 = true := by decide +kernel

private theorem join1_12 : ((((set1_12_00 &&
    (set1_12_01 &&
    set1_12_02)) &&
    (set1_12_03 &&
    (set1_12_04 &&
    set1_12_05))) &&
    ((set1_12_06 &&
    (set1_12_07 &&
    set1_12_08)) &&
    (set1_12_09 &&
    (set1_12_10 &&
    set1_12_11)))) &&
    (((set1_12_12 &&
    (set1_12_13 &&
    set1_12_14)) &&
    (set1_12_15 &&
    (set1_12_16 &&
    set1_12_17))) &&
    ((set1_12_18 &&
    (set1_12_19 &&
    set1_12_20)) &&
    (set1_12_21 &&
    (set1_12_22 &&
    set1_12_23))))) = true := by
  simp only [set1_12_00_ok, set1_12_01_ok, set1_12_02_ok, set1_12_03_ok, set1_12_04_ok, set1_12_05_ok, set1_12_06_ok, set1_12_07_ok, set1_12_08_ok, set1_12_09_ok, set1_12_10_ok, set1_12_11_ok, set1_12_12_ok, set1_12_13_ok, set1_12_14_ok, set1_12_15_ok, set1_12_16_ok, set1_12_17_ok, set1_12_18_ok, set1_12_19_ok, set1_12_20_ok, set1_12_21_ok, set1_12_22_ok, set1_12_23_ok, Bool.and_true]

theorem verified1_12 : sliceCheck 1 matrixRows1 group1_12 = true := by
  rw [← quickCheck_eq]
  have h := join1_12
  simp only [set1_12_00, set1_12_01, set1_12_02, set1_12_03, set1_12_04, set1_12_05, set1_12_06, set1_12_07, set1_12_08, set1_12_09, set1_12_10, set1_12_11, set1_12_12, set1_12_13, set1_12_14, set1_12_15, set1_12_16, set1_12_17, set1_12_18, set1_12_19, set1_12_20, set1_12_21, set1_12_22, set1_12_23, Bool.and_assoc] at h
  simp only [quickCheck, group1_12, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified1_12
