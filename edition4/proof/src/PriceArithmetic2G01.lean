import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_01_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 69 105 2 0x80000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 69 105 105 0x80000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 69 105 112 0x100000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 69 112 0 0xa60000000000000000))
private theorem set2_01_00_ok : set2_01_00 = true := by decide +kernel

private def set2_01_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 69 112 1 0x100000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 69 112 2 0x80000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 69 112 10 0x4000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 69 112 18 0x18000000000000000000))
private theorem set2_01_01_ok : set2_01_01 = true := by decide +kernel

private def set2_01_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 69 112 105 0x80000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 69 112 112 0x180000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 70 0 0 0xfffffffffffffffffff0001ffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 70 0 1 0x80000000000000000000))
private theorem set2_01_02_ok : set2_01_02 = true := by decide +kernel

private def set2_01_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 70 0 2 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 0 3 0x30000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 70 0 105 0x70000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 0 112 0xe1000000000000000000))
private theorem set2_01_03_ok : set2_01_03 = true := by decide +kernel

private def set2_01_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 70 1 0 0x60000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 1 3 0xc000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 70 1 10 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 1 11 0x10000000000000000000))
private theorem set2_01_04_ok : set2_01_04 = true := by decide +kernel

private def set2_01_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 70 1 18 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 1 105 0xd000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 70 1 112 0x1c000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 2 2 0x80000000000000000))
private theorem set2_01_05_ok : set2_01_05 = true := by decide +kernel

private def set2_01_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 70 2 3 0x2000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 2 10 0x2000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 70 2 11 0xc000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 2 18 0x4000000000000000000))
private theorem set2_01_06_ok : set2_01_06 = true := by decide +kernel

private def set2_01_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 70 2 19 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 2 26 0x8000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 70 2 105 0x2080000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 2 112 0x2f80000000000000000))
private theorem set2_01_07_ok : set2_01_07 = true := by decide +kernel

private def set2_01_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 70 3 1 0xc00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 3 2 0x1300000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 70 3 105 0x300000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 10 1 0xc00000000000000000))
private theorem set2_01_08_ok : set2_01_08 = true := by decide +kernel

private def set2_01_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 70 10 2 0x1300000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 10 105 0x300000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 70 105 0 0x180000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 105 2 0x200000000000000000))
private theorem set2_01_09_ok : set2_01_09 = true := by decide +kernel

private def set2_01_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 70 105 3 0x3c00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 105 10 0xa400000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 70 105 11 0x5800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 105 18 0x5800000000000000000))
private theorem set2_01_10_ok : set2_01_10 = true := by decide +kernel

private def set2_01_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 70 105 105 0x2e00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 105 112 0x2e00000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 70 112 0 0x1e0000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 112 1 0x200000000000000000))
private theorem set2_01_11_ok : set2_01_11 = true := by decide +kernel

private def set2_01_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 70 112 2 0x400000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 112 3 0xf000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 70 112 10 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 112 11 0x1c000000000000000000))
private theorem set2_01_12_ok : set2_01_12 = true := by decide +kernel

private def set2_01_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 70 112 18 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 112 105 0xdc00000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 70 112 112 0x1ce00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 112 113 0x2000000000000000000))
private theorem set2_01_13_ok : set2_01_13 = true := by decide +kernel

private def set2_01_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 70 112 120 0x2000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 113 2 0x800000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 70 113 10 0x3000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 113 18 0x4000000000000000000))
private theorem set2_01_14_ok : set2_01_14 = true := by decide +kernel

private def set2_01_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 70 113 19 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 113 26 0x8000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 70 113 105 0x2000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 120 2 0x800000000000000000))
private theorem set2_01_15_ok : set2_01_15 = true := by decide +kernel

private def set2_01_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 70 120 10 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 120 11 0x2000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 70 120 18 0x6000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 120 19 0x8000000000000000000))
private theorem set2_01_16_ok : set2_01_16 = true := by decide +kernel

private def set2_01_17 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 70 120 26 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 70 120 105 0x2000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 71 0 0 0xffffffffffffffffffc0007ffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 71 0 2 0x300000000000000000000))
private theorem set2_01_17_ok : set2_01_17 = true := by decide +kernel

private def set2_01_18 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 71 0 3 0xc0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 71 0 10 0xc0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 71 0 105 0x3c0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 71 0 112 0x3a0000000000000000000))
private theorem set2_01_18_ok : set2_01_18 = true := by decide +kernel

private def set2_01_19 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 71 0 113 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 71 0 120 0x40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 71 1 0 0x80000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 71 1 2 0x20000000000000000000))
private theorem set2_01_19_ok : set2_01_19 = true := by decide +kernel

private def set2_01_20 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 71 1 105 0x38000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 71 1 112 0x18000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 71 2 2 0x18000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 71 2 3 0x6000000000000000000))
private theorem set2_01_20_ok : set2_01_20 = true := by decide +kernel

private def set2_01_21 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 71 2 10 0x4000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 71 2 105 0x7000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 71 2 112 0x7000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 71 3 0 0x100000000000000000))
private theorem set2_01_21_ok : set2_01_21 = true := by decide +kernel

private def set2_01_22 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 71 3 2 0x1200000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 71 3 3 0xc00000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 71 3 10 0x2c00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 71 3 105 0xa00000000000000000))
private theorem set2_01_22_ok : set2_01_22 = true := by decide +kernel

private def set2_01_23 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 71 3 112 0xe00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 71 4 105 0x400000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 71 7 105 0x400000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 71 10 0 0x100000000000000000))
private theorem set2_01_23_ok : set2_01_23 = true := by decide +kernel

private theorem join2_01 : ((((set2_01_00 &&
    (set2_01_01 &&
    set2_01_02)) &&
    (set2_01_03 &&
    (set2_01_04 &&
    set2_01_05))) &&
    ((set2_01_06 &&
    (set2_01_07 &&
    set2_01_08)) &&
    (set2_01_09 &&
    (set2_01_10 &&
    set2_01_11)))) &&
    (((set2_01_12 &&
    (set2_01_13 &&
    set2_01_14)) &&
    (set2_01_15 &&
    (set2_01_16 &&
    set2_01_17))) &&
    ((set2_01_18 &&
    (set2_01_19 &&
    set2_01_20)) &&
    (set2_01_21 &&
    (set2_01_22 &&
    set2_01_23))))) = true := by
  simp only [set2_01_00_ok, set2_01_01_ok, set2_01_02_ok, set2_01_03_ok, set2_01_04_ok, set2_01_05_ok, set2_01_06_ok, set2_01_07_ok, set2_01_08_ok, set2_01_09_ok, set2_01_10_ok, set2_01_11_ok, set2_01_12_ok, set2_01_13_ok, set2_01_14_ok, set2_01_15_ok, set2_01_16_ok, set2_01_17_ok, set2_01_18_ok, set2_01_19_ok, set2_01_20_ok, set2_01_21_ok, set2_01_22_ok, set2_01_23_ok, Bool.and_true]

theorem verified2_01 : sliceCheck 2 matrixRows2 group2_01 = true := by
  rw [← quickCheck_eq]
  have h := join2_01
  simp only [set2_01_00, set2_01_01, set2_01_02, set2_01_03, set2_01_04, set2_01_05, set2_01_06, set2_01_07, set2_01_08, set2_01_09, set2_01_10, set2_01_11, set2_01_12, set2_01_13, set2_01_14, set2_01_15, set2_01_16, set2_01_17, set2_01_18, set2_01_19, set2_01_20, set2_01_21, set2_01_22, set2_01_23, Bool.and_assoc] at h
  simp only [quickCheck, group2_01, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_01
