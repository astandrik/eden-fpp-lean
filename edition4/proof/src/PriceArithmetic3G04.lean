import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_04_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 75 1 112 0x44000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 2 10 0xe0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 75 2 105 0x14000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 3 0 0x37e0000000000000000))
private theorem set3_04_00_ok : set3_04_00 = true := by decide +kernel

private def set3_04_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 75 3 1 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 3 2 0xc000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 75 3 10 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 3 112 0x10800000000000000000))
private theorem set3_04_01_ok : set3_04_01 = true := by decide +kernel

private def set3_04_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 75 10 0 0x20000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 10 2 0xc000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 75 10 10 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 10 105 0x1000000000000000000))
private theorem set3_04_02_ok : set3_04_02 = true := by decide +kernel

private def set3_04_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 75 10 112 0x12000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 11 0 0x40000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 75 11 1 0x2000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 11 2 0xf80000000000000000))
private theorem set3_04_03_ok : set3_04_03 = true := by decide +kernel

private def set3_04_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 75 11 3 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 11 10 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 75 11 105 0xf80000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 11 112 0x1180000000000000000))
private theorem set3_04_04_ok : set3_04_04 = true := by decide +kernel

private def set3_04_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 75 11 113 0xe00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 11 120 0x600000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 75 12 121 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 12 128 0x800000000000000000))
private theorem set3_04_05_ok : set3_04_05 = true := by decide +kernel

private def set3_04_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 75 15 121 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 15 128 0x800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 75 18 1 0x2000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 18 3 0x1000000000000000000))
private theorem set3_04_06_ok : set3_04_06 = true := by decide +kernel

private def set3_04_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 75 18 10 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 18 112 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 75 19 0 0x40000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 19 2 0x400000000000000000))
private theorem set3_04_07_ok : set3_04_07 = true := by decide +kernel

private def set3_04_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 75 19 3 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 19 10 0x800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 75 19 105 0xc00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 19 112 0x80000000000000000))
private theorem set3_04_08_ok : set3_04_08 = true := by decide +kernel

private def set3_04_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 75 20 2 0x280000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 20 3 0x100000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 75 20 10 0x100000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 20 105 0x380000000000000000))
private theorem set3_04_09_ok : set3_04_09 = true := by decide +kernel

private def set3_04_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 75 20 113 0xe00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 20 121 0xc00000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 75 21 112 0x100000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 21 120 0x200000000000000000))
private theorem set3_04_10_ok : set3_04_10 = true := by decide +kernel

private def set3_04_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 75 21 128 0xc00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 22 112 0x100000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 75 22 120 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 22 128 0xc00000000000000000))
private theorem set3_04_11_ok : set3_04_11 = true := by decide +kernel

private def set3_04_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 75 23 2 0x280000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 23 3 0x100000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 75 23 10 0x100000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 23 105 0x380000000000000000))
private theorem set3_04_12_ok : set3_04_12 = true := by decide +kernel

private def set3_04_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 75 23 113 0xe00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 23 121 0xc00000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 75 24 112 0x100000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 24 120 0x200000000000000000))
private theorem set3_04_13_ok : set3_04_13 = true := by decide +kernel

private def set3_04_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 75 24 128 0xc00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 25 112 0x100000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 75 25 120 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 25 128 0xc00000000000000000))
private theorem set3_04_14_ok : set3_04_14 = true := by decide +kernel

private def set3_04_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 75 26 0 0x40000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 26 2 0xe80000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 75 26 105 0xe80000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 26 112 0x180000000000000000))
private theorem set3_04_15_ok : set3_04_15 = true := by decide +kernel

private def set3_04_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 75 26 113 0xc00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 26 120 0x400000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 75 27 1 0x100000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 27 112 0x200000000000000000))
private theorem set3_04_16_ok : set3_04_16 = true := by decide +kernel

private def set3_04_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 75 27 120 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 66 1 0x100000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 75 66 112 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 66 120 0x800000000000000000))
private theorem set3_04_17_ok : set3_04_17 = true := by decide +kernel

private def set3_04_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 75 105 0 0x3fe0000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 105 1 0x4000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 75 105 2 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 105 10 0xf0000000000000000000))
private theorem set3_04_18_ok : set3_04_18 = true := by decide +kernel

private def set3_04_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 75 105 105 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 105 112 0x10000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 75 112 0 0x77f0000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 112 1 0x800000000000000000))
private theorem set3_04_19_ok : set3_04_19 = true := by decide +kernel

private def set3_04_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 75 112 2 0x38000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 112 10 0x4c0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 75 112 18 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 112 105 0x10000000000000000000))
private theorem set3_04_20_ok : set3_04_20 = true := by decide +kernel

private def set3_04_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 75 112 112 0x50800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 0 0 0xffffffffe7fffffffe00007ffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 76 0 3 0x7d0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 0 11 0x200000000000000000000))
private theorem set3_04_21_ok : set3_04_21 = true := by decide +kernel

private def set3_04_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 0 105 0xfe8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 0 112 0xf0c000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 1 0 0x800000001000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 1 1 0x1000000000000000000000000000000))
private theorem set3_04_22_ok : set3_04_22 = true := by decide +kernel

private def set3_04_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 1 11 0x500000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 1 105 0x4000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 1 112 0x1000000000080000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 2 2 0x800000000000000000000))
private theorem set3_04_23_ok : set3_04_23 = true := by decide +kernel

private theorem join3_04 : ((((set3_04_00 &&
    (set3_04_01 &&
    set3_04_02)) &&
    (set3_04_03 &&
    (set3_04_04 &&
    set3_04_05))) &&
    ((set3_04_06 &&
    (set3_04_07 &&
    set3_04_08)) &&
    (set3_04_09 &&
    (set3_04_10 &&
    set3_04_11)))) &&
    (((set3_04_12 &&
    (set3_04_13 &&
    set3_04_14)) &&
    (set3_04_15 &&
    (set3_04_16 &&
    set3_04_17))) &&
    ((set3_04_18 &&
    (set3_04_19 &&
    set3_04_20)) &&
    (set3_04_21 &&
    (set3_04_22 &&
    set3_04_23))))) = true := by
  simp only [set3_04_00_ok, set3_04_01_ok, set3_04_02_ok, set3_04_03_ok, set3_04_04_ok, set3_04_05_ok, set3_04_06_ok, set3_04_07_ok, set3_04_08_ok, set3_04_09_ok, set3_04_10_ok, set3_04_11_ok, set3_04_12_ok, set3_04_13_ok, set3_04_14_ok, set3_04_15_ok, set3_04_16_ok, set3_04_17_ok, set3_04_18_ok, set3_04_19_ok, set3_04_20_ok, set3_04_21_ok, set3_04_22_ok, set3_04_23_ok, Bool.and_true]

theorem verified3_04 : sliceCheck 3 matrixRows3 group3_04 = true := by
  rw [← quickCheck_eq]
  have h := join3_04
  simp only [set3_04_00, set3_04_01, set3_04_02, set3_04_03, set3_04_04, set3_04_05, set3_04_06, set3_04_07, set3_04_08, set3_04_09, set3_04_10, set3_04_11, set3_04_12, set3_04_13, set3_04_14, set3_04_15, set3_04_16, set3_04_17, set3_04_18, set3_04_19, set3_04_20, set3_04_21, set3_04_22, set3_04_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_04, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_04
