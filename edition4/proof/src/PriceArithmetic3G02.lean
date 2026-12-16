import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_02_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 71 105 10 0x1a800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 105 11 0x4000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 71 105 18 0x4000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 105 105 0x3c00000000000000000))
private theorem set3_02_00_ok : set3_02_00 = true := by decide +kernel

private def set3_02_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 71 105 112 0x6400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 106 11 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 71 106 18 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 106 113 0x800000000000000000))
private theorem set3_02_01_ok : set3_02_01 = true := by decide +kernel

private def set3_02_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 71 106 120 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 109 10 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 71 109 112 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 112 0 0x7fffffffffffffffff))
private theorem set3_02_02_ok : set3_02_02 = true := by decide +kernel

private def set3_02_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 71 112 2 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 112 3 0x1e000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 71 112 11 0x1c000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 112 18 0x10000000000000000000))
private theorem set3_02_03_ok : set3_02_03 = true := by decide +kernel

private def set3_02_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 71 112 19 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 112 26 0x8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 71 112 105 0x1f000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 112 112 0x1e000000000000000000))
private theorem set3_02_04_ok : set3_02_04 = true := by decide +kernel

private def set3_02_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 71 113 0 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 113 2 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 71 113 10 0x2000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 113 18 0x4000000000000000000))
private theorem set3_02_05_ok : set3_02_05 = true := by decide +kernel

private def set3_02_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 71 120 0 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 120 2 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 71 120 10 0x2000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 71 120 18 0x4000000000000000000))
private theorem set3_02_06_ok : set3_02_06 = true := by decide +kernel

private def set3_02_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 72 0 0 0xffffffffffffffffffc0001ffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 72 0 2 0x380000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 72 0 3 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 0 10 0x40000000000000000000))
private theorem set3_02_07_ok : set3_02_07 = true := by decide +kernel

private def set3_02_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 72 0 105 0x3c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 0 112 0x3a0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 72 0 113 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 0 120 0x40000000000000000000))
private theorem set3_02_08_ok : set3_02_08 = true := by decide +kernel

private def set3_02_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 72 1 2 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 1 105 0x38000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 72 1 112 0x18000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 2 0 0x60000000000000000))
private theorem set3_02_09_ok : set3_02_09 = true := by decide +kernel

private def set3_02_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 72 2 2 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 2 3 0xc000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 72 2 10 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 2 105 0x6000000000000000000))
private theorem set3_02_10_ok : set3_02_10 = true := by decide +kernel

private def set3_02_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 72 2 112 0x7000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 3 0 0x380000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 72 3 2 0x400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 3 3 0x3000000000000000000))
private theorem set3_02_11_ok : set3_02_11 = true := by decide +kernel

private def set3_02_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 72 3 10 0x7800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 3 105 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 72 4 3 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 4 105 0xc00000000000000000))
private theorem set3_02_12_ok : set3_02_12 = true := by decide +kernel

private def set3_02_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 72 4 112 0x400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 4 113 0x800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 72 5 120 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 6 120 0x800000000000000000))
private theorem set3_02_13_ok : set3_02_13 = true := by decide +kernel

private def set3_02_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 72 7 3 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 7 105 0xc00000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 72 7 112 0x400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 7 113 0x800000000000000000))
private theorem set3_02_14_ok : set3_02_14 = true := by decide +kernel

private def set3_02_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 72 8 120 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 9 120 0x800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 72 10 0 0x180000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 10 3 0x2000000000000000000))
private theorem set3_02_15_ok : set3_02_15 = true := by decide +kernel

private def set3_02_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 72 10 10 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 10 105 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 72 10 112 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 11 1 0x200000000000000000))
private theorem set3_02_16_ok : set3_02_16 = true := by decide +kernel

private def set3_02_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 72 11 2 0x1c00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 11 105 0xc00000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 72 11 112 0x400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 12 112 0x800000000000000000))
private theorem set3_02_17_ok : set3_02_17 = true := by decide +kernel

private def set3_02_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 72 15 112 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 18 1 0x200000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 72 18 2 0x1400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 18 105 0xc00000000000000000))
private theorem set3_02_18_ok : set3_02_18 = true := by decide +kernel

private def set3_02_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 72 18 112 0x400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 19 2 0x800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 72 20 112 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 23 112 0x800000000000000000))
private theorem set3_02_19_ok : set3_02_19 = true := by decide +kernel

private def set3_02_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 72 26 2 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 27 112 0x800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 72 66 113 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 66 120 0x800000000000000000))
private theorem set3_02_20_ok : set3_02_20 = true := by decide +kernel

private def set3_02_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 72 105 0 0x7fe0000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 105 2 0x18000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 72 112 0 0x1fe0000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 112 1 0x22000000000000000000))
private theorem set3_02_21_ok : set3_02_21 = true := by decide +kernel

private def set3_02_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 72 112 2 0x1c000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 72 112 105 0x1c000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 72 112 112 0x1e000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 73 0 0 0xffffffffbfffffffffc00007fffffffffffffff))
private theorem set3_02_22_ok : set3_02_22 = true := by decide +kernel

private def set3_02_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 73 0 2 0x4000000000300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 73 0 3 0xc0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 73 0 10 0xc0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 73 0 105 0x40000000003f0000000000000000000))
private theorem set3_02_23_ok : set3_02_23 = true := by decide +kernel

private theorem join3_02 : ((((set3_02_00 &&
    (set3_02_01 &&
    set3_02_02)) &&
    (set3_02_03 &&
    (set3_02_04 &&
    set3_02_05))) &&
    ((set3_02_06 &&
    (set3_02_07 &&
    set3_02_08)) &&
    (set3_02_09 &&
    (set3_02_10 &&
    set3_02_11)))) &&
    (((set3_02_12 &&
    (set3_02_13 &&
    set3_02_14)) &&
    (set3_02_15 &&
    (set3_02_16 &&
    set3_02_17))) &&
    ((set3_02_18 &&
    (set3_02_19 &&
    set3_02_20)) &&
    (set3_02_21 &&
    (set3_02_22 &&
    set3_02_23))))) = true := by
  simp only [set3_02_00_ok, set3_02_01_ok, set3_02_02_ok, set3_02_03_ok, set3_02_04_ok, set3_02_05_ok, set3_02_06_ok, set3_02_07_ok, set3_02_08_ok, set3_02_09_ok, set3_02_10_ok, set3_02_11_ok, set3_02_12_ok, set3_02_13_ok, set3_02_14_ok, set3_02_15_ok, set3_02_16_ok, set3_02_17_ok, set3_02_18_ok, set3_02_19_ok, set3_02_20_ok, set3_02_21_ok, set3_02_22_ok, set3_02_23_ok, Bool.and_true]

theorem verified3_02 : sliceCheck 3 matrixRows3 group3_02 = true := by
  rw [← quickCheck_eq]
  have h := join3_02
  simp only [set3_02_00, set3_02_01, set3_02_02, set3_02_03, set3_02_04, set3_02_05, set3_02_06, set3_02_07, set3_02_08, set3_02_09, set3_02_10, set3_02_11, set3_02_12, set3_02_13, set3_02_14, set3_02_15, set3_02_16, set3_02_17, set3_02_18, set3_02_19, set3_02_20, set3_02_21, set3_02_22, set3_02_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_02, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_02
