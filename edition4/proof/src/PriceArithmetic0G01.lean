import PriceWindow
import PriceData0
import PricePlan0

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set0_01_00 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 68 2 3 0x2800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 68 2 10 0x6000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 68 3 10 0x800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 68 10 10 0x800000000000000000))
private theorem set0_01_00_ok : set0_01_00 = true := by decide +kernel

private def set0_01_01 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 68 105 2 0x1a000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 68 105 3 0x800000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 68 105 10 0x4800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 68 112 0 0x10000000000000000000))
private theorem set0_01_01_ok : set0_01_01 = true := by decide +kernel

private def set0_01_02 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 68 112 1 0x60000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 68 112 2 0xe400000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 68 112 3 0x1800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 68 112 10 0x1000000000000000000))
private theorem set0_01_02_ok : set0_01_02 = true := by decide +kernel

private def set0_01_03 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 68 112 11 0x800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 68 112 18 0x800000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 68 112 105 0xcc00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 68 112 112 0x28800000000000000000))
private theorem set0_01_03_ok : set0_01_03 = true := by decide +kernel

private def set0_01_04 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 69 0 0 0xffffffffffffffffffe000fffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 69 0 2 0x100000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 69 0 105 0x180000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 69 0 112 0x180000000000000000000))
private theorem set0_01_04_ok : set0_01_04 = true := by decide +kernel

private def set0_01_05 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 69 1 1 0x30000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 69 1 2 0xc0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 69 1 105 0x4e000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 69 1 112 0x7e800000000000000000))
private theorem set0_01_05_ok : set0_01_05 = true := by decide +kernel

private def set0_01_06 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 69 2 0 0x100000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 69 2 2 0x8200000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 69 2 3 0x7800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 69 2 10 0x1000000000000000000))
private theorem set0_01_06_ok : set0_01_06 = true := by decide +kernel

private def set0_01_07 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 69 2 11 0x2000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 69 2 18 0x2000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 69 2 105 0x1e00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 69 2 112 0x1600000000000000000))
private theorem set0_01_07_ok : set0_01_07 = true := by decide +kernel

private def set0_01_08 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 69 3 3 0x400000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 69 3 10 0x4c00000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 69 10 3 0x400000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 69 10 10 0x4400000000000000000))
private theorem set0_01_08_ok : set0_01_08 = true := by decide +kernel

private def set0_01_09 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 69 10 11 0x800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 69 10 18 0x800000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 69 105 0 0x100000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 69 105 2 0xc200000000000000000))
private theorem set0_01_09_ok : set0_01_09 = true := by decide +kernel

private def set0_01_10 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 69 105 3 0x3c00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 69 105 10 0x3c00000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 69 105 105 0x1e00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 69 105 112 0x1600000000000000000))
private theorem set0_01_10_ok : set0_01_10 = true := by decide +kernel

private def set0_01_11 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 69 112 0 0x100000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 69 112 1 0x30000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 69 112 2 0xc0200000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 69 112 3 0xdc00000000000000000))
private theorem set0_01_11_ok : set0_01_11 = true := by decide +kernel

private def set0_01_12 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 69 112 10 0x1400000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 69 112 105 0x4fe00000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 69 112 112 0x7fe00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 69 113 3 0x2000000000000000000))
private theorem set0_01_12_ok : set0_01_12 = true := by decide +kernel

private def set0_01_13 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 69 113 10 0xe800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 69 120 3 0x2000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 69 120 10 0xe800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 70 0 0 0xffffffff3fffffffff80007ffffffffffffffff))
private theorem set0_01_13_ok : set0_01_13 = true := by decide +kernel

private def set0_01_14 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 70 0 1 0xc000000000400000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 70 0 3 0x380000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 70 0 10 0x380000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 70 0 105 0x3c0000000000000000000))
private theorem set0_01_14_ok : set0_01_14 = true := by decide +kernel

private def set0_01_15 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 70 0 112 0xc0000000007e0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 70 1 1 0x10000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 70 1 2 0x60000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 70 1 105 0x20000000000000000000))
private theorem set0_01_15_ok : set0_01_15 = true := by decide +kernel

private def set0_01_16 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 70 1 112 0x1e000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 70 2 1 0xc080000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 70 2 3 0x1000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 70 2 10 0x1000000000000000000))
private theorem set0_01_16_ok : set0_01_16 = true := by decide +kernel

private def set0_01_17 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 70 2 105 0x3800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 70 2 112 0x980000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 70 3 1 0x100000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 70 3 2 0x2800000000000000000))
private theorem set0_01_17_ok : set0_01_17 = true := by decide +kernel

private def set0_01_18 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 70 3 3 0x600000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 70 3 10 0x600000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 70 3 105 0x600000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 70 3 112 0x1600000000000000000))
private theorem set0_01_18_ok : set0_01_18 = true := by decide +kernel

private def set0_01_19 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 70 10 1 0x100000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 70 10 2 0x2800000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 70 10 3 0x600000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 70 10 10 0x600000000000000000))
private theorem set0_01_19_ok : set0_01_19 = true := by decide +kernel

private def set0_01_20 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 70 10 105 0x600000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 70 10 112 0x1600000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 70 105 0 0x80000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 70 105 1 0xc100000000000000000))
private theorem set0_01_20_ok : set0_01_20 = true := by decide +kernel

private def set0_01_21 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 70 105 2 0x3a00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 70 105 3 0x400000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 70 105 10 0x400000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 70 105 105 0x3e00000000000000000))
private theorem set0_01_21_ok : set0_01_21 = true := by decide +kernel

private def set0_01_22 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 70 105 112 0x1f00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 70 112 0 0x18180000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 70 112 1 0x20000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 70 112 2 0x44200000000000000000))
private theorem set0_01_22_ok : set0_01_22 = true := by decide +kernel

private def set0_01_23 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 70 112 3 0x2c00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 70 112 10 0x1c00000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 70 112 11 0x2000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 70 112 18 0x2000000000000000000))
private theorem set0_01_23_ok : set0_01_23 = true := by decide +kernel

private theorem join0_01 : ((((set0_01_00 &&
    (set0_01_01 &&
    set0_01_02)) &&
    (set0_01_03 &&
    (set0_01_04 &&
    set0_01_05))) &&
    ((set0_01_06 &&
    (set0_01_07 &&
    set0_01_08)) &&
    (set0_01_09 &&
    (set0_01_10 &&
    set0_01_11)))) &&
    (((set0_01_12 &&
    (set0_01_13 &&
    set0_01_14)) &&
    (set0_01_15 &&
    (set0_01_16 &&
    set0_01_17))) &&
    ((set0_01_18 &&
    (set0_01_19 &&
    set0_01_20)) &&
    (set0_01_21 &&
    (set0_01_22 &&
    set0_01_23))))) = true := by
  simp only [set0_01_00_ok, set0_01_01_ok, set0_01_02_ok, set0_01_03_ok, set0_01_04_ok, set0_01_05_ok, set0_01_06_ok, set0_01_07_ok, set0_01_08_ok, set0_01_09_ok, set0_01_10_ok, set0_01_11_ok, set0_01_12_ok, set0_01_13_ok, set0_01_14_ok, set0_01_15_ok, set0_01_16_ok, set0_01_17_ok, set0_01_18_ok, set0_01_19_ok, set0_01_20_ok, set0_01_21_ok, set0_01_22_ok, set0_01_23_ok, Bool.and_true]

theorem verified0_01 : sliceCheck 0 matrixRows0 group0_01 = true := by
  rw [← quickCheck_eq]
  have h := join0_01
  simp only [set0_01_00, set0_01_01, set0_01_02, set0_01_03, set0_01_04, set0_01_05, set0_01_06, set0_01_07, set0_01_08, set0_01_09, set0_01_10, set0_01_11, set0_01_12, set0_01_13, set0_01_14, set0_01_15, set0_01_16, set0_01_17, set0_01_18, set0_01_19, set0_01_20, set0_01_21, set0_01_22, set0_01_23, Bool.and_assoc] at h
  simp only [quickCheck, group0_01, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified0_01
