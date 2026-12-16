import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_23_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 3 3 0x7f0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 3 10 0x1000000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 3 11 0xff0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 3 18 0xc000000000000000000))
private theorem set3_23_00_ok : set3_23_00 = true := by decide +kernel

private def set3_23_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 3 19 0xfe0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 3 26 0xc10000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 3 27 0x60000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 3 28 0x380000000000000000000))
private theorem set3_23_01_ok : set3_23_01 = true := by decide +kernel

private def set3_23_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 3 31 0x380000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 3 66 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 3 67 0x240000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 3 69 0x180000000000000000000))
private theorem set3_23_02_ok : set3_23_02 = true := by decide +kernel

private def set3_23_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 3 86 0x3c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 3 105 0x200000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 3 112 0x6fc000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 3 120 0x100000000000000000000))
private theorem set3_23_03_ok : set3_23_03 = true := by decide +kernel

private def set3_23_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 10 3 0x790000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 10 11 0x1800000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 10 18 0x4000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 10 19 0x808000000000000000000))
private theorem set3_23_04_ok : set3_23_04 = true := by decide +kernel

private def set3_23_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 10 26 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 10 27 0x10000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 10 28 0xa0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 10 66 0x10000000000000000000))
private theorem set3_23_05_ok : set3_23_05 = true := by decide +kernel

private def set3_23_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 10 68 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 10 86 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 10 87 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 10 105 0x200000000000000000000))
private theorem set3_23_06_ok : set3_23_06 = true := by decide +kernel

private def set3_23_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 10 113 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 11 0 0x2000000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 11 3 0x60000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 11 11 0x7f0000000000000000000))
private theorem set3_23_07_ok : set3_23_07 = true := by decide +kernel

private def set3_23_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 11 18 0x1000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 11 19 0x7e0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 11 27 0xc40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 11 28 0x300000000000000000000))
private theorem set3_23_08_ok : set3_23_08 = true := by decide +kernel

private def set3_23_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 11 31 0x2a0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 11 32 0x100000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 11 49 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 11 66 0xc00000000000000000000))
private theorem set3_23_09_ok : set3_23_09 = true := by decide +kernel

private def set3_23_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 11 67 0x60000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 11 69 0x380000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 11 86 0xc0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 11 88 0x300000000000000000000))
private theorem set3_23_10_ok : set3_23_10 = true := by decide +kernel

private def set3_23_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 11 112 0x67c000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 11 120 0x180000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 18 1 0x2000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 18 3 0x20000000000000000000))
private theorem set3_23_11_ok : set3_23_11 = true := by decide +kernel

private def set3_23_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 18 11 0x770000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 18 19 0x14c0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 18 28 0xd40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 18 31 0x860000000000000000000))
private theorem set3_23_12_ok : set3_23_12 = true := by decide +kernel

private def set3_23_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 18 32 0x280000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 18 49 0x80000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 18 67 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 18 69 0x80000000000000000000))
private theorem set3_23_13_ok : set3_23_13 = true := by decide +kernel

private def set3_23_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 18 87 0x4c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 18 88 0x4c0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 18 112 0x200c000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 18 113 0x440000000000000000000))
private theorem set3_23_14_ok : set3_23_14 = true := by decide +kernel

private def set3_23_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 18 120 0x5c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 19 3 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 19 11 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 19 19 0x320000000000000000000))
private theorem set3_23_15_ok : set3_23_15 = true := by decide +kernel

private def set3_23_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 19 26 0x1000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 19 28 0x200000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 19 31 0x400000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 19 32 0x100000000000000000000))
private theorem set3_23_16_ok : set3_23_16 = true := by decide +kernel

private def set3_23_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 19 49 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 19 66 0x800000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 19 67 0x440000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 19 69 0x300000000000000000000))
private theorem set3_23_17_ok : set3_23_17 = true := by decide +kernel

private def set3_23_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 19 88 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 19 112 0x230000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 26 3 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 26 12 0x80000000000000000000))
private theorem set3_23_18_ok : set3_23_18 = true := by decide +kernel

private def set3_23_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 26 15 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 26 19 0x220000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 26 20 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 26 23 0x100000000000000000000))
private theorem set3_23_19_ok : set3_23_19 = true := by decide +kernel

private def set3_23_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 26 26 0x1000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 26 28 0x200000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 26 32 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 26 50 0x300000000000000000000))
private theorem set3_23_20_ok : set3_23_20 = true := by decide +kernel

private def set3_23_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 26 51 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 26 67 0x840000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 26 69 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 26 86 0x800000000000000000000))
private theorem set3_23_21_ok : set3_23_21 = true := by decide +kernel

private def set3_23_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 26 88 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 26 112 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 26 113 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 26 120 0x200000000000000000000))
private theorem set3_23_22_ok : set3_23_22 = true := by decide +kernel

private def set3_23_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 86 27 31 0x400000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 27 67 0x400000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 86 27 112 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 86 66 31 0x400000000000000000000))
private theorem set3_23_23_ok : set3_23_23 = true := by decide +kernel

private theorem join3_23 : ((((set3_23_00 &&
    (set3_23_01 &&
    set3_23_02)) &&
    (set3_23_03 &&
    (set3_23_04 &&
    set3_23_05))) &&
    ((set3_23_06 &&
    (set3_23_07 &&
    set3_23_08)) &&
    (set3_23_09 &&
    (set3_23_10 &&
    set3_23_11)))) &&
    (((set3_23_12 &&
    (set3_23_13 &&
    set3_23_14)) &&
    (set3_23_15 &&
    (set3_23_16 &&
    set3_23_17))) &&
    ((set3_23_18 &&
    (set3_23_19 &&
    set3_23_20)) &&
    (set3_23_21 &&
    (set3_23_22 &&
    set3_23_23))))) = true := by
  simp only [set3_23_00_ok, set3_23_01_ok, set3_23_02_ok, set3_23_03_ok, set3_23_04_ok, set3_23_05_ok, set3_23_06_ok, set3_23_07_ok, set3_23_08_ok, set3_23_09_ok, set3_23_10_ok, set3_23_11_ok, set3_23_12_ok, set3_23_13_ok, set3_23_14_ok, set3_23_15_ok, set3_23_16_ok, set3_23_17_ok, set3_23_18_ok, set3_23_19_ok, set3_23_20_ok, set3_23_21_ok, set3_23_22_ok, set3_23_23_ok, Bool.and_true]

theorem verified3_23 : sliceCheck 3 matrixRows3 group3_23 = true := by
  rw [← quickCheck_eq]
  have h := join3_23
  simp only [set3_23_00, set3_23_01, set3_23_02, set3_23_03, set3_23_04, set3_23_05, set3_23_06, set3_23_07, set3_23_08, set3_23_09, set3_23_10, set3_23_11, set3_23_12, set3_23_13, set3_23_14, set3_23_15, set3_23_16, set3_23_17, set3_23_18, set3_23_19, set3_23_20, set3_23_21, set3_23_22, set3_23_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_23, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_23
