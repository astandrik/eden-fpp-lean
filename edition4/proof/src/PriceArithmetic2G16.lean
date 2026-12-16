import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_16_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 11 105 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 11 112 0x230000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 11 120 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 18 0 0x4000000000000000000000))
private theorem set2_16_00_ok : set2_16_00 = true := by decide +kernel

private def set2_16_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 18 2 0x800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 18 3 0x80000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 18 4 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 18 7 0x40000000000000000000))
private theorem set2_16_01_ok : set2_16_01 = true := by decide +kernel

private def set2_16_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 18 10 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 18 11 0x740000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 18 12 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 18 15 0x80000000000000000000))
private theorem set2_16_02_ok : set2_16_02 = true := by decide +kernel

private def set2_16_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 18 18 0x2000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 18 19 0x34000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 18 20 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 18 23 0x180000000000000000000))
private theorem set2_16_03_ok : set2_16_03 = true := by decide +kernel

private def set2_16_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 18 27 0x100c000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 18 28 0x830000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 18 31 0xc00000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 18 32 0x2c0000000000000000000))
private theorem set2_16_04_ok : set2_16_04 = true := by decide +kernel

private def set2_16_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 18 49 0xc0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 18 50 0x300000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 18 51 0x300000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 18 66 0x1004000000000000000000))
private theorem set2_16_05_ok : set2_16_05 = true := by decide +kernel

private def set2_16_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 18 67 0xc10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 18 68 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 18 69 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 18 86 0x810000000000000000000))
private theorem set2_16_06_ok : set2_16_06 = true := by decide +kernel

private def set2_16_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 18 87 0x440000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 18 88 0x780000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 18 105 0x2000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 18 112 0x2030000000000000000000))
private theorem set2_16_07_ok : set2_16_07 = true := by decide +kernel

private def set2_16_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 18 113 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 18 120 0x200000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 19 2 0x2000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 19 19 0x200000000000000000000))
private theorem set2_16_08_ok : set2_16_08 = true := by decide +kernel

private def set2_16_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 19 28 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 19 29 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 19 30 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 19 31 0x10000000000000000000))
private theorem set2_16_09_ok : set2_16_09 = true := by decide +kernel

private def set2_16_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 19 32 0x120000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 19 49 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 19 66 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 19 67 0x40000000000000000000))
private theorem set2_16_10_ok : set2_16_10 = true := by decide +kernel

private def set2_16_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 19 69 0x1a0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 19 86 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 19 88 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 19 105 0x40000000000000000000))
private theorem set2_16_11_ok : set2_16_11 = true := by decide +kernel

private def set2_16_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 19 120 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 26 2 0x2000000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 26 20 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 26 23 0x200000000000000000000))
private theorem set2_16_12_ok : set2_16_12 = true := by decide +kernel

private def set2_16_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 26 28 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 26 31 0x10000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 26 32 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 26 33 0x100000000000000000000))
private theorem set2_16_13_ok : set2_16_13 = true := by decide +kernel

private def set2_16_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 26 34 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 26 49 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 26 66 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 26 68 0x40000000000000000000))
private theorem set2_16_14_ok : set2_16_14 = true := by decide +kernel

private def set2_16_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 26 69 0x160000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 26 87 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 26 88 0x60000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 27 29 0x100000000000000000000))
private theorem set2_16_15_ok : set2_16_15 = true := by decide +kernel

private def set2_16_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 27 30 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 27 121 0x80000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 27 128 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 28 69 0x80000000000000000000))
private theorem set2_16_16_ok : set2_16_16 = true := by decide +kernel

private def set2_16_17 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 28 105 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 31 69 0x80000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 32 105 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 49 105 0x40000000000000000000))
private theorem set2_16_17_ok : set2_16_17 = true := by decide +kernel

private def set2_16_18 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 66 29 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 66 30 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 66 121 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 66 128 0x80000000000000000000))
private theorem set2_16_18_ok : set2_16_18 = true := by decide +kernel

private def set2_16_19 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 67 69 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 67 105 0x40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 86 69 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 86 105 0x40000000000000000000))
private theorem set2_16_19_ok : set2_16_19 = true := by decide +kernel

private def set2_16_20 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 105 0 0x1ffe001400000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 105 1 0x800000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 105 2 0x2000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 105 3 0xffc000000000000000000))
private theorem set2_16_20_ok : set2_16_20 = true := by decide +kernel

private def set2_16_21 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 105 10 0x100c000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 105 11 0xff0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 105 18 0x810000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 105 19 0x7e0000000000000000000))
private theorem set2_16_21_ok : set2_16_21 = true := by decide +kernel

private def set2_16_22 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 105 26 0x420000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 105 27 0xc0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 105 28 0x300000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 105 31 0x300000000000000000000))
private theorem set2_16_22_ok : set2_16_22 = true := by decide +kernel

private def set2_16_23 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 105 66 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 105 67 0x200000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 105 68 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 105 69 0x180000000000000000000))
private theorem set2_16_23_ok : set2_16_23 = true := by decide +kernel

private theorem join2_16 : ((((set2_16_00 &&
    (set2_16_01 &&
    set2_16_02)) &&
    (set2_16_03 &&
    (set2_16_04 &&
    set2_16_05))) &&
    ((set2_16_06 &&
    (set2_16_07 &&
    set2_16_08)) &&
    (set2_16_09 &&
    (set2_16_10 &&
    set2_16_11)))) &&
    (((set2_16_12 &&
    (set2_16_13 &&
    set2_16_14)) &&
    (set2_16_15 &&
    (set2_16_16 &&
    set2_16_17))) &&
    ((set2_16_18 &&
    (set2_16_19 &&
    set2_16_20)) &&
    (set2_16_21 &&
    (set2_16_22 &&
    set2_16_23))))) = true := by
  simp only [set2_16_00_ok, set2_16_01_ok, set2_16_02_ok, set2_16_03_ok, set2_16_04_ok, set2_16_05_ok, set2_16_06_ok, set2_16_07_ok, set2_16_08_ok, set2_16_09_ok, set2_16_10_ok, set2_16_11_ok, set2_16_12_ok, set2_16_13_ok, set2_16_14_ok, set2_16_15_ok, set2_16_16_ok, set2_16_17_ok, set2_16_18_ok, set2_16_19_ok, set2_16_20_ok, set2_16_21_ok, set2_16_22_ok, set2_16_23_ok, Bool.and_true]

theorem verified2_16 : sliceCheck 2 matrixRows2 group2_16 = true := by
  rw [← quickCheck_eq]
  have h := join2_16
  simp only [set2_16_00, set2_16_01, set2_16_02, set2_16_03, set2_16_04, set2_16_05, set2_16_06, set2_16_07, set2_16_08, set2_16_09, set2_16_10, set2_16_11, set2_16_12, set2_16_13, set2_16_14, set2_16_15, set2_16_16, set2_16_17, set2_16_18, set2_16_19, set2_16_20, set2_16_21, set2_16_22, set2_16_23, Bool.and_assoc] at h
  simp only [quickCheck, group2_16, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_16
