import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_14_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 19 27 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 19 28 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 19 31 0xe0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 19 32 0x100000000000000000000))
private theorem set2_14_00_ok : set2_14_00 = true := by decide +kernel

private def set2_14_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 19 49 0x300000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 19 66 0x18000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 19 67 0x60000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 19 69 0x80000000000000000000))
private theorem set2_14_01_ok : set2_14_01 = true := by decide +kernel

private def set2_14_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 19 86 0x60000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 19 105 0x40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 19 120 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 19 121 0x100000000000000000000))
private theorem set2_14_02_ok : set2_14_02 = true := by decide +kernel

private def set2_14_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 19 128 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 26 3 0x80000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 26 12 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 26 15 0x80000000000000000000))
private theorem set2_14_03_ok : set2_14_03 = true := by decide +kernel

private def set2_14_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 26 19 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 26 20 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 26 23 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 26 28 0x10000000000000000000))
private theorem set2_14_04_ok : set2_14_04 = true := by decide +kernel

private def set2_14_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 26 32 0xc0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 26 49 0x380000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 26 67 0x18000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 26 68 0x40000000000000000000))
private theorem set2_14_05_ok : set2_14_05 = true := by decide +kernel

private def set2_14_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 26 69 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 26 86 0x18000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 26 87 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 26 121 0x100000000000000000000))
private theorem set2_14_06_ok : set2_14_06 = true := by decide +kernel

private def set2_14_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 27 4 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 27 7 0x40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 27 19 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 27 29 0x100000000000000000000))
private theorem set2_14_07_ok : set2_14_07 = true := by decide +kernel

private def set2_14_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 27 30 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 27 32 0x130000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 27 49 0x50000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 27 68 0x20000000000000000000))
private theorem set2_14_08_ok : set2_14_08 = true := by decide +kernel

private def set2_14_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 27 69 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 27 87 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 27 88 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 27 121 0x80000000000000000000))
private theorem set2_14_09_ok : set2_14_09 = true := by decide +kernel

private def set2_14_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 27 128 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 28 49 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 28 69 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 28 88 0x20000000000000000000))
private theorem set2_14_10_ok : set2_14_10 = true := by decide +kernel

private def set2_14_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 28 105 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 31 49 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 31 105 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 32 69 0x20000000000000000000))
private theorem set2_14_11_ok : set2_14_11 = true := by decide +kernel

private def set2_14_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 32 88 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 49 69 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 49 88 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 66 4 0x40000000000000000000))
private theorem set2_14_12_ok : set2_14_12 = true := by decide +kernel

private def set2_14_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 66 7 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 66 19 0x200000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 66 32 0x110000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 66 49 0x50000000000000000000))
private theorem set2_14_13_ok : set2_14_13 = true := by decide +kernel

private def set2_14_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 66 68 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 66 87 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 66 121 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 66 128 0x180000000000000000000))
private theorem set2_14_14_ok : set2_14_14 = true := by decide +kernel

private def set2_14_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 67 29 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 67 30 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 67 89 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 67 90 0x40000000000000000000))
private theorem set2_14_15_ok : set2_14_15 = true := by decide +kernel

private def set2_14_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 68 32 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 68 49 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 68 69 0xa0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 68 88 0x20000000000000000000))
private theorem set2_14_16_ok : set2_14_16 = true := by decide +kernel

private def set2_14_17 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 68 107 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 68 108 0x40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 68 109 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 69 32 0x20000000000000000000))
private theorem set2_14_17_ok : set2_14_17 = true := by decide +kernel

private def set2_14_18 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 69 49 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 69 69 0xa0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 69 88 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 69 105 0x40000000000000000000))
private theorem set2_14_18_ok : set2_14_18 = true := by decide +kernel

private def set2_14_19 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 86 28 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 86 32 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 86 49 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 86 69 0xa0000000000000000000))
private theorem set2_14_19_ok : set2_14_19 = true := by decide +kernel

private def set2_14_20 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 86 88 0x60000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 86 105 0x40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 105 0 0x1fffe000c00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 105 2 0x7000000000000000000))
private theorem set2_14_20_ok : set2_14_20 = true := by decide +kernel

private def set2_14_21 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 105 3 0x1fe0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 105 10 0x1008000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 105 11 0xff0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 105 18 0x10000000000000000000))
private theorem set2_14_21_ok : set2_14_21 = true := by decide +kernel

private def set2_14_22 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 105 19 0xfe0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 105 26 0xc00000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 105 27 0xe0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 105 28 0x300000000000000000000))
private theorem set2_14_22_ok : set2_14_22 = true := by decide +kernel

private def set2_14_23 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 105 31 0x300000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 105 66 0x60000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 105 67 0x280000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 105 68 0x100000000000000000000))
private theorem set2_14_23_ok : set2_14_23 = true := by decide +kernel

private theorem join2_14 : ((((set2_14_00 &&
    (set2_14_01 &&
    set2_14_02)) &&
    (set2_14_03 &&
    (set2_14_04 &&
    set2_14_05))) &&
    ((set2_14_06 &&
    (set2_14_07 &&
    set2_14_08)) &&
    (set2_14_09 &&
    (set2_14_10 &&
    set2_14_11)))) &&
    (((set2_14_12 &&
    (set2_14_13 &&
    set2_14_14)) &&
    (set2_14_15 &&
    (set2_14_16 &&
    set2_14_17))) &&
    ((set2_14_18 &&
    (set2_14_19 &&
    set2_14_20)) &&
    (set2_14_21 &&
    (set2_14_22 &&
    set2_14_23))))) = true := by
  simp only [set2_14_00_ok, set2_14_01_ok, set2_14_02_ok, set2_14_03_ok, set2_14_04_ok, set2_14_05_ok, set2_14_06_ok, set2_14_07_ok, set2_14_08_ok, set2_14_09_ok, set2_14_10_ok, set2_14_11_ok, set2_14_12_ok, set2_14_13_ok, set2_14_14_ok, set2_14_15_ok, set2_14_16_ok, set2_14_17_ok, set2_14_18_ok, set2_14_19_ok, set2_14_20_ok, set2_14_21_ok, set2_14_22_ok, set2_14_23_ok, Bool.and_true]

theorem verified2_14 : sliceCheck 2 matrixRows2 group2_14 = true := by
  rw [← quickCheck_eq]
  have h := join2_14
  simp only [set2_14_00, set2_14_01, set2_14_02, set2_14_03, set2_14_04, set2_14_05, set2_14_06, set2_14_07, set2_14_08, set2_14_09, set2_14_10, set2_14_11, set2_14_12, set2_14_13, set2_14_14, set2_14_15, set2_14_16, set2_14_17, set2_14_18, set2_14_19, set2_14_20, set2_14_21, set2_14_22, set2_14_23, Bool.and_assoc] at h
  simp only [quickCheck, group2_14, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_14
