import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_08_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 78 10 1 0x1000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 10 18 0x800000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 78 10 26 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 10 27 0x40000000000000000000))
private theorem set3_08_00_ok : set3_08_00 = true := by decide +kernel

private def set3_08_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 78 10 66 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 10 112 0x180100000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 78 11 1 0x300000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 11 3 0x2000000000000000000))
private theorem set3_08_01_ok : set3_08_01 = true := by decide +kernel

private def set3_08_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 78 11 10 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 11 11 0x6000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 78 11 18 0x1e000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 11 26 0x20000000000000000000))
private theorem set3_08_02_ok : set3_08_02 = true := by decide +kernel

private def set3_08_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 78 11 105 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 11 112 0x1200000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 78 18 1 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 18 2 0x100000000000000000))
private theorem set3_08_03_ok : set3_08_03 = true := by decide +kernel

private def set3_08_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 78 18 3 0x2000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 18 11 0x7000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 78 18 19 0x1c000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 18 26 0x20000000000000000000))
private theorem set3_08_04_ok : set3_08_04 = true := by decide +kernel

private def set3_08_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 78 18 105 0x100000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 18 113 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 78 18 120 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 19 18 0x3000000000000000000))
private theorem set3_08_05_ok : set3_08_05 = true := by decide +kernel

private def set3_08_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 78 19 26 0x1c000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 19 105 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 78 19 112 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 26 19 0x2000000000000000000))
private theorem set3_08_06_ok : set3_08_06 = true := by decide +kernel

private def set3_08_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 78 26 27 0x14000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 26 66 0x1c000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 78 26 113 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 26 120 0x200000000000000000))
private theorem set3_08_07_ok : set3_08_07 = true := by decide +kernel

private def set3_08_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 78 27 18 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 27 27 0xa000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 78 27 66 0x2000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 27 105 0x1000000000000000000))
private theorem set3_08_08_ok : set3_08_08 = true := by decide +kernel

private def set3_08_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 78 66 18 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 66 27 0xa000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 78 67 66 0x2000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 67 105 0x1000000000000000000))
private theorem set3_08_09_ok : set3_08_09 = true := by decide +kernel

private def set3_08_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 78 86 66 0x2000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 87 105 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 78 88 105 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 105 0 0x7000080000000000000000))
private theorem set3_08_10_ok : set3_08_10 = true := by decide +kernel

private def set3_08_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 78 105 1 0x700000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 105 2 0x1800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 78 105 3 0xe6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 105 10 0x1e000000000000000000))
private theorem set3_08_11_ok : set3_08_11 = true := by decide +kernel

private def set3_08_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 78 105 11 0x9c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 105 18 0xfe0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 78 105 105 0x61000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 105 112 0x7f1300000000000000000))
private theorem set3_08_12_ok : set3_08_12 = true := by decide +kernel

private def set3_08_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 78 112 0 0xffffff000780000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 112 1 0x800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 78 112 2 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 112 3 0xe6000000000000000000))
private theorem set3_08_13_ok : set3_08_13 = true := by decide +kernel

private def set3_08_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 78 112 10 0x3e000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 112 11 0xfc0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 78 112 18 0xdc0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 112 19 0x200000000000000000000))
private theorem set3_08_14_ok : set3_08_14 = true := by decide +kernel

private def set3_08_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 78 112 26 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 112 105 0x61000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 78 112 112 0x7f3000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 0 0 0xffffffffffe000000000007ffffffffffffffff))
private theorem set3_08_15_ok : set3_08_15 = true := by decide +kernel

private def set3_08_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 0 3 0x91a000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 0 105 0xf9e800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 0 112 0xcc00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 1 0 0x10000000000000000000000000000))
private theorem set3_08_16_ok : set3_08_16 = true := by decide +kernel

private def set3_08_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 1 3 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 1 112 0x800000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 2 0 0xffffffc000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 2 1 0x400000000000000000))
private theorem set3_08_17_ok : set3_08_17 = true := by decide +kernel

private def set3_08_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 2 2 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 2 3 0x6a4000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 2 11 0xf3a000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 2 19 0x440000000000000000000))
private theorem set3_08_18_ok : set3_08_18 = true := by decide +kernel

private def set3_08_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 2 105 0x1021000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 2 112 0x1222000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 3 0 0x2000080000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 3 1 0x300000000000000000))
private theorem set3_08_19_ok : set3_08_19 = true := by decide +kernel

private def set3_08_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 3 2 0x1000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 3 3 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 3 10 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 3 11 0xc4000000000000000000))
private theorem set3_08_20_ok : set3_08_20 = true := by decide +kernel

private def set3_08_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 3 18 0x83e000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 3 19 0x380000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 3 26 0x7c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 3 105 0x40000000000000000000))
private theorem set3_08_21_ok : set3_08_21 = true := by decide +kernel

private def set3_08_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 3 112 0x451300000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 3 113 0x180000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 3 120 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 10 0 0x2000080000000000000000))
private theorem set3_08_22_ok : set3_08_22 = true := by decide +kernel

private def set3_08_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 10 2 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 10 3 0x1040000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 10 10 0x1000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 10 11 0xc1000000000000000000))
private theorem set3_08_23_ok : set3_08_23 = true := by decide +kernel

private theorem join3_08 : ((((set3_08_00 &&
    (set3_08_01 &&
    set3_08_02)) &&
    (set3_08_03 &&
    (set3_08_04 &&
    set3_08_05))) &&
    ((set3_08_06 &&
    (set3_08_07 &&
    set3_08_08)) &&
    (set3_08_09 &&
    (set3_08_10 &&
    set3_08_11)))) &&
    (((set3_08_12 &&
    (set3_08_13 &&
    set3_08_14)) &&
    (set3_08_15 &&
    (set3_08_16 &&
    set3_08_17))) &&
    ((set3_08_18 &&
    (set3_08_19 &&
    set3_08_20)) &&
    (set3_08_21 &&
    (set3_08_22 &&
    set3_08_23))))) = true := by
  simp only [set3_08_00_ok, set3_08_01_ok, set3_08_02_ok, set3_08_03_ok, set3_08_04_ok, set3_08_05_ok, set3_08_06_ok, set3_08_07_ok, set3_08_08_ok, set3_08_09_ok, set3_08_10_ok, set3_08_11_ok, set3_08_12_ok, set3_08_13_ok, set3_08_14_ok, set3_08_15_ok, set3_08_16_ok, set3_08_17_ok, set3_08_18_ok, set3_08_19_ok, set3_08_20_ok, set3_08_21_ok, set3_08_22_ok, set3_08_23_ok, Bool.and_true]

theorem verified3_08 : sliceCheck 3 matrixRows3 group3_08 = true := by
  rw [← quickCheck_eq]
  have h := join3_08
  simp only [set3_08_00, set3_08_01, set3_08_02, set3_08_03, set3_08_04, set3_08_05, set3_08_06, set3_08_07, set3_08_08, set3_08_09, set3_08_10, set3_08_11, set3_08_12, set3_08_13, set3_08_14, set3_08_15, set3_08_16, set3_08_17, set3_08_18, set3_08_19, set3_08_20, set3_08_21, set3_08_22, set3_08_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_08, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_08
