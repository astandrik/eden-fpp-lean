import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_14_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 71 34 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 71 52 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 71 53 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 71 70 0x20000000000000000000))
private theorem set3_14_00_ok : set3_14_00 = true := by decide +kernel

private def set3_14_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 71 91 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 71 92 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 86 32 0x30000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 86 49 0x30000000000000000000))
private theorem set3_14_01_ok : set3_14_01 = true := by decide +kernel

private def set3_14_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 86 67 0x18000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 86 68 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 86 69 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 86 87 0x20000000000000000000))
private theorem set3_14_02_ok : set3_14_02 = true := by decide +kernel

private def set3_14_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 86 88 0x60000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 105 0 0x3ffffe000080000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 105 1 0x700000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 105 2 0x1800000000000000000))
private theorem set3_14_03_ok : set3_14_03 = true := by decide +kernel

private def set3_14_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 105 3 0x1fe4000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 105 10 0x2000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 105 11 0x1ffc000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 105 18 0x100c000000000000000000))
private theorem set3_14_04_ok : set3_14_04 = true := by decide +kernel

private def set3_14_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 105 19 0xff0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 105 26 0x800000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 105 27 0x410000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 105 28 0x2e0000000000000000000))
private theorem set3_14_05_ok : set3_14_05 = true := by decide +kernel

private def set3_14_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 105 29 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 105 30 0x100000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 105 31 0x140000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 105 32 0x2a0000000000000000000))
private theorem set3_14_06_ok : set3_14_06 = true := by decide +kernel

private def set3_14_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 105 49 0x2a0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 105 66 0x410000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 105 67 0x240000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 105 68 0x1a0000000000000000000))
private theorem set3_14_07_ok : set3_14_07 = true := by decide +kernel

private def set3_14_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 105 69 0x1a0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 105 86 0x380000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 105 87 0x60000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 105 88 0x60000000000000000000))
private theorem set3_14_08_ok : set3_14_08 = true := by decide +kernel

private def set3_14_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 105 105 0x12e0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 105 112 0xe7f300000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 105 113 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 105 121 0x180000000000000000000))
private theorem set3_14_09_ok : set3_14_09 = true := by decide +kernel

private def set3_14_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 105 128 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 112 0 0x3ffffe000080000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 112 1 0x600000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 112 2 0x900000000000000000))
private theorem set3_14_10_ok : set3_14_10 = true := by decide +kernel

private def set3_14_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 112 3 0x1fa7000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 112 4 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 112 7 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 112 10 0x3000000000000000000))
private theorem set3_14_11_ok : set3_14_11 = true := by decide +kernel

private def set3_14_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 112 11 0x1f7c000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 112 12 0x80000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 112 15 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 112 18 0x1000000000000000000000))
private theorem set3_14_12_ok : set3_14_12 = true := by decide +kernel

private def set3_14_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 112 19 0xffc000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 112 27 0xc0c000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 112 28 0x2f0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 112 29 0x100000000000000000000))
private theorem set3_14_13_ok : set3_14_13 = true := by decide +kernel

private def set3_14_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 112 30 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 112 32 0x3c0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 112 49 0x3d0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 112 50 0x20000000000000000000))
private theorem set3_14_14_ok : set3_14_14 = true := by decide +kernel

private def set3_14_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 112 66 0x804000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 112 67 0x658000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 112 68 0x1a0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 112 69 0x100000000000000000000))
private theorem set3_14_15_ok : set3_14_15 = true := by decide +kernel

private def set3_14_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 112 70 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 112 71 0x80000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 112 86 0x418000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 112 87 0x3e0000000000000000000))
private theorem set3_14_16_ok : set3_14_16 = true := by decide +kernel

private def set3_14_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 112 88 0x380000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 112 89 0x60000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 112 90 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 112 105 0x12a1100000000000000000))
private theorem set3_14_17_ok : set3_14_17 = true := by decide +kernel

private def set3_14_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 112 107 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 112 108 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 112 109 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 112 112 0xa3fb00000000000000000))
private theorem set3_14_18_ok : set3_14_18 = true := by decide +kernel

private def set3_14_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 112 113 0x5c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 112 120 0x440000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 112 121 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 112 128 0x180000000000000000000))
private theorem set3_14_19_ok : set3_14_19 = true := by decide +kernel

private def set3_14_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 113 32 0x30000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 113 51 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 113 69 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 113 90 0x20000000000000000000))
private theorem set3_14_20_ok : set3_14_20 = true := by decide +kernel

private def set3_14_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 120 32 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 120 33 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 120 70 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 120 71 0x20000000000000000000))
private theorem set3_14_21_ok : set3_14_21 = true := by decide +kernel

private def set3_14_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 121 34 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 121 51 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 121 90 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 128 34 0x20000000000000000000))
private theorem set3_14_22_ok : set3_14_22 = true := by decide +kernel

private def set3_14_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 128 52 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 128 53 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 128 90 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 0 0 0xfffffffffffffc00000000fffffffffffffffff))
private theorem set3_14_23_ok : set3_14_23 = true := by decide +kernel

private theorem join3_14 : ((((set3_14_00 &&
    (set3_14_01 &&
    set3_14_02)) &&
    (set3_14_03 &&
    (set3_14_04 &&
    set3_14_05))) &&
    ((set3_14_06 &&
    (set3_14_07 &&
    set3_14_08)) &&
    (set3_14_09 &&
    (set3_14_10 &&
    set3_14_11)))) &&
    (((set3_14_12 &&
    (set3_14_13 &&
    set3_14_14)) &&
    (set3_14_15 &&
    (set3_14_16 &&
    set3_14_17))) &&
    ((set3_14_18 &&
    (set3_14_19 &&
    set3_14_20)) &&
    (set3_14_21 &&
    (set3_14_22 &&
    set3_14_23))))) = true := by
  simp only [set3_14_00_ok, set3_14_01_ok, set3_14_02_ok, set3_14_03_ok, set3_14_04_ok, set3_14_05_ok, set3_14_06_ok, set3_14_07_ok, set3_14_08_ok, set3_14_09_ok, set3_14_10_ok, set3_14_11_ok, set3_14_12_ok, set3_14_13_ok, set3_14_14_ok, set3_14_15_ok, set3_14_16_ok, set3_14_17_ok, set3_14_18_ok, set3_14_19_ok, set3_14_20_ok, set3_14_21_ok, set3_14_22_ok, set3_14_23_ok, Bool.and_true]

theorem verified3_14 : sliceCheck 3 matrixRows3 group3_14 = true := by
  rw [← quickCheck_eq]
  have h := join3_14
  simp only [set3_14_00, set3_14_01, set3_14_02, set3_14_03, set3_14_04, set3_14_05, set3_14_06, set3_14_07, set3_14_08, set3_14_09, set3_14_10, set3_14_11, set3_14_12, set3_14_13, set3_14_14, set3_14_15, set3_14_16, set3_14_17, set3_14_18, set3_14_19, set3_14_20, set3_14_21, set3_14_22, set3_14_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_14, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_14
