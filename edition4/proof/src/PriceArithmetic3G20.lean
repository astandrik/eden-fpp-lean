import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_20_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 18 7 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 18 10 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 18 11 0x752000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 18 12 0x80000000000000000000))
private theorem set3_20_00_ok : set3_20_00 = true := by decide +kernel

private def set3_20_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 18 15 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 18 18 0x2000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 18 19 0xc38000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 18 20 0x100000000000000000000))
private theorem set3_20_01_ok : set3_20_01 = true := by decide +kernel

private def set3_20_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 18 23 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 18 27 0x1000000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 18 28 0x860000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 18 31 0xc00000000000000000000))
private theorem set3_20_02_ok : set3_20_02 = true := by decide +kernel

private def set3_20_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 18 32 0x2c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 18 49 0xc0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 18 50 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 18 51 0x300000000000000000000))
private theorem set3_20_03_ok : set3_20_03 = true := by decide +kernel

private def set3_20_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 18 66 0x1000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 18 67 0x800000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 18 68 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 18 69 0x220000000000000000000))
private theorem set3_20_04_ok : set3_20_04 = true := by decide +kernel

private def set3_20_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 18 86 0x800000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 18 87 0x4c0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 18 88 0x480000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 18 105 0x2000000000000000000000))
private theorem set3_20_05_ok : set3_20_05 = true := by decide +kernel

private def set3_20_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 18 112 0x2037800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 18 113 0x200000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 18 120 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 18 121 0x100000000000000000000))
private theorem set3_20_06_ok : set3_20_06 = true := by decide +kernel

private def set3_20_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 18 128 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 19 2 0x2000000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 19 19 0x284000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 19 26 0xc000000000000000000))
private theorem set3_20_07_ok : set3_20_07 = true := by decide +kernel

private def set3_20_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 19 27 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 19 28 0x200000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 19 29 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 19 30 0x100000000000000000000))
private theorem set3_20_08_ok : set3_20_08 = true := by decide +kernel

private def set3_20_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 19 32 0x120000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 19 49 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 19 66 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 19 67 0x440000000000000000000))
private theorem set3_20_09_ok : set3_20_09 = true := by decide +kernel

private def set3_20_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 19 69 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 19 86 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 19 88 0x340000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 19 105 0x40000000000000000000))
private theorem set3_20_10_ok : set3_20_10 = true := by decide +kernel

private def set3_20_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 19 120 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 26 19 0x284000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 26 26 0x4000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 26 27 0x18000000000000000000))
private theorem set3_20_11_ok : set3_20_11 = true := by decide +kernel

private def set3_20_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 26 28 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 26 29 0x100000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 26 30 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 26 32 0x20000000000000000000))
private theorem set3_20_12_ok : set3_20_12 = true := by decide +kernel

private def set3_20_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 26 33 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 26 34 0x100000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 26 49 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 26 66 0x18000000000000000000))
private theorem set3_20_13_ok : set3_20_13 = true := by decide +kernel

private def set3_20_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 26 67 0x400000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 26 68 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 26 69 0x140000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 26 86 0x20000000000000000000))
private theorem set3_20_14_ok : set3_20_14 = true := by decide +kernel

private def set3_20_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 26 88 0x340000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 26 105 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 26 120 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 27 2 0x2000000000000000000000))
private theorem set3_20_15_ok : set3_20_15 = true := by decide +kernel

private def set3_20_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 27 69 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 66 2 0x2000000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 67 69 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 86 69 0x80000000000000000000))
private theorem set3_20_16_ok : set3_20_16 = true := by decide +kernel

private def set3_20_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 105 0 0xfe000400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 105 1 0x800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 105 2 0x3000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 105 3 0x1ffc000000000000000000))
private theorem set3_20_17_ok : set3_20_17 = true := by decide +kernel

private def set3_20_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 105 10 0x1004000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 105 11 0xff8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 105 18 0x818000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 105 19 0x7e0000000000000000000))
private theorem set3_20_18_ok : set3_20_18 = true := by decide +kernel

private def set3_20_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 105 26 0x400000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 105 27 0x60000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 105 28 0x380000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 105 31 0x380000000000000000000))
private theorem set3_20_19_ok : set3_20_19 = true := by decide +kernel

private def set3_20_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 105 66 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 105 67 0x240000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 105 68 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 105 69 0x180000000000000000000))
private theorem set3_20_20_ok : set3_20_20 = true := by decide +kernel

private def set3_20_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 105 86 0x3c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 105 105 0x7ff000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 105 112 0x1eff800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 105 113 0x100000000000000000000))
private theorem set3_20_21_ok : set3_20_21 = true := by decide +kernel

private def set3_20_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 105 120 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 112 0 0xfe000400000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 112 2 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 112 3 0x1fff000000000000000000))
private theorem set3_20_22_ok : set3_20_22 = true := by decide +kernel

private def set3_20_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 84 112 10 0x1001000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 112 11 0xffe000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 84 112 18 0x2000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 84 112 19 0xffc000000000000000000))
private theorem set3_20_23_ok : set3_20_23 = true := by decide +kernel

private theorem join3_20 : ((((set3_20_00 &&
    (set3_20_01 &&
    set3_20_02)) &&
    (set3_20_03 &&
    (set3_20_04 &&
    set3_20_05))) &&
    ((set3_20_06 &&
    (set3_20_07 &&
    set3_20_08)) &&
    (set3_20_09 &&
    (set3_20_10 &&
    set3_20_11)))) &&
    (((set3_20_12 &&
    (set3_20_13 &&
    set3_20_14)) &&
    (set3_20_15 &&
    (set3_20_16 &&
    set3_20_17))) &&
    ((set3_20_18 &&
    (set3_20_19 &&
    set3_20_20)) &&
    (set3_20_21 &&
    (set3_20_22 &&
    set3_20_23))))) = true := by
  simp only [set3_20_00_ok, set3_20_01_ok, set3_20_02_ok, set3_20_03_ok, set3_20_04_ok, set3_20_05_ok, set3_20_06_ok, set3_20_07_ok, set3_20_08_ok, set3_20_09_ok, set3_20_10_ok, set3_20_11_ok, set3_20_12_ok, set3_20_13_ok, set3_20_14_ok, set3_20_15_ok, set3_20_16_ok, set3_20_17_ok, set3_20_18_ok, set3_20_19_ok, set3_20_20_ok, set3_20_21_ok, set3_20_22_ok, set3_20_23_ok, Bool.and_true]

theorem verified3_20 : sliceCheck 3 matrixRows3 group3_20 = true := by
  rw [← quickCheck_eq]
  have h := join3_20
  simp only [set3_20_00, set3_20_01, set3_20_02, set3_20_03, set3_20_04, set3_20_05, set3_20_06, set3_20_07, set3_20_08, set3_20_09, set3_20_10, set3_20_11, set3_20_12, set3_20_13, set3_20_14, set3_20_15, set3_20_16, set3_20_17, set3_20_18, set3_20_19, set3_20_20, set3_20_21, set3_20_22, set3_20_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_20, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_20
