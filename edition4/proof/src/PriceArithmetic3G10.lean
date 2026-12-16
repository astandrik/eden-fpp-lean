import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_10_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 2 19 0xc60000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 2 105 0x1200400000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 2 112 0x1827000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 3 0 0x6000080000000000000000))
private theorem set3_10_00_ok : set3_10_00 = true := by decide +kernel

private def set3_10_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 3 1 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 3 2 0x100000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 3 3 0x10c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 3 10 0x1000000000000000000000))
private theorem set3_10_01_ok : set3_10_01 = true := by decide +kernel

private def set3_10_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 3 11 0x7cc000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 3 18 0x1e000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 3 19 0x380000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 3 26 0xcc0000000000000000000))
private theorem set3_10_02_ok : set3_10_02 = true := by decide +kernel

private def set3_10_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 3 27 0x320000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 3 66 0x320000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 3 105 0x60100000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 3 112 0x650300000000000000000))
private theorem set3_10_03_ok : set3_10_03 = true := by decide +kernel

private def set3_10_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 3 113 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 3 120 0x180000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 10 0 0x4000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 10 1 0x80000000000000000))
private theorem set3_10_04_ok : set3_10_04 = true := by decide +kernel

private def set3_10_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 10 2 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 10 3 0x1080000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 10 11 0x1708000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 10 18 0x1000000000000000000000))
private theorem set3_10_05_ok : set3_10_05 = true := by decide +kernel

private def set3_10_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 10 19 0x386000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 10 26 0x2000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 10 27 0xc00000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 10 28 0x280000000000000000000))
private theorem set3_10_06_ok : set3_10_06 = true := by decide +kernel

private def set3_10_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 10 31 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 10 66 0x800000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 10 67 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 10 86 0x100000000000000000000))
private theorem set3_10_07_ok : set3_10_07 = true := by decide +kernel

private def set3_10_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 10 105 0x20300000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 10 112 0x210080000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 10 113 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 11 0 0x2000000000000000000000))
private theorem set3_10_08_ok : set3_10_08 = true := by decide +kernel

private def set3_10_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 11 2 0x100000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 11 3 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 11 11 0xc4000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 11 19 0x18000000000000000000))
private theorem set3_10_09_ok : set3_10_09 = true := by decide +kernel

private def set3_10_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 11 26 0x4000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 11 27 0x78000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 11 28 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 11 31 0x280000000000000000000))
private theorem set3_10_10_ok : set3_10_10 = true := by decide +kernel

private def set3_10_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 11 66 0x458000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 11 67 0x1a0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 11 86 0x2a0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 11 105 0x40000000000000000000))
private theorem set3_10_11_ok : set3_10_11 = true := by decide +kernel

private def set3_10_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 11 112 0x440300000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 11 120 0x180000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 18 0 0x2000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 18 3 0x40000000000000000000))
private theorem set3_10_12_ok : set3_10_12 = true := by decide +kernel

private def set3_10_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 18 11 0xc0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 18 19 0x10000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 18 28 0x148000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 18 31 0x2c0000000000000000000))
private theorem set3_10_13_ok : set3_10_13 = true := by decide +kernel

private def set3_10_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 18 66 0x400000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 18 67 0x1c0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 18 86 0x2c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 18 105 0x40000000000000000000))
private theorem set3_10_14_ok : set3_10_14 = true := by decide +kernel

private def set3_10_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 18 112 0x440100000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 18 113 0x200000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 18 120 0x180200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 19 2 0x100000000000000000))
private theorem set3_10_15_ok : set3_10_15 = true := by decide +kernel

private def set3_10_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 19 11 0x4000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 19 19 0x8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 19 27 0x34000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 19 31 0x8000000000000000000))
private theorem set3_10_16_ok : set3_10_16 = true := by decide +kernel

private def set3_10_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 19 66 0x34000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 19 67 0x8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 19 86 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 26 2 0x100000000000000000))
private theorem set3_10_17_ok : set3_10_17 = true := by decide +kernel

private def set3_10_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 26 12 0x4000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 26 15 0x4000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 26 20 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 26 23 0x8000000000000000000))
private theorem set3_10_18_ok : set3_10_18 = true := by decide +kernel

private def set3_10_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 26 28 0x24000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 26 31 0x4000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 26 67 0x4000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 26 86 0x4000000000000000000))
private theorem set3_10_19_ok : set3_10_19 = true := by decide +kernel

private def set3_10_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 27 28 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 27 31 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 27 49 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 27 67 0x30000000000000000000))
private theorem set3_10_20_ok : set3_10_20 = true := by decide +kernel

private def set3_10_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 27 86 0x38000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 28 31 0x8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 28 32 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 28 67 0x8000000000000000000))
private theorem set3_10_21_ok : set3_10_21 = true := by decide +kernel

private def set3_10_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 31 32 0x18000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 31 49 0x8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 31 68 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 32 69 0x8000000000000000000))
private theorem set3_10_22_ok : set3_10_22 = true := by decide +kernel

private def set3_10_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 49 69 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 66 32 0x28000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 66 49 0x28000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 66 68 0x28000000000000000000))
private theorem set3_10_23_ok : set3_10_23 = true := by decide +kernel

private theorem join3_10 : ((((set3_10_00 &&
    (set3_10_01 &&
    set3_10_02)) &&
    (set3_10_03 &&
    (set3_10_04 &&
    set3_10_05))) &&
    ((set3_10_06 &&
    (set3_10_07 &&
    set3_10_08)) &&
    (set3_10_09 &&
    (set3_10_10 &&
    set3_10_11)))) &&
    (((set3_10_12 &&
    (set3_10_13 &&
    set3_10_14)) &&
    (set3_10_15 &&
    (set3_10_16 &&
    set3_10_17))) &&
    ((set3_10_18 &&
    (set3_10_19 &&
    set3_10_20)) &&
    (set3_10_21 &&
    (set3_10_22 &&
    set3_10_23))))) = true := by
  simp only [set3_10_00_ok, set3_10_01_ok, set3_10_02_ok, set3_10_03_ok, set3_10_04_ok, set3_10_05_ok, set3_10_06_ok, set3_10_07_ok, set3_10_08_ok, set3_10_09_ok, set3_10_10_ok, set3_10_11_ok, set3_10_12_ok, set3_10_13_ok, set3_10_14_ok, set3_10_15_ok, set3_10_16_ok, set3_10_17_ok, set3_10_18_ok, set3_10_19_ok, set3_10_20_ok, set3_10_21_ok, set3_10_22_ok, set3_10_23_ok, Bool.and_true]

theorem verified3_10 : sliceCheck 3 matrixRows3 group3_10 = true := by
  rw [← quickCheck_eq]
  have h := join3_10
  simp only [set3_10_00, set3_10_01, set3_10_02, set3_10_03, set3_10_04, set3_10_05, set3_10_06, set3_10_07, set3_10_08, set3_10_09, set3_10_10, set3_10_11, set3_10_12, set3_10_13, set3_10_14, set3_10_15, set3_10_16, set3_10_17, set3_10_18, set3_10_19, set3_10_20, set3_10_21, set3_10_22, set3_10_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_10, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_10
