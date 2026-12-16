import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_13_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 1 1 0x100000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 1 2 0x200000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 1 3 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 1 105 0x200000000000000000))
private theorem set2_13_00_ok : set2_13_00 = true := by decide +kernel

private def set2_13_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 1 113 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 2 0 0x1e000000000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 2 3 0x1907000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 2 11 0x2c000000000000000000))
private theorem set2_13_01_ok : set2_13_01 = true := by decide +kernel

private def set2_13_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 2 19 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 2 28 0x80000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 2 105 0x3b3800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 2 112 0x9c00000000000000000))
private theorem set2_13_02_ok : set2_13_02 = true := by decide +kernel

private def set2_13_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 2 113 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 3 0 0x1ffe000000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 3 1 0x400000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 3 2 0x800000000000000000))
private theorem set2_13_03_ok : set2_13_03 = true := by decide +kernel

private def set2_13_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 3 3 0x6e0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 3 10 0x3000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 3 11 0x1fd0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 3 18 0x100c000000000000000000))
private theorem set2_13_04_ok : set2_13_04 = true := by decide +kernel

private def set2_13_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 3 19 0xfb0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 3 26 0x800000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 3 27 0x410000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 3 28 0x260000000000000000000))
private theorem set2_13_05_ok : set2_13_05 = true := by decide +kernel

private def set2_13_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 3 29 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 3 30 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 3 31 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 3 32 0x3a0000000000000000000))
private theorem set2_13_06_ok : set2_13_06 = true := by decide +kernel

private def set2_13_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 3 49 0x3a0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 3 66 0x10000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 3 67 0x660000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 3 68 0x180000000000000000000))
private theorem set2_13_07_ok : set2_13_07 = true := by decide +kernel

private def set2_13_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 3 69 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 3 86 0x5a0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 3 87 0x240000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 3 88 0x240000000000000000000))
private theorem set2_13_08_ok : set2_13_08 = true := by decide +kernel

private def set2_13_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 3 105 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 3 112 0xe76000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 3 120 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 3 121 0x100000000000000000000))
private theorem set2_13_09_ok : set2_13_09 = true := by decide +kernel

private def set2_13_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 3 128 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 10 0 0x1ffc000000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 10 2 0xc00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 10 3 0x620000000000000000000))
private theorem set2_13_10_ok : set2_13_10 = true := by decide +kernel

private def set2_13_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 10 10 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 10 11 0x1e12000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 10 18 0x2000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 10 19 0x1c3c000000000000000000))
private theorem set2_13_11_ok : set2_13_11 = true := by decide +kernel

private def set2_13_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 10 28 0x440000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 10 68 0x180000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 10 87 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 10 105 0x400000000000000000))
private theorem set2_13_12_ok : set2_13_12 = true := by decide +kernel

private def set2_13_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 10 112 0x836000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 10 113 0x400000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 10 120 0x400000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 11 0 0x2000000000000000000000))
private theorem set2_13_13_ok : set2_13_13 = true := by decide +kernel

private def set2_13_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 11 3 0xc0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 11 11 0x1c0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 11 19 0x380000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 11 26 0x100c000000000000000000))
private theorem set2_13_14_ok : set2_13_14 = true := by decide +kernel

private def set2_13_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 11 27 0x810000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 11 28 0x320000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 11 31 0x5c0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 11 32 0x220000000000000000000))
private theorem set2_13_15_ok : set2_13_15 = true := by decide +kernel

private def set2_13_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 11 49 0x220000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 11 66 0x810000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 11 67 0x660000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 11 69 0x180000000000000000000))
private theorem set2_13_16_ok : set2_13_16 = true := by decide +kernel

private def set2_13_17 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 11 86 0x620000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 11 87 0x40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 11 88 0x1c0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 11 105 0x40000000000000000000))
private theorem set2_13_17_ok : set2_13_17 = true := by decide +kernel

private def set2_13_18 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 11 112 0x240000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 11 120 0x80000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 11 121 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 11 128 0x100000000000000000000))
private theorem set2_13_18_ok : set2_13_18 = true := by decide +kernel

private def set2_13_19 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 18 2 0x2000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 18 11 0x140000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 18 26 0x1004000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 18 27 0x8000000000000000000))
private theorem set2_13_19_ok : set2_13_19 = true := by decide +kernel

private def set2_13_20 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 18 28 0xa20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 18 31 0xc00000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 18 32 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 18 66 0x800000000000000000000))
private theorem set2_13_20_ok : set2_13_20 = true := by decide +kernel

private def set2_13_21 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 18 67 0x400000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 18 68 0x200000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 18 69 0x300000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 18 87 0x600000000000000000000))
private theorem set2_13_21_ok : set2_13_21 = true := by decide +kernel

private def set2_13_22 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 18 88 0x780000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 18 105 0x2000000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 18 112 0x2000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 18 113 0x240000000000000000000))
private theorem set2_13_22_ok : set2_13_22 = true := by decide +kernel

private def set2_13_23 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 18 120 0x240000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 19 3 0xc0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 19 11 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 19 19 0x380000000000000000000))
private theorem set2_13_23_ok : set2_13_23 = true := by decide +kernel

private theorem join2_13 : ((((set2_13_00 &&
    (set2_13_01 &&
    set2_13_02)) &&
    (set2_13_03 &&
    (set2_13_04 &&
    set2_13_05))) &&
    ((set2_13_06 &&
    (set2_13_07 &&
    set2_13_08)) &&
    (set2_13_09 &&
    (set2_13_10 &&
    set2_13_11)))) &&
    (((set2_13_12 &&
    (set2_13_13 &&
    set2_13_14)) &&
    (set2_13_15 &&
    (set2_13_16 &&
    set2_13_17))) &&
    ((set2_13_18 &&
    (set2_13_19 &&
    set2_13_20)) &&
    (set2_13_21 &&
    (set2_13_22 &&
    set2_13_23))))) = true := by
  simp only [set2_13_00_ok, set2_13_01_ok, set2_13_02_ok, set2_13_03_ok, set2_13_04_ok, set2_13_05_ok, set2_13_06_ok, set2_13_07_ok, set2_13_08_ok, set2_13_09_ok, set2_13_10_ok, set2_13_11_ok, set2_13_12_ok, set2_13_13_ok, set2_13_14_ok, set2_13_15_ok, set2_13_16_ok, set2_13_17_ok, set2_13_18_ok, set2_13_19_ok, set2_13_20_ok, set2_13_21_ok, set2_13_22_ok, set2_13_23_ok, Bool.and_true]

theorem verified2_13 : sliceCheck 2 matrixRows2 group2_13 = true := by
  rw [← quickCheck_eq]
  have h := join2_13
  simp only [set2_13_00, set2_13_01, set2_13_02, set2_13_03, set2_13_04, set2_13_05, set2_13_06, set2_13_07, set2_13_08, set2_13_09, set2_13_10, set2_13_11, set2_13_12, set2_13_13, set2_13_14, set2_13_15, set2_13_16, set2_13_17, set2_13_18, set2_13_19, set2_13_20, set2_13_21, set2_13_22, set2_13_23, Bool.and_assoc] at h
  simp only [quickCheck, group2_13, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_13
