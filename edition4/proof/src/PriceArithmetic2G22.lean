import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_22_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 112 3 0x7f8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 112 10 0x100e000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 112 11 0xff0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 112 18 0x810000000000000000000))
private theorem set2_22_00_ok : set2_22_00 = true := by decide +kernel

private def set2_22_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 112 19 0x7e0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 112 26 0x460000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 112 27 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 112 28 0x200000000000000000000))
private theorem set2_22_01_ok : set2_22_01 = true := by decide +kernel

private def set2_22_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 112 31 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 112 66 0x80000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 112 67 0x300000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 112 86 0x300000000000000000000))
private theorem set2_22_02_ok : set2_22_02 = true := by decide +kernel

private def set2_22_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 112 105 0x3f8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 112 112 0xffe000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 86 0 0 0xfffffffffffffffffe0007fffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 86 0 2 0x1800000000000000000))
private theorem set2_22_03_ok : set2_22_03 = true := by decide +kernel

private def set2_22_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 86 0 3 0x1c0e000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 0 10 0x1002000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 86 0 11 0x80c000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 0 18 0x4000000000000000000))
private theorem set2_22_04_ok : set2_22_04 = true := by decide +kernel

private def set2_22_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 86 0 105 0x1fff800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 0 112 0x1803800000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 86 1 11 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 1 19 0x10000000000000000000))
private theorem set2_22_05_ok : set2_22_05 = true := by decide +kernel

private def set2_22_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 86 2 3 0x3f0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 2 11 0x560000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 86 2 18 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 2 19 0x8a0000000000000000000))
private theorem set2_22_06_ok : set2_22_06 = true := by decide +kernel

private def set2_22_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 86 2 26 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 2 27 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 86 2 28 0x1c0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 2 31 0x40000000000000000000))
private theorem set2_22_07_ok : set2_22_07 = true := by decide +kernel

private def set2_22_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 86 2 32 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 2 67 0x60000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 86 2 68 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 2 69 0x80000000000000000000))
private theorem set2_22_08_ok : set2_22_08 = true := by decide +kernel

private def set2_22_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 86 2 86 0x60000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 2 112 0x4000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 86 3 11 0x280000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 3 19 0x740000000000000000000))
private theorem set2_22_09_ok : set2_22_09 = true := by decide +kernel

private def set2_22_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 86 3 26 0x800000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 3 27 0x400000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 86 3 28 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 3 31 0x280000000000000000000))
private theorem set2_22_10_ok : set2_22_10 = true := by decide +kernel

private def set2_22_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 86 3 49 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 3 66 0x400000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 86 3 67 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 3 69 0x100000000000000000000))
private theorem set2_22_11_ok : set2_22_11 = true := by decide +kernel

private def set2_22_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 86 3 86 0x380000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 3 112 0x7f8000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 86 10 11 0x280000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 10 19 0x740000000000000000000))
private theorem set2_22_12_ok : set2_22_12 = true := by decide +kernel

private def set2_22_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 86 10 28 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 10 31 0x80000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 86 10 32 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 10 49 0x300000000000000000000))
private theorem set2_22_13_ok : set2_22_13 = true := by decide +kernel

private def set2_22_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 86 10 68 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 10 69 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 86 10 87 0x380000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 10 88 0x380000000000000000000))
private theorem set2_22_14_ok : set2_22_14 = true := by decide +kernel

private def set2_22_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 86 10 112 0x420000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 10 113 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 86 10 120 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 11 27 0xc00000000000000000000))
private theorem set2_22_15_ok : set2_22_15 = true := by decide +kernel

private def set2_22_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 86 11 66 0x800000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 11 67 0x400000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 86 11 69 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 11 86 0x400000000000000000000))
private theorem set2_22_16_ok : set2_22_16 = true := by decide +kernel

private def set2_22_17 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 86 11 112 0x2d8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 18 27 0x800000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 86 18 28 0x400000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 18 31 0x400000000000000000000))
private theorem set2_22_17_ok : set2_22_17 = true := by decide +kernel

private def set2_22_18 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 86 18 66 0x800000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 18 67 0x400000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 86 18 69 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 18 87 0x400000000000000000000))
private theorem set2_22_18_ok : set2_22_18 = true := by decide +kernel

private def set2_22_19 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 86 18 88 0x400000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 18 112 0x48000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 86 18 113 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 18 120 0x80000000000000000000))
private theorem set2_22_19_ok : set2_22_19 = true := by decide +kernel

private def set2_22_20 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 86 19 112 0x210000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 27 112 0x210000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 86 66 112 0x210000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 105 3 0x3f0000000000000000000))
private theorem set2_22_20_ok : set2_22_20 = true := by decide +kernel

private def set2_22_21 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 86 105 11 0x7e0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 105 18 0x808000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 86 105 19 0x7e0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 105 26 0x410000000000000000000))
private theorem set2_22_21_ok : set2_22_21 = true := by decide +kernel

private def set2_22_22 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 86 105 27 0xe0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 105 28 0x300000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 86 105 31 0x300000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 105 66 0x60000000000000000000))
private theorem set2_22_22_ok : set2_22_22 = true := by decide +kernel

private def set2_22_23 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 86 105 67 0x380000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 105 86 0x380000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 86 105 112 0x7fc000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 112 3 0x3f0000000000000000000))
private theorem set2_22_23_ok : set2_22_23 = true := by decide +kernel

private theorem join2_22 : ((((set2_22_00 &&
    (set2_22_01 &&
    set2_22_02)) &&
    (set2_22_03 &&
    (set2_22_04 &&
    set2_22_05))) &&
    ((set2_22_06 &&
    (set2_22_07 &&
    set2_22_08)) &&
    (set2_22_09 &&
    (set2_22_10 &&
    set2_22_11)))) &&
    (((set2_22_12 &&
    (set2_22_13 &&
    set2_22_14)) &&
    (set2_22_15 &&
    (set2_22_16 &&
    set2_22_17))) &&
    ((set2_22_18 &&
    (set2_22_19 &&
    set2_22_20)) &&
    (set2_22_21 &&
    (set2_22_22 &&
    set2_22_23))))) = true := by
  simp only [set2_22_00_ok, set2_22_01_ok, set2_22_02_ok, set2_22_03_ok, set2_22_04_ok, set2_22_05_ok, set2_22_06_ok, set2_22_07_ok, set2_22_08_ok, set2_22_09_ok, set2_22_10_ok, set2_22_11_ok, set2_22_12_ok, set2_22_13_ok, set2_22_14_ok, set2_22_15_ok, set2_22_16_ok, set2_22_17_ok, set2_22_18_ok, set2_22_19_ok, set2_22_20_ok, set2_22_21_ok, set2_22_22_ok, set2_22_23_ok, Bool.and_true]

theorem verified2_22 : sliceCheck 2 matrixRows2 group2_22 = true := by
  rw [← quickCheck_eq]
  have h := join2_22
  simp only [set2_22_00, set2_22_01, set2_22_02, set2_22_03, set2_22_04, set2_22_05, set2_22_06, set2_22_07, set2_22_08, set2_22_09, set2_22_10, set2_22_11, set2_22_12, set2_22_13, set2_22_14, set2_22_15, set2_22_16, set2_22_17, set2_22_18, set2_22_19, set2_22_20, set2_22_21, set2_22_22, set2_22_23, Bool.and_assoc] at h
  simp only [quickCheck, group2_22, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_22
