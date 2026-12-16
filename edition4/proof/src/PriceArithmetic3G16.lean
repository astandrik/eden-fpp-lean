import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_16_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 18 112 0x2000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 18 113 0x240000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 18 120 0x240000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 18 121 0x100000000000000000000))
private theorem set3_16_00_ok : set3_16_00 = true := by decide +kernel

private def set3_16_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 19 3 0xc0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 19 11 0x80000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 19 19 0x380000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 19 27 0x10000000000000000000))
private theorem set3_16_01_ok : set3_16_01 = true := by decide +kernel

private def set3_16_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 19 28 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 19 31 0xe0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 19 32 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 19 49 0x300000000000000000000))
private theorem set3_16_02_ok : set3_16_02 = true := by decide +kernel

private def set3_16_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 19 66 0x18000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 19 67 0x60000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 19 69 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 19 86 0x60000000000000000000))
private theorem set3_16_03_ok : set3_16_03 = true := by decide +kernel

private def set3_16_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 19 105 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 19 120 0x80000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 19 128 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 26 3 0x80000000000000000000))
private theorem set3_16_04_ok : set3_16_04 = true := by decide +kernel

private def set3_16_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 26 4 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 26 7 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 26 12 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 26 15 0x80000000000000000000))
private theorem set3_16_05_ok : set3_16_05 = true := by decide +kernel

private def set3_16_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 26 19 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 26 20 0x300000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 26 23 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 26 28 0x10000000000000000000))
private theorem set3_16_06_ok : set3_16_06 = true := by decide +kernel

private def set3_16_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 26 32 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 26 49 0x380000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 26 67 0x18000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 26 68 0x60000000000000000000))
private theorem set3_16_07_ok : set3_16_07 = true := by decide +kernel

private def set3_16_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 26 69 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 26 86 0x18000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 26 87 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 27 29 0x100000000000000000000))
private theorem set3_16_08_ok : set3_16_08 = true := by decide +kernel

private def set3_16_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 27 30 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 27 32 0x190000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 27 49 0x50000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 27 69 0x80000000000000000000))
private theorem set3_16_09_ok : set3_16_09 = true := by decide +kernel

private def set3_16_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 27 87 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 27 121 0x80000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 27 128 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 28 32 0x20000000000000000000))
private theorem set3_16_10_ok : set3_16_10 = true := by decide +kernel

private def set3_16_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 28 49 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 28 69 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 28 88 0x60000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 28 105 0x40000000000000000000))
private theorem set3_16_11_ok : set3_16_11 = true := by decide +kernel

private def set3_16_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 31 32 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 31 88 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 31 105 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 32 49 0x20000000000000000000))
private theorem set3_16_12_ok : set3_16_12 = true := by decide +kernel

private def set3_16_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 32 89 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 32 90 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 33 69 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 34 69 0x20000000000000000000))
private theorem set3_16_13_ok : set3_16_13 = true := by decide +kernel

private def set3_16_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 49 49 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 49 69 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 49 88 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 66 29 0x100000000000000000000))
private theorem set3_16_14_ok : set3_16_14 = true := by decide +kernel

private def set3_16_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 66 30 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 66 32 0x190000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 66 49 0x50000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 66 87 0x20000000000000000000))
private theorem set3_16_15_ok : set3_16_15 = true := by decide +kernel

private def set3_16_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 66 121 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 66 128 0x180000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 67 89 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 67 90 0x40000000000000000000))
private theorem set3_16_16_ok : set3_16_16 = true := by decide +kernel

private def set3_16_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 68 32 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 68 49 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 68 69 0xa0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 68 88 0x20000000000000000000))
private theorem set3_16_17_ok : set3_16_17 = true := by decide +kernel

private def set3_16_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 68 107 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 68 108 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 68 109 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 69 32 0x20000000000000000000))
private theorem set3_16_18_ok : set3_16_18 = true := by decide +kernel

private def set3_16_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 69 49 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 69 69 0xa0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 69 88 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 69 105 0x40000000000000000000))
private theorem set3_16_19_ok : set3_16_19 = true := by decide +kernel

private def set3_16_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 86 32 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 86 49 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 86 69 0xa0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 86 88 0x60000000000000000000))
private theorem set3_16_20_ok : set3_16_20 = true := by decide +kernel

private def set3_16_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 86 105 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 105 0 0x1fffe000c00000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 105 2 0x7000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 105 3 0x1fe0000000000000000000))
private theorem set3_16_21_ok : set3_16_21 = true := by decide +kernel

private def set3_16_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 105 10 0x1008000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 105 11 0xff0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 105 18 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 105 19 0xfe0000000000000000000))
private theorem set3_16_22_ok : set3_16_22 = true := by decide +kernel

private def set3_16_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 105 26 0xc00000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 105 27 0xe0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 105 28 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 105 31 0x300000000000000000000))
private theorem set3_16_23_ok : set3_16_23 = true := by decide +kernel

private theorem join3_16 : ((((set3_16_00 &&
    (set3_16_01 &&
    set3_16_02)) &&
    (set3_16_03 &&
    (set3_16_04 &&
    set3_16_05))) &&
    ((set3_16_06 &&
    (set3_16_07 &&
    set3_16_08)) &&
    (set3_16_09 &&
    (set3_16_10 &&
    set3_16_11)))) &&
    (((set3_16_12 &&
    (set3_16_13 &&
    set3_16_14)) &&
    (set3_16_15 &&
    (set3_16_16 &&
    set3_16_17))) &&
    ((set3_16_18 &&
    (set3_16_19 &&
    set3_16_20)) &&
    (set3_16_21 &&
    (set3_16_22 &&
    set3_16_23))))) = true := by
  simp only [set3_16_00_ok, set3_16_01_ok, set3_16_02_ok, set3_16_03_ok, set3_16_04_ok, set3_16_05_ok, set3_16_06_ok, set3_16_07_ok, set3_16_08_ok, set3_16_09_ok, set3_16_10_ok, set3_16_11_ok, set3_16_12_ok, set3_16_13_ok, set3_16_14_ok, set3_16_15_ok, set3_16_16_ok, set3_16_17_ok, set3_16_18_ok, set3_16_19_ok, set3_16_20_ok, set3_16_21_ok, set3_16_22_ok, set3_16_23_ok, Bool.and_true]

theorem verified3_16 : sliceCheck 3 matrixRows3 group3_16 = true := by
  rw [← quickCheck_eq]
  have h := join3_16
  simp only [set3_16_00, set3_16_01, set3_16_02, set3_16_03, set3_16_04, set3_16_05, set3_16_06, set3_16_07, set3_16_08, set3_16_09, set3_16_10, set3_16_11, set3_16_12, set3_16_13, set3_16_14, set3_16_15, set3_16_16, set3_16_17, set3_16_18, set3_16_19, set3_16_20, set3_16_21, set3_16_22, set3_16_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_16, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_16
