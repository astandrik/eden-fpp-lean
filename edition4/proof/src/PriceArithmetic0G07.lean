import PriceWindow
import PriceData0
import PricePlan0

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set0_07_00 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 79 3 0 0x3ffe000400000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 3 1 0x2800000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 79 3 2 0x1d000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 3 3 0x1fe0000000000000000000))
private theorem set0_07_00_ok : set0_07_00 = true := by decide +kernel

private def set0_07_01 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 79 3 10 0x1020000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 3 11 0xfc0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 79 3 18 0x8c0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 3 19 0x700000000000000000000))
private theorem set0_07_01_ok : set0_07_01 = true := by decide +kernel

private def set0_07_02 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 79 3 26 0x700000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 3 105 0x3e0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 79 3 112 0xff0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 10 0 0x3ff8000400000000000000000))
private theorem set0_07_02_ok : set0_07_02 = true := by decide +kernel

private def set0_07_03 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 79 10 1 0x800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 10 2 0x3000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 79 10 3 0x193c000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 10 10 0xc000000000000000000))
private theorem set0_07_03_ok : set0_07_03 = true := by decide +kernel

private def set0_07_04 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 79 10 105 0x1a2000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 10 112 0x810000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 79 11 0 0x6000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 11 3 0x6c0000000000000000000))
private theorem set0_07_04_ok : set0_07_04 = true := by decide +kernel

private def set0_07_05 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 79 11 10 0x1030000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 11 11 0xfc0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 79 11 18 0xc0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 11 19 0xf00000000000000000000))
private theorem set0_07_05_ok : set0_07_05 = true := by decide +kernel

private def set0_07_06 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 79 11 26 0xf00000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 11 105 0x240000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 79 11 112 0x7e0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 18 0 0x4000000000000000000000))
private theorem set0_07_06_ok : set0_07_06 = true := by decide +kernel

private def set0_07_07 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 79 18 2 0x2000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 18 3 0x6c0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 79 18 10 0x10000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 18 11 0x1fe0000000000000000000))
private theorem set0_07_07_ok : set0_07_07 = true := by decide +kernel

private def set0_07_08 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 79 18 18 0x20000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 18 19 0x1d00000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 79 18 105 0x2240000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 18 112 0x2220000000000000000000))
private theorem set0_07_08_ok : set0_07_08 = true := by decide +kernel

private def set0_07_09 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 79 19 18 0xc0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 19 19 0x200000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 79 19 26 0x1700000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 19 27 0x800000000000000000000))
private theorem set0_07_09_ok : set0_07_09 = true := by decide +kernel

private def set0_07_10 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 79 19 66 0x800000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 19 112 0x5c0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 79 26 18 0x40000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 26 19 0x280000000000000000000))
private theorem set0_07_10_ok : set0_07_10 = true := by decide +kernel

private def set0_07_11 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 79 26 26 0x1080000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 26 27 0xd00000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 79 26 66 0x900000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 26 112 0x40000000000000000000))
private theorem set0_07_11_ok : set0_07_11 = true := by decide +kernel

private def set0_07_12 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 79 27 27 0x200000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 27 66 0x600000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 79 27 112 0x580000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 66 27 0x200000000000000000000))
private theorem set0_07_12_ok : set0_07_12 = true := by decide +kernel

private def set0_07_13 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 79 66 66 0x600000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 66 112 0x480000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 79 67 112 0x100000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 86 112 0x100000000000000000000))
private theorem set0_07_13_ok : set0_07_13 = true := by decide +kernel

private def set0_07_14 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 79 105 0 0x3fffe01ff00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 105 2 0x20000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 79 105 3 0x1fc0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 105 10 0x11c0000000000000000000))
private theorem set0_07_14_ok : set0_07_14 = true := by decide +kernel

private def set0_07_15 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 79 105 11 0xe00000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 105 18 0xe00000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 79 105 105 0x1fe0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 105 112 0x1fe0000000000000000000))
private theorem set0_07_15_ok : set0_07_15 = true := by decide +kernel

private def set0_07_16 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 79 112 0 0x3fffe003f00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 112 2 0x1c000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 79 112 3 0x1fe0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 112 10 0x20000000000000000000))
private theorem set0_07_16_ok : set0_07_16 = true := by decide +kernel

private def set0_07_17 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 79 112 11 0x1fc0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 112 18 0x1040000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 79 112 19 0xf80000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 112 26 0x800000000000000000000))
private theorem set0_07_17_ok : set0_07_17 = true := by decide +kernel

private def set0_07_18 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 79 112 27 0x580000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 112 28 0x200000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 79 112 31 0x200000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 112 66 0x480000000000000000000))
private theorem set0_07_18_ok : set0_07_18 = true := by decide +kernel

private def set0_07_19 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 79 112 67 0x300000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 112 86 0x300000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 79 112 105 0x1ffc000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 112 112 0x1ffc000000000000000000))
private theorem set0_07_19_ok : set0_07_19 = true := by decide +kernel

private def set0_07_20 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 80 0 0 0xffffffffffffffe0000001fffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 80 2 0 0x1c00000200000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 80 2 105 0x1c04000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 2 112 0x1000000000000000000000))
private theorem set0_07_20_ok : set0_07_20 = true := by decide +kernel

private def set0_07_21 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 80 3 0 0x3fe00bc00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 3 2 0x34000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 80 3 3 0x1fc0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 3 10 0x11c0000000000000000000))
private theorem set0_07_21_ok : set0_07_21 = true := by decide +kernel

private def set0_07_22 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 80 3 11 0xe00000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 3 18 0xe00000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 80 3 105 0x3f0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 3 112 0xff4000000000000000000))
private theorem set0_07_22_ok : set0_07_22 = true := by decide +kernel

private def set0_07_23 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 80 10 0 0x3f8000400000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 10 3 0x1938000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 80 10 105 0x39b000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 80 10 112 0x80f800000000000000000))
private theorem set0_07_23_ok : set0_07_23 = true := by decide +kernel

private theorem join0_07 : ((((set0_07_00 &&
    (set0_07_01 &&
    set0_07_02)) &&
    (set0_07_03 &&
    (set0_07_04 &&
    set0_07_05))) &&
    ((set0_07_06 &&
    (set0_07_07 &&
    set0_07_08)) &&
    (set0_07_09 &&
    (set0_07_10 &&
    set0_07_11)))) &&
    (((set0_07_12 &&
    (set0_07_13 &&
    set0_07_14)) &&
    (set0_07_15 &&
    (set0_07_16 &&
    set0_07_17))) &&
    ((set0_07_18 &&
    (set0_07_19 &&
    set0_07_20)) &&
    (set0_07_21 &&
    (set0_07_22 &&
    set0_07_23))))) = true := by
  simp only [set0_07_00_ok, set0_07_01_ok, set0_07_02_ok, set0_07_03_ok, set0_07_04_ok, set0_07_05_ok, set0_07_06_ok, set0_07_07_ok, set0_07_08_ok, set0_07_09_ok, set0_07_10_ok, set0_07_11_ok, set0_07_12_ok, set0_07_13_ok, set0_07_14_ok, set0_07_15_ok, set0_07_16_ok, set0_07_17_ok, set0_07_18_ok, set0_07_19_ok, set0_07_20_ok, set0_07_21_ok, set0_07_22_ok, set0_07_23_ok, Bool.and_true]

theorem verified0_07 : sliceCheck 0 matrixRows0 group0_07 = true := by
  rw [← quickCheck_eq]
  have h := join0_07
  simp only [set0_07_00, set0_07_01, set0_07_02, set0_07_03, set0_07_04, set0_07_05, set0_07_06, set0_07_07, set0_07_08, set0_07_09, set0_07_10, set0_07_11, set0_07_12, set0_07_13, set0_07_14, set0_07_15, set0_07_16, set0_07_17, set0_07_18, set0_07_19, set0_07_20, set0_07_21, set0_07_22, set0_07_23, Bool.and_assoc] at h
  simp only [quickCheck, group0_07, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified0_07
