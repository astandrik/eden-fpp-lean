import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_04_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 74 24 136 0x400000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 25 136 0x400000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 74 26 2 0x300000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 26 105 0x700000000000000000))
private theorem set2_04_00_ok : set2_04_00 = true := by decide +kernel

private def set2_04_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 74 26 112 0x100000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 26 113 0xe00000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 74 26 120 0x200000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 26 121 0xc00000000000000000))
private theorem set2_04_01_ok : set2_04_01 = true := by decide +kernel

private def set2_04_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 74 26 128 0xc00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 105 0 0x3f80000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 74 105 1 0x4000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 105 2 0x8000000000000000000))
private theorem set2_04_02_ok : set2_04_02 = true := by decide +kernel

private def set2_04_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 74 105 10 0xf0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 105 105 0x10000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 74 105 112 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 112 0 0x7fc0000000000000000))
private theorem set2_04_03_ok : set2_04_03 = true := by decide +kernel

private def set2_04_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 74 112 2 0x78000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 112 10 0x480000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 74 112 18 0x300000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 74 112 105 0x10000000000000000000))
private theorem set2_04_04_ok : set2_04_04 = true := by decide +kernel

private def set2_04_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 74 112 112 0x50000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 0 0 0xffffffffe7fffffffe00007ffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 75 0 3 0x7d0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 0 11 0x200000000000000000000))
private theorem set2_04_05_ok : set2_04_05 = true := by decide +kernel

private def set2_04_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 75 0 105 0xfe8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 0 112 0xf8c000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 75 1 0 0x800000001000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 1 1 0x1000000000000000000000000000000))
private theorem set2_04_06_ok : set2_04_06 = true := by decide +kernel

private def set2_04_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 75 1 11 0x500000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 1 105 0x4000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 75 1 112 0x1000000000000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 2 2 0x800000000000000000000))
private theorem set2_04_07_ok : set2_04_07 = true := by decide +kernel

private def set2_04_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 75 2 3 0x28000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 2 11 0xf0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 75 2 18 0x7c0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 2 105 0x12000000000000000000))
private theorem set2_04_08_ok : set2_04_08 = true := by decide +kernel

private def set2_04_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 75 2 112 0x62000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 3 0 0x780000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 75 3 1 0x800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 3 2 0x7000000000000000000))
private theorem set2_04_09_ok : set2_04_09 = true := by decide +kernel

private def set2_04_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 75 3 10 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 3 18 0x30000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 75 3 105 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 3 112 0x11800000000000000000))
private theorem set2_04_10_ok : set2_04_10 = true := by decide +kernel

private def set2_04_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 75 10 3 0x6000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 10 18 0x30000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 75 10 105 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 10 112 0x10000000000000000000))
private theorem set2_04_11_ok : set2_04_11 = true := by decide +kernel

private def set2_04_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 75 11 0 0x380000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 11 1 0x400000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 75 11 2 0x1800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 11 10 0xe000000000000000000))
private theorem set2_04_12_ok : set2_04_12 = true := by decide +kernel

private def set2_04_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 75 11 105 0x800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 11 112 0x1c00000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 75 18 1 0x80000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 18 2 0x400000000000000000))
private theorem set2_04_13_ok : set2_04_13 = true := by decide +kernel

private def set2_04_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 75 18 3 0x800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 18 10 0xc800000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 75 18 105 0x400000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 18 112 0x80000000000000000))
private theorem set2_04_14_ok : set2_04_14 = true := by decide +kernel

private def set2_04_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 75 18 113 0x400000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 19 2 0x300000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 75 19 3 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 19 10 0x2000000000000000000))
private theorem set2_04_15_ok : set2_04_15 = true := by decide +kernel

private def set2_04_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 75 19 11 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 19 18 0x1000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 75 19 105 0xb00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 19 112 0x100000000000000000))
private theorem set2_04_16_ok : set2_04_16 = true := by decide +kernel

private def set2_04_17 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 75 19 113 0x1a00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 19 120 0x1600000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 75 20 121 0x800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 21 128 0x800000000000000000))
private theorem set2_04_17_ok : set2_04_17 = true := by decide +kernel

private def set2_04_18 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 75 22 128 0x800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 23 121 0x800000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 75 24 128 0x800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 25 128 0x800000000000000000))
private theorem set2_04_18_ok : set2_04_18 = true := by decide +kernel

private def set2_04_19 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 75 26 2 0x100000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 26 3 0x1200000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 75 26 10 0x2200000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 26 11 0x1000000000000000000))
private theorem set2_04_19_ok : set2_04_19 = true := by decide +kernel

private def set2_04_20 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 75 26 18 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 26 105 0xb00000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 75 26 112 0x1100000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 26 113 0x800000000000000000))
private theorem set2_04_20_ok : set2_04_20 = true := by decide +kernel

private def set2_04_21 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 75 27 121 0x200000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 27 128 0x200000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 75 28 120 0x400000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 28 121 0x800000000000000000))
private theorem set2_04_21_ok : set2_04_21 = true := by decide +kernel

private def set2_04_22 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 75 28 128 0x800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 29 113 0x200000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 75 30 113 0x200000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 31 113 0x200000000000000000))
private theorem set2_04_22_ok : set2_04_22 = true := by decide +kernel

private def set2_04_23 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 75 31 120 0xc00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 66 120 0x400000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 75 66 121 0xa00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 66 128 0x200000000000000000))
private theorem set2_04_23_ok : set2_04_23 = true := by decide +kernel

private theorem join2_04 : ((((set2_04_00 &&
    (set2_04_01 &&
    set2_04_02)) &&
    (set2_04_03 &&
    (set2_04_04 &&
    set2_04_05))) &&
    ((set2_04_06 &&
    (set2_04_07 &&
    set2_04_08)) &&
    (set2_04_09 &&
    (set2_04_10 &&
    set2_04_11)))) &&
    (((set2_04_12 &&
    (set2_04_13 &&
    set2_04_14)) &&
    (set2_04_15 &&
    (set2_04_16 &&
    set2_04_17))) &&
    ((set2_04_18 &&
    (set2_04_19 &&
    set2_04_20)) &&
    (set2_04_21 &&
    (set2_04_22 &&
    set2_04_23))))) = true := by
  simp only [set2_04_00_ok, set2_04_01_ok, set2_04_02_ok, set2_04_03_ok, set2_04_04_ok, set2_04_05_ok, set2_04_06_ok, set2_04_07_ok, set2_04_08_ok, set2_04_09_ok, set2_04_10_ok, set2_04_11_ok, set2_04_12_ok, set2_04_13_ok, set2_04_14_ok, set2_04_15_ok, set2_04_16_ok, set2_04_17_ok, set2_04_18_ok, set2_04_19_ok, set2_04_20_ok, set2_04_21_ok, set2_04_22_ok, set2_04_23_ok, Bool.and_true]

theorem verified2_04 : sliceCheck 2 matrixRows2 group2_04 = true := by
  rw [← quickCheck_eq]
  have h := join2_04
  simp only [set2_04_00, set2_04_01, set2_04_02, set2_04_03, set2_04_04, set2_04_05, set2_04_06, set2_04_07, set2_04_08, set2_04_09, set2_04_10, set2_04_11, set2_04_12, set2_04_13, set2_04_14, set2_04_15, set2_04_16, set2_04_17, set2_04_18, set2_04_19, set2_04_20, set2_04_21, set2_04_22, set2_04_23, Bool.and_assoc] at h
  simp only [quickCheck, group2_04, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_04
