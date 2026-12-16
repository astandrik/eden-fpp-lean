import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_01_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 70 0 105 0x7d000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 70 0 112 0x79000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 70 1 3 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 70 1 18 0x10000000000000000000))
private theorem set3_01_00_ok : set3_01_00 = true := by decide +kernel

private def set3_01_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 70 1 19 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 70 1 26 0x8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 70 1 105 0x2000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 70 1 112 0x2000000000000000000))
private theorem set3_01_01_ok : set3_01_01 = true := by decide +kernel

private def set3_01_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 70 2 0 0xfe0000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 70 2 2 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 70 2 10 0x2000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 70 2 18 0x4000000000000000000))
private theorem set3_01_02_ok : set3_01_02 = true := by decide +kernel

private def set3_01_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 70 2 112 0x4000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 70 105 0 0xf60000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 70 105 2 0x1080000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 70 105 10 0x2000000000000000000))
private theorem set3_01_03_ok : set3_01_03 = true := by decide +kernel

private def set3_01_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 70 105 18 0x4000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 70 105 105 0x80000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 70 105 112 0x4080000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 70 112 0 0xf60000000000000000))
private theorem set3_01_04_ok : set3_01_04 = true := by decide +kernel

private def set3_01_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 70 112 1 0x80000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 70 112 2 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 70 112 3 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 70 112 10 0x2000000000000000000))
private theorem set3_01_05_ok : set3_01_05 = true := by decide +kernel

private def set3_01_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 70 112 18 0x1c000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 70 112 105 0x2000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 70 112 112 0x6080000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 0 0 0xffffffffffffffffffe00000000000000000000))
private theorem set3_01_06_ok : set3_01_06 = true := by decide +kernel

private def set3_01_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 71 0 1 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 0 2 0xc0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 71 0 105 0xe0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 0 112 0x1e1000000000000000000))
private theorem set3_01_07_ok : set3_01_07 = true := by decide +kernel

private def set3_01_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 71 1 0 0x1ffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 71 1 2 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 71 1 3 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 1 105 0x1c000000000000000000))
private theorem set3_01_08_ok : set3_01_08 = true := by decide +kernel

private def set3_01_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 71 1 112 0x18000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 2 0 0x60000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 71 2 3 0xe000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 2 11 0x1c000000000000000000))
private theorem set3_01_09_ok : set3_01_09 = true := by decide +kernel

private def set3_01_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 71 2 18 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 2 19 0x8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 71 2 26 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 2 105 0x3000000000000000000))
private theorem set3_01_10_ok : set3_01_10 = true := by decide +kernel

private def set3_01_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 71 2 112 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 3 2 0x180000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 71 3 3 0x1200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 3 10 0x2000000000000000000))
private theorem set3_01_11_ok : set3_01_11 = true := by decide +kernel

private def set3_01_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 71 3 18 0x4000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 3 105 0xb80000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 71 3 112 0xf80000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 4 3 0xc00000000000000000))
private theorem set3_01_12_ok : set3_01_12 = true := by decide +kernel

private def set3_01_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 71 4 10 0x1600000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 4 105 0x400000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 71 5 10 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 6 10 0x800000000000000000))
private theorem set3_01_13_ok : set3_01_13 = true := by decide +kernel

private def set3_01_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 71 7 3 0xc00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 7 10 0x200000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 71 7 105 0x400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 8 10 0x1c00000000000000000))
private theorem set3_01_14_ok : set3_01_14 = true := by decide +kernel

private def set3_01_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 71 9 10 0x1c00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 10 2 0x80000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 71 10 3 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 10 18 0x4000000000000000000))
private theorem set3_01_15_ok : set3_01_15 = true := by decide +kernel

private def set3_01_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 71 10 105 0x180000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 10 112 0x180000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 71 11 2 0x100000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 11 10 0x2000000000000000000))
private theorem set3_01_16_ok : set3_01_16 = true := by decide +kernel

private def set3_01_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 71 11 105 0xa00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 11 112 0xe00000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 71 12 1 0x400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 12 2 0xa00000000000000000))
private theorem set3_01_17_ok : set3_01_17 = true := by decide +kernel

private def set3_01_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 71 12 10 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 15 1 0x400000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 71 15 2 0xa00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 15 10 0x1000000000000000000))
private theorem set3_01_18_ok : set3_01_18 = true := by decide +kernel

private def set3_01_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 71 18 2 0x300000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 18 11 0x2000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 71 18 18 0x2000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 18 105 0xa00000000000000000))
private theorem set3_01_19_ok : set3_01_19 = true := by decide +kernel

private def set3_01_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 71 18 112 0xa00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 20 0 0x400000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 71 20 2 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 20 10 0x1000000000000000000))
private theorem set3_01_20_ok : set3_01_20 = true := by decide +kernel

private def set3_01_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 71 23 0 0x400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 23 2 0x800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 71 23 10 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 27 0 0x400000000000000000))
private theorem set3_01_21_ok : set3_01_21 = true := by decide +kernel

private def set3_01_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 71 27 2 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 27 10 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 71 66 0 0x400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 66 2 0x800000000000000000))
private theorem set3_01_22_ok : set3_01_22 = true := by decide +kernel

private def set3_01_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 71 66 10 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 105 0 0x3e0000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 71 105 2 0x400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 105 3 0xf800000000000000000))
private theorem set3_01_23_ok : set3_01_23 = true := by decide +kernel

private theorem join3_01 : ((((set3_01_00 &&
    (set3_01_01 &&
    set3_01_02)) &&
    (set3_01_03 &&
    (set3_01_04 &&
    set3_01_05))) &&
    ((set3_01_06 &&
    (set3_01_07 &&
    set3_01_08)) &&
    (set3_01_09 &&
    (set3_01_10 &&
    set3_01_11)))) &&
    (((set3_01_12 &&
    (set3_01_13 &&
    set3_01_14)) &&
    (set3_01_15 &&
    (set3_01_16 &&
    set3_01_17))) &&
    ((set3_01_18 &&
    (set3_01_19 &&
    set3_01_20)) &&
    (set3_01_21 &&
    (set3_01_22 &&
    set3_01_23))))) = true := by
  simp only [set3_01_00_ok, set3_01_01_ok, set3_01_02_ok, set3_01_03_ok, set3_01_04_ok, set3_01_05_ok, set3_01_06_ok, set3_01_07_ok, set3_01_08_ok, set3_01_09_ok, set3_01_10_ok, set3_01_11_ok, set3_01_12_ok, set3_01_13_ok, set3_01_14_ok, set3_01_15_ok, set3_01_16_ok, set3_01_17_ok, set3_01_18_ok, set3_01_19_ok, set3_01_20_ok, set3_01_21_ok, set3_01_22_ok, set3_01_23_ok, Bool.and_true]

theorem verified3_01 : sliceCheck 3 matrixRows3 group3_01 = true := by
  rw [← quickCheck_eq]
  have h := join3_01
  simp only [set3_01_00, set3_01_01, set3_01_02, set3_01_03, set3_01_04, set3_01_05, set3_01_06, set3_01_07, set3_01_08, set3_01_09, set3_01_10, set3_01_11, set3_01_12, set3_01_13, set3_01_14, set3_01_15, set3_01_16, set3_01_17, set3_01_18, set3_01_19, set3_01_20, set3_01_21, set3_01_22, set3_01_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_01, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_01
