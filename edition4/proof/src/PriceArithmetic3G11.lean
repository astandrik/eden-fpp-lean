import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_11_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 66 69 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 66 86 0x10000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 66 87 0x28000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 66 88 0x28000000000000000000))
private theorem set3_11_00_ok : set3_11_00 = true := by decide +kernel

private def set3_11_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 67 28 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 67 68 0x10000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 67 69 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 68 32 0x10000000000000000000))
private theorem set3_11_01_ok : set3_11_01 = true := by decide +kernel

private def set3_11_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 68 49 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 68 69 0x8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 69 33 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 69 34 0x10000000000000000000))
private theorem set3_11_02_ok : set3_11_02 = true := by decide +kernel

private def set3_11_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 69 49 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 69 70 0x8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 70 71 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 72 72 0x8000000000000000000))
private theorem set3_11_03_ok : set3_11_03 = true := by decide +kernel

private def set3_11_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 73 85 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 74 85 0x8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 85 71 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 86 28 0x10000000000000000000))
private theorem set3_11_04_ok : set3_11_04 = true := by decide +kernel

private def set3_11_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 86 49 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 86 67 0x10000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 87 32 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 87 69 0x8000000000000000000))
private theorem set3_11_05_ok : set3_11_05 = true := by decide +kernel

private def set3_11_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 88 32 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 88 69 0x8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 105 0 0x3fffffe000080000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 105 1 0x400000000000000000))
private theorem set3_11_06_ok : set3_11_06 = true := by decide +kernel

private def set3_11_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 105 2 0xa00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 105 3 0x17e4100000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 105 10 0x1003100000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 105 11 0xfdc000000000000000000))
private theorem set3_11_07_ok : set3_11_07 = true := by decide +kernel

private def set3_11_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 105 19 0xffc000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 105 26 0x804000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 105 27 0x408000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 105 28 0x3f0000000000000000000))
private theorem set3_11_08_ok : set3_11_08 = true := by decide +kernel

private def set3_11_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 105 31 0x3c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 105 33 0x30000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 105 34 0x30000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 105 49 0x10000000000000000000))
private theorem set3_11_09_ok : set3_11_09 = true := by decide +kernel

private def set3_11_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 105 50 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 105 52 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 105 66 0x400000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 105 67 0x258000000000000000000))
private theorem set3_11_10_ok : set3_11_10 = true := by decide +kernel

private def set3_11_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 105 68 0x1a0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 105 69 0x180000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 105 70 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 105 71 0x20000000000000000000))
private theorem set3_11_11_ok : set3_11_11 = true := by decide +kernel

private def set3_11_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 105 86 0x398000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 105 87 0x60000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 105 88 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 105 89 0x20000000000000000000))
private theorem set3_11_12_ok : set3_11_12 = true := by decide +kernel

private def set3_11_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 105 91 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 105 105 0x1260300000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 105 112 0x1e77100000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 105 113 0x180200000000000000000))
private theorem set3_11_13_ok : set3_11_13 = true := by decide +kernel

private def set3_11_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 105 120 0x200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 105 121 0x180000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 105 128 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 106 54 0x20000000000000000000))
private theorem set3_11_14_ok : set3_11_14 = true := by decide +kernel

private def set3_11_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 106 93 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 107 55 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 107 94 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 108 55 0x20000000000000000000))
private theorem set3_11_15_ok : set3_11_15 = true := by decide +kernel

private def set3_11_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 108 94 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 109 54 0x20000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 109 55 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 109 92 0x20000000000000000000))
private theorem set3_11_16_ok : set3_11_16 = true := by decide +kernel

private def set3_11_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 112 0 0x3fffffe000000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 112 1 0x480000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 112 2 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 112 3 0x17e7200000000000000000))
private theorem set3_11_17_ok : set3_11_17 = true := by decide +kernel

private def set3_11_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 112 10 0x1200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 112 11 0x1fde000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 112 18 0x1002000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 112 19 0xffc000000000000000000))
private theorem set3_11_18_ok : set3_11_18 = true := by decide +kernel

private def set3_11_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 112 26 0x800000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 112 27 0x404000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 112 28 0x3f8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 112 31 0x388000000000000000000))
private theorem set3_11_19_ok : set3_11_19 = true := by decide +kernel

private def set3_11_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 112 32 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 112 49 0x50000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 112 66 0x404000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 112 67 0x240000000000000000000))
private theorem set3_11_20_ok : set3_11_20 = true := by decide +kernel

private def set3_11_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 112 68 0x1a0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 112 69 0x180000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 112 86 0x398000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 112 87 0x60000000000000000000))
private theorem set3_11_21_ok : set3_11_21 = true := by decide +kernel

private def set3_11_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 112 89 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 112 90 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 112 105 0x1261200000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 112 112 0x1e3f080000000000000000))
private theorem set3_11_22_ok : set3_11_22 = true := by decide +kernel

private def set3_11_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 80 112 113 0x1c0300000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 112 120 0x40300000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 80 112 121 0x180000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 80 112 128 0x180000000000000000000))
private theorem set3_11_23_ok : set3_11_23 = true := by decide +kernel

private theorem join3_11 : ((((set3_11_00 &&
    (set3_11_01 &&
    set3_11_02)) &&
    (set3_11_03 &&
    (set3_11_04 &&
    set3_11_05))) &&
    ((set3_11_06 &&
    (set3_11_07 &&
    set3_11_08)) &&
    (set3_11_09 &&
    (set3_11_10 &&
    set3_11_11)))) &&
    (((set3_11_12 &&
    (set3_11_13 &&
    set3_11_14)) &&
    (set3_11_15 &&
    (set3_11_16 &&
    set3_11_17))) &&
    ((set3_11_18 &&
    (set3_11_19 &&
    set3_11_20)) &&
    (set3_11_21 &&
    (set3_11_22 &&
    set3_11_23))))) = true := by
  simp only [set3_11_00_ok, set3_11_01_ok, set3_11_02_ok, set3_11_03_ok, set3_11_04_ok, set3_11_05_ok, set3_11_06_ok, set3_11_07_ok, set3_11_08_ok, set3_11_09_ok, set3_11_10_ok, set3_11_11_ok, set3_11_12_ok, set3_11_13_ok, set3_11_14_ok, set3_11_15_ok, set3_11_16_ok, set3_11_17_ok, set3_11_18_ok, set3_11_19_ok, set3_11_20_ok, set3_11_21_ok, set3_11_22_ok, set3_11_23_ok, Bool.and_true]

theorem verified3_11 : sliceCheck 3 matrixRows3 group3_11 = true := by
  rw [← quickCheck_eq]
  have h := join3_11
  simp only [set3_11_00, set3_11_01, set3_11_02, set3_11_03, set3_11_04, set3_11_05, set3_11_06, set3_11_07, set3_11_08, set3_11_09, set3_11_10, set3_11_11, set3_11_12, set3_11_13, set3_11_14, set3_11_15, set3_11_16, set3_11_17, set3_11_18, set3_11_19, set3_11_20, set3_11_21, set3_11_22, set3_11_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_11, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_11
