import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_09_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 10 18 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 10 19 0xba0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 10 26 0xc00000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 10 27 0x380000000000000000000))
private theorem set3_09_00_ok : set3_09_00 = true := by decide +kernel

private def set3_09_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 10 66 0x380000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 10 105 0x40300000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 10 112 0x450100000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 10 113 0x181000000000000000000))
private theorem set3_09_01_ok : set3_09_01 = true := by decide +kernel

private def set3_09_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 10 120 0x181000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 11 2 0x100000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 11 11 0x4000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 11 18 0x2000000000000000000))
private theorem set3_09_02_ok : set3_09_02 = true := by decide +kernel

private def set3_09_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 11 19 0x1c000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 11 26 0x34000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 11 27 0x48000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 11 66 0x48000000000000000000))
private theorem set3_09_03_ok : set3_09_03 = true := by decide +kernel

private def set3_09_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 11 112 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 18 2 0x100000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 18 19 0x16000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 18 27 0x40000000000000000000))
private theorem set3_09_04_ok : set3_09_04 = true := by decide +kernel

private def set3_09_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 18 66 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 18 113 0x200000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 18 120 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 19 11 0x4000000000000000000))
private theorem set3_09_05_ok : set3_09_05 = true := by decide +kernel

private def set3_09_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 19 19 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 19 26 0x36000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 19 27 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 19 66 0x8000000000000000000))
private theorem set3_09_06_ok : set3_09_06 = true := by decide +kernel

private def set3_09_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 26 19 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 26 27 0x22000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 26 28 0x1c000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 26 66 0x2000000000000000000))
private theorem set3_09_07_ok : set3_09_07 = true := by decide +kernel

private def set3_09_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 26 67 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 26 86 0x1c000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 27 11 0x4000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 27 31 0x4000000000000000000))
private theorem set3_09_08_ok : set3_09_08 = true := by decide +kernel

private def set3_09_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 27 66 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 27 67 0x4000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 28 31 0x18000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 28 67 0x8000000000000000000))
private theorem set3_09_09_ok : set3_09_09 = true := by decide +kernel

private def set3_09_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 31 31 0x18000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 31 68 0x8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 31 69 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 66 12 0x4000000000000000000))
private theorem set3_09_10_ok : set3_09_10 = true := by decide +kernel

private def set3_09_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 66 15 0x4000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 66 66 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 66 67 0x4000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 67 31 0x4000000000000000000))
private theorem set3_09_11_ok : set3_09_11 = true := by decide +kernel

private def set3_09_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 67 32 0x18000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 67 49 0x18000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 67 68 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 67 69 0x8000000000000000000))
private theorem set3_09_12_ok : set3_09_12 = true := by decide +kernel

private def set3_09_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 86 31 0x4000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 86 32 0x18000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 86 49 0x18000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 86 68 0x8000000000000000000))
private theorem set3_09_13_ok : set3_09_13 = true := by decide +kernel

private def set3_09_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 86 69 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 105 0 0xffffffe000080000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 105 1 0x700000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 105 2 0x1000800000000000000000))
private theorem set3_09_14_ok : set3_09_14 = true := by decide +kernel

private def set3_09_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 105 3 0x6e4000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 105 10 0xf000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 105 11 0xff0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 105 18 0x870000000000000000000))
private theorem set3_09_15_ok : set3_09_15 = true := by decide +kernel

private def set3_09_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 105 19 0x780000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 105 26 0x780000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 105 105 0x1061000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 105 112 0x1673300000000000000000))
private theorem set3_09_16_ok : set3_09_16 = true := by decide +kernel

private def set3_09_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 105 113 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 105 120 0x180000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 112 0 0x1ffffffe000080000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 112 1 0x700000000000000000))
private theorem set3_09_17_ok : set3_09_17 = true := by decide +kernel

private def set3_09_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 112 2 0x1800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 112 3 0x16e4000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 112 10 0x100e000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 112 11 0xff0000000000000000000))
private theorem set3_09_18_ok : set3_09_18 = true := by decide +kernel

private def set3_09_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 112 18 0x870000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 112 19 0x780000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 112 26 0x780000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 112 105 0x1061000000000000000000))
private theorem set3_09_19_ok : set3_09_19 = true := by decide +kernel

private def set3_09_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 79 112 112 0x1e73300000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 79 112 113 0x180000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 79 112 120 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 0 0 0xfffffffffffc00000000007ffffffffffffffff))
private theorem set3_09_20_ok : set3_09_20 = true := by decide +kernel

private def set3_09_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 0 3 0x818000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 0 11 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 0 105 0xd9e800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 0 112 0xc00000000000000000))
private theorem set3_09_21_ok : set3_09_21 = true := by decide +kernel

private def set3_09_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 1 3 0x3000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 1 105 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 1 112 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 2 0 0x3fffff8000000000000000000000))
private theorem set3_09_22_ok : set3_09_22 = true := by decide +kernel

private def set3_09_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 2 2 0xc00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 2 3 0x724000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 2 10 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 2 11 0x812000000000000000000))
private theorem set3_09_23_ok : set3_09_23 = true := by decide +kernel

private theorem join3_09 : ((((set3_09_00 &&
    (set3_09_01 &&
    set3_09_02)) &&
    (set3_09_03 &&
    (set3_09_04 &&
    set3_09_05))) &&
    ((set3_09_06 &&
    (set3_09_07 &&
    set3_09_08)) &&
    (set3_09_09 &&
    (set3_09_10 &&
    set3_09_11)))) &&
    (((set3_09_12 &&
    (set3_09_13 &&
    set3_09_14)) &&
    (set3_09_15 &&
    (set3_09_16 &&
    set3_09_17))) &&
    ((set3_09_18 &&
    (set3_09_19 &&
    set3_09_20)) &&
    (set3_09_21 &&
    (set3_09_22 &&
    set3_09_23))))) = true := by
  simp only [set3_09_00_ok, set3_09_01_ok, set3_09_02_ok, set3_09_03_ok, set3_09_04_ok, set3_09_05_ok, set3_09_06_ok, set3_09_07_ok, set3_09_08_ok, set3_09_09_ok, set3_09_10_ok, set3_09_11_ok, set3_09_12_ok, set3_09_13_ok, set3_09_14_ok, set3_09_15_ok, set3_09_16_ok, set3_09_17_ok, set3_09_18_ok, set3_09_19_ok, set3_09_20_ok, set3_09_21_ok, set3_09_22_ok, set3_09_23_ok, Bool.and_true]

theorem verified3_09 : sliceCheck 3 matrixRows3 group3_09 = true := by
  rw [← quickCheck_eq]
  have h := join3_09
  simp only [set3_09_00, set3_09_01, set3_09_02, set3_09_03, set3_09_04, set3_09_05, set3_09_06, set3_09_07, set3_09_08, set3_09_09, set3_09_10, set3_09_11, set3_09_12, set3_09_13, set3_09_14, set3_09_15, set3_09_16, set3_09_17, set3_09_18, set3_09_19, set3_09_20, set3_09_21, set3_09_22, set3_09_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_09, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_09
