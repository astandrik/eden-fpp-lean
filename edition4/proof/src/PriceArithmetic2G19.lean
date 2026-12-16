import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_19_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 112 67 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 112 68 0x3c0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 112 69 0x340000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 112 70 0x80000000000000000000))
private theorem set2_19_00_ok : set2_19_00 = true := by decide +kernel

private def set2_19_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 112 71 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 112 86 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 112 87 0x3c0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 112 88 0x3c0000000000000000000))
private theorem set2_19_01_ok : set2_19_01 = true := by decide +kernel

private def set2_19_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 112 105 0x7ff800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 112 112 0x1efd800000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 112 113 0x102000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 112 120 0x102000000000000000000))
private theorem set2_19_02_ok : set2_19_02 = true := by decide +kernel

private def set2_19_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 0 0 0xfffffffffffffffff00003fffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 84 0 1 0x400000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 0 3 0x1000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 0 105 0x1800000000000000000000))
private theorem set2_19_03_ok : set2_19_03 = true := by decide +kernel

private def set2_19_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 0 112 0x1000400000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 1 105 0x1800000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 2 0 0x8000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 2 2 0x800000000000000000))
private theorem set2_19_04_ok : set2_19_04 = true := by decide +kernel

private def set2_19_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 2 3 0x800000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 2 10 0x1000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 2 68 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 2 105 0x58e000000000000000000))
private theorem set2_19_05_ok : set2_19_05 = true := by decide +kernel

private def set2_19_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 2 113 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 3 0 0x6000000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 3 2 0x2000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 3 3 0x7fd000000000000000000))
private theorem set2_19_06_ok : set2_19_06 = true := by decide +kernel

private def set2_19_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 3 10 0x1004000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 3 11 0xff8000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 3 18 0x18000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 3 19 0xfe0000000000000000000))
private theorem set2_19_07_ok : set2_19_07 = true := by decide +kernel

private def set2_19_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 3 26 0x800000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 3 27 0x460000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 3 28 0x380000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 3 31 0x380000000000000000000))
private theorem set2_19_08_ok : set2_19_08 = true := by decide +kernel

private def set2_19_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 3 66 0x420000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 3 67 0x240000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 3 68 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 3 69 0x180000000000000000000))
private theorem set2_19_09_ok : set2_19_09 = true := by decide +kernel

private def set2_19_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 3 86 0x3c0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 3 105 0x270000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 3 112 0xeff800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 3 120 0x100000000000000000000))
private theorem set2_19_10_ok : set2_19_10 = true := by decide +kernel

private def set2_19_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 10 3 0x31f000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 10 11 0x1008000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 10 28 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 10 68 0x80000000000000000000))
private theorem set2_19_11_ok : set2_19_11 = true := by decide +kernel

private def set2_19_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 10 87 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 10 105 0x230000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 10 112 0x801800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 10 113 0x80000000000000000000))
private theorem set2_19_12_ok : set2_19_12 = true := by decide +kernel

private def set2_19_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 11 0 0x6000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 11 3 0x4e0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 11 10 0x6000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 11 11 0xff0000000000000000000))
private theorem set2_19_13_ok : set2_19_13 = true := by decide +kernel

private def set2_19_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 11 18 0x1008000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 11 19 0xff0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 11 26 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 11 27 0xc60000000000000000000))
private theorem set2_19_14_ok : set2_19_14 = true := by decide +kernel

private def set2_19_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 11 28 0x300000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 11 31 0x380000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 11 66 0x840000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 11 67 0x620000000000000000000))
private theorem set2_19_15_ok : set2_19_15 = true := by decide +kernel

private def set2_19_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 11 69 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 11 86 0x5a0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 11 88 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 11 105 0x40000000000000000000))
private theorem set2_19_16_ok : set2_19_16 = true := by decide +kernel

private def set2_19_17 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 11 112 0x67e000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 11 120 0x180000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 18 0 0x4000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 18 3 0x4a0000000000000000000))
private theorem set2_19_17_ok : set2_19_17 = true := by decide +kernel

private def set2_19_18 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 18 11 0xf76000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 18 12 0x80000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 18 15 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 18 18 0x2000000000000000000))
private theorem set2_19_18_ok : set2_19_18 = true := by decide +kernel

private def set2_19_19 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 18 19 0x1c5c000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 18 26 0x4000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 18 27 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 18 28 0xc60000000000000000000))
private theorem set2_19_19_ok : set2_19_19 = true := by decide +kernel

private def set2_19_20 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 18 31 0x800000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 18 32 0x200000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 18 66 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 18 67 0x800000000000000000000))
private theorem set2_19_20_ok : set2_19_20 = true := by decide +kernel

private def set2_19_21 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 18 68 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 18 69 0x200000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 18 86 0x820000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 18 87 0x580000000000000000000))
private theorem set2_19_21_ok : set2_19_21 = true := by decide +kernel

private def set2_19_22 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 18 88 0x480000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 18 105 0x2040000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 18 112 0x202e000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 18 113 0x640000000000000000000))
private theorem set2_19_22_ok : set2_19_22 = true := by decide +kernel

private def set2_19_23 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 18 120 0x6c0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 18 121 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 18 128 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 19 2 0x2000000000000000000000))
private theorem set2_19_23_ok : set2_19_23 = true := by decide +kernel

private theorem join2_19 : ((((set2_19_00 &&
    (set2_19_01 &&
    set2_19_02)) &&
    (set2_19_03 &&
    (set2_19_04 &&
    set2_19_05))) &&
    ((set2_19_06 &&
    (set2_19_07 &&
    set2_19_08)) &&
    (set2_19_09 &&
    (set2_19_10 &&
    set2_19_11)))) &&
    (((set2_19_12 &&
    (set2_19_13 &&
    set2_19_14)) &&
    (set2_19_15 &&
    (set2_19_16 &&
    set2_19_17))) &&
    ((set2_19_18 &&
    (set2_19_19 &&
    set2_19_20)) &&
    (set2_19_21 &&
    (set2_19_22 &&
    set2_19_23))))) = true := by
  simp only [set2_19_00_ok, set2_19_01_ok, set2_19_02_ok, set2_19_03_ok, set2_19_04_ok, set2_19_05_ok, set2_19_06_ok, set2_19_07_ok, set2_19_08_ok, set2_19_09_ok, set2_19_10_ok, set2_19_11_ok, set2_19_12_ok, set2_19_13_ok, set2_19_14_ok, set2_19_15_ok, set2_19_16_ok, set2_19_17_ok, set2_19_18_ok, set2_19_19_ok, set2_19_20_ok, set2_19_21_ok, set2_19_22_ok, set2_19_23_ok, Bool.and_true]

theorem verified2_19 : sliceCheck 2 matrixRows2 group2_19 = true := by
  rw [← quickCheck_eq]
  have h := join2_19
  simp only [set2_19_00, set2_19_01, set2_19_02, set2_19_03, set2_19_04, set2_19_05, set2_19_06, set2_19_07, set2_19_08, set2_19_09, set2_19_10, set2_19_11, set2_19_12, set2_19_13, set2_19_14, set2_19_15, set2_19_16, set2_19_17, set2_19_18, set2_19_19, set2_19_20, set2_19_21, set2_19_22, set2_19_23, Bool.and_assoc] at h
  simp only [quickCheck, group2_19, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_19
