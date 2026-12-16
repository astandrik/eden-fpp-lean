import PriceWindow
import PriceData0
import PricePlan0

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set0_02_00 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 70 112 105 0x7e00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 70 112 112 0x6e00000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 70 113 3 0x1000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 70 113 112 0x1000000000000000000))
private theorem set0_02_00_ok : set0_02_00 = true := by decide +kernel

private def set0_02_01 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 70 120 3 0x1000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 70 120 113 0x1000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 70 120 120 0x1000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 0 0 0xffffffff1fffffffff00001ffffffffffffffff))
private theorem set0_02_01_ok : set0_02_01 = true := by decide +kernel

private def set0_02_02 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 71 0 1 0x8000000000000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 0 2 0x6000000000000000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 71 0 3 0x700000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 0 105 0x60000000007c0000000000000000000))
private theorem set0_02_02_ok : set0_02_02 = true := by decide +kernel

private def set0_02_03 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 71 0 112 0xe0000000007c4000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 1 0 0x20000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 71 1 1 0x800000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 1 3 0x80000000000000000000))
private theorem set0_02_03_ok : set0_02_03 = true := by decide +kernel

private def set0_02_04 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 71 1 10 0x480000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 1 11 0x300000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 71 1 18 0x300000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 1 112 0x820000000000000000000))
private theorem set0_02_04_ok : set0_02_04 = true := by decide +kernel

private def set0_02_05 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 71 2 0 0x10040000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 2 1 0x28000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 71 2 2 0x40000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 2 3 0x400000000000000000))
private theorem set0_02_05_ok : set0_02_05 = true := by decide +kernel

private def set0_02_06 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 71 2 10 0x400000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 2 105 0x6480000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 71 2 112 0xa080000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 3 2 0x6380000000000000000))
private theorem set0_02_06_ok : set0_02_06 = true := by decide +kernel

private def set0_02_07 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 71 3 3 0x1800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 3 10 0x1800000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 71 3 105 0x1b00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 3 112 0xf00000000000000000))
private theorem set0_02_07_ok : set0_02_07 = true := by decide +kernel

private def set0_02_08 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 71 3 113 0x1000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 3 120 0x1000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 71 10 2 0x4080000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 10 3 0x3b00000000000000000))
private theorem set0_02_08_ok : set0_02_08 = true := by decide +kernel

private def set0_02_09 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 71 10 10 0x3900000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 10 105 0x1b00000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 71 10 112 0x1c00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 10 113 0x200000000000000000))
private theorem set0_02_09_ok : set0_02_09 = true := by decide +kernel

private def set0_02_10 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 71 10 120 0x200000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 11 10 0x200000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 71 11 112 0x100000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 18 10 0x200000000000000000))
private theorem set0_02_10_ok : set0_02_10 = true := by decide +kernel

private def set0_02_11 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 71 18 112 0x100000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 105 0 0x180c0000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 71 105 1 0x24100000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 105 2 0x42600000000000000000))
private theorem set0_02_11_ok : set0_02_11 = true := by decide +kernel

private def set0_02_12 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 71 105 3 0x1800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 105 10 0x1800000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 71 105 105 0x3e00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 105 112 0x3f00000000000000000))
private theorem set0_02_12_ok : set0_02_12 = true := by decide +kernel

private def set0_02_13 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 71 112 0 0x838060000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 112 1 0x380000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 71 112 2 0xc0400000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 112 3 0x7800000000000000000))
private theorem set0_02_13_ok : set0_02_13 = true := by decide +kernel

private def set0_02_14 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 71 112 10 0x705800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 112 11 0x2000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 71 112 18 0x2000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 112 105 0x7c00000000000000000))
private theorem set0_02_14_ok : set0_02_14 = true := by decide +kernel

private def set0_02_15 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 71 112 112 0x2f80000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 112 113 0x1000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 71 113 120 0x1000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 71 120 120 0x1000000000000000000))
private theorem set0_02_15_ok : set0_02_15 = true := by decide +kernel

private def set0_02_16 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 72 0 0 0xffffffff8fffffffff00007ffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 72 0 2 0x4000000000000000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 72 0 3 0x700000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 0 105 0x4000000000780000000000000000000))
private theorem set0_02_16_ok : set0_02_16 = true := by decide +kernel

private def set0_02_17 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 72 0 112 0x4000000000780000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 1 11 0x200000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 72 1 105 0x800000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 1 112 0x2000000000840000000000000000000))
private theorem set0_02_17_ok : set0_02_17 = true := by decide +kernel

private def set0_02_18 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 72 2 0 0x1000000000000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 2 1 0x2000000000000000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 72 2 2 0x860000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 2 3 0x80000000000000000000))
private theorem set0_02_18_ok : set0_02_18 = true := by decide +kernel

private def set0_02_19 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 72 2 10 0x480000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 2 11 0x100000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 72 2 18 0x300000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 2 105 0x6f400000000000000000))
private theorem set0_02_19_ok : set0_02_19 = true := by decide +kernel

private def set0_02_20 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 72 2 112 0x2e080000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 3 0 0x10000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 72 3 1 0x180000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 3 2 0xe600000000000000000))
private theorem set0_02_20_ok : set0_02_20 = true := by decide +kernel

private def set0_02_21 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 72 3 3 0x1800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 3 10 0x800000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 72 3 11 0x1000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 3 18 0x1000000000000000000))
private theorem set0_02_21_ok : set0_02_21 = true := by decide +kernel

private def set0_02_22 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 72 3 105 0xa00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 3 112 0x1b00000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 72 3 113 0x400000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 3 120 0x400000000000000000))
private theorem set0_02_22_ok : set0_02_22 = true := by decide +kernel

private def set0_02_23 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 72 10 1 0x10180000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 10 2 0x600000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 72 10 3 0xe800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 10 10 0x800000000000000000))
private theorem set0_02_23_ok : set0_02_23 = true := by decide +kernel

private theorem join0_02 : ((((set0_02_00 &&
    (set0_02_01 &&
    set0_02_02)) &&
    (set0_02_03 &&
    (set0_02_04 &&
    set0_02_05))) &&
    ((set0_02_06 &&
    (set0_02_07 &&
    set0_02_08)) &&
    (set0_02_09 &&
    (set0_02_10 &&
    set0_02_11)))) &&
    (((set0_02_12 &&
    (set0_02_13 &&
    set0_02_14)) &&
    (set0_02_15 &&
    (set0_02_16 &&
    set0_02_17))) &&
    ((set0_02_18 &&
    (set0_02_19 &&
    set0_02_20)) &&
    (set0_02_21 &&
    (set0_02_22 &&
    set0_02_23))))) = true := by
  simp only [set0_02_00_ok, set0_02_01_ok, set0_02_02_ok, set0_02_03_ok, set0_02_04_ok, set0_02_05_ok, set0_02_06_ok, set0_02_07_ok, set0_02_08_ok, set0_02_09_ok, set0_02_10_ok, set0_02_11_ok, set0_02_12_ok, set0_02_13_ok, set0_02_14_ok, set0_02_15_ok, set0_02_16_ok, set0_02_17_ok, set0_02_18_ok, set0_02_19_ok, set0_02_20_ok, set0_02_21_ok, set0_02_22_ok, set0_02_23_ok, Bool.and_true]

theorem verified0_02 : sliceCheck 0 matrixRows0 group0_02 = true := by
  rw [← quickCheck_eq]
  have h := join0_02
  simp only [set0_02_00, set0_02_01, set0_02_02, set0_02_03, set0_02_04, set0_02_05, set0_02_06, set0_02_07, set0_02_08, set0_02_09, set0_02_10, set0_02_11, set0_02_12, set0_02_13, set0_02_14, set0_02_15, set0_02_16, set0_02_17, set0_02_18, set0_02_19, set0_02_20, set0_02_21, set0_02_22, set0_02_23, Bool.and_assoc] at h
  simp only [quickCheck, group0_02, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified0_02
