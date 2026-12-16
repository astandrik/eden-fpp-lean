import PriceWindow
import PriceData0
import PricePlan0

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set0_03_00 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 72 10 105 0xa00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 10 112 0x11f00000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 72 11 3 0x1000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 11 10 0xd000000000000000000))
private theorem set0_03_00_ok : set0_03_00 = true := by decide +kernel

private def set0_03_01 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 72 11 11 0x2000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 11 18 0x2000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 72 18 3 0x1000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 18 10 0x9000000000000000000))
private theorem set0_03_01_ok : set0_03_01 = true := by decide +kernel

private def set0_03_02 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 72 18 11 0x6000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 18 18 0x6000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 72 105 0 0x100000000003a180000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 105 1 0x2000000000041000000000000000000))
private theorem set0_03_02_ok : set0_03_02 = true := by decide +kernel

private def set0_03_03 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 72 105 2 0x884600000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 105 3 0x800000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 72 105 10 0x500800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 105 18 0x200000000000000000000))
private theorem set0_03_03_ok : set0_03_03 = true := by decide +kernel

private def set0_03_04 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 72 105 105 0x4e00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 105 112 0x5e00000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 72 112 0 0x3000000000830180000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 112 1 0x42000000000000000000))
private theorem set0_03_04_ok : set0_03_04 = true := by decide +kernel

private def set0_03_05 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 72 112 2 0x84200000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 112 3 0x9400000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 72 112 10 0x709c00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 112 105 0xde00000000000000000))
private theorem set0_03_05_ok : set0_03_05 = true := by decide +kernel

private def set0_03_06 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 72 112 112 0x4f200000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 112 113 0x400000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 72 113 3 0x800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 113 112 0x800000000000000000))
private theorem set0_03_06_ok : set0_03_06 = true := by decide +kernel

private def set0_03_07 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 72 113 120 0x400000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 120 3 0x800000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 72 120 113 0x800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 72 120 120 0xc00000000000000000))
private theorem set0_03_07_ok : set0_03_07 = true := by decide +kernel

private def set0_03_08 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 73 0 0 0xffffffffc3fffffffe00007ffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 73 0 3 0x700000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 73 0 105 0x7c1000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 73 0 112 0x7c4000000000000000000))
private theorem set0_03_08_ok : set0_03_08 = true := by decide +kernel

private def set0_03_09 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 73 1 0 0x400000000000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 73 1 3 0x80000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 73 1 11 0x200000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 73 1 112 0x82b000000000000000000))
private theorem set0_03_09_ok : set0_03_09 = true := by decide +kernel

private def set0_03_10 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 73 2 0 0x3800000001000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 73 2 1 0x80000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 73 2 2 0x800000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 73 2 3 0x1c00000000000000000))
private theorem set0_03_10_ok : set0_03_10 = true := by decide +kernel

private def set0_03_11 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 73 2 10 0x80400000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 73 2 11 0x500000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 73 2 18 0x700000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 73 2 105 0x82ed00000000000000000))
private theorem set0_03_11_ok : set0_03_11 = true := by decide +kernel

private def set0_03_12 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 73 2 112 0x180000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 73 3 0 0x10000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 73 3 2 0x6e300000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 73 3 10 0x1800000000000000000))
private theorem set0_03_12_ok : set0_03_12 = true := by decide +kernel

private def set0_03_13 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 73 3 105 0x200000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 73 3 112 0xc00000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 73 3 113 0x200000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 73 3 120 0x200000000000000000))
private theorem set0_03_13_ok : set0_03_13 = true := by decide +kernel

private def set0_03_14 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 73 10 2 0x70100000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 73 10 3 0xe000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 73 10 10 0x800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 73 10 105 0x10200000000000000000))
private theorem set0_03_14_ok : set0_03_14 = true := by decide +kernel

private def set0_03_15 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 73 10 112 0x10000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 73 10 113 0x200000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 73 10 120 0x200000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 73 11 2 0x200000000000000000))
private theorem set0_03_15_ok : set0_03_15 = true := by decide +kernel

private def set0_03_16 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 73 11 10 0xe000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 73 11 11 0x1000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 73 11 18 0x1000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 73 11 112 0xc00000000000000000))
private theorem set0_03_16_ok : set0_03_16 = true := by decide +kernel

private def set0_03_17 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 73 18 2 0x200000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 73 18 11 0xf000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 73 18 18 0xf000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 73 18 112 0xc00000000000000000))
private theorem set0_03_17_ok : set0_03_17 = true := by decide +kernel

private def set0_03_18 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 73 105 0 0x3800000001010180000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 73 105 1 0x82e200000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 73 105 2 0x41c00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 73 105 10 0x580000000000000000000))
private theorem set0_03_18_ok : set0_03_18 = true := by decide +kernel

private def set0_03_19 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 73 105 18 0x200000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 73 105 105 0xc00000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 73 105 112 0xe00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 73 112 0 0x3c0000000183a180000000000000000))
private theorem set0_03_19_ok : set0_03_19 = true := by decide +kernel

private def set0_03_20 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 73 112 1 0x4600000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 73 112 2 0xc1800000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 73 112 10 0x700000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 73 112 105 0x800000000000000000))
private theorem set0_03_20_ok : set0_03_20 = true := by decide +kernel

private def set0_03_21 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 73 112 112 0x1e00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 0 0 0xffffffffe0fffffff800007ffffffffffffffff) &&
    (quickJob 0 (fromRows matrixRows0) 74 0 105 0x780000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 1 0 0x100000004000080000000000000000))
private theorem set0_03_21_ok : set0_03_21 = true := by decide +kernel

private def set0_03_22 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 74 1 2 0x400000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 1 3 0x400000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 74 1 105 0x42c00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 1 112 0xe000000000000000000))
private theorem set0_03_22_ok : set0_03_22 = true := by decide +kernel

private def set0_03_23 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 74 2 0 0x1e00000002000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 2 3 0xbfb800000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 74 2 10 0x800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 2 11 0xf00000000000000000000))
private theorem set0_03_23_ok : set0_03_23 = true := by decide +kernel

private theorem join0_03 : ((((set0_03_00 &&
    (set0_03_01 &&
    set0_03_02)) &&
    (set0_03_03 &&
    (set0_03_04 &&
    set0_03_05))) &&
    ((set0_03_06 &&
    (set0_03_07 &&
    set0_03_08)) &&
    (set0_03_09 &&
    (set0_03_10 &&
    set0_03_11)))) &&
    (((set0_03_12 &&
    (set0_03_13 &&
    set0_03_14)) &&
    (set0_03_15 &&
    (set0_03_16 &&
    set0_03_17))) &&
    ((set0_03_18 &&
    (set0_03_19 &&
    set0_03_20)) &&
    (set0_03_21 &&
    (set0_03_22 &&
    set0_03_23))))) = true := by
  simp only [set0_03_00_ok, set0_03_01_ok, set0_03_02_ok, set0_03_03_ok, set0_03_04_ok, set0_03_05_ok, set0_03_06_ok, set0_03_07_ok, set0_03_08_ok, set0_03_09_ok, set0_03_10_ok, set0_03_11_ok, set0_03_12_ok, set0_03_13_ok, set0_03_14_ok, set0_03_15_ok, set0_03_16_ok, set0_03_17_ok, set0_03_18_ok, set0_03_19_ok, set0_03_20_ok, set0_03_21_ok, set0_03_22_ok, set0_03_23_ok, Bool.and_true]

theorem verified0_03 : sliceCheck 0 matrixRows0 group0_03 = true := by
  rw [← quickCheck_eq]
  have h := join0_03
  simp only [set0_03_00, set0_03_01, set0_03_02, set0_03_03, set0_03_04, set0_03_05, set0_03_06, set0_03_07, set0_03_08, set0_03_09, set0_03_10, set0_03_11, set0_03_12, set0_03_13, set0_03_14, set0_03_15, set0_03_16, set0_03_17, set0_03_18, set0_03_19, set0_03_20, set0_03_21, set0_03_22, set0_03_23, Bool.and_assoc] at h
  simp only [quickCheck, group0_03, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified0_03
