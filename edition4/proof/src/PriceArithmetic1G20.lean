import PriceWindow
import PriceData1
import PricePlan1

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set1_20_00 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 85 2 68 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 2 69 0x100000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 85 2 86 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 2 112 0x68000000000000000000))
private theorem set1_20_00_ok : set1_20_00 = true := by decide +kernel

private def set1_20_01 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 85 3 26 0x800000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 3 27 0x400000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 85 3 31 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 3 66 0x400000000000000000000))
private theorem set1_20_01_ok : set1_20_01 = true := by decide +kernel

private def set1_20_02 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 85 3 67 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 3 86 0x300000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 85 3 112 0x790000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 10 27 0x800000000000000000000))
private theorem set1_20_02_ok : set1_20_02 = true := by decide +kernel

private def set1_20_03 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 85 10 28 0x400000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 10 31 0x600000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 85 10 66 0x800000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 10 67 0x400000000000000000000))
private theorem set1_20_03_ok : set1_20_03 = true := by decide +kernel

private def set1_20_04 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 85 10 68 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 10 69 0x200000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 85 10 86 0x500000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 10 87 0x200000000000000000000))
private theorem set1_20_04_ok : set1_20_04 = true := by decide +kernel

private def set1_20_05 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 85 10 88 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 10 112 0x490000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 85 10 113 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 10 120 0x100000000000000000000))
private theorem set1_20_05_ok : set1_20_05 = true := by decide +kernel

private def set1_20_06 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 85 11 112 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 18 112 0x200000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 85 105 11 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 105 19 0x700000000000000000000))
private theorem set1_20_06_ok : set1_20_06 = true := by decide +kernel

private def set1_20_07 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 85 105 26 0xc00000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 105 27 0x1c0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 85 105 31 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 105 66 0x40000000000000000000))
private theorem set1_20_07_ok : set1_20_07 = true := by decide +kernel

private def set1_20_08 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 85 105 67 0x380000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 105 86 0x380000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 85 105 112 0x7f8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 112 11 0x280000000000000000000))
private theorem set1_20_08_ok : set1_20_08 = true := by decide +kernel

private def set1_20_09 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 85 112 18 0x810000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 112 19 0x700000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 85 112 26 0x420000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 112 27 0x3c0000000000000000000))
private theorem set1_20_09_ok : set1_20_09 = true := by decide +kernel

private def set1_20_10 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 85 112 66 0x2c0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 112 67 0x100000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 85 112 86 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 85 112 112 0x7f8000000000000000000))
private theorem set1_20_10_ok : set1_20_10 = true := by decide +kernel

private def set1_20_11 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 86 0 0 0xffffffffffffffffff001ffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 86 0 2 0x806000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 86 0 3 0x7f8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 86 0 10 0x8000000000000000000))
private theorem set1_20_11_ok : set1_20_11 = true := by decide +kernel

private def set1_20_12 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 86 0 11 0x7f0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 86 0 18 0x10000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 86 0 19 0x7e0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 86 0 26 0x60000000000000000000))
private theorem set1_20_12_ok : set1_20_12 = true := by decide +kernel

private def set1_20_13 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 86 0 27 0x480000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 86 0 28 0x300000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 86 0 31 0x300000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 86 0 66 0x400000000000000000000))
private theorem set1_20_13_ok : set1_20_13 = true := by decide +kernel

private def set1_20_14 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 86 0 67 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 86 0 68 0x200000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 86 0 69 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 86 0 86 0x380000000000000000000))
private theorem set1_20_14_ok : set1_20_14 = true := by decide +kernel

private def set1_20_15 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 86 0 105 0xffe000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 86 0 112 0xffe000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 87 0 0 0xffffffffffffffffff801ffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 87 0 2 0x406000000000000000000))
private theorem set1_20_15_ok : set1_20_15 = true := by decide +kernel

private def set1_20_16 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 87 0 3 0x3f8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 87 0 10 0x18000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 87 0 11 0x3e0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 87 0 18 0x60000000000000000000))
private theorem set1_20_16_ok : set1_20_16 = true := by decide +kernel

private def set1_20_17 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 87 0 19 0x380000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 87 0 26 0x380000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 87 0 105 0x7fe000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 87 0 112 0x7fe000000000000000000))
private theorem set1_20_17_ok : set1_20_17 = true := by decide +kernel

private def set1_20_18 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 88 0 0 0xffffffffffffffffffc01ffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 88 0 1 0x2000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 88 0 2 0x4000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 88 0 3 0x3f8000000000000000000))
private theorem set1_20_18_ok : set1_20_18 = true := by decide +kernel

private def set1_20_19 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 88 0 10 0x238000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 88 0 11 0x1c0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 88 0 18 0x1c0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 88 0 105 0x3fc000000000000000000))
private theorem set1_20_19_ok : set1_20_19 = true := by decide +kernel

private def set1_20_20 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 88 0 112 0x3fe000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 89 0 0 0xffffffffffffffffffe03ffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 89 0 2 0x4000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 89 0 3 0x1f8000000000000000000))
private theorem set1_20_20_ok : set1_20_20 = true := by decide +kernel

private def set1_20_21 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 89 0 10 0x178000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 89 0 11 0x80000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 89 0 18 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 89 0 105 0x1fc000000000000000000))
private theorem set1_20_21_ok : set1_20_21 = true := by decide +kernel

private def set1_20_22 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 89 0 112 0x1fc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 90 0 0 0xffffffffffffffffffe03ffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 90 0 2 0xc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 90 0 3 0x1f0000000000000000000))
private theorem set1_20_22_ok : set1_20_22 = true := by decide +kernel

private def set1_20_23 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 90 0 10 0x1f0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 90 0 105 0x1fc000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 90 0 112 0x1fc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 91 0 0 0xffffffffffffffffffe03ffffffffffffffffff))
private theorem set1_20_23_ok : set1_20_23 = true := by decide +kernel

private theorem join1_20 : ((((set1_20_00 &&
    (set1_20_01 &&
    set1_20_02)) &&
    (set1_20_03 &&
    (set1_20_04 &&
    set1_20_05))) &&
    ((set1_20_06 &&
    (set1_20_07 &&
    set1_20_08)) &&
    (set1_20_09 &&
    (set1_20_10 &&
    set1_20_11)))) &&
    (((set1_20_12 &&
    (set1_20_13 &&
    set1_20_14)) &&
    (set1_20_15 &&
    (set1_20_16 &&
    set1_20_17))) &&
    ((set1_20_18 &&
    (set1_20_19 &&
    set1_20_20)) &&
    (set1_20_21 &&
    (set1_20_22 &&
    set1_20_23))))) = true := by
  simp only [set1_20_00_ok, set1_20_01_ok, set1_20_02_ok, set1_20_03_ok, set1_20_04_ok, set1_20_05_ok, set1_20_06_ok, set1_20_07_ok, set1_20_08_ok, set1_20_09_ok, set1_20_10_ok, set1_20_11_ok, set1_20_12_ok, set1_20_13_ok, set1_20_14_ok, set1_20_15_ok, set1_20_16_ok, set1_20_17_ok, set1_20_18_ok, set1_20_19_ok, set1_20_20_ok, set1_20_21_ok, set1_20_22_ok, set1_20_23_ok, Bool.and_true]

theorem verified1_20 : sliceCheck 1 matrixRows1 group1_20 = true := by
  rw [← quickCheck_eq]
  have h := join1_20
  simp only [set1_20_00, set1_20_01, set1_20_02, set1_20_03, set1_20_04, set1_20_05, set1_20_06, set1_20_07, set1_20_08, set1_20_09, set1_20_10, set1_20_11, set1_20_12, set1_20_13, set1_20_14, set1_20_15, set1_20_16, set1_20_17, set1_20_18, set1_20_19, set1_20_20, set1_20_21, set1_20_22, set1_20_23, Bool.and_assoc] at h
  simp only [quickCheck, group1_20, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified1_20
