import PriceWindow
import PriceData1
import PricePlan1

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set1_05_00 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 73 3 112 0x1800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 10 2 0x4400000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 73 10 10 0x9800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 10 105 0x3400000000000000000))
private theorem set1_05_00_ok : set1_05_00 = true := by decide +kernel

private def set1_05_01 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 73 11 0 0x380000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 11 2 0x2000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 73 11 3 0x1800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 11 105 0x800000000000000000))
private theorem set1_05_01_ok : set1_05_01 = true := by decide +kernel

private def set1_05_02 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 73 11 112 0x1400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 11 113 0x800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 73 11 121 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 11 128 0x800000000000000000))
private theorem set1_05_02_ok : set1_05_02 = true := by decide +kernel

private def set1_05_03 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 73 18 2 0x2080000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 18 3 0x1000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 73 18 105 0x280000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 18 112 0x1080000000000000000))
private theorem set1_05_03_ok : set1_05_03 = true := by decide +kernel

private def set1_05_04 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 73 18 113 0x600000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 18 120 0x200000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 73 19 3 0xb00000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 19 10 0x300000000000000000))
private theorem set1_05_04_ok : set1_05_04 = true := by decide +kernel

private def set1_05_05 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 73 19 105 0x900000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 19 112 0x100000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 73 19 113 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 19 121 0xc00000000000000000))
private theorem set1_05_05_ok : set1_05_05 = true := by decide +kernel

private def set1_05_06 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 73 19 128 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 20 128 0x400000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 73 23 128 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 26 3 0xb00000000000000000))
private theorem set1_05_06_ok : set1_05_06 = true := by decide +kernel

private def set1_05_07 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 73 26 10 0x300000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 26 105 0x100000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 73 26 112 0x100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 26 121 0x400000000000000000))
private theorem set1_05_07_ok : set1_05_07 = true := by decide +kernel

private def set1_05_08 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 73 26 128 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 27 105 0x800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 73 27 113 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 27 120 0x800000000000000000))
private theorem set1_05_08_ok : set1_05_08 = true := by decide +kernel

private def set1_05_09 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 73 66 121 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 67 105 0x800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 73 67 113 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 67 128 0x800000000000000000))
private theorem set1_05_09_ok : set1_05_09 = true := by decide +kernel

private def set1_05_10 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 73 86 105 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 86 113 0x800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 73 86 128 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 105 0 0x3f80000000000000000))
private theorem set1_05_10_ok : set1_05_10 = true := by decide +kernel

private def set1_05_11 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 73 105 2 0xc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 105 10 0x70000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 73 105 112 0x10000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 112 0 0x37c0000000000000000))
private theorem set1_05_11_ok : set1_05_11 = true := by decide +kernel

private def set1_05_12 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 73 112 1 0x4800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 112 2 0x38000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 73 112 10 0x4c0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 112 112 0x10800000000000000000))
private theorem set1_05_12_ok : set1_05_12 = true := by decide +kernel

private def set1_05_13 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 74 0 0 0xffffffffc7fffffffe00007ffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 74 0 1 0x2000000000000000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 74 0 3 0x780000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 0 105 0x7e8000000000000000000))
private theorem set1_05_13_ok : set1_05_13 = true := by decide +kernel

private def set1_05_14 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 74 0 112 0x2000000000f8c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 1 0 0x800000000000000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 74 1 3 0x70000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 1 11 0x600000000000000000000))
private theorem set1_05_14_ok : set1_05_14 = true := by decide +kernel

private def set1_05_15 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 74 1 105 0x804000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 1 112 0x60000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 74 2 0 0x1000000001000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 2 2 0x800000000000000000000))
private theorem set1_05_15_ok : set1_05_15 = true := by decide +kernel

private def set1_05_16 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 74 2 3 0x8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 2 10 0x60000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 74 2 11 0x190000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 2 18 0x780000000000000000000))
private theorem set1_05_16_ok : set1_05_16 = true := by decide +kernel

private def set1_05_17 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 74 2 105 0x12000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 2 112 0x12000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 74 3 0 0x180000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 3 1 0x600000000000000000))
private theorem set1_05_17_ok : set1_05_17 = true := by decide +kernel

private def set1_05_18 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 74 3 2 0x7800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 3 10 0x8000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 74 3 18 0x10000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 3 105 0x1800000000000000000))
private theorem set1_05_18_ok : set1_05_18 = true := by decide +kernel

private def set1_05_19 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 74 3 112 0x1e00000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 10 0 0x80000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 74 10 2 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 10 3 0x6000000000000000000))
private theorem set1_05_19_ok : set1_05_19 = true := by decide +kernel

private def set1_05_20 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 74 10 11 0x8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 10 18 0x18000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 74 10 105 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 11 0 0x300000000000000000))
private theorem set1_05_20_ok : set1_05_20 = true := by decide +kernel

private def set1_05_21 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 74 11 2 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 11 3 0x1000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 74 11 10 0x7000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 11 105 0x1800000000000000000))
private theorem set1_05_21_ok : set1_05_21 = true := by decide +kernel

private def set1_05_22 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 74 11 112 0x1c00000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 18 3 0x800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 74 18 10 0x4800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 18 11 0x2000000000000000000))
private theorem set1_05_22_ok : set1_05_22 = true := by decide +kernel

private def set1_05_23 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 74 18 105 0x1a00000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 18 112 0x100000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 74 18 113 0x1c00000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 74 18 120 0x1400000000000000000))
private theorem set1_05_23_ok : set1_05_23 = true := by decide +kernel

private theorem join1_05 : ((((set1_05_00 &&
    (set1_05_01 &&
    set1_05_02)) &&
    (set1_05_03 &&
    (set1_05_04 &&
    set1_05_05))) &&
    ((set1_05_06 &&
    (set1_05_07 &&
    set1_05_08)) &&
    (set1_05_09 &&
    (set1_05_10 &&
    set1_05_11)))) &&
    (((set1_05_12 &&
    (set1_05_13 &&
    set1_05_14)) &&
    (set1_05_15 &&
    (set1_05_16 &&
    set1_05_17))) &&
    ((set1_05_18 &&
    (set1_05_19 &&
    set1_05_20)) &&
    (set1_05_21 &&
    (set1_05_22 &&
    set1_05_23))))) = true := by
  simp only [set1_05_00_ok, set1_05_01_ok, set1_05_02_ok, set1_05_03_ok, set1_05_04_ok, set1_05_05_ok, set1_05_06_ok, set1_05_07_ok, set1_05_08_ok, set1_05_09_ok, set1_05_10_ok, set1_05_11_ok, set1_05_12_ok, set1_05_13_ok, set1_05_14_ok, set1_05_15_ok, set1_05_16_ok, set1_05_17_ok, set1_05_18_ok, set1_05_19_ok, set1_05_20_ok, set1_05_21_ok, set1_05_22_ok, set1_05_23_ok, Bool.and_true]

theorem verified1_05 : sliceCheck 1 matrixRows1 group1_05 = true := by
  rw [← quickCheck_eq]
  have h := join1_05
  simp only [set1_05_00, set1_05_01, set1_05_02, set1_05_03, set1_05_04, set1_05_05, set1_05_06, set1_05_07, set1_05_08, set1_05_09, set1_05_10, set1_05_11, set1_05_12, set1_05_13, set1_05_14, set1_05_15, set1_05_16, set1_05_17, set1_05_18, set1_05_19, set1_05_20, set1_05_21, set1_05_22, set1_05_23, Bool.and_assoc] at h
  simp only [quickCheck, group1_05, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified1_05
