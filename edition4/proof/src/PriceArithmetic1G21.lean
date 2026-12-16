import PriceWindow
import PriceData1
import PricePlan1

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set1_21_00 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 91 0 2 0xc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 91 0 3 0x1f0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 91 0 10 0x1f0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 91 0 105 0x1fc000000000000000000))
private theorem set1_21_00_ok : set1_21_00 = true := by decide +kernel

private def set1_21_01 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 91 0 112 0x1fc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 92 0 0 0xffffffffffffffffffe03ffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 92 0 2 0xc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 92 0 3 0x1f0000000000000000000))
private theorem set1_21_01_ok : set1_21_01 = true := by decide +kernel

private def set1_21_02 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 92 0 10 0x1f0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 92 0 105 0x1fc000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 92 0 112 0x1fc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 93 0 0 0xffffffffffffffffffe03ffffffffffffffffff))
private theorem set1_21_02_ok : set1_21_02 = true := by decide +kernel

private def set1_21_03 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 93 0 2 0x10c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 93 0 3 0xf0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 93 0 10 0xf0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 93 0 105 0x1fc000000000000000000))
private theorem set1_21_03_ok : set1_21_03 = true := by decide +kernel

private def set1_21_04 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 93 0 112 0x1fc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 94 0 0 0xfffffffffffffffffff03ffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 94 0 2 0xc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 94 0 3 0xf0000000000000000000))
private theorem set1_21_04_ok : set1_21_04 = true := by decide +kernel

private def set1_21_05 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 94 0 10 0xf0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 94 0 105 0xfc000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 94 0 112 0xfc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 95 0 0 0xfffffffffffffffffff03ffffffffffffffffff))
private theorem set1_21_05_ok : set1_21_05 = true := by decide +kernel

private def set1_21_06 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 95 0 2 0xc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 95 0 3 0xf0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 95 0 10 0xf0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 95 0 105 0xfc000000000000000000))
private theorem set1_21_06_ok : set1_21_06 = true := by decide +kernel

private def set1_21_07 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 95 0 112 0xfc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 96 0 0 0xfffffffffffffffffff03ffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 96 0 2 0xc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 96 0 3 0xf0000000000000000000))
private theorem set1_21_07_ok : set1_21_07 = true := by decide +kernel

private def set1_21_08 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 96 0 10 0xf0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 96 0 105 0xfc000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 96 0 112 0xfc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 97 0 0 0xfffffffffffffffffff03ffffffffffffffffff))
private theorem set1_21_08_ok : set1_21_08 = true := by decide +kernel

private def set1_21_09 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 97 0 2 0xc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 97 0 3 0xf0000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 97 0 10 0xf0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 97 0 105 0xfc000000000000000000))
private theorem set1_21_09_ok : set1_21_09 = true := by decide +kernel

private def set1_21_10 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 97 0 112 0xfc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 98 0 0 0xfffffffffffffffffff03ffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 98 0 2 0x8c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 98 0 3 0x70000000000000000000))
private theorem set1_21_10_ok : set1_21_10 = true := by decide +kernel

private def set1_21_11 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 98 0 10 0x70000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 98 0 105 0xfc000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 98 0 112 0xfc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 99 0 0 0xfffffffffffffffffff83ffffffffffffffffff))
private theorem set1_21_11_ok : set1_21_11 = true := by decide +kernel

private def set1_21_12 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 99 0 2 0xc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 99 0 3 0x70000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 99 0 10 0x70000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 99 0 105 0x7c000000000000000000))
private theorem set1_21_12_ok : set1_21_12 = true := by decide +kernel

private def set1_21_13 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 99 0 112 0x7c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 100 0 0 0xfffffffffffffffffff83ffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 100 0 2 0xc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 100 0 3 0x70000000000000000000))
private theorem set1_21_13_ok : set1_21_13 = true := by decide +kernel

private def set1_21_14 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 100 0 10 0x70000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 100 0 105 0x7c000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 100 0 112 0x7c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 101 0 0 0xfffffffffffffffffff83ffffffffffffffffff))
private theorem set1_21_14_ok : set1_21_14 = true := by decide +kernel

private def set1_21_15 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 101 0 2 0xc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 101 0 3 0x70000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 101 0 10 0x70000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 101 0 105 0x7c000000000000000000))
private theorem set1_21_15_ok : set1_21_15 = true := by decide +kernel

private def set1_21_16 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 101 0 112 0x7c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 102 0 0 0xfffffffffffffffffff83ffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 102 0 2 0x4c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 102 0 3 0x30000000000000000000))
private theorem set1_21_16_ok : set1_21_16 = true := by decide +kernel

private def set1_21_17 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 102 0 10 0x30000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 102 0 105 0x7c000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 102 0 112 0x7c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 103 0 0 0xfffffffffffffffffff83ffffffffffffffffff))
private theorem set1_21_17_ok : set1_21_17 = true := by decide +kernel

private def set1_21_18 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 103 0 2 0x4c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 103 0 3 0x30000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 103 0 10 0x30000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 103 0 105 0x7c000000000000000000))
private theorem set1_21_18_ok : set1_21_18 = true := by decide +kernel

private def set1_21_19 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 103 0 112 0x7c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 104 0 0 0xfffffffffffffffffffc3ffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 104 0 2 0xc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 104 0 3 0x30000000000000000000))
private theorem set1_21_19_ok : set1_21_19 = true := by decide +kernel

private def set1_21_20 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 104 0 10 0x30000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 104 0 105 0x3c000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 104 0 112 0x3c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 105 0 0 0xfffffffffffffffffffc3ffffffffffffffffff))
private theorem set1_21_20_ok : set1_21_20 = true := by decide +kernel

private def set1_21_21 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 105 0 2 0xc000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 105 0 3 0x30000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 105 0 10 0x30000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 105 0 105 0x3c000000000000000000))
private theorem set1_21_21_ok : set1_21_21 = true := by decide +kernel

private def set1_21_22 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 105 0 112 0x3c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 106 0 0 0xfffffffffffffffffffc3ffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 106 0 2 0x2c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 106 0 3 0x10000000000000000000))
private theorem set1_21_22_ok : set1_21_22 = true := by decide +kernel

private def set1_21_23 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 106 0 10 0x10000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 106 0 105 0x3c000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 106 0 112 0x3c000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 107 0 0 0xfffffffffffffffffffc3ffffffffffffffffff))
private theorem set1_21_23_ok : set1_21_23 = true := by decide +kernel

private theorem join1_21 : ((((set1_21_00 &&
    (set1_21_01 &&
    set1_21_02)) &&
    (set1_21_03 &&
    (set1_21_04 &&
    set1_21_05))) &&
    ((set1_21_06 &&
    (set1_21_07 &&
    set1_21_08)) &&
    (set1_21_09 &&
    (set1_21_10 &&
    set1_21_11)))) &&
    (((set1_21_12 &&
    (set1_21_13 &&
    set1_21_14)) &&
    (set1_21_15 &&
    (set1_21_16 &&
    set1_21_17))) &&
    ((set1_21_18 &&
    (set1_21_19 &&
    set1_21_20)) &&
    (set1_21_21 &&
    (set1_21_22 &&
    set1_21_23))))) = true := by
  simp only [set1_21_00_ok, set1_21_01_ok, set1_21_02_ok, set1_21_03_ok, set1_21_04_ok, set1_21_05_ok, set1_21_06_ok, set1_21_07_ok, set1_21_08_ok, set1_21_09_ok, set1_21_10_ok, set1_21_11_ok, set1_21_12_ok, set1_21_13_ok, set1_21_14_ok, set1_21_15_ok, set1_21_16_ok, set1_21_17_ok, set1_21_18_ok, set1_21_19_ok, set1_21_20_ok, set1_21_21_ok, set1_21_22_ok, set1_21_23_ok, Bool.and_true]

theorem verified1_21 : sliceCheck 1 matrixRows1 group1_21 = true := by
  rw [← quickCheck_eq]
  have h := join1_21
  simp only [set1_21_00, set1_21_01, set1_21_02, set1_21_03, set1_21_04, set1_21_05, set1_21_06, set1_21_07, set1_21_08, set1_21_09, set1_21_10, set1_21_11, set1_21_12, set1_21_13, set1_21_14, set1_21_15, set1_21_16, set1_21_17, set1_21_18, set1_21_19, set1_21_20, set1_21_21, set1_21_22, set1_21_23, Bool.and_assoc] at h
  simp only [quickCheck, group1_21, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified1_21
