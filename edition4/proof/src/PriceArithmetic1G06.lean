import PriceWindow
import PriceData1
import PricePlan1

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set1_06_00 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 74 19 1 0x100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 19 2 0x200000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 74 19 12 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 19 15 0x1000000000000000000))
private theorem set1_06_00_ok : set1_06_00 = true := by decide +kernel

private def set1_06_01 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 74 19 18 0x3000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 19 112 0x200000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 74 19 120 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 20 4 0x1000000000000000000))
private theorem set1_06_01_ok : set1_06_01 = true := by decide +kernel

private def set1_06_02 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 74 21 7 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 22 7 0x1000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 74 23 4 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 23 7 0x1000000000000000000))
private theorem set1_06_02_ok : set1_06_02 = true := by decide +kernel

private def set1_06_03 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 74 26 2 0x100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 26 3 0x200000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 74 26 10 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 26 18 0x3000000000000000000))
private theorem set1_06_03_ok : set1_06_03 = true := by decide +kernel

private def set1_06_04 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 74 26 105 0x100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 26 113 0x200000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 74 26 120 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 26 121 0x800000000000000000))
private theorem set1_06_04_ok : set1_06_04 = true := by decide +kernel

private def set1_06_05 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 74 26 128 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 27 4 0x1000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 74 27 7 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 27 12 0x1000000000000000000))
private theorem set1_06_05_ok : set1_06_05 = true := by decide +kernel

private def set1_06_06 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 74 27 15 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 66 3 0x1000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 74 66 12 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 66 15 0x1000000000000000000))
private theorem set1_06_06_ok : set1_06_06 = true := by decide +kernel

private def set1_06_07 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 74 105 0 0x1000000001000380000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 105 1 0xc00000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 74 105 2 0x80f000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 105 10 0x1f0000000000000000000))
private theorem set1_06_07_ok : set1_06_07 = true := by decide +kernel

private def set1_06_08 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 74 105 18 0x600000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 105 105 0x13000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 74 105 112 0x13c00000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 112 0 0x1800000001000380000000000000000))
private theorem set1_06_08_ok : set1_06_08 = true := by decide +kernel

private def set1_06_09 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 74 112 1 0x806c00000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 112 2 0x79000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 74 112 10 0x780000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 112 105 0x11000000000000000000))
private theorem set1_06_09_ok : set1_06_09 = true := by decide +kernel

private def set1_06_10 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 74 112 112 0x73c00000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 0 0 0xfffffffff3fffffffc00007ffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 75 0 3 0x7f8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 0 11 0x700000000000000000000))
private theorem set1_06_10_ok : set1_06_10 = true := by decide +kernel

private def set1_06_11 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 0 105 0xffe800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 0 112 0xe6e400000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 1 0 0xc00000000000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 1 112 0x800000000000000000))
private theorem set1_06_11_ok : set1_06_11 = true := by decide +kernel

private def set1_06_12 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 2 0 0x3000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 2 3 0x804000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 2 11 0x8f0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 2 18 0xc00000000000000000000))
private theorem set1_06_12_ok : set1_06_12 = true := by decide +kernel

private def set1_06_13 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 2 19 0x300000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 2 26 0x300000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 2 112 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 3 0 0x380000000000000000))
private theorem set1_06_13_ok : set1_06_13 = true := by decide +kernel

private def set1_06_14 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 3 1 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 3 2 0x1800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 3 3 0x2000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 3 10 0xe000000000000000000))
private theorem set1_06_14_ok : set1_06_14 = true := by decide +kernel

private def set1_06_15 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 3 18 0xf0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 3 105 0x1000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 3 112 0x11000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 10 2 0xc00000000000000000))
private theorem set1_06_15_ok : set1_06_15 = true := by decide +kernel

private def set1_06_16 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 10 3 0x2000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 10 11 0xc000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 10 18 0xe0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 10 105 0x400000000000000000))
private theorem set1_06_16_ok : set1_06_16 = true := by decide +kernel

private def set1_06_17 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 10 112 0x10000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 11 0 0x80000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 11 1 0x300000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 11 3 0x1000000000000000000))
private theorem set1_06_17_ok : set1_06_17 = true := by decide +kernel

private def set1_06_18 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 11 11 0x3000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 11 18 0x1f000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 11 105 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 11 112 0x1300000000000000000))
private theorem set1_06_18_ok : set1_06_18 = true := by decide +kernel

private def set1_06_19 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 18 0 0x80000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 18 2 0x200000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 18 18 0x18000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 18 19 0x4000000000000000000))
private theorem set1_06_19_ok : set1_06_19 = true := by decide +kernel

private def set1_06_20 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 18 105 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 18 112 0x100000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 19 1 0x100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 19 3 0x1000000000000000000))
private theorem set1_06_20_ok : set1_06_20 = true := by decide +kernel

private def set1_06_21 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 19 11 0x3000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 19 18 0x3000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 19 26 0x4000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 19 105 0x1000000000000000000))
private theorem set1_06_21_ok : set1_06_21 = true := by decide +kernel

private def set1_06_22 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 19 112 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 19 113 0x1000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 19 120 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 26 2 0x100000000000000000))
private theorem set1_06_22_ok : set1_06_22 = true := by decide +kernel

private def set1_06_23 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 75 26 12 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 26 15 0x1000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 75 26 20 0x2000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 75 26 23 0x1000000000000000000))
private theorem set1_06_23_ok : set1_06_23 = true := by decide +kernel

private theorem join1_06 : ((((set1_06_00 &&
    (set1_06_01 &&
    set1_06_02)) &&
    (set1_06_03 &&
    (set1_06_04 &&
    set1_06_05))) &&
    ((set1_06_06 &&
    (set1_06_07 &&
    set1_06_08)) &&
    (set1_06_09 &&
    (set1_06_10 &&
    set1_06_11)))) &&
    (((set1_06_12 &&
    (set1_06_13 &&
    set1_06_14)) &&
    (set1_06_15 &&
    (set1_06_16 &&
    set1_06_17))) &&
    ((set1_06_18 &&
    (set1_06_19 &&
    set1_06_20)) &&
    (set1_06_21 &&
    (set1_06_22 &&
    set1_06_23))))) = true := by
  simp only [set1_06_00_ok, set1_06_01_ok, set1_06_02_ok, set1_06_03_ok, set1_06_04_ok, set1_06_05_ok, set1_06_06_ok, set1_06_07_ok, set1_06_08_ok, set1_06_09_ok, set1_06_10_ok, set1_06_11_ok, set1_06_12_ok, set1_06_13_ok, set1_06_14_ok, set1_06_15_ok, set1_06_16_ok, set1_06_17_ok, set1_06_18_ok, set1_06_19_ok, set1_06_20_ok, set1_06_21_ok, set1_06_22_ok, set1_06_23_ok, Bool.and_true]

theorem verified1_06 : sliceCheck 1 matrixRows1 group1_06 = true := by
  rw [← quickCheck_eq]
  have h := join1_06
  simp only [set1_06_00, set1_06_01, set1_06_02, set1_06_03, set1_06_04, set1_06_05, set1_06_06, set1_06_07, set1_06_08, set1_06_09, set1_06_10, set1_06_11, set1_06_12, set1_06_13, set1_06_14, set1_06_15, set1_06_16, set1_06_17, set1_06_18, set1_06_19, set1_06_20, set1_06_21, set1_06_22, set1_06_23, Bool.and_assoc] at h
  simp only [quickCheck, group1_06, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified1_06
