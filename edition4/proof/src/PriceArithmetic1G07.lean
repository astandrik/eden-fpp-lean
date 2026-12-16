import PriceWindow
import PriceData1
import PricePlan1

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set1_07_00 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 26 27 0x6000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 26 66 0x5000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 26 105 0x100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 26 113 0x200000000000000000))
private theorem set1_07_00_ok : set1_07_00 = true := by decide +kernel

private def set1_07_01 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 26 120 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 27 3 0x1000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 27 11 0x2000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 27 20 0x1000000000000000000))
private theorem set1_07_01_ok : set1_07_01 = true := by decide +kernel

private def set1_07_02 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 27 23 0x2000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 27 27 0x1000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 27 66 0x2000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 27 121 0x1000000000000000000))
private theorem set1_07_02_ok : set1_07_02 = true := by decide +kernel

private def set1_07_03 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 27 128 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 28 113 0x1000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 29 105 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 30 105 0x1000000000000000000))
private theorem set1_07_03_ok : set1_07_03 = true := by decide +kernel

private def set1_07_04 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 31 105 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 31 113 0x1000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 66 3 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 66 11 0x2000000000000000000))
private theorem set1_07_04_ok : set1_07_04 = true := by decide +kernel

private def set1_07_05 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 66 21 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 66 29 0x1000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 66 32 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 66 121 0x1000000000000000000))
private theorem set1_07_05_ok : set1_07_05 = true := by decide +kernel

private def set1_07_06 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 66 128 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 67 22 0x1000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 67 23 0x2000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 67 30 0x1000000000000000000))
private theorem set1_07_06_ok : set1_07_06 = true := by decide +kernel

private def set1_07_07 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 67 49 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 67 66 0x2000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 67 105 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 67 113 0x1000000000000000000))
private theorem set1_07_07_ok : set1_07_07 = true := by decide +kernel

private def set1_07_08 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 86 22 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 86 23 0x2000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 86 67 0x2000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 86 86 0x2000000000000000000))
private theorem set1_07_08_ok : set1_07_08 = true := by decide +kernel

private def set1_07_09 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 86 106 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 86 109 0x1000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 86 113 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 87 30 0x1000000000000000000))
private theorem set1_07_09_ok : set1_07_09 = true := by decide +kernel

private def set1_07_10 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 87 49 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 88 30 0x1000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 88 49 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 105 0 0x3000080000000000000000))
private theorem set1_07_10_ok : set1_07_10 = true := by decide +kernel

private def set1_07_11 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 105 1 0x700000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 105 2 0x800800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 105 3 0x7000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 105 10 0xff000000000000000000))
private theorem set1_07_11_ok : set1_07_11 = true := by decide +kernel

private def set1_07_12 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 105 18 0x700000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 105 105 0x1000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 105 112 0x190300000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 105 113 0x1000000000000000000))
private theorem set1_07_12_ok : set1_07_12 = true := by decide +kernel

private def set1_07_13 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 105 120 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 112 0 0xc00000003000080000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 112 1 0x600000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 112 2 0x800900000000000000000))
private theorem set1_07_13_ok : set1_07_13 = true := by decide +kernel

private def set1_07_14 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 112 3 0x7000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 112 10 0xf8000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 112 11 0x7000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 112 18 0x705000000000000000000))
private theorem set1_07_14_ok : set1_07_14 = true := by decide +kernel

private def set1_07_15 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 112 19 0x2000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 112 26 0x2000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 112 105 0x100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 112 112 0x190b00000000000000000))
private theorem set1_07_15_ok : set1_07_15 = true := by decide +kernel

private def set1_07_16 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 113 105 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 113 113 0x1000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 113 120 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 120 105 0x1000000000000000000))
private theorem set1_07_16_ok : set1_07_16 = true := by decide +kernel

private def set1_07_17 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 120 121 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 120 128 0x1000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 121 113 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 128 113 0x1000000000000000000))
private theorem set1_07_17_ok : set1_07_17 = true := by decide +kernel

private def set1_07_18 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 76 0 0 0xfffffffffff000000000007ffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 76 0 3 0xf18000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 76 0 105 0xffe800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 0 112 0x80ec00000000000000000))
private theorem set1_07_18_ok : set1_07_18 = true := by decide +kernel

private def set1_07_19 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 76 1 0 0xffffff0000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 1 2 0x800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 76 1 3 0xa4000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 1 11 0x600000000000000000000))
private theorem set1_07_19_ok : set1_07_19 = true := by decide +kernel

private def set1_07_20 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 76 1 112 0x20000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 2 0 0xe000000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 76 2 1 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 2 3 0x41000000000000000000))
private theorem set1_07_20_ok : set1_07_20 = true := by decide +kernel

private def set1_07_21 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 76 2 11 0x9f0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 2 19 0x7c0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 76 2 26 0x5c0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 2 112 0x1650000000000000000000))
private theorem set1_07_21_ok : set1_07_21 = true := by decide +kernel

private def set1_07_22 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 76 3 0 0x80000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 3 1 0x1000300000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 76 3 3 0x2000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 3 10 0xb000000000000000000))
private theorem set1_07_22_ok : set1_07_22 = true := by decide +kernel

private def set1_07_23 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 76 3 11 0x4000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 3 18 0x834000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 76 3 26 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 3 105 0x1000000000000000000))
private theorem set1_07_23_ok : set1_07_23 = true := by decide +kernel

private theorem join1_07 : ((((set1_07_00 &&
    (set1_07_01 &&
    set1_07_02)) &&
    (set1_07_03 &&
    (set1_07_04 &&
    set1_07_05))) &&
    ((set1_07_06 &&
    (set1_07_07 &&
    set1_07_08)) &&
    (set1_07_09 &&
    (set1_07_10 &&
    set1_07_11)))) &&
    (((set1_07_12 &&
    (set1_07_13 &&
    set1_07_14)) &&
    (set1_07_15 &&
    (set1_07_16 &&
    set1_07_17))) &&
    ((set1_07_18 &&
    (set1_07_19 &&
    set1_07_20)) &&
    (set1_07_21 &&
    (set1_07_22 &&
    set1_07_23))))) = true := by
  simp only [set1_07_00_ok, set1_07_01_ok, set1_07_02_ok, set1_07_03_ok, set1_07_04_ok, set1_07_05_ok, set1_07_06_ok, set1_07_07_ok, set1_07_08_ok, set1_07_09_ok, set1_07_10_ok, set1_07_11_ok, set1_07_12_ok, set1_07_13_ok, set1_07_14_ok, set1_07_15_ok, set1_07_16_ok, set1_07_17_ok, set1_07_18_ok, set1_07_19_ok, set1_07_20_ok, set1_07_21_ok, set1_07_22_ok, set1_07_23_ok, Bool.and_true]

theorem verified1_07 : sliceCheck 1 matrixRows1 group1_07 = true := by
  rw [← quickCheck_eq]
  have h := join1_07
  simp only [set1_07_00, set1_07_01, set1_07_02, set1_07_03, set1_07_04, set1_07_05, set1_07_06, set1_07_07, set1_07_08, set1_07_09, set1_07_10, set1_07_11, set1_07_12, set1_07_13, set1_07_14, set1_07_15, set1_07_16, set1_07_17, set1_07_18, set1_07_19, set1_07_20, set1_07_21, set1_07_22, set1_07_23, Bool.and_assoc] at h
  simp only [quickCheck, group1_07, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified1_07
