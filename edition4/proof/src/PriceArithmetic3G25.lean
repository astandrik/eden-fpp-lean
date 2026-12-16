import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_25_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 87 18 69 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 18 87 0x400000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 87 18 88 0x400000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 18 112 0x60000000000000000000))
private theorem set3_25_00_ok : set3_25_00 = true := by decide +kernel

private def set3_25_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 87 18 113 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 18 120 0x80000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 87 19 112 0x218000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 26 112 0x8000000000000000000))
private theorem set3_25_01_ok : set3_25_01 = true := by decide +kernel

private def set3_25_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 87 27 112 0x210000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 66 112 0x210000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 87 105 3 0x3f0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 105 11 0x7f0000000000000000000))
private theorem set3_25_02_ok : set3_25_02 = true := by decide +kernel

private def set3_25_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 87 105 18 0x808000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 105 19 0x7e0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 87 105 26 0x410000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 105 27 0xe0000000000000000000))
private theorem set3_25_03_ok : set3_25_03 = true := by decide +kernel

private def set3_25_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 87 105 28 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 105 31 0x300000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 87 105 66 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 105 67 0x3c0000000000000000000))
private theorem set3_25_04_ok : set3_25_04 = true := by decide +kernel

private def set3_25_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 87 105 86 0x3c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 105 112 0x7ec000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 87 105 113 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 105 120 0x10000000000000000000))
private theorem set3_25_05_ok : set3_25_05 = true := by decide +kernel

private def set3_25_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 87 112 3 0x3f0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 112 11 0x7f0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 87 112 18 0x818000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 112 19 0x7e0000000000000000000))
private theorem set3_25_06_ok : set3_25_06 = true := by decide +kernel

private def set3_25_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 87 112 26 0x400000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 112 27 0xe0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 87 112 28 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 112 31 0x300000000000000000000))
private theorem set3_25_07_ok : set3_25_07 = true := by decide +kernel

private def set3_25_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 87 112 66 0x60000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 112 67 0x380000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 87 112 86 0x380000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 112 112 0x7ec000000000000000000))
private theorem set3_25_08_ok : set3_25_08 = true := by decide +kernel

private def set3_25_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 87 112 113 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 87 112 120 0x10000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 88 0 0 0xffffffffffffffffff000ffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 88 0 2 0x803000000000000000000))
private theorem set3_25_09_ok : set3_25_09 = true := by decide +kernel

private def set3_25_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 88 0 3 0x7fc000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 0 10 0x4000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 88 0 11 0x7d8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 0 18 0x8000000000000000000))
private theorem set3_25_10_ok : set3_25_10 = true := by decide +kernel

private def set3_25_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 88 0 19 0x6b0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 0 26 0x10000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 88 0 27 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 0 28 0x3c0000000000000000000))
private theorem set3_25_11_ok : set3_25_11 = true := by decide +kernel

private def set3_25_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 88 0 31 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 0 32 0x100000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 88 0 66 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 0 68 0x380000000000000000000))
private theorem set3_25_12_ok : set3_25_12 = true := by decide +kernel

private def set3_25_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 88 0 69 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 0 86 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 88 0 105 0xfff000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 0 112 0xe07000000000000000000))
private theorem set3_25_13_ok : set3_25_13 = true := by decide +kernel

private def set3_25_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 88 1 11 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 1 19 0x100000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 88 1 31 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 1 67 0x40000000000000000000))
private theorem set3_25_14_ok : set3_25_14 = true := by decide +kernel

private def set3_25_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 88 1 69 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 2 19 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 88 2 27 0x400000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 2 32 0x200000000000000000000))
private theorem set3_25_15_ok : set3_25_15 = true := by decide +kernel

private def set3_25_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 88 2 49 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 2 66 0x400000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 88 2 69 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 2 86 0x80000000000000000000))
private theorem set3_25_16_ok : set3_25_16 = true := by decide +kernel

private def set3_25_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 88 2 87 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 2 88 0x300000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 88 2 112 0x60000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 3 112 0x188000000000000000000))
private theorem set3_25_17_ok : set3_25_17 = true := by decide +kernel

private def set3_25_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 88 3 113 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 3 120 0x10000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 88 10 112 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 10 113 0x100000000000000000000))
private theorem set3_25_18_ok : set3_25_18 = true := by decide +kernel

private def set3_25_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 88 10 120 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 11 112 0x18000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 88 18 112 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 19 112 0x10000000000000000000))
private theorem set3_25_19_ok : set3_25_19 = true := by decide +kernel

private def set3_25_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 88 27 112 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 66 113 0x10000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 88 66 120 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 105 19 0x40000000000000000000))
private theorem set3_25_20_ok : set3_25_20 = true := by decide +kernel

private def set3_25_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 88 105 27 0x400000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 105 31 0x200000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 88 105 49 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 105 66 0x400000000000000000000))
private theorem set3_25_21_ok : set3_25_21 = true := by decide +kernel

private def set3_25_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 88 105 69 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 105 86 0x380000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 88 105 112 0x1f8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 112 11 0x20000000000000000000))
private theorem set3_25_22_ok : set3_25_22 = true := by decide +kernel

private def set3_25_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 88 112 19 0x140000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 112 27 0x400000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 88 112 31 0x280000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 112 49 0x100000000000000000000))
private theorem set3_25_23_ok : set3_25_23 = true := by decide +kernel

private theorem join3_25 : ((((set3_25_00 &&
    (set3_25_01 &&
    set3_25_02)) &&
    (set3_25_03 &&
    (set3_25_04 &&
    set3_25_05))) &&
    ((set3_25_06 &&
    (set3_25_07 &&
    set3_25_08)) &&
    (set3_25_09 &&
    (set3_25_10 &&
    set3_25_11)))) &&
    (((set3_25_12 &&
    (set3_25_13 &&
    set3_25_14)) &&
    (set3_25_15 &&
    (set3_25_16 &&
    set3_25_17))) &&
    ((set3_25_18 &&
    (set3_25_19 &&
    set3_25_20)) &&
    (set3_25_21 &&
    (set3_25_22 &&
    set3_25_23))))) = true := by
  simp only [set3_25_00_ok, set3_25_01_ok, set3_25_02_ok, set3_25_03_ok, set3_25_04_ok, set3_25_05_ok, set3_25_06_ok, set3_25_07_ok, set3_25_08_ok, set3_25_09_ok, set3_25_10_ok, set3_25_11_ok, set3_25_12_ok, set3_25_13_ok, set3_25_14_ok, set3_25_15_ok, set3_25_16_ok, set3_25_17_ok, set3_25_18_ok, set3_25_19_ok, set3_25_20_ok, set3_25_21_ok, set3_25_22_ok, set3_25_23_ok, Bool.and_true]

theorem verified3_25 : sliceCheck 3 matrixRows3 group3_25 = true := by
  rw [← quickCheck_eq]
  have h := join3_25
  simp only [set3_25_00, set3_25_01, set3_25_02, set3_25_03, set3_25_04, set3_25_05, set3_25_06, set3_25_07, set3_25_08, set3_25_09, set3_25_10, set3_25_11, set3_25_12, set3_25_13, set3_25_14, set3_25_15, set3_25_16, set3_25_17, set3_25_18, set3_25_19, set3_25_20, set3_25_21, set3_25_22, set3_25_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_25, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_25
