import PriceWindow
import PriceData1
import PricePlan1

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set1_01_00 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 68 0 0 0xfffffffffffffffffff8007ffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 68 0 2 0x40080000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 68 0 3 0x23c00000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 68 0 10 0x1c00000000000000000))
private theorem set1_01_00_ok : set1_01_00 = true := by decide +kernel

private def set1_01_01 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 68 0 105 0x7fe80000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 68 0 112 0x6de80000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 68 1 2 0x100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 68 1 3 0x1c000000000000000000))
private theorem set1_01_01_ok : set1_01_01 = true := by decide +kernel

private def set1_01_02 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 68 1 10 0x22200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 68 1 11 0x4000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 68 1 18 0x4000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 68 1 105 0x100000000000000000))
private theorem set1_01_02_ok : set1_01_02 = true := by decide +kernel

private def set1_01_03 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 68 1 112 0x2100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 68 2 3 0x200000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 68 2 10 0x18000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 68 2 112 0x10000000000000000000))
private theorem set1_01_03_ok : set1_01_03 = true := by decide +kernel

private def set1_01_04 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 68 105 3 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 68 105 10 0x18000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 68 105 112 0x10000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 68 112 2 0xc000000000000000000))
private theorem set1_01_04_ok : set1_01_04 = true := by decide +kernel

private def set1_01_05 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 68 112 3 0x10100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 68 112 10 0x32300000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 68 112 105 0x100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 68 112 112 0x12100000000000000000))
private theorem set1_01_05_ok : set1_01_05 = true := by decide +kernel

private def set1_01_06 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 68 113 3 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 68 120 3 0x200000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 69 0 0 0xfffffffffffffffffff000fffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 69 0 1 0x80000000000000000000))
private theorem set1_01_06_ok : set1_01_06 = true := by decide +kernel

private def set1_01_07 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 69 0 3 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 69 0 10 0x40000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 69 0 105 0x61000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 69 0 112 0xe1c00000000000000000))
private theorem set1_01_07_ok : set1_01_07 = true := by decide +kernel

private def set1_01_08 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 69 1 2 0x20100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 69 1 3 0x10000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 69 1 105 0x1cd00000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 69 1 112 0x8300000000000000000))
private theorem set1_01_08_ok : set1_01_08 = true := by decide +kernel

private def set1_01_09 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 69 2 3 0xfe00000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 69 2 10 0x200000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 69 2 11 0x1e400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 69 2 18 0x10400000000000000000))
private theorem set1_01_09_ok : set1_01_09 = true := by decide +kernel

private def set1_01_10 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 69 2 19 0x8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 69 2 26 0x8000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 69 2 105 0x2200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 69 2 112 0x16000000000000000000))
private theorem set1_01_10_ok : set1_01_10 = true := by decide +kernel

private def set1_01_11 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 69 3 11 0x1800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 69 3 18 0x7800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 69 10 11 0x1800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 69 10 18 0x7800000000000000000))
private theorem set1_01_11_ok : set1_01_11 = true := by decide +kernel

private def set1_01_12 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 69 105 2 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 69 105 3 0xfc00000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 69 105 10 0x18400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 69 105 11 0x7800000000000000000))
private theorem set1_01_12_ok : set1_01_12 = true := by decide +kernel

private def set1_01_13 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 69 105 18 0x7800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 69 105 105 0x2200000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 69 105 112 0x16000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 69 112 0 0x100000000000000000))
private theorem set1_01_13_ok : set1_01_13 = true := by decide +kernel

private def set1_01_14 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 69 112 1 0x600000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 69 112 2 0x20000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 69 112 3 0x1f800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 69 112 10 0x800000000000000000))
private theorem set1_01_14_ok : set1_01_14 = true := by decide +kernel

private def set1_01_15 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 69 112 11 0x1e000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 69 112 105 0x1c800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 69 112 112 0x8200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 69 113 10 0x1000000000000000000))
private theorem set1_01_15_ok : set1_01_15 = true := by decide +kernel

private def set1_01_16 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 69 113 18 0x16000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 69 113 19 0x8000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 69 113 26 0x8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 69 113 105 0x2000000000000000000))
private theorem set1_01_16_ok : set1_01_16 = true := by decide +kernel

private def set1_01_17 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 69 113 112 0x16000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 69 120 10 0x1000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 69 120 18 0x16000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 69 120 19 0x8000000000000000000))
private theorem set1_01_17_ok : set1_01_17 = true := by decide +kernel

private def set1_01_18 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 69 120 26 0x8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 69 120 105 0x2000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 69 120 112 0x16000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 0 0 0xffffffffffffffffffc000fffffffffffffffff))
private theorem set1_01_18_ok : set1_01_18 = true := by decide +kernel

private def set1_01_19 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 0 1 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 0 2 0x1c0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 0 105 0x1e0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 0 112 0x3f8000000000000000000))
private theorem set1_01_19_ok : set1_01_19 = true := by decide +kernel

private def set1_01_20 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 1 2 0x30000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 1 3 0x6000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 1 105 0x1f000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 1 112 0x7800000000000000000))
private theorem set1_01_20_ok : set1_01_20 = true := by decide +kernel

private def set1_01_21 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 2 1 0x100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 2 2 0x8000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 2 11 0x6000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 2 18 0x6000000000000000000))
private theorem set1_01_21_ok : set1_01_21 = true := by decide +kernel

private def set1_01_22 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 2 105 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 2 112 0x500000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 3 2 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 3 3 0x1000000000000000000))
private theorem set1_01_22_ok : set1_01_22 = true := by decide +kernel

private def set1_01_23 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 70 3 11 0x1800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 3 12 0x400000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 70 3 18 0x1c00000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 70 3 105 0x600000000000000000))
private theorem set1_01_23_ok : set1_01_23 = true := by decide +kernel

private theorem join1_01 : ((((set1_01_00 &&
    (set1_01_01 &&
    set1_01_02)) &&
    (set1_01_03 &&
    (set1_01_04 &&
    set1_01_05))) &&
    ((set1_01_06 &&
    (set1_01_07 &&
    set1_01_08)) &&
    (set1_01_09 &&
    (set1_01_10 &&
    set1_01_11)))) &&
    (((set1_01_12 &&
    (set1_01_13 &&
    set1_01_14)) &&
    (set1_01_15 &&
    (set1_01_16 &&
    set1_01_17))) &&
    ((set1_01_18 &&
    (set1_01_19 &&
    set1_01_20)) &&
    (set1_01_21 &&
    (set1_01_22 &&
    set1_01_23))))) = true := by
  simp only [set1_01_00_ok, set1_01_01_ok, set1_01_02_ok, set1_01_03_ok, set1_01_04_ok, set1_01_05_ok, set1_01_06_ok, set1_01_07_ok, set1_01_08_ok, set1_01_09_ok, set1_01_10_ok, set1_01_11_ok, set1_01_12_ok, set1_01_13_ok, set1_01_14_ok, set1_01_15_ok, set1_01_16_ok, set1_01_17_ok, set1_01_18_ok, set1_01_19_ok, set1_01_20_ok, set1_01_21_ok, set1_01_22_ok, set1_01_23_ok, Bool.and_true]

theorem verified1_01 : sliceCheck 1 matrixRows1 group1_01 = true := by
  rw [← quickCheck_eq]
  have h := join1_01
  simp only [set1_01_00, set1_01_01, set1_01_02, set1_01_03, set1_01_04, set1_01_05, set1_01_06, set1_01_07, set1_01_08, set1_01_09, set1_01_10, set1_01_11, set1_01_12, set1_01_13, set1_01_14, set1_01_15, set1_01_16, set1_01_17, set1_01_18, set1_01_19, set1_01_20, set1_01_21, set1_01_22, set1_01_23, Bool.and_assoc] at h
  simp only [quickCheck, group1_01, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified1_01
