import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_17_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 105 86 0x380000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 105 105 0x3fe000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 105 112 0x1e7e800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 105 113 0x180000000000000000000))
private theorem set2_17_00_ok : set2_17_00 = true := by decide +kernel

private def set2_17_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 105 120 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 112 0 0x1ffe000400000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 112 2 0x800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 112 3 0xfff000000000000000000))
private theorem set2_17_01_ok : set2_17_01 = true := by decide +kernel

private def set2_17_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 112 10 0x1007000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 112 11 0xff8000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 112 18 0x18000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 112 19 0xfe0000000000000000000))
private theorem set2_17_02_ok : set2_17_02 = true := by decide +kernel

private def set2_17_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 112 26 0x800000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 112 27 0x460000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 112 28 0x380000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 112 31 0x280000000000000000000))
private theorem set2_17_03_ok : set2_17_03 = true := by decide +kernel

private def set2_17_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 112 32 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 112 49 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 112 66 0x420000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 112 67 0x40000000000000000000))
private theorem set2_17_04_ok : set2_17_04 = true := by decide +kernel

private def set2_17_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 112 68 0x380000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 112 69 0x380000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 112 86 0xc0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 112 87 0x300000000000000000000))
private theorem set2_17_05_ok : set2_17_05 = true := by decide +kernel

private def set2_17_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 112 88 0x300000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 112 105 0x3ff800000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 82 112 112 0x1e7f800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 82 112 113 0x180000000000000000000))
private theorem set2_17_06_ok : set2_17_06 = true := by decide +kernel

private def set2_17_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 82 112 120 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 0 0 0xffffffffffffffff000003fffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 83 0 105 0x1800000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 2 0 0xc0000000000000000000000))
private theorem set2_17_07_ok : set2_17_07 = true := by decide +kernel

private def set2_17_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 2 1 0x400000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 2 3 0x1800000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 2 68 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 2 105 0x58c000000000000000000))
private theorem set2_17_08_ok : set2_17_08 = true := by decide +kernel

private def set2_17_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 2 112 0x1000400000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 2 113 0x180000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 3 0 0x3e000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 3 2 0x3800000000000000000))
private theorem set2_17_09_ok : set2_17_09 = true := by decide +kernel

private def set2_17_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 3 3 0x7fc000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 3 10 0x100c000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 3 11 0xff0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 3 18 0x10000000000000000000))
private theorem set2_17_10_ok : set2_17_10 = true := by decide +kernel

private def set2_17_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 3 19 0xfe0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 3 26 0x800000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 3 27 0x460000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 3 28 0x380000000000000000000))
private theorem set2_17_11_ok : set2_17_11 = true := by decide +kernel

private def set2_17_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 3 31 0x380000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 3 66 0x460000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 3 67 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 3 68 0x80000000000000000000))
private theorem set2_17_12_ok : set2_17_12 = true := by decide +kernel

private def set2_17_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 3 69 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 3 86 0x380000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 3 105 0x273800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 3 112 0xe7f800000000000000000))
private theorem set2_17_13_ok : set2_17_13 = true := by decide +kernel

private def set2_17_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 3 120 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 10 0 0x38000000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 10 2 0x800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 10 3 0x73f000000000000000000))
private theorem set2_17_14_ok : set2_17_14 = true := by decide +kernel

private def set2_17_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 10 11 0x182c000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 10 19 0x1040000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 10 28 0x480000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 10 68 0x280000000000000000000))
private theorem set2_17_15_ok : set2_17_15 = true := by decide +kernel

private def set2_17_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 10 87 0x300000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 10 105 0x233800000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 10 112 0x808000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 10 113 0x440000000000000000000))
private theorem set2_17_16_ok : set2_17_16 = true := by decide +kernel

private def set2_17_17 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 10 120 0x440000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 11 0 0x6000000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 11 3 0xc0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 11 10 0x3000000000000000000))
private theorem set2_17_17_ok : set2_17_17 = true := by decide +kernel

private def set2_17_18 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 11 11 0x7d0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 11 18 0xc000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 11 19 0xfb0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 11 26 0x1010000000000000000000))
private theorem set2_17_18_ok : set2_17_18 = true := by decide +kernel

private def set2_17_19 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 11 27 0x840000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 11 28 0x320000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 11 31 0x4a0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 11 32 0x300000000000000000000))
private theorem set2_17_19_ok : set2_17_19 = true := by decide +kernel

private def set2_17_20 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 11 49 0x300000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 11 66 0x800000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 11 67 0x460000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 11 69 0x380000000000000000000))
private theorem set2_17_20_ok : set2_17_20 = true := by decide +kernel

private def set2_17_21 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 11 86 0x4e0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 11 88 0x300000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 11 105 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 11 112 0x237800000000000000000))
private theorem set2_17_21_ok : set2_17_21 = true := by decide +kernel

private def set2_17_22 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 11 120 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 18 0 0x4000000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 18 3 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 18 4 0x40000000000000000000))
private theorem set2_17_22_ok : set2_17_22 = true := by decide +kernel

private def set2_17_23 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 83 18 7 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 18 10 0x1000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 83 18 11 0x752000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 83 18 12 0x80000000000000000000))
private theorem set2_17_23_ok : set2_17_23 = true := by decide +kernel

private theorem join2_17 : ((((set2_17_00 &&
    (set2_17_01 &&
    set2_17_02)) &&
    (set2_17_03 &&
    (set2_17_04 &&
    set2_17_05))) &&
    ((set2_17_06 &&
    (set2_17_07 &&
    set2_17_08)) &&
    (set2_17_09 &&
    (set2_17_10 &&
    set2_17_11)))) &&
    (((set2_17_12 &&
    (set2_17_13 &&
    set2_17_14)) &&
    (set2_17_15 &&
    (set2_17_16 &&
    set2_17_17))) &&
    ((set2_17_18 &&
    (set2_17_19 &&
    set2_17_20)) &&
    (set2_17_21 &&
    (set2_17_22 &&
    set2_17_23))))) = true := by
  simp only [set2_17_00_ok, set2_17_01_ok, set2_17_02_ok, set2_17_03_ok, set2_17_04_ok, set2_17_05_ok, set2_17_06_ok, set2_17_07_ok, set2_17_08_ok, set2_17_09_ok, set2_17_10_ok, set2_17_11_ok, set2_17_12_ok, set2_17_13_ok, set2_17_14_ok, set2_17_15_ok, set2_17_16_ok, set2_17_17_ok, set2_17_18_ok, set2_17_19_ok, set2_17_20_ok, set2_17_21_ok, set2_17_22_ok, set2_17_23_ok, Bool.and_true]

theorem verified2_17 : sliceCheck 2 matrixRows2 group2_17 = true := by
  rw [← quickCheck_eq]
  have h := join2_17
  simp only [set2_17_00, set2_17_01, set2_17_02, set2_17_03, set2_17_04, set2_17_05, set2_17_06, set2_17_07, set2_17_08, set2_17_09, set2_17_10, set2_17_11, set2_17_12, set2_17_13, set2_17_14, set2_17_15, set2_17_16, set2_17_17, set2_17_18, set2_17_19, set2_17_20, set2_17_21, set2_17_22, set2_17_23, Bool.and_assoc] at h
  simp only [quickCheck, group2_17, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_17
