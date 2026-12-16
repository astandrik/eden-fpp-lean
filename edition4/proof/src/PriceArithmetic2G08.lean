import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_08_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 78 26 66 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 26 67 0x14000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 78 26 86 0x1c000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 27 31 0x18000000000000000000))
private theorem set2_08_00_ok : set2_08_00 = true := by decide +kernel

private def set2_08_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 78 28 67 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 31 67 0x8000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 78 67 31 0x18000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 67 68 0x8000000000000000000))
private theorem set2_08_01_ok : set2_08_01 = true := by decide +kernel

private def set2_08_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 78 67 69 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 86 31 0x18000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 78 86 68 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 86 69 0x8000000000000000000))
private theorem set2_08_02_ok : set2_08_02 = true := by decide +kernel

private def set2_08_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 78 105 0 0xffffffe000080000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 105 1 0x700000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 78 105 2 0x1000800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 105 3 0x6e4000000000000000000))
private theorem set2_08_03_ok : set2_08_03 = true := by decide +kernel

private def set2_08_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 78 105 10 0xf000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 105 11 0xff0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 78 105 18 0x870000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 105 19 0x780000000000000000000))
private theorem set2_08_04_ok : set2_08_04 = true := by decide +kernel

private def set2_08_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 78 105 26 0x780000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 105 105 0x1060000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 78 105 112 0x1673300000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 105 113 0x180000000000000000000))
private theorem set2_08_05_ok : set2_08_05 = true := by decide +kernel

private def set2_08_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 78 105 120 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 112 0 0x1ffffffe000080000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 78 112 1 0x700000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 112 2 0x1800000000000000000))
private theorem set2_08_06_ok : set2_08_06 = true := by decide +kernel

private def set2_08_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 78 112 3 0x17e4000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 112 10 0x100e000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 78 112 11 0xff0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 112 18 0x870000000000000000000))
private theorem set2_08_07_ok : set2_08_07 = true := by decide +kernel

private def set2_08_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 78 112 19 0x780000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 112 26 0x780000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 78 112 105 0x1060000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 112 112 0x1e73300000000000000000))
private theorem set2_08_08_ok : set2_08_08 = true := by decide +kernel

private def set2_08_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 78 112 113 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 112 120 0x180000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 0 0 0xfffffffffffc00000000007ffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 79 0 3 0x818000000000000000000))
private theorem set2_08_09_ok : set2_08_09 = true := by decide +kernel

private def set2_08_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 0 11 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 0 105 0xd9e800000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 0 112 0xc00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 1 3 0x3000000000000000000))
private theorem set2_08_10_ok : set2_08_10 = true := by decide +kernel

private def set2_08_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 1 105 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 1 112 0x8000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 2 0 0x3fffff8000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 2 1 0x400000000000000000))
private theorem set2_08_11_ok : set2_08_11 = true := by decide +kernel

private def set2_08_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 2 2 0x800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 2 3 0x724000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 2 10 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 2 11 0x812000000000000000000))
private theorem set2_08_12_ok : set2_08_12 = true := by decide +kernel

private def set2_08_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 2 19 0xc40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 2 105 0x1200000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 2 112 0x1827000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 3 0 0x6000080000000000000000))
private theorem set2_08_13_ok : set2_08_13 = true := by decide +kernel

private def set2_08_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 3 1 0x300000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 3 3 0x10c0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 3 10 0x1000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 3 11 0x7cc000000000000000000))
private theorem set2_08_14_ok : set2_08_14 = true := by decide +kernel

private def set2_08_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 3 18 0x1e000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 3 19 0x3a0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 3 26 0xcc0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 3 27 0x320000000000000000000))
private theorem set2_08_15_ok : set2_08_15 = true := by decide +kernel

private def set2_08_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 3 66 0x320000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 3 105 0x60000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 3 112 0x650300000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 3 113 0x180000000000000000000))
private theorem set2_08_16_ok : set2_08_16 = true := by decide +kernel

private def set2_08_17 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 3 120 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 10 0 0x4000080000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 10 2 0x200000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 10 3 0x1080000000000000000000))
private theorem set2_08_17_ok : set2_08_17 = true := by decide +kernel

private def set2_08_18 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 10 11 0x1708000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 10 18 0x1000000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 10 19 0x3a6000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 10 26 0x2000000000000000000))
private theorem set2_08_18_ok : set2_08_18 = true := by decide +kernel

private def set2_08_19 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 10 27 0xc00000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 10 28 0x280000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 10 66 0x800000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 10 67 0x200000000000000000000))
private theorem set2_08_19_ok : set2_08_19 = true := by decide +kernel

private def set2_08_20 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 10 86 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 10 105 0x20300000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 10 112 0x210100000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 10 113 0x180000000000000000000))
private theorem set2_08_20_ok : set2_08_20 = true := by decide +kernel

private def set2_08_21 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 11 0 0x2000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 11 2 0x100000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 11 3 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 11 11 0xc4000000000000000000))
private theorem set2_08_21_ok : set2_08_21 = true := by decide +kernel

private def set2_08_22 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 11 19 0x18000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 11 26 0xc000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 11 27 0x170000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 11 31 0x280000000000000000000))
private theorem set2_08_22_ok : set2_08_22 = true := by decide +kernel

private def set2_08_23 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 11 66 0x450000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 11 67 0x1a0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 11 86 0x2a0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 11 105 0x40000000000000000000))
private theorem set2_08_23_ok : set2_08_23 = true := by decide +kernel

private theorem join2_08 : ((((set2_08_00 &&
    (set2_08_01 &&
    set2_08_02)) &&
    (set2_08_03 &&
    (set2_08_04 &&
    set2_08_05))) &&
    ((set2_08_06 &&
    (set2_08_07 &&
    set2_08_08)) &&
    (set2_08_09 &&
    (set2_08_10 &&
    set2_08_11)))) &&
    (((set2_08_12 &&
    (set2_08_13 &&
    set2_08_14)) &&
    (set2_08_15 &&
    (set2_08_16 &&
    set2_08_17))) &&
    ((set2_08_18 &&
    (set2_08_19 &&
    set2_08_20)) &&
    (set2_08_21 &&
    (set2_08_22 &&
    set2_08_23))))) = true := by
  simp only [set2_08_00_ok, set2_08_01_ok, set2_08_02_ok, set2_08_03_ok, set2_08_04_ok, set2_08_05_ok, set2_08_06_ok, set2_08_07_ok, set2_08_08_ok, set2_08_09_ok, set2_08_10_ok, set2_08_11_ok, set2_08_12_ok, set2_08_13_ok, set2_08_14_ok, set2_08_15_ok, set2_08_16_ok, set2_08_17_ok, set2_08_18_ok, set2_08_19_ok, set2_08_20_ok, set2_08_21_ok, set2_08_22_ok, set2_08_23_ok, Bool.and_true]

theorem verified2_08 : sliceCheck 2 matrixRows2 group2_08 = true := by
  rw [← quickCheck_eq]
  have h := join2_08
  simp only [set2_08_00, set2_08_01, set2_08_02, set2_08_03, set2_08_04, set2_08_05, set2_08_06, set2_08_07, set2_08_08, set2_08_09, set2_08_10, set2_08_11, set2_08_12, set2_08_13, set2_08_14, set2_08_15, set2_08_16, set2_08_17, set2_08_18, set2_08_19, set2_08_20, set2_08_21, set2_08_22, set2_08_23, Bool.and_assoc] at h
  simp only [quickCheck, group2_08, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_08
