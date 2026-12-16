import PriceWindow
import PriceData0
import PricePlan0

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set0_06_00 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 77 105 2 0x1017000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 105 3 0xfe0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 77 105 10 0xe0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 105 11 0xf00000000000000000000))
private theorem set0_06_00_ok : set0_06_00 = true := by decide +kernel

private def set0_06_01 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 77 105 18 0xf00000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 105 105 0x17e0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 77 105 112 0x1ff0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 112 0 0x7fffffe000480000000000000000))
private theorem set0_06_01_ok : set0_06_01 = true := by decide +kernel

private def set0_06_02 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 77 112 1 0xab00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 112 2 0x15000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 77 112 3 0x1fe0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 112 10 0x1060000000000000000000))
private theorem set0_06_02_ok : set0_06_02 = true := by decide +kernel

private def set0_06_03 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 77 112 11 0xf80000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 112 18 0x980000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 77 112 19 0x600000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 112 26 0x600000000000000000000))
private theorem set0_06_03_ok : set0_06_03 = true := by decide +kernel

private def set0_06_04 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 77 112 105 0x17f0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 77 112 112 0x1ff0300000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 78 0 0 0xffffffffffffc0000000007ffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 78 1 0 0x80000000000000000))
private theorem set0_06_04_ok : set0_06_04 = true := by decide +kernel

private def set0_06_05 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 78 1 105 0x1000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 1 112 0x1100000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 78 2 0 0x3f8000000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 2 1 0x700000000000000000))
private theorem set0_06_05_ok : set0_06_05 = true := by decide +kernel

private def set0_06_06 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 78 2 2 0x1800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 2 3 0xa000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 78 2 10 0x2000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 2 105 0x1c1e800000000000000000))
private theorem set0_06_06_ok : set0_06_06 = true := by decide +kernel

private def set0_06_07 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 78 2 112 0x100ee00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 3 0 0x7ffe000000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 78 3 2 0x14000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 3 3 0x1fe0000000000000000000))
private theorem set0_06_07_ok : set0_06_07 = true := by decide +kernel

private def set0_06_08 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 78 3 10 0x1028000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 3 11 0xfc0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 78 3 18 0x8c0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 3 19 0x700000000000000000000))
private theorem set0_06_08_ok : set0_06_08 = true := by decide +kernel

private def set0_06_09 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 78 3 26 0x700000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 3 105 0x3e0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 78 3 112 0xff0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 10 0 0x7ffc000000000000000000000))
private theorem set0_06_09_ok : set0_06_09 = true := by decide +kernel

private def set0_06_10 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 78 10 3 0x1d34000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 10 10 0xc000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 78 10 11 0x800000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 10 105 0x3a0000000000000000000))
private theorem set0_06_10_ok : set0_06_10 = true := by decide +kernel

private def set0_06_11 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 78 10 112 0x830000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 11 0 0x2000000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 78 11 3 0x2c0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 11 10 0x1070000000000000000000))
private theorem set0_06_11_ok : set0_06_11 = true := by decide +kernel

private def set0_06_12 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 78 11 11 0x780000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 11 18 0xf80000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 78 11 105 0x40000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 11 112 0x7c0000000000000000000))
private theorem set0_06_12_ok : set0_06_12 = true := by decide +kernel

private def set0_06_13 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 78 18 1 0x2000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 18 3 0x2c0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 78 18 10 0x10000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 18 11 0x17e0000000000000000000))
private theorem set0_06_13_ok : set0_06_13 = true := by decide +kernel

private def set0_06_14 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 78 18 18 0x1060000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 18 19 0xf80000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 78 18 26 0x80000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 18 27 0xe00000000000000000000))
private theorem set0_06_14_ok : set0_06_14 = true := by decide +kernel

private def set0_06_15 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 78 18 66 0xe00000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 18 105 0x40000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 78 18 112 0x26c0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 19 26 0x100000000000000000000))
private theorem set0_06_15_ok : set0_06_15 = true := by decide +kernel

private def set0_06_16 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 78 19 112 0x100000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 26 26 0x100000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 78 26 112 0x100000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 105 0 0x3ffffe00ac00000000000000000))
private theorem set0_06_16_ok : set0_06_16 = true := by decide +kernel

private def set0_06_17 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 78 105 1 0x4300000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 105 2 0x11000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 78 105 3 0x1fe0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 105 10 0x1020000000000000000000))
private theorem set0_06_17_ok : set0_06_17 = true := by decide +kernel

private def set0_06_18 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 78 105 11 0xfc0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 105 18 0x8c0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 78 105 19 0x700000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 105 26 0x700000000000000000000))
private theorem set0_06_18_ok : set0_06_18 = true := by decide +kernel

private def set0_06_19 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 78 105 105 0x1ff0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 105 112 0x1ff4200000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 78 112 0 0x3ffffe002d80000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 112 1 0x1200000000000000000))
private theorem set0_06_19_ok : set0_06_19 = true := by decide +kernel

private def set0_06_20 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 78 112 2 0x1c000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 112 3 0x1fe0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 78 112 10 0x20000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 112 11 0x1fc0000000000000000000))
private theorem set0_06_20_ok : set0_06_20 = true := by decide +kernel

private def set0_06_21 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 78 112 18 0x1040000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 112 19 0xf80000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 78 112 26 0xd80000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 112 27 0x200000000000000000000))
private theorem set0_06_21_ok : set0_06_21 = true := by decide +kernel

private def set0_06_22 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 78 112 66 0x200000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 78 112 105 0x1ffc000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 78 112 112 0x1ffd200000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 0 0 0xfffffffffffffc00000000fffffffffffffffff))
private theorem set0_06_22_ok : set0_06_22 = true := by decide +kernel

private def set0_06_23 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 79 2 0 0x3c000000100000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 2 1 0x200000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 79 2 105 0x1c1d000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 79 2 112 0x100fa00000000000000000))
private theorem set0_06_23_ok : set0_06_23 = true := by decide +kernel

private theorem join0_06 : ((((set0_06_00 &&
    (set0_06_01 &&
    set0_06_02)) &&
    (set0_06_03 &&
    (set0_06_04 &&
    set0_06_05))) &&
    ((set0_06_06 &&
    (set0_06_07 &&
    set0_06_08)) &&
    (set0_06_09 &&
    (set0_06_10 &&
    set0_06_11)))) &&
    (((set0_06_12 &&
    (set0_06_13 &&
    set0_06_14)) &&
    (set0_06_15 &&
    (set0_06_16 &&
    set0_06_17))) &&
    ((set0_06_18 &&
    (set0_06_19 &&
    set0_06_20)) &&
    (set0_06_21 &&
    (set0_06_22 &&
    set0_06_23))))) = true := by
  simp only [set0_06_00_ok, set0_06_01_ok, set0_06_02_ok, set0_06_03_ok, set0_06_04_ok, set0_06_05_ok, set0_06_06_ok, set0_06_07_ok, set0_06_08_ok, set0_06_09_ok, set0_06_10_ok, set0_06_11_ok, set0_06_12_ok, set0_06_13_ok, set0_06_14_ok, set0_06_15_ok, set0_06_16_ok, set0_06_17_ok, set0_06_18_ok, set0_06_19_ok, set0_06_20_ok, set0_06_21_ok, set0_06_22_ok, set0_06_23_ok, Bool.and_true]

theorem verified0_06 : sliceCheck 0 matrixRows0 group0_06 = true := by
  rw [← quickCheck_eq]
  have h := join0_06
  simp only [set0_06_00, set0_06_01, set0_06_02, set0_06_03, set0_06_04, set0_06_05, set0_06_06, set0_06_07, set0_06_08, set0_06_09, set0_06_10, set0_06_11, set0_06_12, set0_06_13, set0_06_14, set0_06_15, set0_06_16, set0_06_17, set0_06_18, set0_06_19, set0_06_20, set0_06_21, set0_06_22, set0_06_23, Bool.and_assoc] at h
  simp only [quickCheck, group0_06, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified0_06
