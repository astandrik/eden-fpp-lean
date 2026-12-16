import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_18_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 18 15 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 18 18 0x2000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 18 19 0xc3c000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 18 20 0x100000000000000000000))
private theorem set2_18_00_ok : set2_18_00 = true := by decide +kernel

private def set2_18_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 18 23 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 18 27 0x1000000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 18 28 0x860000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 18 31 0xc00000000000000000000))
private theorem set2_18_01_ok : set2_18_01 = true := by decide +kernel

private def set2_18_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 18 32 0x2c0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 18 49 0xc0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 18 50 0x300000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 18 51 0x300000000000000000000))
private theorem set2_18_02_ok : set2_18_02 = true := by decide +kernel

private def set2_18_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 18 66 0x1000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 18 67 0x800000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 18 68 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 18 69 0x220000000000000000000))
private theorem set2_18_03_ok : set2_18_03 = true := by decide +kernel

private def set2_18_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 18 86 0x800000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 18 87 0x4c0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 18 88 0x480000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 18 105 0x2000000000000000000000))
private theorem set2_18_04_ok : set2_18_04 = true := by decide +kernel

private def set2_18_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 18 112 0x2037800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 18 113 0x200000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 18 120 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 18 121 0x100000000000000000000))
private theorem set2_18_05_ok : set2_18_05 = true := by decide +kernel

private def set2_18_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 18 128 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 19 2 0x2000000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 19 19 0x280000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 19 26 0xc000000000000000000))
private theorem set2_18_06_ok : set2_18_06 = true := by decide +kernel

private def set2_18_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 19 27 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 19 28 0x200000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 19 29 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 19 30 0x100000000000000000000))
private theorem set2_18_07_ok : set2_18_07 = true := by decide +kernel

private def set2_18_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 19 32 0x120000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 19 49 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 19 66 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 19 67 0x440000000000000000000))
private theorem set2_18_08_ok : set2_18_08 = true := by decide +kernel

private def set2_18_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 19 69 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 19 86 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 19 88 0x340000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 19 105 0x40000000000000000000))
private theorem set2_18_09_ok : set2_18_09 = true := by decide +kernel

private def set2_18_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 19 120 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 26 19 0x280000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 26 26 0xc000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 26 27 0x10000000000000000000))
private theorem set2_18_10_ok : set2_18_10 = true := by decide +kernel

private def set2_18_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 26 28 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 26 29 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 26 30 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 26 32 0x20000000000000000000))
private theorem set2_18_11_ok : set2_18_11 = true := by decide +kernel

private def set2_18_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 26 33 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 26 34 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 26 49 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 26 66 0x10000000000000000000))
private theorem set2_18_12_ok : set2_18_12 = true := by decide +kernel

private def set2_18_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 26 67 0x440000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 26 69 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 26 86 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 26 88 0x340000000000000000000))
private theorem set2_18_13_ok : set2_18_13 = true := by decide +kernel

private def set2_18_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 26 105 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 26 120 0x80000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 27 2 0x2000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 27 69 0x80000000000000000000))
private theorem set2_18_14_ok : set2_18_14 = true := by decide +kernel

private def set2_18_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 66 2 0x2000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 66 69 0x80000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 105 0 0xfe000c00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 105 2 0x3000000000000000000))
private theorem set2_18_15_ok : set2_18_15 = true := by decide +kernel

private def set2_18_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 105 3 0x1ffc000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 105 10 0x1004000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 105 11 0xff8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 105 18 0x818000000000000000000))
private theorem set2_18_16_ok : set2_18_16 = true := by decide +kernel

private def set2_18_17 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 105 19 0x7e0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 105 26 0x400000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 105 27 0x60000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 105 28 0x380000000000000000000))
private theorem set2_18_17_ok : set2_18_17 = true := by decide +kernel

private def set2_18_18 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 105 31 0x380000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 105 66 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 105 67 0x340000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 105 68 0x80000000000000000000))
private theorem set2_18_18_ok : set2_18_18 = true := by decide +kernel

private def set2_18_19 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 105 69 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 105 86 0x3c0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 105 105 0x7ff000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 105 112 0x1eff000000000000000000))
private theorem set2_18_19_ok : set2_18_19 = true := by decide +kernel

private def set2_18_20 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 105 113 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 105 120 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 112 0 0xfe000400000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 112 2 0x800000000000000000))
private theorem set2_18_20_ok : set2_18_20 = true := by decide +kernel

private def set2_18_21 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 112 3 0x1fff000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 112 10 0x1001000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 112 11 0xffe000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 112 18 0x2000000000000000000))
private theorem set2_18_21_ok : set2_18_21 = true := by decide +kernel

private def set2_18_22 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 112 19 0xffc000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 112 26 0x80c000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 112 27 0x410000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 112 28 0x3e0000000000000000000))
private theorem set2_18_22_ok : set2_18_22 = true := by decide +kernel

private def set2_18_23 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 112 31 0x260000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 112 32 0x180000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 112 49 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 112 66 0x410000000000000000000))
private theorem set2_18_23_ok : set2_18_23 = true := by decide +kernel

private theorem join2_18 : ((((set2_18_00 &&
    (set2_18_01 &&
    set2_18_02)) &&
    (set2_18_03 &&
    (set2_18_04 &&
    set2_18_05))) &&
    ((set2_18_06 &&
    (set2_18_07 &&
    set2_18_08)) &&
    (set2_18_09 &&
    (set2_18_10 &&
    set2_18_11)))) &&
    (((set2_18_12 &&
    (set2_18_13 &&
    set2_18_14)) &&
    (set2_18_15 &&
    (set2_18_16 &&
    set2_18_17))) &&
    ((set2_18_18 &&
    (set2_18_19 &&
    set2_18_20)) &&
    (set2_18_21 &&
    (set2_18_22 &&
    set2_18_23))))) = true := by
  simp only [set2_18_00_ok, set2_18_01_ok, set2_18_02_ok, set2_18_03_ok, set2_18_04_ok, set2_18_05_ok, set2_18_06_ok, set2_18_07_ok, set2_18_08_ok, set2_18_09_ok, set2_18_10_ok, set2_18_11_ok, set2_18_12_ok, set2_18_13_ok, set2_18_14_ok, set2_18_15_ok, set2_18_16_ok, set2_18_17_ok, set2_18_18_ok, set2_18_19_ok, set2_18_20_ok, set2_18_21_ok, set2_18_22_ok, set2_18_23_ok, Bool.and_true]

theorem verified2_18 : sliceCheck 2 matrixRows2 group2_18 = true := by
  rw [← quickCheck_eq]
  have h := join2_18
  simp only [set2_18_00, set2_18_01, set2_18_02, set2_18_03, set2_18_04, set2_18_05, set2_18_06, set2_18_07, set2_18_08, set2_18_09, set2_18_10, set2_18_11, set2_18_12, set2_18_13, set2_18_14, set2_18_15, set2_18_16, set2_18_17, set2_18_18, set2_18_19, set2_18_20, set2_18_21, set2_18_22, set2_18_23, Bool.and_assoc] at h
  simp only [quickCheck, group2_18, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_18
