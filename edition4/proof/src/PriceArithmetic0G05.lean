import PriceWindow
import PriceData0
import PricePlan0

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set0_05_00 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 76 0 112 0xfd00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 76 1 0 0x20000000000080000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 76 1 1 0x600000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 76 1 10 0x1000000000000000000))
private theorem set0_05_00_ok : set0_05_00 = true := by decide +kernel

private def set0_05_01 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 76 1 112 0x200000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 76 2 0 0x1ffffffc000000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 76 2 2 0x100000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 76 2 3 0xfe8000000000000000000))
private theorem set0_05_01_ok : set0_05_01 = true := by decide +kernel

private def set0_05_02 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 76 2 10 0x2000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 76 2 11 0xe00000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 76 2 105 0x778100000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 76 2 112 0x1af0000000000000000000))
private theorem set0_05_02_ok : set0_05_02 = true := by decide +kernel

private def set0_05_03 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 76 3 0 0x2000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 76 3 1 0x1000000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 76 3 2 0x14000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 76 3 10 0x1e8000000000000000000))
private theorem set0_05_03_ok : set0_05_03 = true := by decide +kernel

private def set0_05_04 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 76 3 18 0xe00000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 76 3 112 0x500000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 76 10 0 0x2000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 76 10 3 0x1014000000000000000000))
private theorem set0_05_04_ok : set0_05_04 = true := by decide +kernel

private def set0_05_05 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 76 10 10 0x1000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 76 10 11 0x1e4000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 76 10 18 0xe4000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 76 10 19 0x600000000000000000000))
private theorem set0_05_05_ok : set0_05_05 = true := by decide +kernel

private def set0_05_06 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 76 10 105 0x1000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 76 10 112 0x500000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 76 11 10 0x18000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 76 11 18 0x900000000000000000000))
private theorem set0_05_06_ok : set0_05_06 = true := by decide +kernel

private def set0_05_07 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 76 11 26 0x600000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 76 18 10 0x10000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 76 18 11 0x8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 76 18 18 0x908000000000000000000))
private theorem set0_05_07_ok : set0_05_07 = true := by decide +kernel

private def set0_05_08 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 76 18 26 0x600000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 76 105 0 0x1fffffff000000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 76 105 1 0x38100000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 76 105 2 0xc4000000000000000000))
private theorem set0_05_08_ok : set0_05_08 = true := by decide +kernel

private def set0_05_09 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 76 105 3 0xf00000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 76 105 10 0xb02000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 76 105 11 0x400000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 76 105 18 0x400000000000000000000))
private theorem set0_05_09_ok : set0_05_09 = true := by decide +kernel

private def set0_05_10 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 76 105 105 0x740000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 76 105 112 0xff0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 76 112 0 0x3ffffffe000080000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 76 112 1 0x8700000000000000000))
private theorem set0_05_10_ok : set0_05_10 = true := by decide +kernel

private def set0_05_11 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 76 112 2 0x34000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 76 112 3 0x1fc0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 76 112 10 0x10c3000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 76 112 11 0xf00000000000000000000))
private theorem set0_05_11_ok : set0_05_11 = true := by decide +kernel

private def set0_05_12 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 76 112 18 0xf00000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 76 112 105 0x1770000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 76 112 112 0x1ff0200000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 0 0 0xfffffffffff800000000007ffffffffffffffff))
private theorem set0_05_12_ok : set0_05_12 = true := by decide +kernel

private def set0_05_13 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 77 0 105 0x805000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 0 112 0xf800000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 77 1 0 0x4000000000080000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 1 1 0x200000000000000000))
private theorem set0_05_13_ok : set0_05_13 = true := by decide +kernel

private def set0_05_14 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 77 1 2 0x800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 1 105 0x12800000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 77 1 112 0x700000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 2 0 0x3fffff8000000000000000000000))
private theorem set0_05_14_ok : set0_05_14 = true := by decide +kernel

private def set0_05_15 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 77 2 1 0x500000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 2 2 0x1000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 77 2 3 0x90a000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 2 10 0x2000000000000000000))
private theorem set0_05_15_ok : set0_05_15 = true := by decide +kernel

private def set0_05_16 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 77 2 105 0x588000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 2 112 0x1810000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 77 3 0 0x6000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 3 2 0x1034000000000000000000))
private theorem set0_05_16_ok : set0_05_16 = true := by decide +kernel

private def set0_05_17 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 77 3 3 0x6c0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 3 10 0x1c8000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 77 3 11 0xe00000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 3 18 0xe00000000000000000000))
private theorem set0_05_17_ok : set0_05_17 = true := by decide +kernel

private def set0_05_18 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 77 3 105 0x1260000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 3 112 0x7e0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 77 10 0 0x4000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 10 3 0x16f4000000000000000000))
private theorem set0_05_18_ok : set0_05_18 = true := by decide +kernel

private def set0_05_19 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 77 10 10 0xc000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 10 11 0xfc0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 77 10 19 0xc00000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 10 105 0x1260000000000000000000))
private theorem set0_05_19_ok : set0_05_19 = true := by decide +kernel

private def set0_05_20 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 77 10 112 0x2e0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 11 0 0x2000000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 77 11 10 0x1030000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 11 18 0x3c0000000000000000000))
private theorem set0_05_20_ok : set0_05_20 = true := by decide +kernel

private def set0_05_21 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 77 11 26 0xc00000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 11 112 0x500000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 77 18 0 0x2000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 18 10 0x1030000000000000000000))
private theorem set0_05_21_ok : set0_05_21 = true := by decide +kernel

private def set0_05_22 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 77 18 18 0xc0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 18 19 0x300000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 77 18 26 0x900000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 18 27 0x600000000000000000000))
private theorem set0_05_22_ok : set0_05_22 = true := by decide +kernel

private def set0_05_23 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 77 18 66 0x600000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 18 112 0x500000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 77 105 0 0x3fffffe000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 105 1 0x8500000000000000000))
private theorem set0_05_23_ok : set0_05_23 = true := by decide +kernel

private theorem join0_05 : ((((set0_05_00 &&
    (set0_05_01 &&
    set0_05_02)) &&
    (set0_05_03 &&
    (set0_05_04 &&
    set0_05_05))) &&
    ((set0_05_06 &&
    (set0_05_07 &&
    set0_05_08)) &&
    (set0_05_09 &&
    (set0_05_10 &&
    set0_05_11)))) &&
    (((set0_05_12 &&
    (set0_05_13 &&
    set0_05_14)) &&
    (set0_05_15 &&
    (set0_05_16 &&
    set0_05_17))) &&
    ((set0_05_18 &&
    (set0_05_19 &&
    set0_05_20)) &&
    (set0_05_21 &&
    (set0_05_22 &&
    set0_05_23))))) = true := by
  simp only [set0_05_00_ok, set0_05_01_ok, set0_05_02_ok, set0_05_03_ok, set0_05_04_ok, set0_05_05_ok, set0_05_06_ok, set0_05_07_ok, set0_05_08_ok, set0_05_09_ok, set0_05_10_ok, set0_05_11_ok, set0_05_12_ok, set0_05_13_ok, set0_05_14_ok, set0_05_15_ok, set0_05_16_ok, set0_05_17_ok, set0_05_18_ok, set0_05_19_ok, set0_05_20_ok, set0_05_21_ok, set0_05_22_ok, set0_05_23_ok, Bool.and_true]

theorem verified0_05 : sliceCheck 0 matrixRows0 group0_05 = true := by
  rw [← quickCheck_eq]
  have h := join0_05
  simp only [set0_05_00, set0_05_01, set0_05_02, set0_05_03, set0_05_04, set0_05_05, set0_05_06, set0_05_07, set0_05_08, set0_05_09, set0_05_10, set0_05_11, set0_05_12, set0_05_13, set0_05_14, set0_05_15, set0_05_16, set0_05_17, set0_05_18, set0_05_19, set0_05_20, set0_05_21, set0_05_22, set0_05_23, Bool.and_assoc] at h
  simp only [quickCheck, group0_05, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified0_05
