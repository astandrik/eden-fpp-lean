import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_21_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 112 26 0x804000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 112 27 0x418000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 112 28 0x3e0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 112 31 0x260000000000000000000))
private theorem set3_21_00_ok : set3_21_00 = true := by decide +kernel

private def set3_21_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 112 32 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 112 49 0x180000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 112 66 0x418000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 112 67 0x20000000000000000000))
private theorem set3_21_01_ok : set3_21_01 = true := by decide +kernel

private def set3_21_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 112 68 0x3c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 112 69 0x340000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 112 70 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 112 71 0x80000000000000000000))
private theorem set3_21_02_ok : set3_21_02 = true := by decide +kernel

private def set3_21_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 112 86 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 112 87 0x3c0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 112 88 0x3c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 112 105 0x7ff800000000000000000))
private theorem set3_21_03_ok : set3_21_03 = true := by decide +kernel

private def set3_21_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 112 112 0x1efd800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 112 113 0x102000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 112 120 0x102000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 0 0 0xfffffffffffffffff00003fffffffffffffffff))
private theorem set3_21_04_ok : set3_21_04 = true := by decide +kernel

private def set3_21_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 0 1 0x400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 0 3 0x1000000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 0 105 0x1800000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 0 112 0x1000400000000000000000))
private theorem set3_21_05_ok : set3_21_05 = true := by decide +kernel

private def set3_21_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 1 105 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 2 0 0x8000000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 2 2 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 2 3 0x800000000000000000000))
private theorem set3_21_06_ok : set3_21_06 = true := by decide +kernel

private def set3_21_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 2 10 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 2 68 0x100000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 2 105 0x58b000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 2 113 0x100000000000000000000))
private theorem set3_21_07_ok : set3_21_07 = true := by decide +kernel

private def set3_21_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 3 0 0x6000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 3 2 0x2000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 3 3 0x7fd000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 3 10 0x1004000000000000000000))
private theorem set3_21_08_ok : set3_21_08 = true := by decide +kernel

private def set3_21_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 3 11 0xff8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 3 18 0x18000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 3 19 0xfe0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 3 26 0x800000000000000000000))
private theorem set3_21_09_ok : set3_21_09 = true := by decide +kernel

private def set3_21_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 3 27 0x460000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 3 28 0x380000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 3 31 0x380000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 3 66 0x420000000000000000000))
private theorem set3_21_10_ok : set3_21_10 = true := by decide +kernel

private def set3_21_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 3 67 0x240000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 3 68 0x80000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 3 69 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 3 86 0x3c0000000000000000000))
private theorem set3_21_11_ok : set3_21_11 = true := by decide +kernel

private def set3_21_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 3 105 0x274000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 3 112 0xeff800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 3 120 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 10 3 0x31f000000000000000000))
private theorem set3_21_12_ok : set3_21_12 = true := by decide +kernel

private def set3_21_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 10 11 0x1008000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 10 68 0x80000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 10 87 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 10 105 0x234000000000000000000))
private theorem set3_21_13_ok : set3_21_13 = true := by decide +kernel

private def set3_21_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 10 112 0x801000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 10 113 0x80000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 11 0 0x6000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 11 3 0x4e0000000000000000000))
private theorem set3_21_14_ok : set3_21_14 = true := by decide +kernel

private def set3_21_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 11 10 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 11 11 0xff0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 11 18 0x1008000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 11 19 0xff0000000000000000000))
private theorem set3_21_15_ok : set3_21_15 = true := by decide +kernel

private def set3_21_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 11 26 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 11 27 0xc60000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 11 28 0x380000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 11 31 0x380000000000000000000))
private theorem set3_21_16_ok : set3_21_16 = true := by decide +kernel

private def set3_21_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 11 66 0x840000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 11 67 0x620000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 11 69 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 11 86 0x5a0000000000000000000))
private theorem set3_21_17_ok : set3_21_17 = true := by decide +kernel

private def set3_21_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 11 88 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 11 105 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 11 112 0x67e800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 11 120 0x180000000000000000000))
private theorem set3_21_18_ok : set3_21_18 = true := by decide +kernel

private def set3_21_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 18 0 0x4000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 18 3 0x4a0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 18 11 0xf76000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 18 12 0x80000000000000000000))
private theorem set3_21_19_ok : set3_21_19 = true := by decide +kernel

private def set3_21_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 18 15 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 18 18 0x2000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 18 19 0x1c5c000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 18 26 0x4000000000000000000))
private theorem set3_21_20_ok : set3_21_20 = true := by decide +kernel

private def set3_21_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 18 28 0xce0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 18 31 0x800000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 18 32 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 18 66 0x10000000000000000000))
private theorem set3_21_21_ok : set3_21_21 = true := by decide +kernel

private def set3_21_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 18 67 0x800000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 18 68 0x200000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 18 69 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 18 86 0x800000000000000000000))
private theorem set3_21_22_ok : set3_21_22 = true := by decide +kernel

private def set3_21_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 85 18 87 0x580000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 18 88 0x480000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 85 18 105 0x2040000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 85 18 112 0x200e800000000000000000))
private theorem set3_21_23_ok : set3_21_23 = true := by decide +kernel

private theorem join3_21 : ((((set3_21_00 &&
    (set3_21_01 &&
    set3_21_02)) &&
    (set3_21_03 &&
    (set3_21_04 &&
    set3_21_05))) &&
    ((set3_21_06 &&
    (set3_21_07 &&
    set3_21_08)) &&
    (set3_21_09 &&
    (set3_21_10 &&
    set3_21_11)))) &&
    (((set3_21_12 &&
    (set3_21_13 &&
    set3_21_14)) &&
    (set3_21_15 &&
    (set3_21_16 &&
    set3_21_17))) &&
    ((set3_21_18 &&
    (set3_21_19 &&
    set3_21_20)) &&
    (set3_21_21 &&
    (set3_21_22 &&
    set3_21_23))))) = true := by
  simp only [set3_21_00_ok, set3_21_01_ok, set3_21_02_ok, set3_21_03_ok, set3_21_04_ok, set3_21_05_ok, set3_21_06_ok, set3_21_07_ok, set3_21_08_ok, set3_21_09_ok, set3_21_10_ok, set3_21_11_ok, set3_21_12_ok, set3_21_13_ok, set3_21_14_ok, set3_21_15_ok, set3_21_16_ok, set3_21_17_ok, set3_21_18_ok, set3_21_19_ok, set3_21_20_ok, set3_21_21_ok, set3_21_22_ok, set3_21_23_ok, Bool.and_true]

theorem verified3_21 : sliceCheck 3 matrixRows3 group3_21 = true := by
  rw [← quickCheck_eq]
  have h := join3_21
  simp only [set3_21_00, set3_21_01, set3_21_02, set3_21_03, set3_21_04, set3_21_05, set3_21_06, set3_21_07, set3_21_08, set3_21_09, set3_21_10, set3_21_11, set3_21_12, set3_21_13, set3_21_14, set3_21_15, set3_21_16, set3_21_17, set3_21_18, set3_21_19, set3_21_20, set3_21_21, set3_21_22, set3_21_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_21, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_21
