import PriceWindow
import PriceData1
import PricePlan1

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set1_09_00 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 77 18 19 0x1e000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 18 26 0x42000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 77 18 112 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 19 26 0x3c000000000000000000))
private theorem set1_09_00_ok : set1_09_00 = true := by decide +kernel

private def set1_09_01 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 77 26 26 0x20000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 26 27 0x4000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 77 26 28 0x18000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 26 31 0x18000000000000000000))
private theorem set1_09_01_ok : set1_09_01 = true := by decide +kernel

private def set1_09_02 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 77 26 66 0x14000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 26 86 0x8000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 77 27 67 0x8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 66 67 0x8000000000000000000))
private theorem set1_09_02_ok : set1_09_02 = true := by decide +kernel

private def set1_09_03 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 77 105 0 0x1ffffffe000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 105 1 0x100000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 77 105 2 0x1000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 105 3 0x7e0000000000000000000))
private theorem set1_09_03_ok : set1_09_03 = true := by decide +kernel

private def set1_09_04 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 77 105 10 0x3f000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 105 11 0xfc0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 77 105 18 0x8c0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 105 19 0x700000000000000000000))
private theorem set1_09_04_ok : set1_09_04 = true := by decide +kernel

private def set1_09_05 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 77 105 26 0x700000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 105 105 0x1060000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 77 105 112 0x1ef1200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 105 113 0x100000000000000000000))
private theorem set1_09_05_ok : set1_09_05 = true := by decide +kernel

private def set1_09_06 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 77 105 120 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 112 0 0x1ffffffe000080000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 77 112 1 0x700000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 112 2 0x5000000000000000000))
private theorem set1_09_06_ok : set1_09_06 = true := by decide +kernel

private def set1_09_07 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 77 112 3 0x17f0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 112 10 0x103a000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 77 112 11 0xfc0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 112 18 0x8c0000000000000000000))
private theorem set1_09_07_ok : set1_09_07 = true := by decide +kernel

private def set1_09_08 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 77 112 19 0x700000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 112 26 0x700000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 77 112 105 0x1060000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 112 112 0x1ef1300000000000000000))
private theorem set1_09_08_ok : set1_09_08 = true := by decide +kernel

private def set1_09_09 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 77 112 113 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 77 112 120 0x100000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 0 0 0xfffffffffffc00000000007ffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 78 0 3 0x81a000000000000000000))
private theorem set1_09_09_ok : set1_09_09 = true := by decide +kernel

private def set1_09_10 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 0 11 0x20000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 0 105 0xd1f800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 0 112 0xc00000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 1 3 0x5000000000000000000))
private theorem set1_09_10_ok : set1_09_10 = true := by decide +kernel

private def set1_09_11 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 1 105 0x80000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 1 112 0x8000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 2 0 0x3fffff8000080000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 2 1 0x600000000000000000))
private theorem set1_09_11_ok : set1_09_11 = true := by decide +kernel

private def set1_09_12 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 2 2 0x900000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 2 3 0x720000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 2 10 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 2 11 0x816000000000000000000))
private theorem set1_09_12_ok : set1_09_12 = true := by decide +kernel

private def set1_09_13 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 2 18 0x2000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 2 19 0x400000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 2 105 0x1200100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 2 112 0x1827300000000000000000))
private theorem set1_09_13_ok : set1_09_13 = true := by decide +kernel

private def set1_09_14 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 3 0 0x6000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 3 3 0x10c0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 3 10 0x1008000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 3 11 0x7c0000000000000000000))
private theorem set1_09_14_ok : set1_09_14 = true := by decide +kernel

private def set1_09_15 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 3 18 0x854000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 3 19 0x3a0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 3 26 0x4a0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 3 27 0x300000000000000000000))
private theorem set1_09_15_ok : set1_09_15 = true := by decide +kernel

private def set1_09_16 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 3 66 0x300000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 3 105 0x60000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 3 112 0x650000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 3 113 0x180000000000000000000))
private theorem set1_09_16_ok : set1_09_16 = true := by decide +kernel

private def set1_09_17 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 3 120 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 10 0 0x4000000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 10 3 0x1080000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 10 11 0x1748000000000000000000))
private theorem set1_09_17_ok : set1_09_17 = true := by decide +kernel

private def set1_09_18 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 10 18 0x1000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 10 19 0xbec000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 10 27 0xc00000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 10 66 0x800000000000000000000))
private theorem set1_09_18_ok : set1_09_18 = true := by decide +kernel

private def set1_09_19 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 10 67 0x200000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 10 86 0x200000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 10 105 0x60000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 10 112 0x210000000000000000000))
private theorem set1_09_19_ok : set1_09_19 = true := by decide +kernel

private def set1_09_20 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 10 113 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 11 0 0x2000000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 11 3 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 11 11 0x80000000000000000000))
private theorem set1_09_20_ok : set1_09_20 = true := by decide +kernel

private def set1_09_21 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 11 18 0x10000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 11 26 0x6c000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 11 27 0x380000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 11 66 0x580000000000000000000))
private theorem set1_09_21_ok : set1_09_21 = true := by decide +kernel

private def set1_09_22 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 11 112 0x440000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 11 113 0x80000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 11 120 0x180000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 18 0 0x2000000000000000000000))
private theorem set1_09_22_ok : set1_09_22 = true := by decide +kernel

private def set1_09_23 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 78 18 3 0x40000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 18 11 0x80000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 78 18 19 0x10000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 78 18 27 0x3cc000000000000000000))
private theorem set1_09_23_ok : set1_09_23 = true := by decide +kernel

private theorem join1_09 : ((((set1_09_00 &&
    (set1_09_01 &&
    set1_09_02)) &&
    (set1_09_03 &&
    (set1_09_04 &&
    set1_09_05))) &&
    ((set1_09_06 &&
    (set1_09_07 &&
    set1_09_08)) &&
    (set1_09_09 &&
    (set1_09_10 &&
    set1_09_11)))) &&
    (((set1_09_12 &&
    (set1_09_13 &&
    set1_09_14)) &&
    (set1_09_15 &&
    (set1_09_16 &&
    set1_09_17))) &&
    ((set1_09_18 &&
    (set1_09_19 &&
    set1_09_20)) &&
    (set1_09_21 &&
    (set1_09_22 &&
    set1_09_23))))) = true := by
  simp only [set1_09_00_ok, set1_09_01_ok, set1_09_02_ok, set1_09_03_ok, set1_09_04_ok, set1_09_05_ok, set1_09_06_ok, set1_09_07_ok, set1_09_08_ok, set1_09_09_ok, set1_09_10_ok, set1_09_11_ok, set1_09_12_ok, set1_09_13_ok, set1_09_14_ok, set1_09_15_ok, set1_09_16_ok, set1_09_17_ok, set1_09_18_ok, set1_09_19_ok, set1_09_20_ok, set1_09_21_ok, set1_09_22_ok, set1_09_23_ok, Bool.and_true]

theorem verified1_09 : sliceCheck 1 matrixRows1 group1_09 = true := by
  rw [← quickCheck_eq]
  have h := join1_09
  simp only [set1_09_00, set1_09_01, set1_09_02, set1_09_03, set1_09_04, set1_09_05, set1_09_06, set1_09_07, set1_09_08, set1_09_09, set1_09_10, set1_09_11, set1_09_12, set1_09_13, set1_09_14, set1_09_15, set1_09_16, set1_09_17, set1_09_18, set1_09_19, set1_09_20, set1_09_21, set1_09_22, set1_09_23, Bool.and_assoc] at h
  simp only [quickCheck, group1_09, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified1_09
