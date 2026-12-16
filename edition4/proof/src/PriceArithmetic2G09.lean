import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_09_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 11 112 0x440200000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 11 120 0x180000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 18 0 0x2000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 18 2 0x100000000000000000))
private theorem set2_09_00_ok : set2_09_00 = true := by decide +kernel

private def set2_09_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 18 3 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 18 11 0xc0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 18 19 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 18 27 0x4000000000000000000))
private theorem set2_09_01_ok : set2_09_01 = true := by decide +kernel

private def set2_09_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 18 28 0x148000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 18 31 0x3c0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 18 66 0x400000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 18 67 0x1c0000000000000000000))
private theorem set2_09_02_ok : set2_09_02 = true := by decide +kernel

private def set2_09_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 18 86 0x2c0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 18 105 0x40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 18 112 0x440000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 18 113 0x200000000000000000))
private theorem set2_09_03_ok : set2_09_03 = true := by decide +kernel

private def set2_09_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 18 120 0x180200000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 19 11 0x4000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 19 19 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 19 27 0x30000000000000000000))
private theorem set2_09_04_ok : set2_09_04 = true := by decide +kernel

private def set2_09_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 19 31 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 19 66 0x34000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 19 67 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 19 86 0x8000000000000000000))
private theorem set2_09_05_ok : set2_09_05 = true := by decide +kernel

private def set2_09_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 26 12 0x4000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 26 15 0x4000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 26 19 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 26 28 0x30000000000000000000))
private theorem set2_09_06_ok : set2_09_06 = true := by decide +kernel

private def set2_09_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 26 67 0x4000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 26 86 0x1c000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 27 31 0x28000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 27 32 0x10000000000000000000))
private theorem set2_09_07_ok : set2_09_07 = true := by decide +kernel

private def set2_09_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 27 49 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 27 67 0x30000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 27 86 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 28 67 0x8000000000000000000))
private theorem set2_09_08_ok : set2_09_08 = true := by decide +kernel

private def set2_09_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 31 68 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 31 69 0x8000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 66 32 0x28000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 66 49 0x28000000000000000000))
private theorem set2_09_09_ok : set2_09_09 = true := by decide +kernel

private def set2_09_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 66 87 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 66 88 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 67 67 0x30000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 67 68 0x8000000000000000000))
private theorem set2_09_10_ok : set2_09_10 = true := by decide +kernel

private def set2_09_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 68 32 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 68 49 0x10000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 68 69 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 69 33 0x10000000000000000000))
private theorem set2_09_11_ok : set2_09_11 = true := by decide +kernel

private def set2_09_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 69 34 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 69 49 0x10000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 69 69 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 86 32 0x10000000000000000000))
private theorem set2_09_12_ok : set2_09_12 = true := by decide +kernel

private def set2_09_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 86 49 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 86 67 0x30000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 86 68 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 86 69 0x8000000000000000000))
private theorem set2_09_13_ok : set2_09_13 = true := by decide +kernel

private def set2_09_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 105 0 0x3fffffe000080000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 105 1 0x400000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 105 2 0xb00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 105 3 0x17e4000000000000000000))
private theorem set2_09_14_ok : set2_09_14 = true := by decide +kernel

private def set2_09_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 105 10 0x1003000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 105 11 0xfdc000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 105 18 0x4000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 105 19 0xff8000000000000000000))
private theorem set2_09_15_ok : set2_09_15 = true := by decide +kernel

private def set2_09_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 105 26 0x800000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 105 27 0x408000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 105 28 0x3f0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 105 31 0x3c0000000000000000000))
private theorem set2_09_16_ok : set2_09_16 = true := by decide +kernel

private def set2_09_17 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 105 32 0x30000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 105 49 0x10000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 105 50 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 105 52 0x20000000000000000000))
private theorem set2_09_17_ok : set2_09_17 = true := by decide +kernel

private def set2_09_18 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 105 53 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 105 66 0x400000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 105 67 0x258000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 105 68 0x1a0000000000000000000))
private theorem set2_09_18_ok : set2_09_18 = true := by decide +kernel

private def set2_09_19 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 105 69 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 105 70 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 105 71 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 105 86 0x398000000000000000000))
private theorem set2_09_19_ok : set2_09_19 = true := by decide +kernel

private def set2_09_20 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 105 87 0x60000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 105 88 0x40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 105 89 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 105 90 0x20000000000000000000))
private theorem set2_09_20_ok : set2_09_20 = true := by decide +kernel

private def set2_09_21 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 105 105 0x1260300000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 105 112 0x1e77300000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 105 113 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 105 121 0x180000000000000000000))
private theorem set2_09_21_ok : set2_09_21 = true := by decide +kernel

private def set2_09_22 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 105 128 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 112 0 0x3fffffe000000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 112 1 0x480000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 112 2 0x800000000000000000))
private theorem set2_09_22_ok : set2_09_22 = true := by decide +kernel

private def set2_09_23 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 112 3 0x17e7200000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 112 10 0x1200000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 112 11 0x1fde100000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 112 18 0x1002100000000000000000))
private theorem set2_09_23_ok : set2_09_23 = true := by decide +kernel

private theorem join2_09 : ((((set2_09_00 &&
    (set2_09_01 &&
    set2_09_02)) &&
    (set2_09_03 &&
    (set2_09_04 &&
    set2_09_05))) &&
    ((set2_09_06 &&
    (set2_09_07 &&
    set2_09_08)) &&
    (set2_09_09 &&
    (set2_09_10 &&
    set2_09_11)))) &&
    (((set2_09_12 &&
    (set2_09_13 &&
    set2_09_14)) &&
    (set2_09_15 &&
    (set2_09_16 &&
    set2_09_17))) &&
    ((set2_09_18 &&
    (set2_09_19 &&
    set2_09_20)) &&
    (set2_09_21 &&
    (set2_09_22 &&
    set2_09_23))))) = true := by
  simp only [set2_09_00_ok, set2_09_01_ok, set2_09_02_ok, set2_09_03_ok, set2_09_04_ok, set2_09_05_ok, set2_09_06_ok, set2_09_07_ok, set2_09_08_ok, set2_09_09_ok, set2_09_10_ok, set2_09_11_ok, set2_09_12_ok, set2_09_13_ok, set2_09_14_ok, set2_09_15_ok, set2_09_16_ok, set2_09_17_ok, set2_09_18_ok, set2_09_19_ok, set2_09_20_ok, set2_09_21_ok, set2_09_22_ok, set2_09_23_ok, Bool.and_true]

theorem verified2_09 : sliceCheck 2 matrixRows2 group2_09 = true := by
  rw [← quickCheck_eq]
  have h := join2_09
  simp only [set2_09_00, set2_09_01, set2_09_02, set2_09_03, set2_09_04, set2_09_05, set2_09_06, set2_09_07, set2_09_08, set2_09_09, set2_09_10, set2_09_11, set2_09_12, set2_09_13, set2_09_14, set2_09_15, set2_09_16, set2_09_17, set2_09_18, set2_09_19, set2_09_20, set2_09_21, set2_09_22, set2_09_23, Bool.and_assoc] at h
  simp only [quickCheck, group2_09, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_09
