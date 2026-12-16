import PriceWindow
import PriceData0
import PricePlan0

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set0_08_00 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 80 11 0 0x6000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 11 1 0x800000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 80 11 2 0x7000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 11 3 0x6c0000000000000000000))
private theorem set0_08_00_ok : set0_08_00 = true := by decide +kernel

private def set0_08_01 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 80 11 10 0x38000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 11 11 0x1fc0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 80 11 18 0x10c0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 11 19 0xf00000000000000000000))
private theorem set0_08_01_ok : set0_08_01 = true := by decide +kernel

private def set0_08_02 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 80 11 26 0xf00000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 11 105 0x60000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 80 11 112 0x7f0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 18 0 0x4000000000000000000000))
private theorem set0_08_02_ok : set0_08_02 = true := by decide +kernel

private def set0_08_03 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 80 18 1 0x800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 18 2 0x7000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 80 18 3 0x600000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 18 10 0x8000000000000000000))
private theorem set0_08_03_ok : set0_08_03 = true := by decide +kernel

private def set0_08_04 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 80 18 11 0x1e70000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 18 18 0x10000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 80 18 19 0xc00000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 18 105 0x20000000000000000000))
private theorem set0_08_04_ok : set0_08_04 = true := by decide +kernel

private def set0_08_05 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 80 18 112 0x2030000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 19 1 0x2000000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 80 19 3 0xc0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 19 11 0x180000000000000000000))
private theorem set0_08_05_ok : set0_08_05 = true := by decide +kernel

private def set0_08_06 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 80 19 18 0x10e0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 19 19 0x300000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 80 19 26 0xd00000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 19 27 0x200000000000000000000))
private theorem set0_08_06_ok : set0_08_06 = true := by decide +kernel

private def set0_08_07 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 80 19 66 0x200000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 19 105 0x40000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 80 19 112 0x7c0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 26 3 0xc0000000000000000000))
private theorem set0_08_07_ok : set0_08_07 = true := by decide +kernel

private def set0_08_08 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 80 26 11 0x180000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 26 18 0x20000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 80 26 19 0x13c0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 26 26 0x40000000000000000000))
private theorem set0_08_08_ok : set0_08_08 = true := by decide +kernel

private def set0_08_09 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 80 26 105 0x2040000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 26 112 0x240000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 80 27 2 0x2000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 27 26 0x1080000000000000000000))
private theorem set0_08_09_ok : set0_08_09 = true := by decide +kernel

private def set0_08_10 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 80 27 27 0xf00000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 27 66 0xf00000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 80 27 112 0x480000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 28 112 0x100000000000000000000))
private theorem set0_08_10_ok : set0_08_10 = true := by decide +kernel

private def set0_08_11 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 80 31 112 0x100000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 66 2 0x2000000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 80 66 26 0x1080000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 66 27 0xd00000000000000000000))
private theorem set0_08_11_ok : set0_08_11 = true := by decide +kernel

private def set0_08_12 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 80 66 28 0x200000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 66 31 0x200000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 80 66 66 0xd00000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 66 67 0x200000000000000000000))
private theorem set0_08_12_ok : set0_08_12 = true := by decide +kernel

private def set0_08_13 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 80 66 86 0x200000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 66 112 0x400000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 80 67 112 0x180000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 86 112 0x180000000000000000000))
private theorem set0_08_13_ok : set0_08_13 = true := by decide +kernel

private def set0_08_14 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 80 105 0 0x1ffe00fe00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 105 2 0x1030000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 80 105 3 0xfc0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 105 10 0xbc0000000000000000000))
private theorem set0_08_14_ok : set0_08_14 = true := by decide +kernel

private def set0_08_15 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 80 105 11 0x400000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 105 18 0x400000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 80 105 105 0x1ff0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 105 112 0x1ff0000000000000000000))
private theorem set0_08_15_ok : set0_08_15 = true := by decide +kernel

private def set0_08_16 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 80 112 0 0x1ffe003e00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 112 2 0x4000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 80 112 3 0x1ff8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 112 10 0x1018000000000000000000))
private theorem set0_08_16_ok : set0_08_16 = true := by decide +kernel

private def set0_08_17 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 80 112 11 0xfe0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 112 18 0x20000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 80 112 19 0xfc0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 112 26 0x840000000000000000000))
private theorem set0_08_17_ok : set0_08_17 = true := by decide +kernel

private def set0_08_18 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 80 112 27 0x480000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 112 28 0x300000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 80 112 31 0x300000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 112 66 0x400000000000000000000))
private theorem set0_08_18_ok : set0_08_18 = true := by decide +kernel

private def set0_08_19 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 80 112 67 0x380000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 112 86 0x380000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 80 112 105 0x1ffc000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 112 112 0x1ffc000000000000000000))
private theorem set0_08_19_ok : set0_08_19 = true := by decide +kernel

private def set0_08_20 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 81 0 0 0xffffffffffffffff000003fffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 81 2 0 0xc0000000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 81 2 105 0x1800000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 2 112 0x1000000000000000000000))
private theorem set0_08_20_ok : set0_08_20 = true := by decide +kernel

private def set0_08_21 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 81 3 0 0x3e003c00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 3 1 0x8000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 81 3 2 0x14000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 3 3 0x1fe0000000000000000000))
private theorem set0_08_21_ok : set0_08_21 = true := by decide +kernel

private def set0_08_22 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 81 3 10 0x1020000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 3 11 0xfc0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 81 3 18 0xfc0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 3 105 0x7f4000000000000000000))
private theorem set0_08_22_ok : set0_08_22 = true := by decide +kernel

private def set0_08_23 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 81 3 112 0xffc000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 10 0 0x38000400000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 81 10 3 0x1800000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 10 105 0x51c000000000000000000))
private theorem set0_08_23_ok : set0_08_23 = true := by decide +kernel

private theorem join0_08 : ((((set0_08_00 &&
    (set0_08_01 &&
    set0_08_02)) &&
    (set0_08_03 &&
    (set0_08_04 &&
    set0_08_05))) &&
    ((set0_08_06 &&
    (set0_08_07 &&
    set0_08_08)) &&
    (set0_08_09 &&
    (set0_08_10 &&
    set0_08_11)))) &&
    (((set0_08_12 &&
    (set0_08_13 &&
    set0_08_14)) &&
    (set0_08_15 &&
    (set0_08_16 &&
    set0_08_17))) &&
    ((set0_08_18 &&
    (set0_08_19 &&
    set0_08_20)) &&
    (set0_08_21 &&
    (set0_08_22 &&
    set0_08_23))))) = true := by
  simp only [set0_08_00_ok, set0_08_01_ok, set0_08_02_ok, set0_08_03_ok, set0_08_04_ok, set0_08_05_ok, set0_08_06_ok, set0_08_07_ok, set0_08_08_ok, set0_08_09_ok, set0_08_10_ok, set0_08_11_ok, set0_08_12_ok, set0_08_13_ok, set0_08_14_ok, set0_08_15_ok, set0_08_16_ok, set0_08_17_ok, set0_08_18_ok, set0_08_19_ok, set0_08_20_ok, set0_08_21_ok, set0_08_22_ok, set0_08_23_ok, Bool.and_true]

theorem verified0_08 : sliceCheck 0 matrixRows0 group0_08 = true := by
  rw [← quickCheck_eq]
  have h := join0_08
  simp only [set0_08_00, set0_08_01, set0_08_02, set0_08_03, set0_08_04, set0_08_05, set0_08_06, set0_08_07, set0_08_08, set0_08_09, set0_08_10, set0_08_11, set0_08_12, set0_08_13, set0_08_14, set0_08_15, set0_08_16, set0_08_17, set0_08_18, set0_08_19, set0_08_20, set0_08_21, set0_08_22, set0_08_23, Bool.and_assoc] at h
  simp only [quickCheck, group0_08, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified0_08
