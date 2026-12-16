import PriceWindow
import PriceData1
import PricePlan1

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set1_02_00 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 3 112 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 4 4 0x800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 4 7 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 4 15 0x400000000000000000))
private theorem set1_02_00_ok : set1_02_00 = true := by decide +kernel

private def set1_02_01 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 5 4 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 5 8 0x400000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 5 9 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 6 4 0x400000000000000000))
private theorem set1_02_01_ok : set1_02_01 = true := by decide +kernel

private def set1_02_02 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 6 7 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 7 5 0x800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 7 6 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 7 8 0x800000000000000000))
private theorem set1_02_02_ok : set1_02_02 = true := by decide +kernel

private def set1_02_03 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 7 9 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 7 15 0x400000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 8 5 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 8 6 0x400000000000000000))
private theorem set1_02_03_ok : set1_02_03 = true := by decide +kernel

private def set1_02_04 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 8 8 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 8 9 0x400000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 9 4 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 9 7 0x400000000000000000))
private theorem set1_02_04_ok : set1_02_04 = true := by decide +kernel

private def set1_02_05 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 10 3 0x1200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 10 10 0x200000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 10 11 0x1800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 10 18 0x1800000000000000000))
private theorem set1_02_05_ok : set1_02_05 = true := by decide +kernel

private def set1_02_06 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 10 19 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 10 26 0x400000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 10 105 0x600000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 10 112 0x200000000000000000))
private theorem set1_02_06_ok : set1_02_06 = true := by decide +kernel

private def set1_02_07 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 11 12 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 12 3 0x800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 12 4 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 12 7 0x400000000000000000))
private theorem set1_02_07_ok : set1_02_07 = true := by decide +kernel

private def set1_02_08 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 12 15 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 15 3 0x800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 15 4 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 15 15 0x400000000000000000))
private theorem set1_02_08_ok : set1_02_08 = true := by decide +kernel

private def set1_02_09 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 16 7 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 17 7 0x400000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 18 3 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 18 12 0x400000000000000000))
private theorem set1_02_09_ok : set1_02_09 = true := by decide +kernel

private def set1_02_10 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 19 15 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 20 4 0x400000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 20 7 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 23 4 0x400000000000000000))
private theorem set1_02_10_ok : set1_02_10 = true := by decide +kernel

private def set1_02_11 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 23 7 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 27 4 0x400000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 27 7 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 27 15 0x400000000000000000))
private theorem set1_02_11_ok : set1_02_11 = true := by decide +kernel

private def set1_02_12 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 66 4 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 66 15 0x400000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 67 7 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 86 7 0x400000000000000000))
private theorem set1_02_12_ok : set1_02_12 = true := by decide +kernel

private def set1_02_13 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 105 0 0x100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 105 2 0x8200000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 105 3 0x1400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 105 10 0x7c00000000000000000))
private theorem set1_02_13_ok : set1_02_13 = true := by decide +kernel

private def set1_02_14 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 105 105 0xa00000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 105 112 0x600000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 106 5 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 106 6 0x800000000000000000))
private theorem set1_02_14_ok : set1_02_14 = true := by decide +kernel

private def set1_02_15 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 106 7 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 106 109 0x400000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 107 107 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 107 108 0x400000000000000000))
private theorem set1_02_15_ok : set1_02_15 = true := by decide +kernel

private def set1_02_16 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 108 106 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 109 4 0x800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 109 7 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 109 105 0x400000000000000000))
private theorem set1_02_16_ok : set1_02_16 = true := by decide +kernel

private def set1_02_17 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 112 0 0x300000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 112 1 0x10000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 112 2 0x20000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 112 3 0xe400000000000000000))
private theorem set1_02_17_ok : set1_02_17 = true := by decide +kernel

private def set1_02_18 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 112 10 0x8400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 112 11 0x4000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 112 105 0xfc00000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 112 112 0x7c00000000000000000))
private theorem set1_02_18_ok : set1_02_18 = true := by decide +kernel

private def set1_02_19 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 113 3 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 113 10 0x800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 113 11 0x3000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 113 18 0x7000000000000000000))
private theorem set1_02_19_ok : set1_02_19 = true := by decide +kernel

private def set1_02_20 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 114 5 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 114 6 0x800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 114 8 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 114 9 0x800000000000000000))
private theorem set1_02_20_ok : set1_02_20 = true := by decide +kernel

private def set1_02_21 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 117 5 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 117 6 0x800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 117 8 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 117 9 0x800000000000000000))
private theorem set1_02_21_ok : set1_02_21 = true := by decide +kernel

private def set1_02_22 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 120 10 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 120 11 0x2000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 120 18 0x3000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 120 19 0x4000000000000000000))
private theorem set1_02_22_ok : set1_02_22 = true := by decide +kernel

private def set1_02_23 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 120 26 0x4000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 121 3 0x1800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 121 11 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 128 3 0x1800000000000000000))
private theorem set1_02_23_ok : set1_02_23 = true := by decide +kernel

private theorem join1_02 : ((((set1_02_00 &&
    (set1_02_01 &&
    set1_02_02)) &&
    (set1_02_03 &&
    (set1_02_04 &&
    set1_02_05))) &&
    ((set1_02_06 &&
    (set1_02_07 &&
    set1_02_08)) &&
    (set1_02_09 &&
    (set1_02_10 &&
    set1_02_11)))) &&
    (((set1_02_12 &&
    (set1_02_13 &&
    set1_02_14)) &&
    (set1_02_15 &&
    (set1_02_16 &&
    set1_02_17))) &&
    ((set1_02_18 &&
    (set1_02_19 &&
    set1_02_20)) &&
    (set1_02_21 &&
    (set1_02_22 &&
    set1_02_23))))) = true := by
  simp only [set1_02_00_ok, set1_02_01_ok, set1_02_02_ok, set1_02_03_ok, set1_02_04_ok, set1_02_05_ok, set1_02_06_ok, set1_02_07_ok, set1_02_08_ok, set1_02_09_ok, set1_02_10_ok, set1_02_11_ok, set1_02_12_ok, set1_02_13_ok, set1_02_14_ok, set1_02_15_ok, set1_02_16_ok, set1_02_17_ok, set1_02_18_ok, set1_02_19_ok, set1_02_20_ok, set1_02_21_ok, set1_02_22_ok, set1_02_23_ok, Bool.and_true]

theorem verified1_02 : sliceCheck 1 matrixRows1 group1_02 = true := by
  rw [← quickCheck_eq]
  have h := join1_02
  simp only [set1_02_00, set1_02_01, set1_02_02, set1_02_03, set1_02_04, set1_02_05, set1_02_06, set1_02_07, set1_02_08, set1_02_09, set1_02_10, set1_02_11, set1_02_12, set1_02_13, set1_02_14, set1_02_15, set1_02_16, set1_02_17, set1_02_18, set1_02_19, set1_02_20, set1_02_21, set1_02_22, set1_02_23, Bool.and_assoc] at h
  simp only [quickCheck, group1_02, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified1_02
