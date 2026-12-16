import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_13_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 18 0 0x2000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 18 3 0x80000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 18 11 0x140000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 18 18 0x1000000000000000000000))
private theorem set3_13_00_ok : set3_13_00 = true := by decide +kernel

private def set3_13_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 18 19 0x390000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 18 27 0xc04000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 18 28 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 18 32 0x300000000000000000000))
private theorem set3_13_01_ok : set3_13_01 = true := by decide +kernel

private def set3_13_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 18 49 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 18 66 0x804000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 18 67 0x600000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 18 68 0x180000000000000000000))
private theorem set3_13_02_ok : set3_13_02 = true := by decide +kernel

private def set3_13_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 18 69 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 18 86 0x400000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 18 87 0x380000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 18 88 0x380000000000000000000))
private theorem set3_13_03_ok : set3_13_03 = true := by decide +kernel

private def set3_13_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 19 3 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 19 11 0x80000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 19 27 0x18000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 19 28 0x120000000000000000000))
private theorem set3_13_04_ok : set3_13_04 = true := by decide +kernel

private def set3_13_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 19 31 0xc0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 19 32 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 19 49 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 19 66 0x18000000000000000000))
private theorem set3_13_05_ok : set3_13_05 = true := by decide +kernel

private def set3_13_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 19 67 0x60000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 19 69 0x80000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 19 86 0x60000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 19 105 0x40000000000000000000))
private theorem set3_13_06_ok : set3_13_06 = true := by decide +kernel

private def set3_13_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 19 112 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 19 120 0x80000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 19 121 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 19 128 0x100000000000000000000))
private theorem set3_13_07_ok : set3_13_07 = true := by decide +kernel

private def set3_13_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 26 11 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 26 28 0x128000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 26 31 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 26 68 0x40000000000000000000))
private theorem set3_13_08_ok : set3_13_08 = true := by decide +kernel

private def set3_13_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 26 69 0xc0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 26 86 0x18000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 26 87 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 26 113 0x40000000000000000000))
private theorem set3_13_09_ok : set3_13_09 = true := by decide +kernel

private def set3_13_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 26 120 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 26 121 0x100000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 26 128 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 27 3 0x40000000000000000000))
private theorem set3_13_10_ok : set3_13_10 = true := by decide +kernel

private def set3_13_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 27 28 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 27 31 0xc0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 27 88 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 27 105 0x40000000000000000000))
private theorem set3_13_11_ok : set3_13_11 = true := by decide +kernel

private def set3_13_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 27 120 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 28 31 0x30000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 28 67 0x38000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 28 86 0x20000000000000000000))
private theorem set3_13_12_ok : set3_13_12 = true := by decide +kernel

private def set3_13_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 31 32 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 31 49 0x30000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 31 67 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 31 68 0x28000000000000000000))
private theorem set3_13_13_ok : set3_13_13 = true := by decide +kernel

private def set3_13_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 31 69 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 31 87 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 32 33 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 32 34 0x10000000000000000000))
private theorem set3_13_14_ok : set3_13_14 = true := by decide +kernel

private def set3_13_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 32 70 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 32 71 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 32 89 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 32 90 0x20000000000000000000))
private theorem set3_13_15_ok : set3_13_15 = true := by decide +kernel

private def set3_13_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 49 32 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 49 69 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 49 88 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 66 3 0x40000000000000000000))
private theorem set3_13_16_ok : set3_13_16 = true := by decide +kernel

private def set3_13_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 66 28 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 66 31 0x80000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 66 32 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 66 49 0x40000000000000000000))
private theorem set3_13_17_ok : set3_13_17 = true := by decide +kernel

private def set3_13_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 66 105 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 66 121 0x80000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 66 128 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 67 49 0x10000000000000000000))
private theorem set3_13_18_ok : set3_13_18 = true := by decide +kernel

private def set3_13_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 67 68 0x28000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 67 69 0x8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 67 87 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 67 88 0x40000000000000000000))
private theorem set3_13_19_ok : set3_13_19 = true := by decide +kernel

private def set3_13_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 68 32 0x30000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 68 49 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 68 67 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 68 69 0x20000000000000000000))
private theorem set3_13_20_ok : set3_13_20 = true := by decide +kernel

private def set3_13_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 68 88 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 69 33 0x30000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 69 34 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 69 50 0x20000000000000000000))
private theorem set3_13_21_ok : set3_13_21 = true := by decide +kernel

private def set3_13_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 69 68 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 69 69 0x10000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 69 71 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 69 89 0x20000000000000000000))
private theorem set3_13_22_ok : set3_13_22 = true := by decide +kernel

private def set3_13_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 81 70 34 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 70 51 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 81 70 70 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 81 70 90 0x20000000000000000000))
private theorem set3_13_23_ok : set3_13_23 = true := by decide +kernel

private theorem join3_13 : ((((set3_13_00 &&
    (set3_13_01 &&
    set3_13_02)) &&
    (set3_13_03 &&
    (set3_13_04 &&
    set3_13_05))) &&
    ((set3_13_06 &&
    (set3_13_07 &&
    set3_13_08)) &&
    (set3_13_09 &&
    (set3_13_10 &&
    set3_13_11)))) &&
    (((set3_13_12 &&
    (set3_13_13 &&
    set3_13_14)) &&
    (set3_13_15 &&
    (set3_13_16 &&
    set3_13_17))) &&
    ((set3_13_18 &&
    (set3_13_19 &&
    set3_13_20)) &&
    (set3_13_21 &&
    (set3_13_22 &&
    set3_13_23))))) = true := by
  simp only [set3_13_00_ok, set3_13_01_ok, set3_13_02_ok, set3_13_03_ok, set3_13_04_ok, set3_13_05_ok, set3_13_06_ok, set3_13_07_ok, set3_13_08_ok, set3_13_09_ok, set3_13_10_ok, set3_13_11_ok, set3_13_12_ok, set3_13_13_ok, set3_13_14_ok, set3_13_15_ok, set3_13_16_ok, set3_13_17_ok, set3_13_18_ok, set3_13_19_ok, set3_13_20_ok, set3_13_21_ok, set3_13_22_ok, set3_13_23_ok, Bool.and_true]

theorem verified3_13 : sliceCheck 3 matrixRows3 group3_13 = true := by
  rw [← quickCheck_eq]
  have h := join3_13
  simp only [set3_13_00, set3_13_01, set3_13_02, set3_13_03, set3_13_04, set3_13_05, set3_13_06, set3_13_07, set3_13_08, set3_13_09, set3_13_10, set3_13_11, set3_13_12, set3_13_13, set3_13_14, set3_13_15, set3_13_16, set3_13_17, set3_13_18, set3_13_19, set3_13_20, set3_13_21, set3_13_22, set3_13_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_13, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_13
