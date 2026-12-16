import PriceWindow
import PriceData1
import PricePlan1

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set1_08_00 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 76 3 112 0x181300000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 10 0 0x80000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 76 10 1 0x1000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 10 3 0x2000000000000000000))
private theorem set1_08_00_ok : set1_08_00 = true := by decide +kernel

private def set1_08_01 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 76 10 11 0xa000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 10 18 0x800000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 76 10 19 0x20000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 10 26 0x220000000000000000000))
private theorem set1_08_01_ok : set1_08_01 = true := by decide +kernel

private def set1_08_02 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 76 10 112 0x180100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 11 1 0x300000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 76 11 10 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 11 11 0x4000000000000000000))
private theorem set1_08_02_ok : set1_08_02 = true := by decide +kernel

private def set1_08_03 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 76 11 18 0x1e000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 11 105 0x1000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 76 11 112 0x1200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 18 1 0x200000000000000000))
private theorem set1_08_03_ok : set1_08_03 = true := by decide +kernel

private def set1_08_04 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 76 18 2 0x100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 18 11 0x5000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 76 18 19 0x1e000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 18 26 0x10000000000000000000))
private theorem set1_08_04_ok : set1_08_04 = true := by decide +kernel

private def set1_08_05 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 76 18 27 0x8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 18 66 0x8000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 76 18 105 0x100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 18 113 0x1200000000000000000))
private theorem set1_08_05_ok : set1_08_05 = true := by decide +kernel

private def set1_08_06 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 76 18 120 0x1200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 19 18 0x1000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 76 19 26 0x6000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 19 105 0x1000000000000000000))
private theorem set1_08_06_ok : set1_08_06 = true := by decide +kernel

private def set1_08_07 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 76 26 18 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 26 27 0x6000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 76 26 66 0x4000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 26 105 0x1000000000000000000))
private theorem set1_08_07_ok : set1_08_07 = true := by decide +kernel

private def set1_08_08 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 76 27 66 0x2000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 66 66 0x2000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 76 105 0 0xf000080000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 105 1 0x700000000000000000))
private theorem set1_08_08_ok : set1_08_08 = true := by decide +kernel

private def set1_08_09 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 76 105 2 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 105 3 0x42000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 76 105 10 0x8fe000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 105 11 0x100000000000000000000))
private theorem set1_08_09_ok : set1_08_09 = true := by decide +kernel

private def set1_08_10 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 76 105 18 0x700000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 105 105 0x1000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 76 105 112 0x7d1300000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 112 0 0xfffffff000080000000000000000))
private theorem set1_08_10_ok : set1_08_10 = true := by decide +kernel

private def set1_08_11 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 76 112 1 0x600000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 112 2 0x1900000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 76 112 3 0xe6000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 112 10 0x3a000000000000000000))
private theorem set1_08_11_ok : set1_08_11 = true := by decide +kernel

private def set1_08_12 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 76 112 11 0xfc4000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 112 18 0xfc4000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 76 112 105 0x1100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 76 112 112 0x7f1300000000000000000))
private theorem set1_08_12_ok : set1_08_12 = true := by decide +kernel

private def set1_08_13 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 77 0 0 0xffffffffffe000000000007ffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 77 0 2 0x800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 77 0 3 0x80a000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 0 105 0xf9f800000000000000000))
private theorem set1_08_13_ok : set1_08_13 = true := by decide +kernel

private def set1_08_14 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 77 0 112 0xec00000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 1 0 0x80000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 77 1 1 0x600000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 1 3 0x15000000000000000000))
private theorem set1_08_14_ok : set1_08_14 = true := by decide +kernel

private def set1_08_15 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 77 1 112 0x100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 2 0 0x1ffffffc000000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 77 2 3 0x7a0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 2 10 0x1000000000000000000))
private theorem set1_08_15_ok : set1_08_15 = true := by decide +kernel

private def set1_08_16 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 77 2 11 0xf32000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 2 19 0x400000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 77 2 105 0x1060000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 2 112 0x1a20200000000000000000))
private theorem set1_08_16_ok : set1_08_16 = true := by decide +kernel

private def set1_08_17 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 77 3 0 0x2000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 3 1 0x100000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 77 3 2 0x1000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 3 3 0x40000000000000000000))
private theorem set1_08_17_ok : set1_08_17 = true := by decide +kernel

private def set1_08_18 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 77 3 10 0x8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 3 11 0xc4000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 77 3 18 0x8f6000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 3 19 0x300000000000000000000))
private theorem set1_08_18_ok : set1_08_18 = true := by decide +kernel

private def set1_08_19 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 77 3 26 0x700000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 3 112 0x4d1000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 77 3 113 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 3 120 0x100000000000000000000))
private theorem set1_08_19_ok : set1_08_19 = true := by decide +kernel

private def set1_08_20 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 77 10 0 0x2000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 10 2 0x100000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 77 10 3 0x1040000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 10 10 0x1000000000000000000000))
private theorem set1_08_20_ok : set1_08_20 = true := by decide +kernel

private def set1_08_21 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 77 10 11 0xcc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 10 19 0xbe0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 77 10 26 0xc80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 10 27 0x300000000000000000000))
private theorem set1_08_21_ok : set1_08_21 = true := by decide +kernel

private def set1_08_22 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 77 10 66 0x300000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 10 105 0x100000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 77 10 112 0x450000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 10 113 0x101000000000000000000))
private theorem set1_08_22_ok : set1_08_22 = true := by decide +kernel

private def set1_08_23 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 77 10 120 0x101000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 11 18 0x1e000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 77 11 26 0x60000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 11 112 0x80000000000000000000))
private theorem set1_08_23_ok : set1_08_23 = true := by decide +kernel

private theorem join1_08 : ((((set1_08_00 &&
    (set1_08_01 &&
    set1_08_02)) &&
    (set1_08_03 &&
    (set1_08_04 &&
    set1_08_05))) &&
    ((set1_08_06 &&
    (set1_08_07 &&
    set1_08_08)) &&
    (set1_08_09 &&
    (set1_08_10 &&
    set1_08_11)))) &&
    (((set1_08_12 &&
    (set1_08_13 &&
    set1_08_14)) &&
    (set1_08_15 &&
    (set1_08_16 &&
    set1_08_17))) &&
    ((set1_08_18 &&
    (set1_08_19 &&
    set1_08_20)) &&
    (set1_08_21 &&
    (set1_08_22 &&
    set1_08_23))))) = true := by
  simp only [set1_08_00_ok, set1_08_01_ok, set1_08_02_ok, set1_08_03_ok, set1_08_04_ok, set1_08_05_ok, set1_08_06_ok, set1_08_07_ok, set1_08_08_ok, set1_08_09_ok, set1_08_10_ok, set1_08_11_ok, set1_08_12_ok, set1_08_13_ok, set1_08_14_ok, set1_08_15_ok, set1_08_16_ok, set1_08_17_ok, set1_08_18_ok, set1_08_19_ok, set1_08_20_ok, set1_08_21_ok, set1_08_22_ok, set1_08_23_ok, Bool.and_true]

theorem verified1_08 : sliceCheck 1 matrixRows1 group1_08 = true := by
  rw [← quickCheck_eq]
  have h := join1_08
  simp only [set1_08_00, set1_08_01, set1_08_02, set1_08_03, set1_08_04, set1_08_05, set1_08_06, set1_08_07, set1_08_08, set1_08_09, set1_08_10, set1_08_11, set1_08_12, set1_08_13, set1_08_14, set1_08_15, set1_08_16, set1_08_17, set1_08_18, set1_08_19, set1_08_20, set1_08_21, set1_08_22, set1_08_23, Bool.and_assoc] at h
  simp only [quickCheck, group1_08, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified1_08
