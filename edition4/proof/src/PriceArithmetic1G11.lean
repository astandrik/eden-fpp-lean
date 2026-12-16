import PriceWindow
import PriceData1
import PricePlan1

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set1_11_00 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 3 105 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 3 112 0x670000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 3 113 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 3 120 0x80000000000000000000))
private theorem set1_11_00_ok : set1_11_00 = true := by decide +kernel

private def set1_11_01 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 3 121 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 3 128 0x100000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 10 0 0x3ffc000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 10 3 0x600000000000000000000))
private theorem set1_11_01_ok : set1_11_01 = true := by decide +kernel

private def set1_11_02 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 10 11 0x1e00000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 10 19 0xc2c000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 10 26 0x4000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 10 112 0x30000000000000000000))
private theorem set1_11_02_ok : set1_11_02 = true := by decide +kernel

private def set1_11_03 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 11 0 0x2000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 11 3 0xc0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 11 11 0x1c0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 11 18 0x1010000000000000000000))
private theorem set1_11_03_ok : set1_11_03 = true := by decide +kernel

private def set1_11_04 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 11 19 0x380000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 11 26 0x8000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 11 27 0xce0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 11 28 0x300000000000000000000))
private theorem set1_11_04_ok : set1_11_04 = true := by decide +kernel

private def set1_11_05 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 11 31 0x300000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 11 66 0xce0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 11 67 0x300000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 11 86 0x300000000000000000000))
private theorem set1_11_05_ok : set1_11_05 = true := by decide +kernel

private def set1_11_06 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 11 105 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 11 112 0x640000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 11 113 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 11 120 0x180000000000000000000))
private theorem set1_11_06_ok : set1_11_06 = true := by decide +kernel

private def set1_11_07 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 18 0 0x2000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 18 3 0x80000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 18 11 0x1c0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 18 18 0x1000000000000000000000))
private theorem set1_11_07_ok : set1_11_07 = true := by decide +kernel

private def set1_11_08 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 18 19 0x390000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 18 27 0xc08000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 18 28 0x380000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 18 31 0x300000000000000000000))
private theorem set1_11_08_ok : set1_11_08 = true := by decide +kernel

private def set1_11_09 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 18 66 0x800000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 18 67 0x600000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 18 68 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 18 69 0x180000000000000000000))
private theorem set1_11_09_ok : set1_11_09 = true := by decide +kernel

private def set1_11_10 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 18 86 0x780000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 18 105 0x40000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 18 112 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 18 113 0x480000000000000000000))
private theorem set1_11_10_ok : set1_11_10 = true := by decide +kernel

private def set1_11_11 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 18 120 0x400000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 19 3 0x40000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 19 27 0x70000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 19 31 0x80000000000000000000))
private theorem set1_11_11_ok : set1_11_11 = true := by decide +kernel

private def set1_11_12 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 19 66 0x78000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 19 112 0x40000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 19 120 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 26 3 0x40000000000000000000))
private theorem set1_11_12_ok : set1_11_12 = true := by decide +kernel

private def set1_11_13 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 26 28 0x60000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 26 31 0xc0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 26 66 0x18000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 26 67 0x60000000000000000000))
private theorem set1_11_13_ok : set1_11_13 = true := by decide +kernel

private def set1_11_14 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 26 86 0x60000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 26 112 0x40000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 27 27 0x10000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 27 31 0x20000000000000000000))
private theorem set1_11_14_ok : set1_11_14 = true := by decide +kernel

private def set1_11_15 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 27 120 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 66 27 0x10000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 66 120 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 66 121 0x100000000000000000000))
private theorem set1_11_15_ok : set1_11_15 = true := by decide +kernel

private def set1_11_16 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 66 128 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 67 32 0x20000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 67 49 0x20000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 86 31 0x20000000000000000000))
private theorem set1_11_16_ok : set1_11_16 = true := by decide +kernel

private def set1_11_17 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 105 0 0x3ffffe000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 105 1 0x700000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 105 2 0x1800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 105 3 0x1fe0000000000000000000))
private theorem set1_11_17_ok : set1_11_17 = true := by decide +kernel

private def set1_11_18 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 105 10 0x100e000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 105 11 0xff0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 105 18 0x10000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 105 19 0xfe0000000000000000000))
private theorem set1_11_18_ok : set1_11_18 = true := by decide +kernel

private def set1_11_19 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 105 26 0x800000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 105 27 0x4e0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 105 28 0x300000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 105 31 0x300000000000000000000))
private theorem set1_11_19_ok : set1_11_19 = true := by decide +kernel

private def set1_11_20 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 105 66 0x400000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 105 67 0x260000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 105 68 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 105 69 0x180000000000000000000))
private theorem set1_11_20_ok : set1_11_20 = true := by decide +kernel

private def set1_11_21 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 105 86 0x3e0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 105 105 0x12e0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 105 112 0x1e7f200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 105 113 0x180000000000000000000))
private theorem set1_11_21_ok : set1_11_21 = true := by decide +kernel

private def set1_11_22 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 105 120 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 112 0 0x3ffffe000480000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 112 1 0x300000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 112 2 0x1800000000000000000))
private theorem set1_11_22_ok : set1_11_22 = true := by decide +kernel

private def set1_11_23 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 79 112 3 0x1fe6000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 112 10 0x2000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 79 112 11 0x1f7c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 79 112 12 0x80000000000000000000))
private theorem set1_11_23_ok : set1_11_23 = true := by decide +kernel

private theorem join1_11 : ((((set1_11_00 &&
    (set1_11_01 &&
    set1_11_02)) &&
    (set1_11_03 &&
    (set1_11_04 &&
    set1_11_05))) &&
    ((set1_11_06 &&
    (set1_11_07 &&
    set1_11_08)) &&
    (set1_11_09 &&
    (set1_11_10 &&
    set1_11_11)))) &&
    (((set1_11_12 &&
    (set1_11_13 &&
    set1_11_14)) &&
    (set1_11_15 &&
    (set1_11_16 &&
    set1_11_17))) &&
    ((set1_11_18 &&
    (set1_11_19 &&
    set1_11_20)) &&
    (set1_11_21 &&
    (set1_11_22 &&
    set1_11_23))))) = true := by
  simp only [set1_11_00_ok, set1_11_01_ok, set1_11_02_ok, set1_11_03_ok, set1_11_04_ok, set1_11_05_ok, set1_11_06_ok, set1_11_07_ok, set1_11_08_ok, set1_11_09_ok, set1_11_10_ok, set1_11_11_ok, set1_11_12_ok, set1_11_13_ok, set1_11_14_ok, set1_11_15_ok, set1_11_16_ok, set1_11_17_ok, set1_11_18_ok, set1_11_19_ok, set1_11_20_ok, set1_11_21_ok, set1_11_22_ok, set1_11_23_ok, Bool.and_true]

theorem verified1_11 : sliceCheck 1 matrixRows1 group1_11 = true := by
  rw [← quickCheck_eq]
  have h := join1_11
  simp only [set1_11_00, set1_11_01, set1_11_02, set1_11_03, set1_11_04, set1_11_05, set1_11_06, set1_11_07, set1_11_08, set1_11_09, set1_11_10, set1_11_11, set1_11_12, set1_11_13, set1_11_14, set1_11_15, set1_11_16, set1_11_17, set1_11_18, set1_11_19, set1_11_20, set1_11_21, set1_11_22, set1_11_23, Bool.and_assoc] at h
  simp only [quickCheck, group1_11, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified1_11
