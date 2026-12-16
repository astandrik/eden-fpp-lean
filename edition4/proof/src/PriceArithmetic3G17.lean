import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_17_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 105 66 0x60000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 105 67 0x280000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 105 68 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 105 69 0x100000000000000000000))
private theorem set3_17_00_ok : set3_17_00 = true := by decide +kernel

private def set3_17_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 105 86 0x380000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 105 105 0x3f1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 105 112 0xeff000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 105 120 0x100000000000000000000))
private theorem set3_17_01_ok : set3_17_01 = true := by decide +kernel

private def set3_17_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 112 0 0x3fffe000400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 112 1 0x300000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 112 2 0x3800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 112 3 0x1fec000000000000000000))
private theorem set3_17_02_ok : set3_17_02 = true := by decide +kernel

private def set3_17_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 112 10 0xc000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 112 11 0x1ff0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 112 18 0x1010000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 112 19 0xfe0000000000000000000))
private theorem set3_17_03_ok : set3_17_03 = true := by decide +kernel

private def set3_17_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 112 26 0x800000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 112 27 0x460000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 112 28 0x380000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 112 31 0x180000000000000000000))
private theorem set3_17_04_ok : set3_17_04 = true := by decide +kernel

private def set3_17_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 112 32 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 112 49 0x200000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 112 66 0x440000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 112 67 0x220000000000000000000))
private theorem set3_17_05_ok : set3_17_05 = true := by decide +kernel

private def set3_17_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 112 68 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 112 69 0x180000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 112 86 0x1a0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 112 87 0x200000000000000000000))
private theorem set3_17_06_ok : set3_17_06 = true := by decide +kernel

private def set3_17_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 112 88 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 112 105 0x3f3800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 82 112 112 0xe7f800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 82 112 113 0x80000000000000000000))
private theorem set3_17_07_ok : set3_17_07 = true := by decide +kernel

private def set3_17_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 82 112 120 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 0 0 0xffffffffffffffe0000001fffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 83 0 1 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 0 3 0x1000000000000000000000))
private theorem set3_17_08_ok : set3_17_08 = true := by decide +kernel

private def set3_17_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 0 105 0x1c00000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 0 112 0x200000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 2 0 0x1e00000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 2 3 0x81e000000000000000000))
private theorem set3_17_09_ok : set3_17_09 = true := by decide +kernel

private def set3_17_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 2 68 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 2 105 0x39f800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 2 112 0x1000400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 2 113 0x180000000000000000000))
private theorem set3_17_10_ok : set3_17_10 = true := by decide +kernel

private def set3_17_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 3 0 0x1fe000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 3 1 0x400000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 3 2 0x1800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 3 3 0x7e0000000000000000000))
private theorem set3_17_11_ok : set3_17_11 = true := by decide +kernel

private def set3_17_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 3 10 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 3 11 0x1ff8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 3 18 0x1008000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 3 19 0xff0000000000000000000))
private theorem set3_17_12_ok : set3_17_12 = true := by decide +kernel

private def set3_17_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 3 26 0x810000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 3 27 0x460000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 3 28 0x380000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 3 31 0x380000000000000000000))
private theorem set3_17_13_ok : set3_17_13 = true := by decide +kernel

private def set3_17_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 3 66 0x460000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 3 67 0x200000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 3 69 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 3 86 0x380000000000000000000))
private theorem set3_17_14_ok : set3_17_14 = true := by decide +kernel

private def set3_17_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 3 105 0x60000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 3 112 0xe7f800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 3 120 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 10 0 0x1f8000000000000000000000))
private theorem set3_17_15_ok : set3_17_15 = true := by decide +kernel

private def set3_17_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 10 1 0x400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 10 3 0x721000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 10 11 0x183e000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 10 19 0x1c48000000000000000000))
private theorem set3_17_16_ok : set3_17_16 = true := by decide +kernel

private def set3_17_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 10 28 0x4c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 10 68 0x200000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 10 87 0x780000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 10 105 0x20000000000000000000))
private theorem set3_17_17_ok : set3_17_17 = true := by decide +kernel

private def set3_17_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 10 112 0x80d800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 10 113 0x440000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 10 120 0x440000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 10 121 0x100000000000000000000))
private theorem set3_17_18_ok : set3_17_18 = true := by decide +kernel

private def set3_17_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 10 128 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 11 0 0x6000000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 11 2 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 11 3 0xc0000000000000000000))
private theorem set3_17_19_ok : set3_17_19 = true := by decide +kernel

private def set3_17_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 11 10 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 11 11 0x740000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 11 12 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 11 15 0x80000000000000000000))
private theorem set3_17_20_ok : set3_17_20 = true := by decide +kernel

private def set3_17_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 11 18 0x2000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 11 19 0x3b4000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 11 26 0x100c000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 11 27 0x810000000000000000000))
private theorem set3_17_21_ok : set3_17_21 = true := by decide +kernel

private def set3_17_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 11 28 0x220000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 11 29 0x100000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 11 30 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 11 31 0x440000000000000000000))
private theorem set3_17_22_ok : set3_17_22 = true := by decide +kernel

private def set3_17_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 83 11 32 0x3a0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 11 49 0x3a0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 83 11 66 0x810000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 83 11 67 0x440000000000000000000))
private theorem set3_17_23_ok : set3_17_23 = true := by decide +kernel

private theorem join3_17 : ((((set3_17_00 &&
    (set3_17_01 &&
    set3_17_02)) &&
    (set3_17_03 &&
    (set3_17_04 &&
    set3_17_05))) &&
    ((set3_17_06 &&
    (set3_17_07 &&
    set3_17_08)) &&
    (set3_17_09 &&
    (set3_17_10 &&
    set3_17_11)))) &&
    (((set3_17_12 &&
    (set3_17_13 &&
    set3_17_14)) &&
    (set3_17_15 &&
    (set3_17_16 &&
    set3_17_17))) &&
    ((set3_17_18 &&
    (set3_17_19 &&
    set3_17_20)) &&
    (set3_17_21 &&
    (set3_17_22 &&
    set3_17_23))))) = true := by
  simp only [set3_17_00_ok, set3_17_01_ok, set3_17_02_ok, set3_17_03_ok, set3_17_04_ok, set3_17_05_ok, set3_17_06_ok, set3_17_07_ok, set3_17_08_ok, set3_17_09_ok, set3_17_10_ok, set3_17_11_ok, set3_17_12_ok, set3_17_13_ok, set3_17_14_ok, set3_17_15_ok, set3_17_16_ok, set3_17_17_ok, set3_17_18_ok, set3_17_19_ok, set3_17_20_ok, set3_17_21_ok, set3_17_22_ok, set3_17_23_ok, Bool.and_true]

theorem verified3_17 : sliceCheck 3 matrixRows3 group3_17 = true := by
  rw [← quickCheck_eq]
  have h := join3_17
  simp only [set3_17_00, set3_17_01, set3_17_02, set3_17_03, set3_17_04, set3_17_05, set3_17_06, set3_17_07, set3_17_08, set3_17_09, set3_17_10, set3_17_11, set3_17_12, set3_17_13, set3_17_14, set3_17_15, set3_17_16, set3_17_17, set3_17_18, set3_17_19, set3_17_20, set3_17_21, set3_17_22, set3_17_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_17, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_17
