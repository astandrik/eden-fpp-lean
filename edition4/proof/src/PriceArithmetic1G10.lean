import PriceWindow
import PriceData1
import PricePlan1

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set1_10_00 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 18 66 0x5c4000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 18 112 0x440000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 18 113 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 18 120 0x180000000000000000000))
private theorem set1_10_00_ok : set1_10_00 = true := by decide +kernel

private def set1_10_01 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 19 26 0x10000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 19 27 0x20000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 19 66 0x28000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 26 27 0x20000000000000000000))
private theorem set1_10_01_ok : set1_10_01 = true := by decide +kernel

private def set1_10_02 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 26 28 0x10000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 26 66 0x10000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 26 67 0x28000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 26 86 0x28000000000000000000))
private theorem set1_10_02_ok : set1_10_02 = true := by decide +kernel

private def set1_10_03 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 27 31 0x10000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 66 31 0x10000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 105 0 0x3fffffe000080000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 105 1 0x700000000000000000))
private theorem set1_10_03_ok : set1_10_03 = true := by decide +kernel

private def set1_10_04 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 105 2 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 105 3 0x17e0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 105 10 0x1003000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 105 11 0xfdc000000000000000000))
private theorem set1_10_04_ok : set1_10_04 = true := by decide +kernel

private def set1_10_05 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 105 18 0xc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 105 19 0xff0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 105 26 0xc00000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 105 27 0xd0000000000000000000))
private theorem set1_10_05_ok : set1_10_05 = true := by decide +kernel

private def set1_10_06 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 105 28 0x320000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 105 31 0x300000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 105 32 0x20000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 105 49 0x20000000000000000000))
private theorem set1_10_06_ok : set1_10_06 = true := by decide +kernel

private def set1_10_07 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 105 66 0x10000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 105 67 0x2e0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 105 68 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 105 69 0x100000000000000000000))
private theorem set1_10_07_ok : set1_10_07 = true := by decide +kernel

private def set1_10_08 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 105 86 0x3e0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 105 105 0x1260000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 105 112 0x1e77300000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 105 113 0x180000000000000000000))
private theorem set1_10_08_ok : set1_10_08 = true := by decide +kernel

private def set1_10_09 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 105 120 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 105 121 0x100000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 105 128 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 112 0 0x3fffffe000080000000000000000))
private theorem set1_10_09_ok : set1_10_09 = true := by decide +kernel

private def set1_10_10 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 112 1 0x600000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 112 2 0x1900000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 112 3 0x17e4000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 112 10 0x2000000000000000000))
private theorem set1_10_10_ok : set1_10_10 = true := by decide +kernel

private def set1_10_11 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 112 11 0x1fdc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 112 18 0x1004000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 112 19 0xff8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 112 26 0x800000000000000000000))
private theorem set1_10_11_ok : set1_10_11 = true := by decide +kernel

private def set1_10_12 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 112 27 0x458000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 112 28 0x3a0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 112 31 0x380000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 112 32 0x20000000000000000000))
private theorem set1_10_12_ok : set1_10_12 = true := by decide +kernel

private def set1_10_13 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 112 49 0x20000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 112 66 0x418000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 112 67 0x260000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 112 68 0x180000000000000000000))
private theorem set1_10_13_ok : set1_10_13 = true := by decide +kernel

private def set1_10_14 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 112 69 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 112 86 0x3e0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 112 105 0x12e0100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 112 112 0x1e7f300000000000000000))
private theorem set1_10_14_ok : set1_10_14 = true := by decide +kernel

private def set1_10_15 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 112 113 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 112 120 0x80000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 112 121 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 112 128 0x100000000000000000000))
private theorem set1_10_15_ok : set1_10_15 = true := by decide +kernel

private def set1_10_16 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 0 0 0xffffffffffffc0000000007ffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 79 0 3 0x18000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 0 105 0xd1f000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 0 112 0x100000000000000000))
private theorem set1_10_16_ok : set1_10_16 = true := by decide +kernel

private def set1_10_17 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 1 0 0x80000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 1 3 0x6000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 1 105 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 1 112 0xc00000000000000000))
private theorem set1_10_17_ok : set1_10_17 = true := by decide +kernel

private def set1_10_18 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 2 0 0x3fc000000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 2 2 0xf00000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 2 3 0x1921000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 2 10 0x1000000000000000000))
private theorem set1_10_18_ok : set1_10_18 = true := by decide +kernel

private def set1_10_19 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 2 11 0x3e000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 2 18 0x2000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 2 19 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 2 105 0x12a0700000000000000000))
private theorem set1_10_19_ok : set1_10_19 = true := by decide +kernel

private def set1_10_20 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 2 112 0x180f200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 2 113 0x100000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 3 0 0x3ffe000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 3 3 0x6c0000000000000000000))
private theorem set1_10_20_ok : set1_10_20 = true := by decide +kernel

private def set1_10_21 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 3 11 0x1fc0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 3 18 0x100c000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 3 19 0xfb0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 3 26 0x810000000000000000000))
private theorem set1_10_21_ok : set1_10_21 = true := by decide +kernel

private def set1_10_22 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 3 27 0x440000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 3 28 0x3a0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 3 31 0x3a0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 3 66 0x400000000000000000000))
private theorem set1_10_22_ok : set1_10_22 = true := by decide +kernel

private def set1_10_23 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 3 67 0x260000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 3 68 0x180000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 3 69 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 3 86 0x3e0000000000000000000))
private theorem set1_10_23_ok : set1_10_23 = true := by decide +kernel

private theorem join1_10 : ((((set1_10_00 &&
    (set1_10_01 &&
    set1_10_02)) &&
    (set1_10_03 &&
    (set1_10_04 &&
    set1_10_05))) &&
    ((set1_10_06 &&
    (set1_10_07 &&
    set1_10_08)) &&
    (set1_10_09 &&
    (set1_10_10 &&
    set1_10_11)))) &&
    (((set1_10_12 &&
    (set1_10_13 &&
    set1_10_14)) &&
    (set1_10_15 &&
    (set1_10_16 &&
    set1_10_17))) &&
    ((set1_10_18 &&
    (set1_10_19 &&
    set1_10_20)) &&
    (set1_10_21 &&
    (set1_10_22 &&
    set1_10_23))))) = true := by
  simp only [set1_10_00_ok, set1_10_01_ok, set1_10_02_ok, set1_10_03_ok, set1_10_04_ok, set1_10_05_ok, set1_10_06_ok, set1_10_07_ok, set1_10_08_ok, set1_10_09_ok, set1_10_10_ok, set1_10_11_ok, set1_10_12_ok, set1_10_13_ok, set1_10_14_ok, set1_10_15_ok, set1_10_16_ok, set1_10_17_ok, set1_10_18_ok, set1_10_19_ok, set1_10_20_ok, set1_10_21_ok, set1_10_22_ok, set1_10_23_ok, Bool.and_true]

theorem verified1_10 : sliceCheck 1 matrixRows1 group1_10 = true := by
  rw [← quickCheck_eq]
  have h := join1_10
  simp only [set1_10_00, set1_10_01, set1_10_02, set1_10_03, set1_10_04, set1_10_05, set1_10_06, set1_10_07, set1_10_08, set1_10_09, set1_10_10, set1_10_11, set1_10_12, set1_10_13, set1_10_14, set1_10_15, set1_10_16, set1_10_17, set1_10_18, set1_10_19, set1_10_20, set1_10_21, set1_10_22, set1_10_23, Bool.and_assoc] at h
  simp only [quickCheck, group1_10, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified1_10
