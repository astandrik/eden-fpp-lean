import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_02_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 71 10 2 0x200000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 71 10 3 0x1000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 71 10 10 0x3000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 71 10 105 0x800000000000000000))
private theorem set2_02_00_ok : set2_02_00 = true := by decide +kernel

private def set2_02_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 71 10 112 0xa00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 71 11 3 0xc00000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 71 11 10 0xc00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 71 11 105 0x600000000000000000))
private theorem set2_02_01_ok : set2_02_01 = true := by decide +kernel

private def set2_02_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 71 11 112 0x400000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 71 18 3 0xc00000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 71 18 10 0xc00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 71 18 105 0x600000000000000000))
private theorem set2_02_02_ok : set2_02_02 = true := by decide +kernel

private def set2_02_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 71 18 112 0x400000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 71 105 0 0x7f00000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 71 105 2 0x18000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 71 112 0 0x3f80000000000000000))
private theorem set2_02_03_ok : set2_02_03 = true := by decide +kernel

private def set2_02_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 71 112 1 0x24000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 71 112 2 0x18000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 71 112 105 0x18000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 71 112 112 0x1c000000000000000000))
private theorem set2_02_04_ok : set2_02_04 = true := by decide +kernel

private def set2_02_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 72 0 0 0xffffffffbfffffffffc0001ffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 72 0 2 0x4000000000300000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 72 0 3 0xc0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 72 0 10 0xc0000000000000000000))
private theorem set2_02_05_ok : set2_02_05 = true := by decide +kernel

private def set2_02_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 72 0 105 0x40000000003f0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 72 0 112 0x40000000003f8000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 72 1 2 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 72 1 105 0x8000000000000000000))
private theorem set2_02_06_ok : set2_02_06 = true := by decide +kernel

private def set2_02_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 72 2 0 0x60000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 72 2 2 0x1c000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 72 2 105 0x4000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 72 2 112 0x6000000000000000000))
private theorem set2_02_07_ok : set2_02_07 = true := by decide +kernel

private def set2_02_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 72 3 0 0x1380000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 72 3 1 0x2400000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 72 3 2 0x800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 72 3 105 0x800000000000000000))
private theorem set2_02_08_ok : set2_02_08 = true := by decide +kernel

private def set2_02_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 72 3 112 0xc00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 72 10 1 0x2180000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 72 10 2 0x1c00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 72 10 105 0x1c00000000000000000))
private theorem set2_02_09_ok : set2_02_09 = true := by decide +kernel

private def set2_02_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 72 10 112 0x1980000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 72 11 2 0x200000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 72 11 105 0x200000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 72 11 112 0x200000000000000000))
private theorem set2_02_10_ok : set2_02_10 = true := by decide +kernel

private def set2_02_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 72 11 113 0x400000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 72 11 120 0x400000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 72 18 2 0x200000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 72 18 105 0x200000000000000000))
private theorem set2_02_11_ok : set2_02_11 = true := by decide +kernel

private def set2_02_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 72 18 113 0x600000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 72 18 120 0x600000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 72 105 0 0x61e0000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 72 105 1 0x1600000000000000000))
private theorem set2_02_12_ok : set2_02_12 = true := by decide +kernel

private def set2_02_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 72 105 2 0x18800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 72 105 105 0x800000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 72 105 112 0x1a00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 72 105 113 0x400000000000000000))
private theorem set2_02_13_ok : set2_02_13 = true := by decide +kernel

private def set2_02_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 72 105 121 0x400000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 72 105 128 0x400000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 72 112 0 0x63e0000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 72 112 1 0x9c00000000000000000))
private theorem set2_02_14_ok : set2_02_14 = true := by decide +kernel

private def set2_02_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 72 112 2 0x30000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 72 112 112 0x1c00000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 73 0 0 0xffffffff9fffffffff80000ffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 73 0 2 0x6000000000000000000000000000000))
private theorem set2_02_15_ok : set2_02_15 = true := by decide +kernel

private def set2_02_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 73 0 3 0x780000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 0 10 0x600000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 73 0 11 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 0 18 0x100000000000000000000))
private theorem set2_02_16_ok : set2_02_16 = true := by decide +kernel

private def set2_02_17 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 73 0 105 0x60000000007e8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 0 112 0x60000000007e8000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 73 1 0 0x10000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 1 3 0x60000000000000000000))
private theorem set2_02_17_ok : set2_02_17 = true := by decide +kernel

private def set2_02_18 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 73 1 10 0xc0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 1 105 0x10000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 73 1 112 0x4000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 2 2 0x8000000000000000000))
private theorem set2_02_18_ok : set2_02_18 = true := by decide +kernel

private def set2_02_19 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 73 2 3 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 2 10 0x30000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 73 2 105 0x4000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 2 112 0x12000000000000000000))
private theorem set2_02_19_ok : set2_02_19 = true := by decide +kernel

private def set2_02_20 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 73 3 0 0x60000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 3 1 0x2380000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 73 3 2 0x5c00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 3 105 0x1c00000000000000000))
private theorem set2_02_20_ok : set2_02_20 = true := by decide +kernel

private def set2_02_21 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 73 3 112 0x1380000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 3 113 0xc00000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 73 3 121 0xc00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 3 128 0x800000000000000000))
private theorem set2_02_21_ok : set2_02_21 = true := by decide +kernel

private def set2_02_22 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 73 4 128 0x400000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 7 128 0x400000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 73 10 0 0x60000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 10 1 0x2000000000000000000))
private theorem set2_02_22_ok : set2_02_22 = true := by decide +kernel

private def set2_02_23 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 73 10 2 0x4000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 10 105 0x1000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 73 10 112 0x1080000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 73 11 0 0x100000000000000000))
private theorem set2_02_23_ok : set2_02_23 = true := by decide +kernel

private theorem join2_02 : ((((set2_02_00 &&
    (set2_02_01 &&
    set2_02_02)) &&
    (set2_02_03 &&
    (set2_02_04 &&
    set2_02_05))) &&
    ((set2_02_06 &&
    (set2_02_07 &&
    set2_02_08)) &&
    (set2_02_09 &&
    (set2_02_10 &&
    set2_02_11)))) &&
    (((set2_02_12 &&
    (set2_02_13 &&
    set2_02_14)) &&
    (set2_02_15 &&
    (set2_02_16 &&
    set2_02_17))) &&
    ((set2_02_18 &&
    (set2_02_19 &&
    set2_02_20)) &&
    (set2_02_21 &&
    (set2_02_22 &&
    set2_02_23))))) = true := by
  simp only [set2_02_00_ok, set2_02_01_ok, set2_02_02_ok, set2_02_03_ok, set2_02_04_ok, set2_02_05_ok, set2_02_06_ok, set2_02_07_ok, set2_02_08_ok, set2_02_09_ok, set2_02_10_ok, set2_02_11_ok, set2_02_12_ok, set2_02_13_ok, set2_02_14_ok, set2_02_15_ok, set2_02_16_ok, set2_02_17_ok, set2_02_18_ok, set2_02_19_ok, set2_02_20_ok, set2_02_21_ok, set2_02_22_ok, set2_02_23_ok, Bool.and_true]

theorem verified2_02 : sliceCheck 2 matrixRows2 group2_02 = true := by
  rw [← quickCheck_eq]
  have h := join2_02
  simp only [set2_02_00, set2_02_01, set2_02_02, set2_02_03, set2_02_04, set2_02_05, set2_02_06, set2_02_07, set2_02_08, set2_02_09, set2_02_10, set2_02_11, set2_02_12, set2_02_13, set2_02_14, set2_02_15, set2_02_16, set2_02_17, set2_02_18, set2_02_19, set2_02_20, set2_02_21, set2_02_22, set2_02_23, Bool.and_assoc] at h
  simp only [quickCheck, group2_02, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_02
