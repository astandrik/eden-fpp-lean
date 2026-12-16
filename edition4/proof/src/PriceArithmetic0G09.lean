import PriceWindow
import PriceData0
import PricePlan0

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set0_09_00 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 81 10 112 0x80f800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 11 0 0x6000000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 81 11 1 0x3800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 11 2 0x1c000000000000000000))
private theorem set0_09_00_ok : set0_09_00 = true := by decide +kernel

private def set0_09_01 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 81 11 3 0x7e0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 11 10 0x1020000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 81 11 11 0xfc0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 11 18 0xdc0000000000000000000))
private theorem set0_09_01_ok : set0_09_01 = true := by decide +kernel

private def set0_09_02 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 81 11 19 0x200000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 11 26 0x200000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 81 11 105 0x2e0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 11 112 0x7f0000000000000000000))
private theorem set0_09_02_ok : set0_09_02 = true := by decide +kernel

private def set0_09_03 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 81 18 0 0x4000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 18 1 0x800000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 81 18 2 0x3000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 18 3 0x73c000000000000000000))
private theorem set0_09_03_ok : set0_09_03 = true := by decide +kernel

private def set0_09_04 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 81 18 10 0xc000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 18 11 0x1c60000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 81 18 19 0xc00000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 18 105 0x22a3000000000000000000))
private theorem set0_09_04_ok : set0_09_04 = true := by decide +kernel

private def set0_09_05 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 81 18 112 0x2010000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 19 2 0x2000000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 81 19 3 0xc0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 19 10 0x10000000000000000000))
private theorem set0_09_05_ok : set0_09_05 = true := by decide +kernel

private def set0_09_06 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 81 19 11 0x380000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 19 18 0x1060000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 81 19 19 0x380000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 19 26 0xd80000000000000000000))
private theorem set0_09_06_ok : set0_09_06 = true := by decide +kernel

private def set0_09_07 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 81 19 27 0x200000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 19 66 0x200000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 81 19 105 0x40000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 19 112 0x7e0000000000000000000))
private theorem set0_09_07_ok : set0_09_07 = true := by decide +kernel

private def set0_09_08 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 81 26 3 0xc0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 26 11 0x390000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 81 26 18 0x10000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 26 19 0x1080000000000000000000))
private theorem set0_09_08_ok : set0_09_08 = true := by decide +kernel

private def set0_09_09 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 81 26 105 0x40000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 26 112 0x20000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 81 27 2 0x2000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 27 18 0x60000000000000000000))
private theorem set0_09_09_ok : set0_09_09 = true := by decide +kernel

private def set0_09_10 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 81 27 19 0x300000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 27 26 0x1000000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 81 27 27 0xd80000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 27 66 0x880000000000000000000))
private theorem set0_09_10_ok : set0_09_10 = true := by decide +kernel

private def set0_09_11 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 81 27 67 0x600000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 27 86 0x600000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 81 27 112 0x640000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 28 27 0x200000000000000000000))
private theorem set0_09_11_ok : set0_09_11 = true := by decide +kernel

private def set0_09_12 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 81 28 66 0x100000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 28 112 0x180000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 81 31 27 0x200000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 31 66 0x100000000000000000000))
private theorem set0_09_12_ok : set0_09_12 = true := by decide +kernel

private def set0_09_13 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 81 31 112 0x180000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 66 2 0x2000000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 81 66 18 0x60000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 66 19 0x300000000000000000000))
private theorem set0_09_13_ok : set0_09_13 = true := by decide +kernel

private def set0_09_14 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 81 66 26 0x1000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 66 27 0xd80000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 81 66 66 0x880000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 66 112 0x640000000000000000000))
private theorem set0_09_14_ok : set0_09_14 = true := by decide +kernel

private def set0_09_15 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 81 67 27 0x200000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 67 66 0x700000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 81 67 112 0x180000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 86 27 0x200000000000000000000))
private theorem set0_09_15_ok : set0_09_15 = true := by decide +kernel

private def set0_09_16 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 81 86 66 0x700000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 86 112 0x180000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 81 105 0 0xfe00fc00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 105 2 0x1010000000000000000000))
private theorem set0_09_16_ok : set0_09_16 = true := by decide +kernel

private def set0_09_17 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 81 105 3 0xfe0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 105 10 0x960000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 81 105 11 0x680000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 105 18 0x680000000000000000000))
private theorem set0_09_17_ok : set0_09_17 = true := by decide +kernel

private def set0_09_18 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 81 105 105 0x1ff0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 105 112 0x1ff0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 81 112 0 0xfe003c00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 112 2 0x1c000000000000000000))
private theorem set0_09_18_ok : set0_09_18 = true := by decide +kernel

private def set0_09_19 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 81 112 3 0x1fe0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 112 10 0x1020000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 81 112 11 0xfc0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 112 18 0x8c0000000000000000000))
private theorem set0_09_19_ok : set0_09_19 = true := by decide +kernel

private def set0_09_20 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 81 112 19 0x700000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 112 26 0x500000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 81 112 27 0x200000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 112 66 0x200000000000000000000))
private theorem set0_09_20_ok : set0_09_20 = true := by decide +kernel

private def set0_09_21 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 81 112 105 0x1ffc000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 81 112 112 0x1ffc000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 82 0 0 0xfffffffffffffffff00003fffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 82 1 0 0x400000000000000000))
private theorem set0_09_21_ok : set0_09_21 = true := by decide +kernel

private def set0_09_22 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 82 2 0 0x8000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 2 105 0x800000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 82 3 0 0x6003800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 3 1 0x4000000000000000000))
private theorem set0_09_22_ok : set0_09_22 = true := by decide +kernel

private def set0_09_23 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 82 3 2 0x1018000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 3 3 0xfe0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 82 3 10 0x60000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 3 11 0xf80000000000000000000))
private theorem set0_09_23_ok : set0_09_23 = true := by decide +kernel

private theorem join0_09 : ((((set0_09_00 &&
    (set0_09_01 &&
    set0_09_02)) &&
    (set0_09_03 &&
    (set0_09_04 &&
    set0_09_05))) &&
    ((set0_09_06 &&
    (set0_09_07 &&
    set0_09_08)) &&
    (set0_09_09 &&
    (set0_09_10 &&
    set0_09_11)))) &&
    (((set0_09_12 &&
    (set0_09_13 &&
    set0_09_14)) &&
    (set0_09_15 &&
    (set0_09_16 &&
    set0_09_17))) &&
    ((set0_09_18 &&
    (set0_09_19 &&
    set0_09_20)) &&
    (set0_09_21 &&
    (set0_09_22 &&
    set0_09_23))))) = true := by
  simp only [set0_09_00_ok, set0_09_01_ok, set0_09_02_ok, set0_09_03_ok, set0_09_04_ok, set0_09_05_ok, set0_09_06_ok, set0_09_07_ok, set0_09_08_ok, set0_09_09_ok, set0_09_10_ok, set0_09_11_ok, set0_09_12_ok, set0_09_13_ok, set0_09_14_ok, set0_09_15_ok, set0_09_16_ok, set0_09_17_ok, set0_09_18_ok, set0_09_19_ok, set0_09_20_ok, set0_09_21_ok, set0_09_22_ok, set0_09_23_ok, Bool.and_true]

theorem verified0_09 : sliceCheck 0 matrixRows0 group0_09 = true := by
  rw [← quickCheck_eq]
  have h := join0_09
  simp only [set0_09_00, set0_09_01, set0_09_02, set0_09_03, set0_09_04, set0_09_05, set0_09_06, set0_09_07, set0_09_08, set0_09_09, set0_09_10, set0_09_11, set0_09_12, set0_09_13, set0_09_14, set0_09_15, set0_09_16, set0_09_17, set0_09_18, set0_09_19, set0_09_20, set0_09_21, set0_09_22, set0_09_23, Bool.and_assoc] at h
  simp only [quickCheck, group0_09, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified0_09
