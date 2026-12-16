import PriceWindow
import PriceData1
import PricePlan1

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set1_03_00 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 128 11 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 0 0 0xffffffffbfffffffff800007fffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 71 0 1 0x400000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 0 2 0x4000000000000000000000000000000))
private theorem set1_03_00_ok : set1_03_00 = true := by decide +kernel

private def set1_03_01 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 71 0 3 0x3c0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 0 10 0x3c0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 71 0 105 0x40000000003e0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 0 112 0x40000000007f0000000000000000000))
private theorem set1_03_01_ok : set1_03_01 = true := by decide +kernel

private def set1_03_02 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 71 1 0 0x8000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 1 2 0x38000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 71 1 105 0x1e000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 1 112 0xf800000000000000000))
private theorem set1_03_02_ok : set1_03_02 = true := by decide +kernel

private def set1_03_03 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 71 2 0 0x70000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 2 2 0x6000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 71 2 3 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 2 10 0x1800000000000000000))
private theorem set1_03_03_ok : set1_03_03 = true := by decide +kernel

private def set1_03_04 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 71 2 105 0x1800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 2 112 0x80000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 71 3 0 0x100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 3 1 0x80000000000000000))
private theorem set1_03_04_ok : set1_03_04 = true := by decide +kernel

private def set1_03_05 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 71 3 3 0xe00000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 3 10 0x600000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 71 3 113 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 3 120 0x200000000000000000))
private theorem set1_03_05_ok : set1_03_05 = true := by decide +kernel

private def set1_03_06 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 71 3 121 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 3 128 0x400000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 71 4 105 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 4 114 0x400000000000000000))
private theorem set1_03_06_ok : set1_03_06 = true := by decide +kernel

private def set1_03_07 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 71 4 117 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 5 105 0x400000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 71 6 107 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 6 108 0x400000000000000000))
private theorem set1_03_07_ok : set1_03_07 = true := by decide +kernel

private def set1_03_08 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 71 6 109 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 7 113 0x400000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 71 8 105 0x600000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 9 105 0x600000000000000000))
private theorem set1_03_08_ok : set1_03_08 = true := by decide +kernel

private def set1_03_09 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 71 10 2 0x80000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 10 3 0x900000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 71 10 10 0x100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 10 105 0x80000000000000000))
private theorem set1_03_09_ok : set1_03_09 = true := by decide +kernel

private def set1_03_10 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 71 10 112 0x100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 11 3 0x400000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 71 11 10 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 11 11 0x200000000000000000))
private theorem set1_03_10_ok : set1_03_10 = true := by decide +kernel

private def set1_03_11 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 71 11 18 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 11 105 0x500000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 71 11 113 0x600000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 11 120 0x600000000000000000))
private theorem set1_03_11_ok : set1_03_11 = true := by decide +kernel

private def set1_03_12 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 71 13 3 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 13 105 0x200000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 71 14 3 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 14 105 0x200000000000000000))
private theorem set1_03_12_ok : set1_03_12 = true := by decide +kernel

private def set1_03_13 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 71 15 3 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 16 105 0x200000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 71 17 106 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 17 109 0x200000000000000000))
private theorem set1_03_13_ok : set1_03_13 = true := by decide +kernel

private def set1_03_14 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 71 18 3 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 18 10 0x400000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 71 18 11 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 18 18 0x200000000000000000))
private theorem set1_03_14_ok : set1_03_14 = true := by decide +kernel

private def set1_03_15 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 71 18 105 0x500000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 18 112 0x400000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 71 18 113 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 18 120 0x200000000000000000))
private theorem set1_03_15_ok : set1_03_15 = true := by decide +kernel

private def set1_03_16 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 71 20 105 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 21 4 0x200000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 71 21 7 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 22 4 0x200000000000000000))
private theorem set1_03_16_ok : set1_03_16 = true := by decide +kernel

private def set1_03_17 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 71 22 8 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 22 9 0x200000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 71 23 3 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 23 105 0x200000000000000000))
private theorem set1_03_17_ok : set1_03_17 = true := by decide +kernel

private def set1_03_18 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 71 29 4 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 29 7 0x200000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 71 29 105 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 30 5 0x200000000000000000))
private theorem set1_03_18_ok : set1_03_18 = true := by decide +kernel

private def set1_03_19 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 71 30 6 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 30 8 0x200000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 71 30 9 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 30 107 0x200000000000000000))
private theorem set1_03_19_ok : set1_03_19 = true := by decide +kernel

private def set1_03_20 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 71 30 108 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 30 109 0x200000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 71 32 4 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 32 7 0x200000000000000000))
private theorem set1_03_20_ok : set1_03_20 = true := by decide +kernel

private def set1_03_21 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 71 32 105 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 49 5 0x200000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 71 49 6 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 49 8 0x200000000000000000))
private theorem set1_03_21_ok : set1_03_21 = true := by decide +kernel

private def set1_03_22 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 71 49 9 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 49 106 0x200000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 71 49 109 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 66 3 0x200000000000000000))
private theorem set1_03_22_ok : set1_03_22 = true := by decide +kernel

private def set1_03_23 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 71 66 105 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 105 0 0x7f0000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 71 105 1 0x1800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 105 2 0x6000000000000000000))
private theorem set1_03_23_ok : set1_03_23 = true := by decide +kernel

private theorem join1_03 : ((((set1_03_00 &&
    (set1_03_01 &&
    set1_03_02)) &&
    (set1_03_03 &&
    (set1_03_04 &&
    set1_03_05))) &&
    ((set1_03_06 &&
    (set1_03_07 &&
    set1_03_08)) &&
    (set1_03_09 &&
    (set1_03_10 &&
    set1_03_11)))) &&
    (((set1_03_12 &&
    (set1_03_13 &&
    set1_03_14)) &&
    (set1_03_15 &&
    (set1_03_16 &&
    set1_03_17))) &&
    ((set1_03_18 &&
    (set1_03_19 &&
    set1_03_20)) &&
    (set1_03_21 &&
    (set1_03_22 &&
    set1_03_23))))) = true := by
  simp only [set1_03_00_ok, set1_03_01_ok, set1_03_02_ok, set1_03_03_ok, set1_03_04_ok, set1_03_05_ok, set1_03_06_ok, set1_03_07_ok, set1_03_08_ok, set1_03_09_ok, set1_03_10_ok, set1_03_11_ok, set1_03_12_ok, set1_03_13_ok, set1_03_14_ok, set1_03_15_ok, set1_03_16_ok, set1_03_17_ok, set1_03_18_ok, set1_03_19_ok, set1_03_20_ok, set1_03_21_ok, set1_03_22_ok, set1_03_23_ok, Bool.and_true]

theorem verified1_03 : sliceCheck 1 matrixRows1 group1_03 = true := by
  rw [← quickCheck_eq]
  have h := join1_03
  simp only [set1_03_00, set1_03_01, set1_03_02, set1_03_03, set1_03_04, set1_03_05, set1_03_06, set1_03_07, set1_03_08, set1_03_09, set1_03_10, set1_03_11, set1_03_12, set1_03_13, set1_03_14, set1_03_15, set1_03_16, set1_03_17, set1_03_18, set1_03_19, set1_03_20, set1_03_21, set1_03_22, set1_03_23, Bool.and_assoc] at h
  simp only [quickCheck, group1_03, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified1_03
