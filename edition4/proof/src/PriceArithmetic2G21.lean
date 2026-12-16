import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_21_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 3 86 0x380000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 3 112 0x6fc000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 3 120 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 10 3 0x7b0000000000000000000))
private theorem set2_21_00_ok : set2_21_00 = true := by decide +kernel

private def set2_21_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 10 11 0x1900000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 10 19 0x808000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 10 26 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 10 27 0x10000000000000000000))
private theorem set2_21_01_ok : set2_21_01 = true := by decide +kernel

private def set2_21_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 10 28 0xa0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 10 31 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 10 66 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 10 67 0x20000000000000000000))
private theorem set2_21_02_ok : set2_21_02 = true := by decide +kernel

private def set2_21_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 10 68 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 10 86 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 10 87 0x300000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 10 113 0x80000000000000000000))
private theorem set2_21_03_ok : set2_21_03 = true := by decide +kernel

private def set2_21_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 11 0 0x2000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 11 3 0x40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 11 11 0x6f0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 11 18 0x1000000000000000000000))
private theorem set2_21_04_ok : set2_21_04 = true := by decide +kernel

private def set2_21_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 11 19 0x7e0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 11 27 0xc40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 11 28 0x300000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 11 31 0x280000000000000000000))
private theorem set2_21_05_ok : set2_21_05 = true := by decide +kernel

private def set2_21_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 11 32 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 11 49 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 11 66 0xc00000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 11 67 0x40000000000000000000))
private theorem set2_21_06_ok : set2_21_06 = true := by decide +kernel

private def set2_21_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 11 69 0x380000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 11 86 0xc0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 11 88 0x300000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 11 112 0x67c000000000000000000))
private theorem set2_21_07_ok : set2_21_07 = true := by decide +kernel

private def set2_21_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 11 120 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 18 1 0x2000000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 18 3 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 18 11 0x670000000000000000000))
private theorem set2_21_08_ok : set2_21_08 = true := by decide +kernel

private def set2_21_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 18 19 0x16e0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 18 28 0xd40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 18 31 0x840000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 18 32 0x280000000000000000000))
private theorem set2_21_09_ok : set2_21_09 = true := by decide +kernel

private def set2_21_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 18 49 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 18 67 0x40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 18 69 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 18 86 0x40000000000000000000))
private theorem set2_21_10_ok : set2_21_10 = true := by decide +kernel

private def set2_21_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 18 87 0x480000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 18 88 0x680000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 18 112 0x202c000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 18 113 0x440000000000000000000))
private theorem set2_21_11_ok : set2_21_11 = true := by decide +kernel

private def set2_21_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 18 120 0x5c0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 19 11 0x80000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 19 19 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 19 26 0x1000000000000000000000))
private theorem set2_21_12_ok : set2_21_12 = true := by decide +kernel

private def set2_21_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 19 28 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 19 31 0x400000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 19 32 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 19 49 0x300000000000000000000))
private theorem set2_21_13_ok : set2_21_13 = true := by decide +kernel

private def set2_21_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 19 66 0x800000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 19 67 0x400000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 19 69 0x300000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 19 88 0x100000000000000000000))
private theorem set2_21_14_ok : set2_21_14 = true := by decide +kernel

private def set2_21_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 19 112 0x210000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 26 12 0x80000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 26 15 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 26 20 0x100000000000000000000))
private theorem set2_21_15_ok : set2_21_15 = true := by decide +kernel

private def set2_21_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 26 23 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 26 26 0x1000000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 26 28 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 26 31 0x400000000000000000000))
private theorem set2_21_16_ok : set2_21_16 = true := by decide +kernel

private def set2_21_17 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 26 32 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 26 50 0x300000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 26 51 0x300000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 26 67 0x800000000000000000000))
private theorem set2_21_17_ok : set2_21_17 = true := by decide +kernel

private def set2_21_18 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 26 69 0x300000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 26 86 0x800000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 26 88 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 26 113 0x200000000000000000000))
private theorem set2_21_18_ok : set2_21_18 = true := by decide +kernel

private def set2_21_19 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 26 120 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 27 67 0x400000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 27 112 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 66 67 0x400000000000000000000))
private theorem set2_21_19_ok : set2_21_19 = true := by decide +kernel

private def set2_21_20 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 66 112 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 105 0 0x2000000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 105 3 0x7f8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 105 10 0x1006000000000000000000))
private theorem set2_21_20_ok : set2_21_20 = true := by decide +kernel

private def set2_21_21 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 105 11 0xff8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 105 18 0x818000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 105 19 0x7e0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 105 26 0x460000000000000000000))
private theorem set2_21_21_ok : set2_21_21 = true := by decide +kernel

private def set2_21_22 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 105 27 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 105 28 0x200000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 105 31 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 105 67 0x380000000000000000000))
private theorem set2_21_22_ok : set2_21_22 = true := by decide +kernel

private def set2_21_23 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 105 86 0x380000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 105 105 0x3f8000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 105 112 0xffe000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 112 0 0x2000000000000000000000))
private theorem set2_21_23_ok : set2_21_23 = true := by decide +kernel

private theorem join2_21 : ((((set2_21_00 &&
    (set2_21_01 &&
    set2_21_02)) &&
    (set2_21_03 &&
    (set2_21_04 &&
    set2_21_05))) &&
    ((set2_21_06 &&
    (set2_21_07 &&
    set2_21_08)) &&
    (set2_21_09 &&
    (set2_21_10 &&
    set2_21_11)))) &&
    (((set2_21_12 &&
    (set2_21_13 &&
    set2_21_14)) &&
    (set2_21_15 &&
    (set2_21_16 &&
    set2_21_17))) &&
    ((set2_21_18 &&
    (set2_21_19 &&
    set2_21_20)) &&
    (set2_21_21 &&
    (set2_21_22 &&
    set2_21_23))))) = true := by
  simp only [set2_21_00_ok, set2_21_01_ok, set2_21_02_ok, set2_21_03_ok, set2_21_04_ok, set2_21_05_ok, set2_21_06_ok, set2_21_07_ok, set2_21_08_ok, set2_21_09_ok, set2_21_10_ok, set2_21_11_ok, set2_21_12_ok, set2_21_13_ok, set2_21_14_ok, set2_21_15_ok, set2_21_16_ok, set2_21_17_ok, set2_21_18_ok, set2_21_19_ok, set2_21_20_ok, set2_21_21_ok, set2_21_22_ok, set2_21_23_ok, Bool.and_true]

theorem verified2_21 : sliceCheck 2 matrixRows2 group2_21 = true := by
  rw [← quickCheck_eq]
  have h := join2_21
  simp only [set2_21_00, set2_21_01, set2_21_02, set2_21_03, set2_21_04, set2_21_05, set2_21_06, set2_21_07, set2_21_08, set2_21_09, set2_21_10, set2_21_11, set2_21_12, set2_21_13, set2_21_14, set2_21_15, set2_21_16, set2_21_17, set2_21_18, set2_21_19, set2_21_20, set2_21_21, set2_21_22, set2_21_23, Bool.and_assoc] at h
  simp only [quickCheck, group2_21, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_21
