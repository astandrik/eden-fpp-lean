import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_10_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 112 19 0xffc000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 112 26 0x800000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 112 27 0x404000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 112 28 0x3f8000000000000000000))
private theorem set2_10_00_ok : set2_10_00 = true := by decide +kernel

private def set2_10_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 112 31 0x388000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 112 32 0x40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 112 49 0x50000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 112 66 0x404000000000000000000))
private theorem set2_10_01_ok : set2_10_01 = true := by decide +kernel

private def set2_10_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 112 67 0x240000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 112 68 0x1a0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 112 69 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 112 86 0x398000000000000000000))
private theorem set2_10_02_ok : set2_10_02 = true := by decide +kernel

private def set2_10_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 112 87 0x60000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 112 88 0x40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 112 105 0x1261200000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 112 112 0x1e3f080000000000000000))
private theorem set2_10_03_ok : set2_10_03 = true := by decide +kernel

private def set2_10_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 112 113 0x1c0300000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 112 120 0x40300000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 112 121 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 112 128 0x180000000000000000000))
private theorem set2_10_04_ok : set2_10_04 = true := by decide +kernel

private def set2_10_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 113 3 0x100000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 113 32 0x30000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 113 49 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 113 67 0x18000000000000000000))
private theorem set2_10_05_ok : set2_10_05 = true := by decide +kernel

private def set2_10_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 113 69 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 113 88 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 113 105 0x100000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 120 3 0x100000000000000000))
private theorem set2_10_06_ok : set2_10_06 = true := by decide +kernel

private def set2_10_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 120 32 0x30000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 120 49 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 79 120 67 0x18000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 120 69 0x20000000000000000000))
private theorem set2_10_07_ok : set2_10_07 = true := by decide +kernel

private def set2_10_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 79 120 88 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 79 120 105 0x100000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 0 0 0xffffffffffffc0000000007ffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 80 0 3 0x18000000000000000000))
private theorem set2_10_08_ok : set2_10_08 = true := by decide +kernel

private def set2_10_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 0 105 0xd1e800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 0 112 0x1000400000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 1 3 0x2000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 1 105 0x1000000000000000000))
private theorem set2_10_09_ok : set2_10_09 = true := by decide +kernel

private def set2_10_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 1 112 0x800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 2 0 0x3fe000000000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 2 1 0x80000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 2 2 0x400000000000000000))
private theorem set2_10_10_ok : set2_10_10 = true := by decide +kernel

private def set2_10_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 2 3 0x1925000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 2 11 0x3a000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 2 19 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 2 105 0x12a0700000000000000000))
private theorem set2_10_11_ok : set2_10_11 = true := by decide +kernel

private def set2_10_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 2 112 0x80f180000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 2 113 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 3 0 0x1ffe000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 3 2 0xb00000000000000000))
private theorem set2_10_12_ok : set2_10_12 = true := by decide +kernel

private def set2_10_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 3 3 0x6c0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 3 10 0x1000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 3 11 0x1fc4000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 3 18 0x1006000000000000000000))
private theorem set2_10_13_ok : set2_10_13 = true := by decide +kernel

private def set2_10_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 3 19 0xfb8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 3 26 0x800000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 3 27 0x418000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 3 28 0x3e0000000000000000000))
private theorem set2_10_14_ok : set2_10_14 = true := by decide +kernel

private def set2_10_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 3 31 0x3c0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 3 32 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 3 49 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 3 66 0x418000000000000000000))
private theorem set2_10_15_ok : set2_10_15 = true := by decide +kernel

private def set2_10_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 3 67 0x240000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 3 68 0x1a0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 3 69 0x1a0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 3 86 0x380000000000000000000))
private theorem set2_10_16_ok : set2_10_16 = true := by decide +kernel

private def set2_10_17 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 3 87 0x60000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 3 88 0x60000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 3 105 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 3 112 0x670200000000000000000))
private theorem set2_10_17_ok : set2_10_17 = true := by decide +kernel

private def set2_10_18 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 3 113 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 3 121 0x180000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 3 128 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 10 0 0x1ffc000000000000000000000))
private theorem set2_10_18_ok : set2_10_18 = true := by decide +kernel

private def set2_10_19 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 10 2 0xb00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 10 3 0x600000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 10 10 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 10 11 0x1e04000000000000000000))
private theorem set2_10_19_ok : set2_10_19 = true := by decide +kernel

private def set2_10_20 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 10 18 0x2000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 10 19 0xc2c000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 10 28 0x280000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 10 112 0x30200000000000000000))
private theorem set2_10_20_ok : set2_10_20 = true := by decide +kernel

private def set2_10_21 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 10 113 0x680000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 10 120 0x600000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 11 0 0x2000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 11 3 0xc0000000000000000000))
private theorem set2_10_21_ok : set2_10_21 = true := by decide +kernel

private def set2_10_22 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 11 11 0x1c0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 11 18 0x1000000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 11 19 0x390000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 11 26 0x1c000000000000000000))
private theorem set2_10_22_ok : set2_10_22 = true := by decide +kernel

private def set2_10_23 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 11 27 0xc60000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 11 28 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 11 31 0x380000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 11 66 0xc40000000000000000000))
private theorem set2_10_23_ok : set2_10_23 = true := by decide +kernel

private theorem join2_10 : ((((set2_10_00 &&
    (set2_10_01 &&
    set2_10_02)) &&
    (set2_10_03 &&
    (set2_10_04 &&
    set2_10_05))) &&
    ((set2_10_06 &&
    (set2_10_07 &&
    set2_10_08)) &&
    (set2_10_09 &&
    (set2_10_10 &&
    set2_10_11)))) &&
    (((set2_10_12 &&
    (set2_10_13 &&
    set2_10_14)) &&
    (set2_10_15 &&
    (set2_10_16 &&
    set2_10_17))) &&
    ((set2_10_18 &&
    (set2_10_19 &&
    set2_10_20)) &&
    (set2_10_21 &&
    (set2_10_22 &&
    set2_10_23))))) = true := by
  simp only [set2_10_00_ok, set2_10_01_ok, set2_10_02_ok, set2_10_03_ok, set2_10_04_ok, set2_10_05_ok, set2_10_06_ok, set2_10_07_ok, set2_10_08_ok, set2_10_09_ok, set2_10_10_ok, set2_10_11_ok, set2_10_12_ok, set2_10_13_ok, set2_10_14_ok, set2_10_15_ok, set2_10_16_ok, set2_10_17_ok, set2_10_18_ok, set2_10_19_ok, set2_10_20_ok, set2_10_21_ok, set2_10_22_ok, set2_10_23_ok, Bool.and_true]

theorem verified2_10 : sliceCheck 2 matrixRows2 group2_10 = true := by
  rw [← quickCheck_eq]
  have h := join2_10
  simp only [set2_10_00, set2_10_01, set2_10_02, set2_10_03, set2_10_04, set2_10_05, set2_10_06, set2_10_07, set2_10_08, set2_10_09, set2_10_10, set2_10_11, set2_10_12, set2_10_13, set2_10_14, set2_10_15, set2_10_16, set2_10_17, set2_10_18, set2_10_19, set2_10_20, set2_10_21, set2_10_22, set2_10_23, Bool.and_assoc] at h
  simp only [quickCheck, group2_10, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_10
