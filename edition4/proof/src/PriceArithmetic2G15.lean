import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_15_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 105 69 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 105 86 0x380000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 105 105 0x3f3000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 105 112 0xeff000000000000000000))
private theorem set2_15_00_ok : set2_15_00 = true := by decide +kernel

private def set2_15_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 105 120 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 112 0 0x3fffe000400000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 112 1 0x300000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 112 2 0x3800000000000000000))
private theorem set2_15_01_ok : set2_15_01 = true := by decide +kernel

private def set2_15_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 112 3 0x1fec000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 112 10 0xc000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 112 11 0x1ff0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 112 18 0x1010000000000000000000))
private theorem set2_15_02_ok : set2_15_02 = true := by decide +kernel

private def set2_15_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 112 19 0xfe0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 112 26 0x800000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 112 27 0x460000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 112 28 0x380000000000000000000))
private theorem set2_15_03_ok : set2_15_03 = true := by decide +kernel

private def set2_15_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 112 31 0x380000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 112 66 0x460000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 112 67 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 112 68 0x180000000000000000000))
private theorem set2_15_04_ok : set2_15_04 = true := by decide +kernel

private def set2_15_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 112 69 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 112 86 0x380000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 112 105 0x3f3800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 112 112 0xe7f800000000000000000))
private theorem set2_15_05_ok : set2_15_05 = true := by decide +kernel

private def set2_15_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 112 113 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 112 120 0x180000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 0 0 0xffffffffffffffe0000001fffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 82 0 1 0x200000000000000000))
private theorem set2_15_06_ok : set2_15_06 = true := by decide +kernel

private def set2_15_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 0 3 0x1000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 0 105 0x1c00000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 0 112 0x200000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 2 0 0x1e00000000000000000000000))
private theorem set2_15_07_ok : set2_15_07 = true := by decide +kernel

private def set2_15_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 2 3 0x81e000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 2 68 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 2 105 0x39f800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 2 112 0x1000400000000000000000))
private theorem set2_15_08_ok : set2_15_08 = true := by decide +kernel

private def set2_15_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 2 113 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 3 0 0x1fe000000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 3 1 0x400000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 3 2 0x1800000000000000000))
private theorem set2_15_09_ok : set2_15_09 = true := by decide +kernel

private def set2_15_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 3 3 0x7e0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 3 10 0xe000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 3 11 0x1ff0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 3 18 0x1000000000000000000000))
private theorem set2_15_10_ok : set2_15_10 = true := by decide +kernel

private def set2_15_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 3 19 0xff0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 3 26 0x810000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 3 27 0x460000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 3 28 0x380000000000000000000))
private theorem set2_15_11_ok : set2_15_11 = true := by decide +kernel

private def set2_15_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 3 31 0x380000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 3 66 0x460000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 3 67 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 3 68 0x80000000000000000000))
private theorem set2_15_12_ok : set2_15_12 = true := by decide +kernel

private def set2_15_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 3 69 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 3 86 0x380000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 3 105 0x60000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 3 112 0xe7f800000000000000000))
private theorem set2_15_13_ok : set2_15_13 = true := by decide +kernel

private def set2_15_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 3 120 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 10 0 0x1f8000000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 10 1 0x400000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 10 3 0x721000000000000000000))
private theorem set2_15_14_ok : set2_15_14 = true := by decide +kernel

private def set2_15_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 10 11 0x183e000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 10 19 0x1c48000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 10 28 0x4c0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 10 68 0x280000000000000000000))
private theorem set2_15_15_ok : set2_15_15 = true := by decide +kernel

private def set2_15_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 10 87 0x380000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 10 105 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 10 112 0x80f800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 10 113 0x440000000000000000000))
private theorem set2_15_16_ok : set2_15_16 = true := by decide +kernel

private def set2_15_17 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 10 120 0x440000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 10 121 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 10 128 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 11 0 0x6000000000000000000000))
private theorem set2_15_17_ok : set2_15_17 = true := by decide +kernel

private def set2_15_18 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 11 2 0x800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 11 3 0xc0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 11 10 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 11 11 0x740000000000000000000))
private theorem set2_15_18_ok : set2_15_18 = true := by decide +kernel

private def set2_15_19 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 11 12 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 11 15 0x80000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 11 18 0x2000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 11 19 0x3b4000000000000000000))
private theorem set2_15_19_ok : set2_15_19 = true := by decide +kernel

private def set2_15_20 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 11 26 0x100c000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 11 27 0x810000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 11 28 0x220000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 11 29 0x100000000000000000000))
private theorem set2_15_20_ok : set2_15_20 = true := by decide +kernel

private def set2_15_21 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 11 30 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 11 31 0x440000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 11 32 0x3a0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 11 49 0x3a0000000000000000000))
private theorem set2_15_21_ok : set2_15_21 = true := by decide +kernel

private def set2_15_22 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 11 66 0x810000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 11 67 0x460000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 11 69 0x300000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 11 70 0x80000000000000000000))
private theorem set2_15_22_ok : set2_15_22 = true := by decide +kernel

private def set2_15_23 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 11 71 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 11 86 0x420000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 11 87 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 11 88 0x3c0000000000000000000))
private theorem set2_15_23_ok : set2_15_23 = true := by decide +kernel

private theorem join2_15 : ((((set2_15_00 &&
    (set2_15_01 &&
    set2_15_02)) &&
    (set2_15_03 &&
    (set2_15_04 &&
    set2_15_05))) &&
    ((set2_15_06 &&
    (set2_15_07 &&
    set2_15_08)) &&
    (set2_15_09 &&
    (set2_15_10 &&
    set2_15_11)))) &&
    (((set2_15_12 &&
    (set2_15_13 &&
    set2_15_14)) &&
    (set2_15_15 &&
    (set2_15_16 &&
    set2_15_17))) &&
    ((set2_15_18 &&
    (set2_15_19 &&
    set2_15_20)) &&
    (set2_15_21 &&
    (set2_15_22 &&
    set2_15_23))))) = true := by
  simp only [set2_15_00_ok, set2_15_01_ok, set2_15_02_ok, set2_15_03_ok, set2_15_04_ok, set2_15_05_ok, set2_15_06_ok, set2_15_07_ok, set2_15_08_ok, set2_15_09_ok, set2_15_10_ok, set2_15_11_ok, set2_15_12_ok, set2_15_13_ok, set2_15_14_ok, set2_15_15_ok, set2_15_16_ok, set2_15_17_ok, set2_15_18_ok, set2_15_19_ok, set2_15_20_ok, set2_15_21_ok, set2_15_22_ok, set2_15_23_ok, Bool.and_true]

theorem verified2_15 : sliceCheck 2 matrixRows2 group2_15 = true := by
  rw [← quickCheck_eq]
  have h := join2_15
  simp only [set2_15_00, set2_15_01, set2_15_02, set2_15_03, set2_15_04, set2_15_05, set2_15_06, set2_15_07, set2_15_08, set2_15_09, set2_15_10, set2_15_11, set2_15_12, set2_15_13, set2_15_14, set2_15_15, set2_15_16, set2_15_17, set2_15_18, set2_15_19, set2_15_20, set2_15_21, set2_15_22, set2_15_23, Bool.and_assoc] at h
  simp only [quickCheck, group2_15, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_15
