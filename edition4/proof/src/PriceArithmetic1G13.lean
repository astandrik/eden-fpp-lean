import PriceWindow
import PriceData1
import PricePlan1

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set1_13_00 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 18 28 0xe40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 18 31 0xc00000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 18 66 0x810000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 18 67 0x400000000000000000000))
private theorem set1_13_00_ok : set1_13_00 = true := by decide +kernel

private def set1_13_01 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 18 68 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 18 69 0x100000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 18 87 0x380000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 18 88 0x380000000000000000000))
private theorem set1_13_01_ok : set1_13_01 = true := by decide +kernel

private def set1_13_02 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 18 105 0x2000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 18 112 0x2000000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 18 113 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 18 120 0x200000000000000000000))
private theorem set1_13_02_ok : set1_13_02 = true := by decide +kernel

private def set1_13_03 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 19 3 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 19 11 0x80000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 19 19 0x300000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 19 27 0x20000000000000000000))
private theorem set1_13_03_ok : set1_13_03 = true := by decide +kernel

private def set1_13_04 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 19 28 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 19 31 0x3c0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 19 66 0x60000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 19 67 0x200000000000000000000))
private theorem set1_13_04_ok : set1_13_04 = true := by decide +kernel

private def set1_13_05 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 19 69 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 19 86 0x400000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 19 105 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 19 112 0x40000000000000000000))
private theorem set1_13_05_ok : set1_13_05 = true := by decide +kernel

private def set1_13_06 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 19 120 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 26 19 0x200000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 26 28 0x20000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 26 32 0x300000000000000000000))
private theorem set1_13_06_ok : set1_13_06 = true := by decide +kernel

private def set1_13_07 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 26 49 0x300000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 26 68 0x200000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 26 69 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 26 86 0x400000000000000000000))
private theorem set1_13_07_ok : set1_13_07 = true := by decide +kernel

private def set1_13_08 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 26 113 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 26 120 0x40000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 26 121 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 26 128 0x100000000000000000000))
private theorem set1_13_08_ok : set1_13_08 = true := by decide +kernel

private def set1_13_09 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 27 3 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 27 11 0x80000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 27 19 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 27 28 0x100000000000000000000))
private theorem set1_13_09_ok : set1_13_09 = true := by decide +kernel

private def set1_13_10 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 27 31 0xc0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 27 67 0x60000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 27 69 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 27 86 0x60000000000000000000))
private theorem set1_13_10_ok : set1_13_10 = true := by decide +kernel

private def set1_13_11 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 27 105 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 28 31 0x20000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 28 120 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 31 31 0x20000000000000000000))
private theorem set1_13_11_ok : set1_13_11 = true := by decide +kernel

private def set1_13_12 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 31 120 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 66 12 0x80000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 66 15 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 66 19 0x100000000000000000000))
private theorem set1_13_12_ok : set1_13_12 = true := by decide +kernel

private def set1_13_13 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 66 31 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 66 32 0x80000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 66 49 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 66 67 0x60000000000000000000))
private theorem set1_13_13_ok : set1_13_13 = true := by decide +kernel

private def set1_13_14 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 66 69 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 66 86 0x20000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 66 87 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 66 88 0x40000000000000000000))
private theorem set1_13_14_ok : set1_13_14 = true := by decide +kernel

private def set1_13_15 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 67 3 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 67 28 0x100000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 67 32 0x20000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 67 49 0x20000000000000000000))
private theorem set1_13_15_ok : set1_13_15 = true := by decide +kernel

private def set1_13_16 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 67 121 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 67 128 0x80000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 68 105 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 69 105 0x40000000000000000000))
private theorem set1_13_16_ok : set1_13_16 = true := by decide +kernel

private def set1_13_17 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 86 3 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 86 28 0x100000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 86 31 0x20000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 86 105 0x40000000000000000000))
private theorem set1_13_17_ok : set1_13_17 = true := by decide +kernel

private def set1_13_18 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 86 120 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 105 0 0x1fffe000c00000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 105 1 0x2200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 105 2 0x5000000000000000000))
private theorem set1_13_18_ok : set1_13_18 = true := by decide +kernel

private def set1_13_19 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 105 3 0x1ff8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 105 10 0x1008000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 105 11 0xff0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 105 18 0x870000000000000000000))
private theorem set1_13_19_ok : set1_13_19 = true := by decide +kernel

private def set1_13_20 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 105 19 0x780000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 105 26 0x400000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 105 27 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 105 28 0x300000000000000000000))
private theorem set1_13_20_ok : set1_13_20 = true := by decide +kernel

private def set1_13_21 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 105 31 0x300000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 105 66 0x80000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 105 67 0x300000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 105 86 0x300000000000000000000))
private theorem set1_13_21_ok : set1_13_21 = true := by decide +kernel

private def set1_13_22 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 105 105 0x3f0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 105 112 0xeff000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 105 113 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 105 120 0x100000000000000000000))
private theorem set1_13_22_ok : set1_13_22 = true := by decide +kernel

private def set1_13_23 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 80 112 0 0x3fffe000400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 112 1 0xa00000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 80 112 2 0x3000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 80 112 3 0x1ffc000000000000000000))
private theorem set1_13_23_ok : set1_13_23 = true := by decide +kernel

private theorem join1_13 : ((((set1_13_00 &&
    (set1_13_01 &&
    set1_13_02)) &&
    (set1_13_03 &&
    (set1_13_04 &&
    set1_13_05))) &&
    ((set1_13_06 &&
    (set1_13_07 &&
    set1_13_08)) &&
    (set1_13_09 &&
    (set1_13_10 &&
    set1_13_11)))) &&
    (((set1_13_12 &&
    (set1_13_13 &&
    set1_13_14)) &&
    (set1_13_15 &&
    (set1_13_16 &&
    set1_13_17))) &&
    ((set1_13_18 &&
    (set1_13_19 &&
    set1_13_20)) &&
    (set1_13_21 &&
    (set1_13_22 &&
    set1_13_23))))) = true := by
  simp only [set1_13_00_ok, set1_13_01_ok, set1_13_02_ok, set1_13_03_ok, set1_13_04_ok, set1_13_05_ok, set1_13_06_ok, set1_13_07_ok, set1_13_08_ok, set1_13_09_ok, set1_13_10_ok, set1_13_11_ok, set1_13_12_ok, set1_13_13_ok, set1_13_14_ok, set1_13_15_ok, set1_13_16_ok, set1_13_17_ok, set1_13_18_ok, set1_13_19_ok, set1_13_20_ok, set1_13_21_ok, set1_13_22_ok, set1_13_23_ok, Bool.and_true]

theorem verified1_13 : sliceCheck 1 matrixRows1 group1_13 = true := by
  rw [← quickCheck_eq]
  have h := join1_13
  simp only [set1_13_00, set1_13_01, set1_13_02, set1_13_03, set1_13_04, set1_13_05, set1_13_06, set1_13_07, set1_13_08, set1_13_09, set1_13_10, set1_13_11, set1_13_12, set1_13_13, set1_13_14, set1_13_15, set1_13_16, set1_13_17, set1_13_18, set1_13_19, set1_13_20, set1_13_21, set1_13_22, set1_13_23, Bool.and_assoc] at h
  simp only [quickCheck, group1_13, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified1_13
