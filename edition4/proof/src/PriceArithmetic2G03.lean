import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_03_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 73 11 1 0x280000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 11 2 0x1c00000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 73 11 105 0xc00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 11 112 0x200000000000000000))
private theorem set2_03_00_ok : set2_03_00 = true := by decide +kernel

private def set2_03_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 73 11 113 0xc00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 11 120 0x800000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 73 12 120 0x400000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 15 121 0x400000000000000000))
private theorem set2_03_01_ok : set2_03_01 = true := by decide +kernel

private def set2_03_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 73 16 128 0x400000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 17 128 0x400000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 73 18 2 0x1e80000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 18 3 0x100000000000000000))
private theorem set2_03_02_ok : set2_03_02 = true := by decide +kernel

private def set2_03_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 73 18 10 0x100000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 18 105 0xf80000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 73 18 113 0xe00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 18 120 0xa00000000000000000))
private theorem set2_03_03_ok : set2_03_03 = true := by decide +kernel

private def set2_03_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 73 19 112 0x100000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 19 120 0x400000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 73 26 112 0x100000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 26 120 0x400000000000000000))
private theorem set2_03_04_ok : set2_03_04 = true := by decide +kernel

private def set2_03_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 73 105 0 0x3fe0000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 105 1 0x4000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 73 105 2 0x18000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 105 10 0x20000000000000000000))
private theorem set2_03_05_ok : set2_03_05 = true := by decide +kernel

private def set2_03_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 73 105 112 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 112 0 0x6ff0000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 73 112 1 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 112 2 0x78000000000000000000))
private theorem set2_03_06_ok : set2_03_06 = true := by decide +kernel

private def set2_03_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 73 112 10 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 112 105 0x10000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 73 112 112 0x11000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 0 0 0xffffffffcfffffffff00003ffffffffffffffff))
private theorem set2_03_07_ok : set2_03_07 = true := by decide +kernel

private def set2_03_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 74 0 1 0x1000000000000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 0 2 0x2000000000800000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 74 0 3 0x780000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 0 11 0x300000000000000000000))
private theorem set2_03_08_ok : set2_03_08 = true := by decide +kernel

private def set2_03_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 74 0 105 0x2000000000fe8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 0 112 0x3000000000fa8000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 74 1 0 0x40000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 1 3 0x70000000000000000000))
private theorem set2_03_09_ok : set2_03_09 = true := by decide +kernel

private def set2_03_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 74 1 11 0x400000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 1 18 0x700000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 74 1 112 0x44000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 2 3 0x8000000000000000000))
private theorem set2_03_10_ok : set2_03_10 = true := by decide +kernel

private def set2_03_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 74 2 10 0xf8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 2 105 0x14000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 74 3 0 0x3780000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 3 1 0x800000000000000000))
private theorem set2_03_11_ok : set2_03_11 = true := by decide +kernel

private def set2_03_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 74 3 2 0x4000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 3 112 0x10800000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 74 10 2 0x4000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 10 105 0x3000000000000000000))
private theorem set2_03_12_ok : set2_03_12 = true := by decide +kernel

private def set2_03_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 74 10 112 0x12000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 11 1 0x180000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 74 11 2 0x2600000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 11 3 0x1800000000000000000))
private theorem set2_03_13_ok : set2_03_13 = true := by decide +kernel

private def set2_03_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 74 11 10 0x1800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 11 105 0xe00000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 74 11 112 0x1180000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 11 113 0x600000000000000000))
private theorem set2_03_14_ok : set2_03_14 = true := by decide +kernel

private def set2_03_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 74 11 120 0x200000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 12 113 0x800000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 74 12 121 0xc00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 12 129 0xc00000000000000000))
private theorem set2_03_15_ok : set2_03_15 = true := by decide +kernel

private def set2_03_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 74 12 136 0x400000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 13 136 0x800000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 74 14 136 0x800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 15 113 0x800000000000000000))
private theorem set2_03_16_ok : set2_03_16 = true := by decide +kernel

private def set2_03_17 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 74 15 121 0xc00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 15 128 0x400000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 74 16 129 0x800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 16 136 0x800000000000000000))
private theorem set2_03_17_ok : set2_03_17 = true := by decide +kernel

private def set2_03_18 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 74 17 129 0x800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 17 137 0x800000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 74 17 145 0x800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 17 151 0x800000000000000000))
private theorem set2_03_18_ok : set2_03_18 = true := by decide +kernel

private def set2_03_19 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 74 17 152 0x800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 18 2 0x2480000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 74 18 3 0x1800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 18 10 0x1800000000000000000))
private theorem set2_03_19_ok : set2_03_19 = true := by decide +kernel

private def set2_03_20 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 74 18 105 0x880000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 18 112 0x1080000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 74 19 1 0x100000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 19 2 0x200000000000000000))
private theorem set2_03_20_ok : set2_03_20 = true := by decide +kernel

private def set2_03_21 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 74 19 105 0x600000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 19 112 0x100000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 74 19 113 0xe00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 19 120 0x200000000000000000))
private theorem set2_03_21_ok : set2_03_21 = true := by decide +kernel

private def set2_03_22 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 74 20 121 0xc00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 20 129 0x400000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 74 20 136 0x400000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 21 128 0x800000000000000000))
private theorem set2_03_22_ok : set2_03_22 = true := by decide +kernel

private def set2_03_23 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 74 22 128 0x800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 23 121 0xc00000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 74 23 128 0x800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 23 129 0x400000000000000000))
private theorem set2_03_23_ok : set2_03_23 = true := by decide +kernel

private theorem join2_03 : ((((set2_03_00 &&
    (set2_03_01 &&
    set2_03_02)) &&
    (set2_03_03 &&
    (set2_03_04 &&
    set2_03_05))) &&
    ((set2_03_06 &&
    (set2_03_07 &&
    set2_03_08)) &&
    (set2_03_09 &&
    (set2_03_10 &&
    set2_03_11)))) &&
    (((set2_03_12 &&
    (set2_03_13 &&
    set2_03_14)) &&
    (set2_03_15 &&
    (set2_03_16 &&
    set2_03_17))) &&
    ((set2_03_18 &&
    (set2_03_19 &&
    set2_03_20)) &&
    (set2_03_21 &&
    (set2_03_22 &&
    set2_03_23))))) = true := by
  simp only [set2_03_00_ok, set2_03_01_ok, set2_03_02_ok, set2_03_03_ok, set2_03_04_ok, set2_03_05_ok, set2_03_06_ok, set2_03_07_ok, set2_03_08_ok, set2_03_09_ok, set2_03_10_ok, set2_03_11_ok, set2_03_12_ok, set2_03_13_ok, set2_03_14_ok, set2_03_15_ok, set2_03_16_ok, set2_03_17_ok, set2_03_18_ok, set2_03_19_ok, set2_03_20_ok, set2_03_21_ok, set2_03_22_ok, set2_03_23_ok, Bool.and_true]

theorem verified2_03 : sliceCheck 2 matrixRows2 group2_03 = true := by
  rw [← quickCheck_eq]
  have h := join2_03
  simp only [set2_03_00, set2_03_01, set2_03_02, set2_03_03, set2_03_04, set2_03_05, set2_03_06, set2_03_07, set2_03_08, set2_03_09, set2_03_10, set2_03_11, set2_03_12, set2_03_13, set2_03_14, set2_03_15, set2_03_16, set2_03_17, set2_03_18, set2_03_19, set2_03_20, set2_03_21, set2_03_22, set2_03_23, Bool.and_assoc] at h
  simp only [quickCheck, group2_03, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_03
