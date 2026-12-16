import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_05_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 2 3 0x28000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 2 11 0xf0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 2 18 0x7c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 2 105 0x2000000000000000000))
private theorem set3_05_00_ok : set3_05_00 = true := by decide +kernel

private def set3_05_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 2 112 0x62000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 3 0 0x780000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 3 1 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 3 2 0x7000000000000000000))
private theorem set3_05_01_ok : set3_05_01 = true := by decide +kernel

private def set3_05_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 3 10 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 3 18 0x30000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 3 105 0x11000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 3 112 0x11800000000000000000))
private theorem set3_05_02_ok : set3_05_02 = true := by decide +kernel

private def set3_05_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 10 3 0x4000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 10 18 0x30000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 10 105 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 11 0 0x380000000000000000))
private theorem set3_05_03_ok : set3_05_03 = true := by decide +kernel

private def set3_05_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 11 1 0x400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 11 2 0x3800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 11 10 0xc000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 11 105 0x1800000000000000000))
private theorem set3_05_04_ok : set3_05_04 = true := by decide +kernel

private def set3_05_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 11 112 0x11c00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 18 2 0x400000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 18 3 0x2000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 18 10 0xc800000000000000000))
private theorem set3_05_05_ok : set3_05_05 = true := by decide +kernel

private def set3_05_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 18 105 0x1400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 18 112 0x10080000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 19 1 0x80000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 19 2 0x300000000000000000))
private theorem set3_05_06_ok : set3_05_06 = true := by decide +kernel

private def set3_05_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 19 3 0x1800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 19 10 0x2000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 19 11 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 19 18 0x1000000000000000000))
private theorem set3_05_07_ok : set3_05_07 = true := by decide +kernel

private def set3_05_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 19 105 0xb00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 19 112 0x100000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 19 113 0x1e00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 19 120 0x1600000000000000000))
private theorem set3_05_08_ok : set3_05_08 = true := by decide +kernel

private def set3_05_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 20 121 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 20 128 0x800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 23 121 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 23 128 0x800000000000000000))
private theorem set3_05_09_ok : set3_05_09 = true := by decide +kernel

private def set3_05_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 26 2 0x80000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 26 3 0x800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 26 10 0x2000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 26 18 0x1000000000000000000))
private theorem set3_05_10_ok : set3_05_10 = true := by decide +kernel

private def set3_05_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 26 105 0x880000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 26 112 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 26 113 0x400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 27 3 0x1000000000000000000))
private theorem set3_05_11_ok : set3_05_11 = true := by decide +kernel

private def set3_05_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 27 11 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 27 113 0x800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 28 3 0x300000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 28 10 0x300000000000000000))
private theorem set3_05_12_ok : set3_05_12 = true := by decide +kernel

private def set3_05_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 28 105 0x300000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 28 112 0x100000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 28 120 0x400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 28 121 0x800000000000000000))
private theorem set3_05_13_ok : set3_05_13 = true := by decide +kernel

private def set3_05_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 29 113 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 29 121 0x200000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 29 128 0xa00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 30 113 0x200000000000000000))
private theorem set3_05_14_ok : set3_05_14 = true := by decide +kernel

private def set3_05_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 30 121 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 30 128 0xa00000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 31 2 0x300000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 31 105 0x300000000000000000))
private theorem set3_05_15_ok : set3_05_15 = true := by decide +kernel

private def set3_05_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 31 112 0x100000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 31 113 0x200000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 31 120 0xe00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 66 3 0x1000000000000000000))
private theorem set3_05_16_ok : set3_05_16 = true := by decide +kernel

private def set3_05_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 66 11 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 66 113 0x800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 67 3 0x300000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 67 10 0x300000000000000000))
private theorem set3_05_17_ok : set3_05_17 = true := by decide +kernel

private def set3_05_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 67 105 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 67 120 0x400000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 67 121 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 67 128 0x800000000000000000))
private theorem set3_05_18_ok : set3_05_18 = true := by decide +kernel

private def set3_05_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 68 105 0x100000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 68 112 0x100000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 68 114 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 68 118 0x200000000000000000))
private theorem set3_05_19_ok : set3_05_19 = true := by decide +kernel

private def set3_05_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 68 119 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 68 121 0x200000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 68 128 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 69 105 0x100000000000000000))
private theorem set3_05_20_ok : set3_05_20 = true := by decide +kernel

private def set3_05_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 69 112 0x100000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 69 113 0x200000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 69 120 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 86 3 0x100000000000000000))
private theorem set3_05_21_ok : set3_05_21 = true := by decide +kernel

private def set3_05_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 86 10 0x100000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 86 105 0x200000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 86 113 0x100000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 86 120 0x500000000000000000))
private theorem set3_05_22_ok : set3_05_22 = true := by decide +kernel

private def set3_05_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 86 121 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 87 3 0x200000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 87 10 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 87 105 0x100000000000000000))
private theorem set3_05_23_ok : set3_05_23 = true := by decide +kernel

private theorem join3_05 : ((((set3_05_00 &&
    (set3_05_01 &&
    set3_05_02)) &&
    (set3_05_03 &&
    (set3_05_04 &&
    set3_05_05))) &&
    ((set3_05_06 &&
    (set3_05_07 &&
    set3_05_08)) &&
    (set3_05_09 &&
    (set3_05_10 &&
    set3_05_11)))) &&
    (((set3_05_12 &&
    (set3_05_13 &&
    set3_05_14)) &&
    (set3_05_15 &&
    (set3_05_16 &&
    set3_05_17))) &&
    ((set3_05_18 &&
    (set3_05_19 &&
    set3_05_20)) &&
    (set3_05_21 &&
    (set3_05_22 &&
    set3_05_23))))) = true := by
  simp only [set3_05_00_ok, set3_05_01_ok, set3_05_02_ok, set3_05_03_ok, set3_05_04_ok, set3_05_05_ok, set3_05_06_ok, set3_05_07_ok, set3_05_08_ok, set3_05_09_ok, set3_05_10_ok, set3_05_11_ok, set3_05_12_ok, set3_05_13_ok, set3_05_14_ok, set3_05_15_ok, set3_05_16_ok, set3_05_17_ok, set3_05_18_ok, set3_05_19_ok, set3_05_20_ok, set3_05_21_ok, set3_05_22_ok, set3_05_23_ok, Bool.and_true]

theorem verified3_05 : sliceCheck 3 matrixRows3 group3_05 = true := by
  rw [← quickCheck_eq]
  have h := join3_05
  simp only [set3_05_00, set3_05_01, set3_05_02, set3_05_03, set3_05_04, set3_05_05, set3_05_06, set3_05_07, set3_05_08, set3_05_09, set3_05_10, set3_05_11, set3_05_12, set3_05_13, set3_05_14, set3_05_15, set3_05_16, set3_05_17, set3_05_18, set3_05_19, set3_05_20, set3_05_21, set3_05_22, set3_05_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_05, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_05
