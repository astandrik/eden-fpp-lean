import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_11_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 11 67 0x2a0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 11 68 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 11 69 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 11 86 0x3a0000000000000000000))
private theorem set2_11_00_ok : set2_11_00 = true := by decide +kernel

private def set2_11_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 11 105 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 11 112 0x40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 11 120 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 11 121 0x100000000000000000000))
private theorem set2_11_01_ok : set2_11_01 = true := by decide +kernel

private def set2_11_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 11 128 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 18 0 0x2000000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 18 3 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 18 11 0x140000000000000000000))
private theorem set2_11_02_ok : set2_11_02 = true := by decide +kernel

private def set2_11_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 18 18 0x1000000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 18 19 0x390000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 18 27 0xc04000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 18 28 0x40000000000000000000))
private theorem set2_11_03_ok : set2_11_03 = true := by decide +kernel

private def set2_11_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 18 32 0x200000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 18 49 0x200000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 18 66 0x804000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 18 67 0x600000000000000000000))
private theorem set2_11_04_ok : set2_11_04 = true := by decide +kernel

private def set2_11_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 18 68 0x180000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 18 69 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 18 86 0x400000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 18 87 0x380000000000000000000))
private theorem set2_11_05_ok : set2_11_05 = true := by decide +kernel

private def set2_11_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 18 88 0x380000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 19 3 0x40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 19 11 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 19 27 0x18000000000000000000))
private theorem set2_11_06_ok : set2_11_06 = true := by decide +kernel

private def set2_11_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 19 28 0x120000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 19 31 0x1c0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 19 32 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 19 49 0x20000000000000000000))
private theorem set2_11_07_ok : set2_11_07 = true := by decide +kernel

private def set2_11_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 19 66 0x18000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 19 67 0x60000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 19 69 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 19 86 0x60000000000000000000))
private theorem set2_11_08_ok : set2_11_08 = true := by decide +kernel

private def set2_11_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 19 105 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 19 112 0x40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 19 120 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 19 121 0x100000000000000000000))
private theorem set2_11_09_ok : set2_11_09 = true := by decide +kernel

private def set2_11_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 19 128 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 26 11 0x80000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 26 28 0x138000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 26 31 0x108000000000000000000))
private theorem set2_11_10_ok : set2_11_10 = true := by decide +kernel

private def set2_11_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 26 69 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 26 86 0x18000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 26 87 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 26 113 0x40000000000000000000))
private theorem set2_11_11_ok : set2_11_11 = true := by decide +kernel

private def set2_11_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 26 120 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 26 121 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 26 128 0x100000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 27 3 0x40000000000000000000))
private theorem set2_11_12_ok : set2_11_12 = true := by decide +kernel

private def set2_11_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 27 31 0xc0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 27 67 0x50000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 27 88 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 27 105 0x40000000000000000000))
private theorem set2_11_13_ok : set2_11_13 = true := by decide +kernel

private def set2_11_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 27 120 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 28 31 0x30000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 28 67 0x28000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 28 86 0x20000000000000000000))
private theorem set2_11_14_ok : set2_11_14 = true := by decide +kernel

private def set2_11_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 31 32 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 31 49 0x30000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 31 68 0x28000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 31 69 0x28000000000000000000))
private theorem set2_11_15_ok : set2_11_15 = true := by decide +kernel

private def set2_11_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 31 87 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 32 33 0x10000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 32 34 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 32 88 0x20000000000000000000))
private theorem set2_11_16_ok : set2_11_16 = true := by decide +kernel

private def set2_11_17 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 49 32 0x10000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 49 88 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 66 3 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 66 31 0x80000000000000000000))
private theorem set2_11_17_ok : set2_11_17 = true := by decide +kernel

private def set2_11_18 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 66 32 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 66 49 0x40000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 66 67 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 66 88 0x40000000000000000000))
private theorem set2_11_18_ok : set2_11_18 = true := by decide +kernel

private def set2_11_19 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 66 105 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 66 121 0x80000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 66 128 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 67 49 0x10000000000000000000))
private theorem set2_11_19_ok : set2_11_19 = true := by decide +kernel

private def set2_11_20 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 67 68 0x28000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 67 69 0x8000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 67 87 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 68 32 0x30000000000000000000))
private theorem set2_11_20_ok : set2_11_20 = true := by decide +kernel

private def set2_11_21 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 68 49 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 68 67 0x10000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 68 69 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 68 88 0x20000000000000000000))
private theorem set2_11_21_ok : set2_11_21 = true := by decide +kernel

private def set2_11_22 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 69 33 0x30000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 69 34 0x30000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 69 50 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 69 67 0x10000000000000000000))
private theorem set2_11_22_ok : set2_11_22 = true := by decide +kernel

private def set2_11_23 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 80 69 70 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 69 71 0x20000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 80 69 89 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 80 70 51 0x20000000000000000000))
private theorem set2_11_23_ok : set2_11_23 = true := by decide +kernel

private theorem join2_11 : ((((set2_11_00 &&
    (set2_11_01 &&
    set2_11_02)) &&
    (set2_11_03 &&
    (set2_11_04 &&
    set2_11_05))) &&
    ((set2_11_06 &&
    (set2_11_07 &&
    set2_11_08)) &&
    (set2_11_09 &&
    (set2_11_10 &&
    set2_11_11)))) &&
    (((set2_11_12 &&
    (set2_11_13 &&
    set2_11_14)) &&
    (set2_11_15 &&
    (set2_11_16 &&
    set2_11_17))) &&
    ((set2_11_18 &&
    (set2_11_19 &&
    set2_11_20)) &&
    (set2_11_21 &&
    (set2_11_22 &&
    set2_11_23))))) = true := by
  simp only [set2_11_00_ok, set2_11_01_ok, set2_11_02_ok, set2_11_03_ok, set2_11_04_ok, set2_11_05_ok, set2_11_06_ok, set2_11_07_ok, set2_11_08_ok, set2_11_09_ok, set2_11_10_ok, set2_11_11_ok, set2_11_12_ok, set2_11_13_ok, set2_11_14_ok, set2_11_15_ok, set2_11_16_ok, set2_11_17_ok, set2_11_18_ok, set2_11_19_ok, set2_11_20_ok, set2_11_21_ok, set2_11_22_ok, set2_11_23_ok, Bool.and_true]

theorem verified2_11 : sliceCheck 2 matrixRows2 group2_11 = true := by
  rw [← quickCheck_eq]
  have h := join2_11
  simp only [set2_11_00, set2_11_01, set2_11_02, set2_11_03, set2_11_04, set2_11_05, set2_11_06, set2_11_07, set2_11_08, set2_11_09, set2_11_10, set2_11_11, set2_11_12, set2_11_13, set2_11_14, set2_11_15, set2_11_16, set2_11_17, set2_11_18, set2_11_19, set2_11_20, set2_11_21, set2_11_22, set2_11_23, Bool.and_assoc] at h
  simp only [quickCheck, group2_11, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_11
