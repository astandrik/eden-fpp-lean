import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_15_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 0 3 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 0 105 0x1c0c000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 0 112 0x1000300000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 0 113 0x100000000000000000000))
private theorem set3_15_00_ok : set3_15_00 = true := by decide +kernel

private def set3_15_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 1 0 0x20000000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 1 1 0x100000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 1 2 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 1 3 0x8000000000000000000))
private theorem set3_15_01_ok : set3_15_01 = true := by decide +kernel

private def set3_15_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 1 105 0x2200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 2 0 0x1e000000000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 2 2 0x400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 2 3 0x1907000000000000000000))
private theorem set3_15_02_ok : set3_15_02 = true := by decide +kernel

private def set3_15_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 2 11 0x28000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 2 19 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 2 28 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 2 105 0x3b1c00000000000000000))
private theorem set3_15_03_ok : set3_15_03 = true := by decide +kernel

private def set3_15_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 2 112 0x9c00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 2 113 0x80000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 3 0 0x1ffe000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 3 2 0x800000000000000000))
private theorem set3_15_04_ok : set3_15_04 = true := by decide +kernel

private def set3_15_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 3 3 0x6e0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 3 10 0x3000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 3 11 0x1fd4000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 3 18 0x100c000000000000000000))
private theorem set3_15_05_ok : set3_15_05 = true := by decide +kernel

private def set3_15_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 3 19 0xfb0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 3 26 0x800000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 3 27 0x410000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 3 28 0x260000000000000000000))
private theorem set3_15_06_ok : set3_15_06 = true := by decide +kernel

private def set3_15_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 3 29 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 3 30 0x100000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 3 31 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 3 32 0x3a0000000000000000000))
private theorem set3_15_07_ok : set3_15_07 = true := by decide +kernel

private def set3_15_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 3 49 0x3a0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 3 66 0x10000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 3 67 0x640000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 3 68 0x1a0000000000000000000))
private theorem set3_15_08_ok : set3_15_08 = true := by decide +kernel

private def set3_15_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 3 69 0x1a0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 3 86 0x4a0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 3 87 0x340000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 3 88 0x340000000000000000000))
private theorem set3_15_09_ok : set3_15_09 = true := by decide +kernel

private def set3_15_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 3 105 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 3 112 0xe76000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 3 120 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 3 121 0x100000000000000000000))
private theorem set3_15_10_ok : set3_15_10 = true := by decide +kernel

private def set3_15_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 3 128 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 10 0 0x1ffc000000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 10 2 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 10 3 0x620000000000000000000))
private theorem set3_15_11_ok : set3_15_11 = true := by decide +kernel

private def set3_15_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 10 10 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 10 11 0x1e16000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 10 18 0x2000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 10 19 0x1c3c000000000000000000))
private theorem set3_15_12_ok : set3_15_12 = true := by decide +kernel

private def set3_15_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 10 28 0x440000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 10 68 0x180000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 10 87 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 10 112 0x836000000000000000000))
private theorem set3_15_13_ok : set3_15_13 = true := by decide +kernel

private def set3_15_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 10 113 0x400000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 10 120 0x400000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 11 0 0x2000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 11 3 0xc0000000000000000000))
private theorem set3_15_14_ok : set3_15_14 = true := by decide +kernel

private def set3_15_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 11 11 0x1c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 11 19 0x380000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 11 26 0x100c000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 11 27 0x810000000000000000000))
private theorem set3_15_15_ok : set3_15_15 = true := by decide +kernel

private def set3_15_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 11 28 0x220000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 11 29 0x100000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 11 30 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 11 31 0x5c0000000000000000000))
private theorem set3_15_16_ok : set3_15_16 = true := by decide +kernel

private def set3_15_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 11 32 0x220000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 11 49 0x220000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 11 66 0x810000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 11 67 0x640000000000000000000))
private theorem set3_15_17_ok : set3_15_17 = true := by decide +kernel

private def set3_15_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 11 68 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 11 69 0x1a0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 11 86 0x620000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 11 87 0x40000000000000000000))
private theorem set3_15_18_ok : set3_15_18 = true := by decide +kernel

private def set3_15_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 11 88 0x1c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 11 105 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 11 112 0x240000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 11 120 0x80000000000000000000))
private theorem set3_15_19_ok : set3_15_19 = true := by decide +kernel

private def set3_15_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 11 121 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 11 128 0x100000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 18 2 0x2000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 18 11 0x140000000000000000000))
private theorem set3_15_20_ok : set3_15_20 = true := by decide +kernel

private def set3_15_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 18 26 0x1004000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 18 27 0x8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 18 28 0xa20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 18 31 0xc00000000000000000000))
private theorem set3_15_21_ok : set3_15_21 = true := by decide +kernel

private def set3_15_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 18 32 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 18 66 0x800000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 18 67 0x400000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 18 68 0x200000000000000000000))
private theorem set3_15_22_ok : set3_15_22 = true := by decide +kernel

private def set3_15_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 18 69 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 18 87 0x600000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 18 88 0x780000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 18 105 0x2000000000000000000000))
private theorem set3_15_23_ok : set3_15_23 = true := by decide +kernel

private theorem join3_15 : ((((set3_15_00 &&
    (set3_15_01 &&
    set3_15_02)) &&
    (set3_15_03 &&
    (set3_15_04 &&
    set3_15_05))) &&
    ((set3_15_06 &&
    (set3_15_07 &&
    set3_15_08)) &&
    (set3_15_09 &&
    (set3_15_10 &&
    set3_15_11)))) &&
    (((set3_15_12 &&
    (set3_15_13 &&
    set3_15_14)) &&
    (set3_15_15 &&
    (set3_15_16 &&
    set3_15_17))) &&
    ((set3_15_18 &&
    (set3_15_19 &&
    set3_15_20)) &&
    (set3_15_21 &&
    (set3_15_22 &&
    set3_15_23))))) = true := by
  simp only [set3_15_00_ok, set3_15_01_ok, set3_15_02_ok, set3_15_03_ok, set3_15_04_ok, set3_15_05_ok, set3_15_06_ok, set3_15_07_ok, set3_15_08_ok, set3_15_09_ok, set3_15_10_ok, set3_15_11_ok, set3_15_12_ok, set3_15_13_ok, set3_15_14_ok, set3_15_15_ok, set3_15_16_ok, set3_15_17_ok, set3_15_18_ok, set3_15_19_ok, set3_15_20_ok, set3_15_21_ok, set3_15_22_ok, set3_15_23_ok, Bool.and_true]

theorem verified3_15 : sliceCheck 3 matrixRows3 group3_15 = true := by
  rw [← quickCheck_eq]
  have h := join3_15
  simp only [set3_15_00, set3_15_01, set3_15_02, set3_15_03, set3_15_04, set3_15_05, set3_15_06, set3_15_07, set3_15_08, set3_15_09, set3_15_10, set3_15_11, set3_15_12, set3_15_13, set3_15_14, set3_15_15, set3_15_16, set3_15_17, set3_15_18, set3_15_19, set3_15_20, set3_15_21, set3_15_22, set3_15_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_15, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_15
