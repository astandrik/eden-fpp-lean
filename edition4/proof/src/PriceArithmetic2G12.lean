import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_12_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 70 90 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 71 51 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 71 90 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 86 32 0x30000000000000000000))
private theorem set2_12_00_ok : set2_12_00 = true := by decide +kernel

private def set2_12_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 86 49 0x30000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 86 67 0x18000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 86 68 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 86 69 0x20000000000000000000))
private theorem set2_12_01_ok : set2_12_01 = true := by decide +kernel

private def set2_12_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 86 86 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 105 0 0x3ffffe000080000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 105 1 0x700000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 105 2 0x1800000000000000000))
private theorem set2_12_02_ok : set2_12_02 = true := by decide +kernel

private def set2_12_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 105 3 0x1fe4000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 105 10 0x2000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 105 11 0x1ffc000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 105 18 0x100c000000000000000000))
private theorem set2_12_03_ok : set2_12_03 = true := by decide +kernel

private def set2_12_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 105 19 0xff0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 105 26 0x800000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 105 27 0x450000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 105 28 0x2a0000000000000000000))
private theorem set2_12_04_ok : set2_12_04 = true := by decide +kernel

private def set2_12_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 105 29 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 105 30 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 105 31 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 105 32 0x220000000000000000000))
private theorem set2_12_05_ok : set2_12_05 = true := by decide +kernel

private def set2_12_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 105 49 0x220000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 105 66 0x410000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 105 67 0x240000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 105 68 0x1a0000000000000000000))
private theorem set2_12_06_ok : set2_12_06 = true := by decide +kernel

private def set2_12_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 105 69 0x1a0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 105 86 0x3a0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 105 87 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 105 88 0x40000000000000000000))
private theorem set2_12_07_ok : set2_12_07 = true := by decide +kernel

private def set2_12_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 105 105 0x12e0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 105 112 0xe7f300000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 105 113 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 105 120 0x80000000000000000000))
private theorem set2_12_08_ok : set2_12_08 = true := by decide +kernel

private def set2_12_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 105 121 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 105 128 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 112 0 0x3ffffe000080000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 112 1 0x700000000000000000))
private theorem set2_12_09_ok : set2_12_09 = true := by decide +kernel

private def set2_12_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 112 2 0x800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 112 3 0x1fa7000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 112 4 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 112 7 0x40000000000000000000))
private theorem set2_12_10_ok : set2_12_10 = true := by decide +kernel

private def set2_12_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 112 10 0x3000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 112 11 0x1f7c000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 112 12 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 112 15 0x80000000000000000000))
private theorem set2_12_11_ok : set2_12_11 = true := by decide +kernel

private def set2_12_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 112 18 0x1000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 112 19 0xffc000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 112 27 0xc0c000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 112 28 0x2f0000000000000000000))
private theorem set2_12_12_ok : set2_12_12 = true := by decide +kernel

private def set2_12_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 112 29 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 112 30 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 112 32 0x3c0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 112 49 0x3d0000000000000000000))
private theorem set2_12_13_ok : set2_12_13 = true := by decide +kernel

private def set2_12_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 112 50 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 112 66 0x804000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 112 67 0x658000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 112 68 0x1a0000000000000000000))
private theorem set2_12_14_ok : set2_12_14 = true := by decide +kernel

private def set2_12_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 112 69 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 112 70 0x80000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 112 71 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 112 86 0x418000000000000000000))
private theorem set2_12_15_ok : set2_12_15 = true := by decide +kernel

private def set2_12_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 112 87 0x3e0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 112 88 0x380000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 112 89 0x60000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 112 90 0x40000000000000000000))
private theorem set2_12_16_ok : set2_12_16 = true := by decide +kernel

private def set2_12_17 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 112 105 0x12a1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 112 107 0x40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 112 108 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 112 109 0x40000000000000000000))
private theorem set2_12_17_ok : set2_12_17 = true := by decide +kernel

private def set2_12_18 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 112 112 0xa3fb00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 112 113 0x5c0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 112 120 0x440000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 112 121 0x180000000000000000000))
private theorem set2_12_18_ok : set2_12_18 = true := by decide +kernel

private def set2_12_19 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 112 128 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 113 32 0x30000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 113 51 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 113 69 0x20000000000000000000))
private theorem set2_12_19_ok : set2_12_19 = true := by decide +kernel

private def set2_12_20 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 113 90 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 120 32 0x10000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 120 33 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 120 70 0x20000000000000000000))
private theorem set2_12_20_ok : set2_12_20 = true := by decide +kernel

private def set2_12_21 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 120 71 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 120 90 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 121 34 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 121 51 0x20000000000000000000))
private theorem set2_12_21_ok : set2_12_21 = true := by decide +kernel

private def set2_12_22 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 128 34 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 128 52 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 128 53 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 0 0 0xfffffffffffffc00000000fffffffffffffffff))
private theorem set2_12_22_ok : set2_12_22 = true := by decide +kernel

private def set2_12_23 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 81 0 3 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 0 105 0x1c0c000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 81 0 112 0x1000300000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 81 1 0 0x20000000000000000000000000))
private theorem set2_12_23_ok : set2_12_23 = true := by decide +kernel

private theorem join2_12 : ((((set2_12_00 &&
    (set2_12_01 &&
    set2_12_02)) &&
    (set2_12_03 &&
    (set2_12_04 &&
    set2_12_05))) &&
    ((set2_12_06 &&
    (set2_12_07 &&
    set2_12_08)) &&
    (set2_12_09 &&
    (set2_12_10 &&
    set2_12_11)))) &&
    (((set2_12_12 &&
    (set2_12_13 &&
    set2_12_14)) &&
    (set2_12_15 &&
    (set2_12_16 &&
    set2_12_17))) &&
    ((set2_12_18 &&
    (set2_12_19 &&
    set2_12_20)) &&
    (set2_12_21 &&
    (set2_12_22 &&
    set2_12_23))))) = true := by
  simp only [set2_12_00_ok, set2_12_01_ok, set2_12_02_ok, set2_12_03_ok, set2_12_04_ok, set2_12_05_ok, set2_12_06_ok, set2_12_07_ok, set2_12_08_ok, set2_12_09_ok, set2_12_10_ok, set2_12_11_ok, set2_12_12_ok, set2_12_13_ok, set2_12_14_ok, set2_12_15_ok, set2_12_16_ok, set2_12_17_ok, set2_12_18_ok, set2_12_19_ok, set2_12_20_ok, set2_12_21_ok, set2_12_22_ok, set2_12_23_ok, Bool.and_true]

theorem verified2_12 : sliceCheck 2 matrixRows2 group2_12 = true := by
  rw [← quickCheck_eq]
  have h := join2_12
  simp only [set2_12_00, set2_12_01, set2_12_02, set2_12_03, set2_12_04, set2_12_05, set2_12_06, set2_12_07, set2_12_08, set2_12_09, set2_12_10, set2_12_11, set2_12_12, set2_12_13, set2_12_14, set2_12_15, set2_12_16, set2_12_17, set2_12_18, set2_12_19, set2_12_20, set2_12_21, set2_12_22, set2_12_23, Bool.and_assoc] at h
  simp only [quickCheck, group2_12, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_12
