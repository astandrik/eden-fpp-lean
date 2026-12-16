import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_18_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 11 68 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 11 69 0x320000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 11 70 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 11 71 0x80000000000000000000))
private theorem set3_18_00_ok : set3_18_00 = true := by decide +kernel

private def set3_18_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 11 86 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 11 87 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 11 88 0x7c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 11 105 0x40000000000000000000))
private theorem set3_18_01_ok : set3_18_01 = true := by decide +kernel

private def set3_18_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 11 112 0x232000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 11 120 0x80000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 18 0 0x4000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 18 2 0x800000000000000000))
private theorem set3_18_02_ok : set3_18_02 = true := by decide +kernel

private def set3_18_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 18 3 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 18 4 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 18 7 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 18 10 0x1000000000000000000))
private theorem set3_18_03_ok : set3_18_03 = true := by decide +kernel

private def set3_18_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 18 11 0x740000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 18 12 0x80000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 18 15 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 18 18 0x2000000000000000000))
private theorem set3_18_04_ok : set3_18_04 = true := by decide +kernel

private def set3_18_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 18 19 0x34000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 18 20 0x180000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 18 23 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 18 27 0x100c000000000000000000))
private theorem set3_18_05_ok : set3_18_05 = true := by decide +kernel

private def set3_18_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 18 28 0x830000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 18 31 0xc00000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 18 32 0x240000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 18 49 0xc0000000000000000000))
private theorem set3_18_06_ok : set3_18_06 = true := by decide +kernel

private def set3_18_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 18 50 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 18 51 0x300000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 18 66 0x1004000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 18 67 0xc10000000000000000000))
private theorem set3_18_07_ok : set3_18_07 = true := by decide +kernel

private def set3_18_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 18 68 0x60000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 18 69 0x240000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 18 86 0x810000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 18 87 0x40000000000000000000))
private theorem set3_18_08_ok : set3_18_08 = true := by decide +kernel

private def set3_18_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 18 88 0x780000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 18 105 0x2000000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 18 112 0x2032000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 18 113 0x200000000000000000000))
private theorem set3_18_09_ok : set3_18_09 = true := by decide +kernel

private def set3_18_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 18 120 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 19 2 0x2000000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 19 19 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 19 28 0x200000000000000000000))
private theorem set3_18_10_ok : set3_18_10 = true := by decide +kernel

private def set3_18_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 19 29 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 19 30 0x100000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 19 31 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 19 32 0x1a0000000000000000000))
private theorem set3_18_11_ok : set3_18_11 = true := by decide +kernel

private def set3_18_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 19 49 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 19 66 0x8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 19 69 0x1a0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 19 86 0x20000000000000000000))
private theorem set3_18_12_ok : set3_18_12 = true := by decide +kernel

private def set3_18_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 19 88 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 19 105 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 19 120 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 26 2 0x2000000000000000000000))
private theorem set3_18_13_ok : set3_18_13 = true := by decide +kernel

private def set3_18_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 26 20 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 26 23 0x200000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 26 28 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 26 31 0x10000000000000000000))
private theorem set3_18_14_ok : set3_18_14 = true := by decide +kernel

private def set3_18_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 26 32 0xa0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 26 33 0x100000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 26 34 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 26 49 0x20000000000000000000))
private theorem set3_18_15_ok : set3_18_15 = true := by decide +kernel

private def set3_18_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 26 66 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 26 69 0x120000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 26 87 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 26 88 0x60000000000000000000))
private theorem set3_18_16_ok : set3_18_16 = true := by decide +kernel

private def set3_18_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 26 121 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 26 128 0x80000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 27 29 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 27 30 0x100000000000000000000))
private theorem set3_18_17_ok : set3_18_17 = true := by decide +kernel

private def set3_18_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 28 69 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 28 105 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 31 69 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 32 105 0x40000000000000000000))
private theorem set3_18_18_ok : set3_18_18 = true := by decide +kernel

private def set3_18_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 49 105 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 66 29 0x100000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 66 30 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 67 69 0x80000000000000000000))
private theorem set3_18_19_ok : set3_18_19 = true := by decide +kernel

private def set3_18_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 67 105 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 86 69 0x80000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 86 105 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 105 0 0x1ffe001400000000000000000))
private theorem set3_18_20_ok : set3_18_20 = true := by decide +kernel

private def set3_18_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 105 1 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 105 2 0x2000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 105 3 0xffc000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 105 10 0x100c000000000000000000))
private theorem set3_18_21_ok : set3_18_21 = true := by decide +kernel

private def set3_18_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 105 11 0xff0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 105 18 0x810000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 105 19 0x7e0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 105 26 0x420000000000000000000))
private theorem set3_18_22_ok : set3_18_22 = true := by decide +kernel

private def set3_18_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 105 27 0xc0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 105 28 0x300000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 105 31 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 105 66 0x40000000000000000000))
private theorem set3_18_23_ok : set3_18_23 = true := by decide +kernel

private theorem join3_18 : ((((set3_18_00 &&
    (set3_18_01 &&
    set3_18_02)) &&
    (set3_18_03 &&
    (set3_18_04 &&
    set3_18_05))) &&
    ((set3_18_06 &&
    (set3_18_07 &&
    set3_18_08)) &&
    (set3_18_09 &&
    (set3_18_10 &&
    set3_18_11)))) &&
    (((set3_18_12 &&
    (set3_18_13 &&
    set3_18_14)) &&
    (set3_18_15 &&
    (set3_18_16 &&
    set3_18_17))) &&
    ((set3_18_18 &&
    (set3_18_19 &&
    set3_18_20)) &&
    (set3_18_21 &&
    (set3_18_22 &&
    set3_18_23))))) = true := by
  simp only [set3_18_00_ok, set3_18_01_ok, set3_18_02_ok, set3_18_03_ok, set3_18_04_ok, set3_18_05_ok, set3_18_06_ok, set3_18_07_ok, set3_18_08_ok, set3_18_09_ok, set3_18_10_ok, set3_18_11_ok, set3_18_12_ok, set3_18_13_ok, set3_18_14_ok, set3_18_15_ok, set3_18_16_ok, set3_18_17_ok, set3_18_18_ok, set3_18_19_ok, set3_18_20_ok, set3_18_21_ok, set3_18_22_ok, set3_18_23_ok, Bool.and_true]

theorem verified3_18 : sliceCheck 3 matrixRows3 group3_18 = true := by
  rw [← quickCheck_eq]
  have h := join3_18
  simp only [set3_18_00, set3_18_01, set3_18_02, set3_18_03, set3_18_04, set3_18_05, set3_18_06, set3_18_07, set3_18_08, set3_18_09, set3_18_10, set3_18_11, set3_18_12, set3_18_13, set3_18_14, set3_18_15, set3_18_16, set3_18_17, set3_18_18, set3_18_19, set3_18_20, set3_18_21, set3_18_22, set3_18_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_18, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_18
