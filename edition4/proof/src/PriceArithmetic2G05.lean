import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_05_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 75 67 113 0x200000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 67 128 0x800000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 75 86 113 0x200000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 86 128 0x800000000000000000))
private theorem set2_05_00_ok : set2_05_00 = true := by decide +kernel

private def set2_05_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 75 105 0 0x180000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 105 1 0x600000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 75 105 2 0x80c800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 105 3 0x23000000000000000000))
private theorem set2_05_01_ok : set2_05_01 = true := by decide +kernel

private def set2_05_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 75 105 10 0xf3000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 105 18 0x700000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 75 105 105 0x13800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 105 112 0x73e00000000000000000))
private theorem set2_05_02_ok : set2_05_02 = true := by decide +kernel

private def set2_05_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 75 112 0 0x1800000001000180000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 112 2 0x80ce00000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 75 112 3 0x23000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 112 10 0x5f3000000000000000000))
private theorem set2_05_03_ok : set2_05_03 = true := by decide +kernel

private def set2_05_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 75 112 18 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 75 112 105 0x17e00000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 75 112 112 0x73e00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 0 0 0xfffffffff3fffffffc00007ffffffffffffffff))
private theorem set2_05_04_ok : set2_05_04 = true := by decide +kernel

private def set2_05_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 0 3 0x7f8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 0 11 0x780000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 0 105 0xffe000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 0 112 0xe2e000000000000000000))
private theorem set2_05_05_ok : set2_05_05 = true := by decide +kernel

private def set2_05_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 1 0 0xc00000000000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 1 3 0x800000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 1 11 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 1 112 0x400000000000000000))
private theorem set2_05_06_ok : set2_05_06 = true := by decide +kernel

private def set2_05_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 2 0 0x3000080000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 2 3 0x4000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 2 11 0x850000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 2 18 0xc00000000000000000000))
private theorem set2_05_07_ok : set2_05_07 = true := by decide +kernel

private def set2_05_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 2 19 0x300000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 2 26 0x300000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 2 112 0x1c0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 3 0 0x100000000000000000))
private theorem set2_05_08_ok : set2_05_08 = true := by decide +kernel

private def set2_05_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 3 1 0xe00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 3 3 0x3000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 3 10 0xf000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 3 18 0xf0000000000000000000))
private theorem set2_05_09_ok : set2_05_09 = true := by decide +kernel

private def set2_05_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 3 105 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 3 112 0x11a00000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 10 2 0xc00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 10 3 0x2000000000000000000))
private theorem set2_05_10_ok : set2_05_10 = true := by decide +kernel

private def set2_05_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 10 11 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 10 18 0xe0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 10 105 0xc00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 10 112 0x10800000000000000000))
private theorem set2_05_11_ok : set2_05_11 = true := by decide +kernel

private def set2_05_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 11 0 0x100000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 11 1 0x200000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 11 3 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 11 10 0x7000000000000000000))
private theorem set2_05_12_ok : set2_05_12 = true := by decide +kernel

private def set2_05_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 11 18 0x18000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 11 105 0x1000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 11 112 0x1200000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 18 3 0x1000000000000000000))
private theorem set2_05_13_ok : set2_05_13 = true := by decide +kernel

private def set2_05_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 18 11 0x6000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 18 18 0x1c000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 18 112 0x100000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 19 1 0x300000000000000000))
private theorem set2_05_14_ok : set2_05_14 = true := by decide +kernel

private def set2_05_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 19 10 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 19 18 0x2000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 19 105 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 19 112 0x200000000000000000))
private theorem set2_05_15_ok : set2_05_15 = true := by decide +kernel

private def set2_05_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 19 113 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 19 120 0x1000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 26 2 0x300000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 26 19 0x2000000000000000000))
private theorem set2_05_16_ok : set2_05_16 = true := by decide +kernel

private def set2_05_17 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 26 26 0x2000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 26 105 0x300000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 26 113 0x200000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 26 120 0x200000000000000000))
private theorem set2_05_17_ok : set2_05_17 = true := by decide +kernel

private def set2_05_18 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 27 11 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 27 18 0x1000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 27 105 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 27 113 0x1000000000000000000))
private theorem set2_05_18_ok : set2_05_18 = true := by decide +kernel

private def set2_05_19 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 27 121 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 27 128 0x1000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 66 11 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 66 20 0x1000000000000000000))
private theorem set2_05_19_ok : set2_05_19 = true := by decide +kernel

private def set2_05_20 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 66 23 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 66 27 0x1000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 66 66 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 66 105 0x1000000000000000000))
private theorem set2_05_20_ok : set2_05_20 = true := by decide +kernel

private def set2_05_21 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 66 113 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 66 121 0x1000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 66 128 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 105 0 0x3000380000000000000000))
private theorem set2_05_21_ok : set2_05_21 = true := by decide +kernel

private def set2_05_22 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 105 1 0xc00000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 105 3 0x7000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 105 10 0x819000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 105 11 0x46000000000000000000))
private theorem set2_05_22_ok : set2_05_22 = true := by decide +kernel

private def set2_05_23 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 76 105 18 0x7e6000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 105 105 0x1000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 76 105 112 0x1d0800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 76 105 113 0x1000000000000000000))
private theorem set2_05_23_ok : set2_05_23 = true := by decide +kernel

private theorem join2_05 : ((((set2_05_00 &&
    (set2_05_01 &&
    set2_05_02)) &&
    (set2_05_03 &&
    (set2_05_04 &&
    set2_05_05))) &&
    ((set2_05_06 &&
    (set2_05_07 &&
    set2_05_08)) &&
    (set2_05_09 &&
    (set2_05_10 &&
    set2_05_11)))) &&
    (((set2_05_12 &&
    (set2_05_13 &&
    set2_05_14)) &&
    (set2_05_15 &&
    (set2_05_16 &&
    set2_05_17))) &&
    ((set2_05_18 &&
    (set2_05_19 &&
    set2_05_20)) &&
    (set2_05_21 &&
    (set2_05_22 &&
    set2_05_23))))) = true := by
  simp only [set2_05_00_ok, set2_05_01_ok, set2_05_02_ok, set2_05_03_ok, set2_05_04_ok, set2_05_05_ok, set2_05_06_ok, set2_05_07_ok, set2_05_08_ok, set2_05_09_ok, set2_05_10_ok, set2_05_11_ok, set2_05_12_ok, set2_05_13_ok, set2_05_14_ok, set2_05_15_ok, set2_05_16_ok, set2_05_17_ok, set2_05_18_ok, set2_05_19_ok, set2_05_20_ok, set2_05_21_ok, set2_05_22_ok, set2_05_23_ok, Bool.and_true]

theorem verified2_05 : sliceCheck 2 matrixRows2 group2_05 = true := by
  rw [← quickCheck_eq]
  have h := join2_05
  simp only [set2_05_00, set2_05_01, set2_05_02, set2_05_03, set2_05_04, set2_05_05, set2_05_06, set2_05_07, set2_05_08, set2_05_09, set2_05_10, set2_05_11, set2_05_12, set2_05_13, set2_05_14, set2_05_15, set2_05_16, set2_05_17, set2_05_18, set2_05_19, set2_05_20, set2_05_21, set2_05_22, set2_05_23, Bool.and_assoc] at h
  simp only [quickCheck, group2_05, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_05
