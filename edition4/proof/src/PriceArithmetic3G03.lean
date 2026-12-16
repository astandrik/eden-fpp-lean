import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_03_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 73 0 112 0x40000000003f8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 73 1 2 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 73 1 105 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 73 2 0 0x18000000000000000))
private theorem set3_03_00_ok : set3_03_00 = true := by decide +kernel

private def set3_03_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 73 2 2 0x1c000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 73 2 105 0x4000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 73 2 112 0x4000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 73 3 0 0x33e0000000000000000))
private theorem set3_03_01_ok : set3_03_01 = true := by decide +kernel

private def set3_03_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 73 3 1 0x400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 73 3 2 0x800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 73 3 105 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 73 3 112 0xc00000000000000000))
private theorem set3_03_02_ok : set3_03_02 = true := by decide +kernel

private def set3_03_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 73 10 0 0x21e0000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 73 10 2 0x1800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 73 10 105 0x1800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 73 10 112 0x1000000000000000000))
private theorem set3_03_03_ok : set3_03_03 = true := by decide +kernel

private def set3_03_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 73 11 0 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 73 11 1 0x400000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 73 11 112 0xc00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 73 18 0 0x200000000000000000))
private theorem set3_03_04_ok : set3_03_04 = true := by decide +kernel

private def set3_03_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 73 18 1 0x400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 73 18 112 0xc00000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 73 105 0 0x67f8000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 73 105 1 0x1800000000000000000))
private theorem set3_03_05_ok : set3_03_05 = true := by decide +kernel

private def set3_03_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 73 105 2 0x18000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 73 105 112 0x1800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 73 112 0 0x77f8000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 73 112 1 0x8800000000000000000))
private theorem set3_03_06_ok : set3_03_06 = true := by decide +kernel

private def set3_03_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 73 112 2 0x30000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 73 112 112 0x800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 74 0 0 0xffffffff9fffffffff800000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 74 0 2 0x6000000000000000000000000000000))
private theorem set3_03_07_ok : set3_03_07 = true := by decide +kernel

private def set3_03_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 74 0 3 0x7c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 74 0 10 0x600000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 74 0 11 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 74 0 18 0x100000000000000000000))
private theorem set3_03_08_ok : set3_03_08 = true := by decide +kernel

private def set3_03_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 74 0 105 0x60000000007e8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 74 0 112 0x60000000007e8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 74 1 0 0x1fffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 74 1 3 0x20000000000000000000))
private theorem set3_03_09_ok : set3_03_09 = true := by decide +kernel

private def set3_03_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 74 1 10 0xc0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 74 1 105 0x10000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 74 2 0 0xe000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 74 2 3 0x10000000000000000000))
private theorem set3_03_10_ok : set3_03_10 = true := by decide +kernel

private def set3_03_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 74 2 10 0x30000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 74 2 112 0x14000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 74 3 0 0x23f0000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 74 3 1 0x4400000000000000000))
private theorem set3_03_11_ok : set3_03_11 = true := by decide +kernel

private def set3_03_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 74 3 2 0x9800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 74 3 105 0x1800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 74 3 112 0x1400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 74 3 113 0x800000000000000000))
private theorem set3_03_12_ok : set3_03_12 = true := by decide +kernel

private def set3_03_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 74 3 120 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 74 10 0 0x10000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 74 10 1 0x4000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 74 10 2 0xa000000000000000000))
private theorem set3_03_13_ok : set3_03_13 = true := by decide +kernel

private def set3_03_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 74 10 105 0x3000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 74 10 112 0x3000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 74 11 0 0x60000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 74 11 1 0x180000000000000000))
private theorem set3_03_14_ok : set3_03_14 = true := by decide +kernel

private def set3_03_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 74 11 2 0x1e00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 74 11 105 0xe00000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 74 11 112 0x380000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 74 11 113 0x800000000000000000))
private theorem set3_03_15_ok : set3_03_15 = true := by decide +kernel

private def set3_03_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 74 12 112 0x400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 74 12 120 0x800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 74 15 113 0x400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 74 15 120 0xc00000000000000000))
private theorem set3_03_16_ok : set3_03_16 = true := by decide +kernel

private def set3_03_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 74 18 0 0x60000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 74 18 1 0x780000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 74 18 2 0x1800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 74 18 105 0x800000000000000000))
private theorem set3_03_17_ok : set3_03_17 = true := by decide +kernel

private def set3_03_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 74 18 112 0x780000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 74 18 113 0x800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 74 18 120 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 74 105 0 0x7ffe000000000000000))
private theorem set3_03_18_ok : set3_03_18 = true := by decide +kernel

private def set3_03_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 74 105 2 0x18000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 74 105 10 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 74 105 112 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 74 112 0 0x6ffffffffffffffffff))
private theorem set3_03_19_ok : set3_03_19 = true := by decide +kernel

private def set3_03_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 74 112 1 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 74 112 2 0x38000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 74 112 10 0xc0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 74 112 105 0x10000000000000000000))
private theorem set3_03_20_ok : set3_03_20 = true := by decide +kernel

private def set3_03_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 74 112 112 0x11000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 0 0 0xffffffffcfffffffff00000ffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 75 0 1 0x1000000000000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 0 2 0x2000000000800000000000000000000))
private theorem set3_03_21_ok : set3_03_21 = true := by decide +kernel

private def set3_03_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 75 0 3 0x7c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 0 11 0x300000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 75 0 105 0x2000000000fe8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 0 112 0x3000000000fa8000000000000000000))
private theorem set3_03_22_ok : set3_03_22 = true := by decide +kernel

private def set3_03_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 75 1 0 0x10000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 1 3 0x30000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 75 1 11 0x400000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 75 1 18 0x700000000000000000000))
private theorem set3_03_23_ok : set3_03_23 = true := by decide +kernel

private theorem join3_03 : ((((set3_03_00 &&
    (set3_03_01 &&
    set3_03_02)) &&
    (set3_03_03 &&
    (set3_03_04 &&
    set3_03_05))) &&
    ((set3_03_06 &&
    (set3_03_07 &&
    set3_03_08)) &&
    (set3_03_09 &&
    (set3_03_10 &&
    set3_03_11)))) &&
    (((set3_03_12 &&
    (set3_03_13 &&
    set3_03_14)) &&
    (set3_03_15 &&
    (set3_03_16 &&
    set3_03_17))) &&
    ((set3_03_18 &&
    (set3_03_19 &&
    set3_03_20)) &&
    (set3_03_21 &&
    (set3_03_22 &&
    set3_03_23))))) = true := by
  simp only [set3_03_00_ok, set3_03_01_ok, set3_03_02_ok, set3_03_03_ok, set3_03_04_ok, set3_03_05_ok, set3_03_06_ok, set3_03_07_ok, set3_03_08_ok, set3_03_09_ok, set3_03_10_ok, set3_03_11_ok, set3_03_12_ok, set3_03_13_ok, set3_03_14_ok, set3_03_15_ok, set3_03_16_ok, set3_03_17_ok, set3_03_18_ok, set3_03_19_ok, set3_03_20_ok, set3_03_21_ok, set3_03_22_ok, set3_03_23_ok, Bool.and_true]

theorem verified3_03 : sliceCheck 3 matrixRows3 group3_03 = true := by
  rw [← quickCheck_eq]
  have h := join3_03
  simp only [set3_03_00, set3_03_01, set3_03_02, set3_03_03, set3_03_04, set3_03_05, set3_03_06, set3_03_07, set3_03_08, set3_03_09, set3_03_10, set3_03_11, set3_03_12, set3_03_13, set3_03_14, set3_03_15, set3_03_16, set3_03_17, set3_03_18, set3_03_19, set3_03_20, set3_03_21, set3_03_22, set3_03_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_03, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_03
