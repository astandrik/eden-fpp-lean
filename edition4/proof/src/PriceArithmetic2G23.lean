import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_23_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 86 112 11 0x7f0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 112 18 0x818000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 86 112 19 0x7e0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 112 26 0x400000000000000000000))
private theorem set2_23_00_ok : set2_23_00 = true := by decide +kernel

private def set2_23_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 86 112 27 0x1e0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 112 28 0x200000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 86 112 31 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 112 66 0x60000000000000000000))
private theorem set2_23_01_ok : set2_23_01 = true := by decide +kernel

private def set2_23_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 86 112 67 0x380000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 86 112 86 0x380000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 86 112 112 0x7fc000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 87 0 0 0xffffffffffffffffff000ffffffffffffffffff))
private theorem set2_23_02_ok : set2_23_02 = true := by decide +kernel

private def set2_23_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 87 0 2 0x803000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 87 0 3 0x7fc000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 87 0 10 0x4000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 87 0 11 0x7f8000000000000000000))
private theorem set2_23_03_ok : set2_23_03 = true := by decide +kernel

private def set2_23_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 87 0 18 0x18000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 87 0 19 0x7e0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 87 0 27 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 87 0 28 0x3c0000000000000000000))
private theorem set2_23_04_ok : set2_23_04 = true := by decide +kernel

private def set2_23_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 87 0 31 0xc0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 87 0 32 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 87 0 49 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 87 0 66 0x20000000000000000000))
private theorem set2_23_05_ok : set2_23_05 = true := by decide +kernel

private def set2_23_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 87 0 67 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 87 0 68 0x380000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 87 0 69 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 87 0 86 0x40000000000000000000))
private theorem set2_23_06_ok : set2_23_06 = true := by decide +kernel

private def set2_23_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 87 0 105 0xfff000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 87 0 112 0xe07000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 87 1 27 0x400000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 87 1 87 0x200000000000000000000))
private theorem set2_23_07_ok : set2_23_07 = true := by decide +kernel

private def set2_23_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 87 1 88 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 87 1 112 0x40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 87 2 31 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 87 2 66 0x400000000000000000000))
private theorem set2_23_08_ok : set2_23_08 = true := by decide +kernel

private def set2_23_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 87 2 69 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 87 2 86 0x80000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 87 2 87 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 87 2 88 0x100000000000000000000))
private theorem set2_23_09_ok : set2_23_09 = true := by decide +kernel

private def set2_23_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 87 2 112 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 87 3 112 0x198000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 87 10 112 0x188000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 87 11 112 0x10000000000000000000))
private theorem set2_23_10_ok : set2_23_10 = true := by decide +kernel

private def set2_23_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 87 19 112 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 87 27 112 0x10000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 87 66 112 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 87 105 31 0x200000000000000000000))
private theorem set2_23_11_ok : set2_23_11 = true := by decide +kernel

private def set2_23_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 87 105 66 0x400000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 87 105 69 0x200000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 87 105 86 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 87 105 112 0x1b8000000000000000000))
private theorem set2_23_12_ok : set2_23_12 = true := by decide +kernel

private def set2_23_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 87 112 27 0x400000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 87 112 31 0x200000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 87 112 66 0x400000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 87 112 69 0x200000000000000000000))
private theorem set2_23_13_ok : set2_23_13 = true := by decide +kernel

private def set2_23_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 87 112 86 0x380000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 87 112 112 0x1f8000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 88 0 0 0xffffffffffffffffffc01ffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 88 0 2 0x2000000000000000000))
private theorem set2_23_14_ok : set2_23_14 = true := by decide +kernel

private def set2_23_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 88 0 3 0x3fc000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 88 0 10 0xc000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 88 0 11 0x3f0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 88 0 18 0x10000000000000000000))
private theorem set2_23_15_ok : set2_23_15 = true := by decide +kernel

private def set2_23_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 88 0 19 0x3e0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 88 0 26 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 88 0 27 0x2c0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 88 0 28 0x100000000000000000000))
private theorem set2_23_16_ok : set2_23_16 = true := by decide +kernel

private def set2_23_17 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 88 0 31 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 88 0 66 0x40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 88 0 67 0x380000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 88 0 86 0x380000000000000000000))
private theorem set2_23_17_ok : set2_23_17 = true := by decide +kernel

private def set2_23_18 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 88 0 105 0x3fe000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 88 0 112 0x3ee000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 88 0 113 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 88 0 120 0x10000000000000000000))
private theorem set2_23_18_ok : set2_23_18 = true := by decide +kernel

private def set2_23_19 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 89 0 0 0xffffffffffffffffffc01ffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 89 0 2 0x6000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 89 0 3 0x3f8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 89 0 10 0x208000000000000000000))
private theorem set2_23_19_ok : set2_23_19 = true := by decide +kernel

private def set2_23_20 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 89 0 11 0x1f0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 89 0 18 0x30000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 89 0 19 0x1c0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 89 0 26 0x40000000000000000000))
private theorem set2_23_20_ok : set2_23_20 = true := by decide +kernel

private def set2_23_21 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 89 0 27 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 89 0 66 0x180000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 89 0 105 0x3fe000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 89 0 112 0x3fe000000000000000000))
private theorem set2_23_21_ok : set2_23_21 = true := by decide +kernel

private def set2_23_22 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 90 0 0 0xffffffffffffffffffe01ffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 90 0 2 0x6000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 90 0 3 0x1f8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 90 0 10 0x18000000000000000000))
private theorem set2_23_22_ok : set2_23_22 = true := by decide +kernel

private def set2_23_23 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 90 0 11 0x1e0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 90 0 18 0x120000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 90 0 19 0xc0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 90 0 26 0xc0000000000000000000))
private theorem set2_23_23_ok : set2_23_23 = true := by decide +kernel

private theorem join2_23 : ((((set2_23_00 &&
    (set2_23_01 &&
    set2_23_02)) &&
    (set2_23_03 &&
    (set2_23_04 &&
    set2_23_05))) &&
    ((set2_23_06 &&
    (set2_23_07 &&
    set2_23_08)) &&
    (set2_23_09 &&
    (set2_23_10 &&
    set2_23_11)))) &&
    (((set2_23_12 &&
    (set2_23_13 &&
    set2_23_14)) &&
    (set2_23_15 &&
    (set2_23_16 &&
    set2_23_17))) &&
    ((set2_23_18 &&
    (set2_23_19 &&
    set2_23_20)) &&
    (set2_23_21 &&
    (set2_23_22 &&
    set2_23_23))))) = true := by
  simp only [set2_23_00_ok, set2_23_01_ok, set2_23_02_ok, set2_23_03_ok, set2_23_04_ok, set2_23_05_ok, set2_23_06_ok, set2_23_07_ok, set2_23_08_ok, set2_23_09_ok, set2_23_10_ok, set2_23_11_ok, set2_23_12_ok, set2_23_13_ok, set2_23_14_ok, set2_23_15_ok, set2_23_16_ok, set2_23_17_ok, set2_23_18_ok, set2_23_19_ok, set2_23_20_ok, set2_23_21_ok, set2_23_22_ok, set2_23_23_ok, Bool.and_true]

theorem verified2_23 : sliceCheck 2 matrixRows2 group2_23 = true := by
  rw [← quickCheck_eq]
  have h := join2_23
  simp only [set2_23_00, set2_23_01, set2_23_02, set2_23_03, set2_23_04, set2_23_05, set2_23_06, set2_23_07, set2_23_08, set2_23_09, set2_23_10, set2_23_11, set2_23_12, set2_23_13, set2_23_14, set2_23_15, set2_23_16, set2_23_17, set2_23_18, set2_23_19, set2_23_20, set2_23_21, set2_23_22, set2_23_23, Bool.and_assoc] at h
  simp only [quickCheck, group2_23, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_23
