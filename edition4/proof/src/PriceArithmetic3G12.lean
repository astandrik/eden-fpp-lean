import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_12_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 113 4 0x100000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 113 7 0x100000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 113 11 0x100000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 113 18 0x100000000000000000))
private theorem set3_12_00_ok : set3_12_00 = true := by decide +kernel

private def set3_12_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 113 32 0x30000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 113 50 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 113 52 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 113 53 0x20000000000000000000))
private theorem set3_12_01_ok : set3_12_01 = true := by decide +kernel

private def set3_12_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 113 67 0x18000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 113 69 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 113 89 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 113 90 0x20000000000000000000))
private theorem set3_12_02_ok : set3_12_02 = true := by decide +kernel

private def set3_12_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 113 105 0x100000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 120 11 0x100000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 120 18 0x100000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 120 32 0x30000000000000000000))
private theorem set3_12_03_ok : set3_12_03 = true := by decide +kernel

private def set3_12_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 120 49 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 120 67 0x18000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 120 69 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 120 88 0x20000000000000000000))
private theorem set3_12_04_ok : set3_12_04 = true := by decide +kernel

private def set3_12_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 120 105 0x100000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 121 4 0x100000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 121 7 0x100000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 128 4 0x100000000000000000))
private theorem set3_12_05_ok : set3_12_05 = true := by decide +kernel

private def set3_12_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 128 7 0x100000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 0 0 0xffffffffffffc0000000007ffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 81 0 3 0x18000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 0 105 0xd1e800000000000000000))
private theorem set3_12_06_ok : set3_12_06 = true := by decide +kernel

private def set3_12_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 0 112 0x1000400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 1 3 0x2000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 1 105 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 1 112 0x800000000000000000))
private theorem set3_12_07_ok : set3_12_07 = true := by decide +kernel

private def set3_12_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 2 0 0x3fe000000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 2 1 0x80000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 2 2 0x400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 2 3 0x1925000000000000000000))
private theorem set3_12_08_ok : set3_12_08 = true := by decide +kernel

private def set3_12_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 2 11 0x3a000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 2 19 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 2 105 0x12a0700000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 2 112 0x80f180000000000000000))
private theorem set3_12_09_ok : set3_12_09 = true := by decide +kernel

private def set3_12_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 2 113 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 3 0 0x1ffe000000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 3 2 0xb00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 3 3 0x6c0000000000000000000))
private theorem set3_12_10_ok : set3_12_10 = true := by decide +kernel

private def set3_12_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 3 10 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 3 11 0x1fc4000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 3 18 0x1006000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 3 19 0xfb8000000000000000000))
private theorem set3_12_11_ok : set3_12_11 = true := by decide +kernel

private def set3_12_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 3 26 0x800000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 3 27 0x408000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 3 28 0x3f0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 3 31 0x3c0000000000000000000))
private theorem set3_12_12_ok : set3_12_12 = true := by decide +kernel

private def set3_12_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 3 32 0x30000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 3 49 0x30000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 3 66 0x418000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 3 67 0x240000000000000000000))
private theorem set3_12_13_ok : set3_12_13 = true := by decide +kernel

private def set3_12_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 3 68 0x1a0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 3 69 0x1a0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 3 86 0x380000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 3 87 0x60000000000000000000))
private theorem set3_12_14_ok : set3_12_14 = true := by decide +kernel

private def set3_12_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 3 88 0x60000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 3 105 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 3 112 0x670200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 3 113 0x80000000000000000000))
private theorem set3_12_15_ok : set3_12_15 = true := by decide +kernel

private def set3_12_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 3 121 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 3 128 0x180000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 10 0 0x1ffc000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 10 2 0xb00000000000000000))
private theorem set3_12_16_ok : set3_12_16 = true := by decide +kernel

private def set3_12_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 10 3 0x600000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 10 10 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 10 11 0x1e04000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 10 18 0x2000000000000000000))
private theorem set3_12_17_ok : set3_12_17 = true := by decide +kernel

private def set3_12_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 10 19 0xc2c000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 10 28 0x280000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 10 112 0x30200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 10 113 0x680000000000000000000))
private theorem set3_12_18_ok : set3_12_18 = true := by decide +kernel

private def set3_12_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 10 120 0x600000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 11 0 0x2000000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 11 3 0xc0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 11 11 0x1c0000000000000000000))
private theorem set3_12_19_ok : set3_12_19 = true := by decide +kernel

private def set3_12_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 11 18 0x1000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 11 19 0x390000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 11 26 0x1c000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 11 27 0xc60000000000000000000))
private theorem set3_12_20_ok : set3_12_20 = true := by decide +kernel

private def set3_12_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 11 28 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 11 31 0x380000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 11 66 0xc40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 11 67 0x2a0000000000000000000))
private theorem set3_12_21_ok : set3_12_21 = true := by decide +kernel

private def set3_12_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 11 68 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 11 69 0x100000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 11 86 0x3a0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 11 105 0x40000000000000000000))
private theorem set3_12_22_ok : set3_12_22 = true := by decide +kernel

private def set3_12_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 11 112 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 11 120 0x80000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 11 121 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 11 128 0x100000000000000000000))
private theorem set3_12_23_ok : set3_12_23 = true := by decide +kernel

private theorem join3_12 : ((((set3_12_00 &&
    (set3_12_01 &&
    set3_12_02)) &&
    (set3_12_03 &&
    (set3_12_04 &&
    set3_12_05))) &&
    ((set3_12_06 &&
    (set3_12_07 &&
    set3_12_08)) &&
    (set3_12_09 &&
    (set3_12_10 &&
    set3_12_11)))) &&
    (((set3_12_12 &&
    (set3_12_13 &&
    set3_12_14)) &&
    (set3_12_15 &&
    (set3_12_16 &&
    set3_12_17))) &&
    ((set3_12_18 &&
    (set3_12_19 &&
    set3_12_20)) &&
    (set3_12_21 &&
    (set3_12_22 &&
    set3_12_23))))) = true := by
  simp only [set3_12_00_ok, set3_12_01_ok, set3_12_02_ok, set3_12_03_ok, set3_12_04_ok, set3_12_05_ok, set3_12_06_ok, set3_12_07_ok, set3_12_08_ok, set3_12_09_ok, set3_12_10_ok, set3_12_11_ok, set3_12_12_ok, set3_12_13_ok, set3_12_14_ok, set3_12_15_ok, set3_12_16_ok, set3_12_17_ok, set3_12_18_ok, set3_12_19_ok, set3_12_20_ok, set3_12_21_ok, set3_12_22_ok, set3_12_23_ok, Bool.and_true]

theorem verified3_12 : sliceCheck 3 matrixRows3 group3_12 = true := by
  rw [← quickCheck_eq]
  have h := join3_12
  simp only [set3_12_00, set3_12_01, set3_12_02, set3_12_03, set3_12_04, set3_12_05, set3_12_06, set3_12_07, set3_12_08, set3_12_09, set3_12_10, set3_12_11, set3_12_12, set3_12_13, set3_12_14, set3_12_15, set3_12_16, set3_12_17, set3_12_18, set3_12_19, set3_12_20, set3_12_21, set3_12_22, set3_12_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_12, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_12
