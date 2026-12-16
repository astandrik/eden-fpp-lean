import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_06_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 87 114 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 87 118 0x200000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 87 119 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 87 121 0x200000000000000000))
private theorem set3_06_00_ok : set3_06_00 = true := by decide +kernel

private def set3_06_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 87 128 0xa00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 88 3 0x200000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 88 10 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 88 105 0x100000000000000000))
private theorem set3_06_01_ok : set3_06_01 = true := by decide +kernel

private def set3_06_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 88 113 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 88 120 0x200000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 88 128 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 105 0 0x180000000000000000))
private theorem set3_06_02_ok : set3_06_02 = true := by decide +kernel

private def set3_06_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 105 1 0x600000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 105 2 0x80c800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 105 3 0x23000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 105 10 0xf3000000000000000000))
private theorem set3_06_03_ok : set3_06_03 = true := by decide +kernel

private def set3_06_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 105 18 0x700000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 105 105 0x13800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 105 112 0x73e00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 112 0 0x1800000001000180000000000000000))
private theorem set3_06_04_ok : set3_06_04 = true := by decide +kernel

private def set3_06_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 112 1 0x600000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 112 2 0x80c800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 112 3 0x23000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 112 10 0x5f2000000000000000000))
private theorem set3_06_05_ok : set3_06_05 = true := by decide +kernel

private def set3_06_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 112 18 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 112 105 0x17800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 76 112 112 0xf3e00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 76 113 10 0x1000000000000000000))
private theorem set3_06_06_ok : set3_06_06 = true := by decide +kernel

private def set3_06_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 76 120 10 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 0 0 0xfffffffff3fffffffc00007ffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 77 0 3 0x798000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 0 11 0x720000000000000000000))
private theorem set3_06_07_ok : set3_06_07 = true := by decide +kernel

private def set3_06_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 0 105 0xfee000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 0 112 0xe2e000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 1 0 0xc00000000000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 1 3 0x860000000000000000000))
private theorem set3_06_08_ok : set3_06_08 = true := by decide +kernel

private def set3_06_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 1 11 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 1 105 0x10000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 2 0 0x3000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 2 3 0x4000000000000000000))
private theorem set3_06_09_ok : set3_06_09 = true := by decide +kernel

private def set3_06_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 2 11 0x850000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 2 18 0xc00000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 2 19 0x3c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 2 26 0x380000000000000000000))
private theorem set3_06_10_ok : set3_06_10 = true := by decide +kernel

private def set3_06_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 2 112 0x1c0400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 3 0 0x380000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 3 1 0xc00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 3 3 0x3000000000000000000))
private theorem set3_06_11_ok : set3_06_11 = true := by decide +kernel

private def set3_06_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 3 10 0xf000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 3 18 0x30000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 3 26 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 3 105 0x1000000000000000000))
private theorem set3_06_12_ok : set3_06_12 = true := by decide +kernel

private def set3_06_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 3 112 0x11800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 10 0 0x80000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 10 3 0x2000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 10 11 0x8000000000000000000))
private theorem set3_06_13_ok : set3_06_13 = true := by decide +kernel

private def set3_06_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 10 18 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 10 26 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 10 105 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 11 0 0x100000000000000000))
private theorem set3_06_14_ok : set3_06_14 = true := by decide +kernel

private def set3_06_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 11 1 0x600000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 11 2 0x800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 11 3 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 11 10 0x7000000000000000000))
private theorem set3_06_15_ok : set3_06_15 = true := by decide +kernel

private def set3_06_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 11 18 0x18000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 11 105 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 11 112 0x11a00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 18 1 0x400000000000000000))
private theorem set3_06_16_ok : set3_06_16 = true := by decide +kernel

private def set3_06_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 18 2 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 18 11 0x4000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 18 18 0x18000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 18 112 0x10900000000000000000))
private theorem set3_06_17_ok : set3_06_17 = true := by decide +kernel

private def set3_06_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 19 1 0x300000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 19 3 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 19 10 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 19 11 0x2000000000000000000))
private theorem set3_06_18_ok : set3_06_18 = true := by decide +kernel

private def set3_06_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 19 18 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 19 105 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 19 112 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 19 113 0x1000000000000000000))
private theorem set3_06_19_ok : set3_06_19 = true := by decide +kernel

private def set3_06_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 19 120 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 26 2 0x300000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 26 11 0x2000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 26 18 0x4000000000000000000))
private theorem set3_06_20_ok : set3_06_20 = true := by decide +kernel

private def set3_06_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 26 105 0x300000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 26 113 0x200000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 26 120 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 27 3 0x1000000000000000000))
private theorem set3_06_21_ok : set3_06_21 = true := by decide +kernel

private def set3_06_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 27 11 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 27 18 0x3000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 28 105 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 28 113 0x1000000000000000000))
private theorem set3_06_22_ok : set3_06_22 = true := by decide +kernel

private def set3_06_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 28 120 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 31 105 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 31 113 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 31 120 0x1000000000000000000))
private theorem set3_06_23_ok : set3_06_23 = true := by decide +kernel

private theorem join3_06 : ((((set3_06_00 &&
    (set3_06_01 &&
    set3_06_02)) &&
    (set3_06_03 &&
    (set3_06_04 &&
    set3_06_05))) &&
    ((set3_06_06 &&
    (set3_06_07 &&
    set3_06_08)) &&
    (set3_06_09 &&
    (set3_06_10 &&
    set3_06_11)))) &&
    (((set3_06_12 &&
    (set3_06_13 &&
    set3_06_14)) &&
    (set3_06_15 &&
    (set3_06_16 &&
    set3_06_17))) &&
    ((set3_06_18 &&
    (set3_06_19 &&
    set3_06_20)) &&
    (set3_06_21 &&
    (set3_06_22 &&
    set3_06_23))))) = true := by
  simp only [set3_06_00_ok, set3_06_01_ok, set3_06_02_ok, set3_06_03_ok, set3_06_04_ok, set3_06_05_ok, set3_06_06_ok, set3_06_07_ok, set3_06_08_ok, set3_06_09_ok, set3_06_10_ok, set3_06_11_ok, set3_06_12_ok, set3_06_13_ok, set3_06_14_ok, set3_06_15_ok, set3_06_16_ok, set3_06_17_ok, set3_06_18_ok, set3_06_19_ok, set3_06_20_ok, set3_06_21_ok, set3_06_22_ok, set3_06_23_ok, Bool.and_true]

theorem verified3_06 : sliceCheck 3 matrixRows3 group3_06 = true := by
  rw [← quickCheck_eq]
  have h := join3_06
  simp only [set3_06_00, set3_06_01, set3_06_02, set3_06_03, set3_06_04, set3_06_05, set3_06_06, set3_06_07, set3_06_08, set3_06_09, set3_06_10, set3_06_11, set3_06_12, set3_06_13, set3_06_14, set3_06_15, set3_06_16, set3_06_17, set3_06_18, set3_06_19, set3_06_20, set3_06_21, set3_06_22, set3_06_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_06, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_06
