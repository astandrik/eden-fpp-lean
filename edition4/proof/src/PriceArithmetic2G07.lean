import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_07_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 77 19 105 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 19 112 0x200000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 77 26 18 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 26 19 0x2000000000000000000))
private theorem set2_07_00_ok : set2_07_00 = true := by decide +kernel

private def set2_07_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 77 26 26 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 26 27 0xe000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 77 26 66 0xc000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 26 113 0x200000000000000000))
private theorem set2_07_01_ok : set2_07_01 = true := by decide +kernel

private def set2_07_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 77 26 120 0x200000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 27 66 0x2000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 77 27 105 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 66 66 0x2000000000000000000))
private theorem set2_07_02_ok : set2_07_02 = true := by decide +kernel

private def set2_07_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 77 66 105 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 105 0 0x7000080000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 77 105 1 0x700000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 105 2 0x1800000000000000000))
private theorem set2_07_03_ok : set2_07_03 = true := by decide +kernel

private def set2_07_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 77 105 3 0xe6000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 105 10 0x3e000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 77 105 11 0x9c0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 105 18 0xfc0000000000000000000))
private theorem set2_07_04_ok : set2_07_04 = true := by decide +kernel

private def set2_07_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 77 105 105 0x61000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 105 112 0x7f1300000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 77 112 0 0x1ffffff000780000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 112 1 0x800000000000000000))
private theorem set2_07_05_ok : set2_07_05 = true := by decide +kernel

private def set2_07_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 77 112 2 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 112 3 0xe6000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 77 112 10 0x3e000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 112 11 0xfc0000000000000000000))
private theorem set2_07_06_ok : set2_07_06 = true := by decide +kernel

private def set2_07_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 77 112 18 0xdc0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 112 19 0x200000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 77 112 26 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 77 112 105 0x61000000000000000000))
private theorem set2_07_07_ok : set2_07_07 = true := by decide +kernel

private def set2_07_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 77 112 112 0x7f3000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 0 0 0xffffffffffe000000000007ffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 78 0 3 0x81a000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 0 105 0xf9f800000000000000000))
private theorem set2_07_08_ok : set2_07_08 = true := by decide +kernel

private def set2_07_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 78 0 112 0xcc00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 1 0 0x10000000000000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 78 1 3 0x101000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 1 112 0x800000000000000000000))
private theorem set2_07_09_ok : set2_07_09 = true := by decide +kernel

private def set2_07_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 78 2 0 0xffffffc000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 2 1 0x400000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 78 2 2 0x800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 2 3 0x6a4000000000000000000))
private theorem set2_07_10_ok : set2_07_10 = true := by decide +kernel

private def set2_07_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 78 2 11 0xf3a000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 2 19 0x440000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 78 2 105 0x1020000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 2 112 0x1222100000000000000000))
private theorem set2_07_11_ok : set2_07_11 = true := by decide +kernel

private def set2_07_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 78 3 0 0x2000080000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 3 1 0x300000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 78 3 2 0x1000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 3 3 0x40000000000000000000))
private theorem set2_07_12_ok : set2_07_12 = true := by decide +kernel

private def set2_07_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 78 3 10 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 3 11 0xc4000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 78 3 18 0x83e000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 3 19 0x380000000000000000000))
private theorem set2_07_13_ok : set2_07_13 = true := by decide +kernel

private def set2_07_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 78 3 26 0x7c0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 3 105 0x40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 78 3 112 0x451200000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 3 113 0x180000000000000000000))
private theorem set2_07_14_ok : set2_07_14 = true := by decide +kernel

private def set2_07_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 78 3 120 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 10 0 0x2000080000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 78 10 1 0x200000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 10 2 0x100000000000000000))
private theorem set2_07_15_ok : set2_07_15 = true := by decide +kernel

private def set2_07_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 78 10 3 0x1040000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 10 10 0x1000000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 78 10 11 0xc1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 10 18 0x1000000000000000000))
private theorem set2_07_16_ok : set2_07_16 = true := by decide +kernel

private def set2_07_17 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 78 10 19 0xba4000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 10 26 0xc00000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 78 10 27 0x380000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 10 66 0x380000000000000000000))
private theorem set2_07_17_ok : set2_07_17 = true := by decide +kernel

private def set2_07_18 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 78 10 105 0x40100000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 10 112 0x450000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 78 10 113 0x181000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 10 120 0x181000000000000000000))
private theorem set2_07_18_ok : set2_07_18 = true := by decide +kernel

private def set2_07_19 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 78 11 11 0x4000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 11 18 0x12000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 78 11 19 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 11 26 0x24000000000000000000))
private theorem set2_07_19_ok : set2_07_19 = true := by decide +kernel

private def set2_07_20 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 78 11 27 0x48000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 11 66 0x48000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 78 11 112 0x200000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 18 19 0x1a000000000000000000))
private theorem set2_07_20_ok : set2_07_20 = true := by decide +kernel

private def set2_07_21 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 78 18 27 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 18 66 0x40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 78 18 112 0x200000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 19 11 0x4000000000000000000))
private theorem set2_07_21_ok : set2_07_21 = true := by decide +kernel

private def set2_07_22 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 78 19 26 0x36000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 19 27 0x8000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 78 19 66 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 26 11 0x4000000000000000000))
private theorem set2_07_22_ok : set2_07_22 = true := by decide +kernel

private def set2_07_23 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 78 26 26 0x2000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 26 27 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 78 26 28 0x1c000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 78 26 31 0x4000000000000000000))
private theorem set2_07_23_ok : set2_07_23 = true := by decide +kernel

private theorem join2_07 : ((((set2_07_00 &&
    (set2_07_01 &&
    set2_07_02)) &&
    (set2_07_03 &&
    (set2_07_04 &&
    set2_07_05))) &&
    ((set2_07_06 &&
    (set2_07_07 &&
    set2_07_08)) &&
    (set2_07_09 &&
    (set2_07_10 &&
    set2_07_11)))) &&
    (((set2_07_12 &&
    (set2_07_13 &&
    set2_07_14)) &&
    (set2_07_15 &&
    (set2_07_16 &&
    set2_07_17))) &&
    ((set2_07_18 &&
    (set2_07_19 &&
    set2_07_20)) &&
    (set2_07_21 &&
    (set2_07_22 &&
    set2_07_23))))) = true := by
  simp only [set2_07_00_ok, set2_07_01_ok, set2_07_02_ok, set2_07_03_ok, set2_07_04_ok, set2_07_05_ok, set2_07_06_ok, set2_07_07_ok, set2_07_08_ok, set2_07_09_ok, set2_07_10_ok, set2_07_11_ok, set2_07_12_ok, set2_07_13_ok, set2_07_14_ok, set2_07_15_ok, set2_07_16_ok, set2_07_17_ok, set2_07_18_ok, set2_07_19_ok, set2_07_20_ok, set2_07_21_ok, set2_07_22_ok, set2_07_23_ok, Bool.and_true]

theorem verified2_07 : sliceCheck 2 matrixRows2 group2_07 = true := by
  rw [← quickCheck_eq]
  have h := join2_07
  simp only [set2_07_00, set2_07_01, set2_07_02, set2_07_03, set2_07_04, set2_07_05, set2_07_06, set2_07_07, set2_07_08, set2_07_09, set2_07_10, set2_07_11, set2_07_12, set2_07_13, set2_07_14, set2_07_15, set2_07_16, set2_07_17, set2_07_18, set2_07_19, set2_07_20, set2_07_21, set2_07_22, set2_07_23, Bool.and_assoc] at h
  simp only [quickCheck, group2_07, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_07
