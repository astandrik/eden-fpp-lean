import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_20_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 19 3 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 19 19 0x3a0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 19 26 0x1008000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 19 28 0x300000000000000000000))
private theorem set2_20_00_ok : set2_20_00 = true := by decide +kernel

private def set2_20_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 19 31 0x4e0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 19 32 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 19 49 0x300000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 19 67 0x460000000000000000000))
private theorem set2_20_01_ok : set2_20_01 = true := by decide +kernel

private def set2_20_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 19 69 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 19 86 0x40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 19 88 0x300000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 19 112 0x10000000000000000000))
private theorem set2_20_02_ok : set2_20_02 = true := by decide +kernel

private def set2_20_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 26 4 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 26 7 0x40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 26 19 0x2a0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 26 20 0x100000000000000000000))
private theorem set2_20_03_ok : set2_20_03 = true := by decide +kernel

private def set2_20_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 26 23 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 26 26 0x8000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 26 27 0x1000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 26 28 0x200000000000000000000))
private theorem set2_20_04_ok : set2_20_04 = true := by decide +kernel

private def set2_20_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 26 31 0x440000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 26 32 0xa0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 26 33 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 26 34 0x100000000000000000000))
private theorem set2_20_05_ok : set2_20_05 = true := by decide +kernel

private def set2_20_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 26 49 0xa0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 26 50 0x300000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 26 51 0x300000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 26 66 0x1000000000000000000000))
private theorem set2_20_06_ok : set2_20_06 = true := by decide +kernel

private def set2_20_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 26 67 0x460000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 26 87 0x40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 26 88 0x340000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 26 112 0x10000000000000000000))
private theorem set2_20_07_ok : set2_20_07 = true := by decide +kernel

private def set2_20_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 27 2 0x2000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 27 28 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 27 69 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 66 2 0x2000000000000000000000))
private theorem set2_20_08_ok : set2_20_08 = true := by decide +kernel

private def set2_20_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 66 28 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 66 69 0x180000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 105 0 0xe000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 105 2 0x7800000000000000000))
private theorem set2_20_09_ok : set2_20_09 = true := by decide +kernel

private def set2_20_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 105 3 0xff8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 105 10 0x1008000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 105 11 0xff0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 105 18 0x830000000000000000000))
private theorem set2_20_10_ok : set2_20_10 = true := by decide +kernel

private def set2_20_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 105 19 0x7c0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 105 26 0x440000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 105 27 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 105 28 0x200000000000000000000))
private theorem set2_20_11_ok : set2_20_11 = true := by decide +kernel

private def set2_20_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 105 31 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 105 66 0x380000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 105 105 0x7fe000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 105 112 0xfff800000000000000000))
private theorem set2_20_12_ok : set2_20_12 = true := by decide +kernel

private def set2_20_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 112 0 0xe000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 112 2 0x3800000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 112 3 0xffc000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 112 10 0x100c000000000000000000))
private theorem set2_20_13_ok : set2_20_13 = true := by decide +kernel

private def set2_20_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 112 11 0xff0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 112 18 0x810000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 112 19 0x7e0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 112 26 0x420000000000000000000))
private theorem set2_20_14_ok : set2_20_14 = true := by decide +kernel

private def set2_20_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 112 27 0x1c0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 112 28 0x200000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 112 31 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 112 66 0x40000000000000000000))
private theorem set2_20_15_ok : set2_20_15 = true := by decide +kernel

private def set2_20_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 84 112 67 0x380000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 112 86 0x380000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 84 112 105 0x7ff800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 84 112 112 0xfff800000000000000000))
private theorem set2_20_16_ok : set2_20_16 = true := by decide +kernel

private def set2_20_17 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 0 0 0xfffffffffffffffffc0007fffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 85 0 2 0x800000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 0 3 0x1807000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 0 10 0x1000000000000000000))
private theorem set2_20_17_ok : set2_20_17 = true := by decide +kernel

private def set2_20_18 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 0 105 0x1c07800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 0 112 0x1001800000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 2 3 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 2 10 0x2000000000000000000))
private theorem set2_20_18_ok : set2_20_18 = true := by decide +kernel

private def set2_20_19 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 2 11 0xc000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 2 18 0x4000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 2 19 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 2 68 0x180000000000000000000))
private theorem set2_20_19_ok : set2_20_19 = true := by decide +kernel

private def set2_20_20 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 2 105 0x3f8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 2 112 0x802000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 2 113 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 3 0 0x2000000000000000000000))
private theorem set2_20_20_ok : set2_20_20 = true := by decide +kernel

private def set2_20_21 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 3 3 0x7f0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 3 10 0x1000000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 3 11 0xff0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 3 18 0x8000000000000000000))
private theorem set2_20_21_ok : set2_20_21 = true := by decide +kernel

private def set2_20_22 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 3 19 0xfe0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 3 26 0xc10000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 3 27 0x60000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 3 28 0x380000000000000000000))
private theorem set2_20_22_ok : set2_20_22 = true := by decide +kernel

private def set2_20_23 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 85 3 31 0x380000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 3 66 0x60000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 85 3 67 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 85 3 69 0x180000000000000000000))
private theorem set2_20_23_ok : set2_20_23 = true := by decide +kernel

private theorem join2_20 : ((((set2_20_00 &&
    (set2_20_01 &&
    set2_20_02)) &&
    (set2_20_03 &&
    (set2_20_04 &&
    set2_20_05))) &&
    ((set2_20_06 &&
    (set2_20_07 &&
    set2_20_08)) &&
    (set2_20_09 &&
    (set2_20_10 &&
    set2_20_11)))) &&
    (((set2_20_12 &&
    (set2_20_13 &&
    set2_20_14)) &&
    (set2_20_15 &&
    (set2_20_16 &&
    set2_20_17))) &&
    ((set2_20_18 &&
    (set2_20_19 &&
    set2_20_20)) &&
    (set2_20_21 &&
    (set2_20_22 &&
    set2_20_23))))) = true := by
  simp only [set2_20_00_ok, set2_20_01_ok, set2_20_02_ok, set2_20_03_ok, set2_20_04_ok, set2_20_05_ok, set2_20_06_ok, set2_20_07_ok, set2_20_08_ok, set2_20_09_ok, set2_20_10_ok, set2_20_11_ok, set2_20_12_ok, set2_20_13_ok, set2_20_14_ok, set2_20_15_ok, set2_20_16_ok, set2_20_17_ok, set2_20_18_ok, set2_20_19_ok, set2_20_20_ok, set2_20_21_ok, set2_20_22_ok, set2_20_23_ok, Bool.and_true]

theorem verified2_20 : sliceCheck 2 matrixRows2 group2_20 = true := by
  rw [← quickCheck_eq]
  have h := join2_20
  simp only [set2_20_00, set2_20_01, set2_20_02, set2_20_03, set2_20_04, set2_20_05, set2_20_06, set2_20_07, set2_20_08, set2_20_09, set2_20_10, set2_20_11, set2_20_12, set2_20_13, set2_20_14, set2_20_15, set2_20_16, set2_20_17, set2_20_18, set2_20_19, set2_20_20, set2_20_21, set2_20_22, set2_20_23, Bool.and_assoc] at h
  simp only [quickCheck, group2_20, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_20
