import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_24_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 90 0 105 0x1fe000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 90 0 112 0x1fe000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 91 0 0 0xffffffffffffffffffe01ffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 91 0 2 0x6000000000000000000))
private theorem set2_24_00_ok : set2_24_00 = true := by decide +kernel

private def set2_24_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 91 0 3 0x1f8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 91 0 10 0x18000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 91 0 11 0x1e0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 91 0 18 0x160000000000000000000))
private theorem set2_24_01_ok : set2_24_01 = true := by decide +kernel

private def set2_24_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 91 0 19 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 91 0 26 0x80000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 91 0 105 0x1fe000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 91 0 112 0x1fe000000000000000000))
private theorem set2_24_02_ok : set2_24_02 = true := by decide +kernel

private def set2_24_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 92 0 0 0xffffffffffffffffffe01ffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 92 0 2 0x6000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 92 0 3 0x1f8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 92 0 10 0x118000000000000000000))
private theorem set2_24_03_ok : set2_24_03 = true := by decide +kernel

private def set2_24_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 92 0 11 0xe0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 92 0 18 0xe0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 92 0 105 0x1fe000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 92 0 112 0x1fe000000000000000000))
private theorem set2_24_04_ok : set2_24_04 = true := by decide +kernel

private def set2_24_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 93 0 0 0xffffffffffffffffffe01ffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 93 0 1 0x100000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 93 0 2 0x6000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 93 0 3 0xf8000000000000000000))
private theorem set2_24_05_ok : set2_24_05 = true := by decide +kernel

private def set2_24_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 93 0 10 0x18000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 93 0 11 0xe0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 93 0 18 0xe0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 93 0 105 0xfe000000000000000000))
private theorem set2_24_06_ok : set2_24_06 = true := by decide +kernel

private def set2_24_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 93 0 112 0x1fe000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 94 0 0 0xfffffffffffffffffff01ffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 94 0 2 0x6000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 94 0 3 0xf8000000000000000000))
private theorem set2_24_07_ok : set2_24_07 = true := by decide +kernel

private def set2_24_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 94 0 10 0x18000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 94 0 11 0xe0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 94 0 18 0xe0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 94 0 105 0xfe000000000000000000))
private theorem set2_24_08_ok : set2_24_08 = true := by decide +kernel

private def set2_24_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 94 0 112 0xfe000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 95 0 0 0xfffffffffffffffffff01ffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 95 0 2 0x6000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 95 0 3 0xf8000000000000000000))
private theorem set2_24_09_ok : set2_24_09 = true := by decide +kernel

private def set2_24_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 95 0 10 0x18000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 95 0 11 0xe0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 95 0 18 0xe0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 95 0 105 0xfe000000000000000000))
private theorem set2_24_10_ok : set2_24_10 = true := by decide +kernel

private def set2_24_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 95 0 112 0xfe000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 96 0 0 0xfffffffffffffffffff01ffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 96 0 2 0x6000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 96 0 3 0xf8000000000000000000))
private theorem set2_24_11_ok : set2_24_11 = true := by decide +kernel

private def set2_24_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 96 0 10 0x18000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 96 0 11 0xe0000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 96 0 18 0xe0000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 96 0 105 0xfe000000000000000000))
private theorem set2_24_12_ok : set2_24_12 = true := by decide +kernel

private def set2_24_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 96 0 112 0xfe000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 97 0 0 0xfffffffffffffffffff01ffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 97 0 2 0x6000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 97 0 3 0xf8000000000000000000))
private theorem set2_24_13_ok : set2_24_13 = true := by decide +kernel

private def set2_24_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 97 0 10 0x98000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 97 0 11 0x60000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 97 0 18 0x60000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 97 0 105 0xfe000000000000000000))
private theorem set2_24_14_ok : set2_24_14 = true := by decide +kernel

private def set2_24_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 97 0 112 0xfe000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 98 0 0 0xfffffffffffffffffff01ffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 98 0 2 0x6000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 98 0 3 0xf8000000000000000000))
private theorem set2_24_15_ok : set2_24_15 = true := by decide +kernel

private def set2_24_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 98 0 10 0x98000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 98 0 11 0x60000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 98 0 18 0x60000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 98 0 105 0xfe000000000000000000))
private theorem set2_24_16_ok : set2_24_16 = true := by decide +kernel

private def set2_24_17 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 98 0 112 0xfe000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 99 0 0 0xfffffffffffffffffff01ffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 99 0 1 0x80000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 99 0 2 0x6000000000000000000))
private theorem set2_24_17_ok : set2_24_17 = true := by decide +kernel

private def set2_24_18 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 99 0 3 0x78000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 99 0 10 0x18000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 99 0 11 0x60000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 99 0 18 0x60000000000000000000))
private theorem set2_24_18_ok : set2_24_18 = true := by decide +kernel

private def set2_24_19 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 99 0 105 0x7e000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 99 0 112 0xfe000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 100 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 100 0 2 0x6000000000000000000))
private theorem set2_24_19_ok : set2_24_19 = true := by decide +kernel

private def set2_24_20 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 100 0 3 0x78000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 100 0 10 0x18000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 100 0 11 0x60000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 100 0 18 0x60000000000000000000))
private theorem set2_24_20_ok : set2_24_20 = true := by decide +kernel

private def set2_24_21 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 100 0 105 0x7e000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 100 0 112 0x7e000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 101 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 101 0 2 0x6000000000000000000))
private theorem set2_24_21_ok : set2_24_21 = true := by decide +kernel

private def set2_24_22 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 101 0 3 0x78000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 101 0 10 0x18000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 101 0 11 0x60000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 101 0 18 0x60000000000000000000))
private theorem set2_24_22_ok : set2_24_22 = true := by decide +kernel

private def set2_24_23 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 101 0 105 0x7e000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 101 0 112 0x7e000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 102 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 102 0 2 0x6000000000000000000))
private theorem set2_24_23_ok : set2_24_23 = true := by decide +kernel

private theorem join2_24 : ((((set2_24_00 &&
    (set2_24_01 &&
    set2_24_02)) &&
    (set2_24_03 &&
    (set2_24_04 &&
    set2_24_05))) &&
    ((set2_24_06 &&
    (set2_24_07 &&
    set2_24_08)) &&
    (set2_24_09 &&
    (set2_24_10 &&
    set2_24_11)))) &&
    (((set2_24_12 &&
    (set2_24_13 &&
    set2_24_14)) &&
    (set2_24_15 &&
    (set2_24_16 &&
    set2_24_17))) &&
    ((set2_24_18 &&
    (set2_24_19 &&
    set2_24_20)) &&
    (set2_24_21 &&
    (set2_24_22 &&
    set2_24_23))))) = true := by
  simp only [set2_24_00_ok, set2_24_01_ok, set2_24_02_ok, set2_24_03_ok, set2_24_04_ok, set2_24_05_ok, set2_24_06_ok, set2_24_07_ok, set2_24_08_ok, set2_24_09_ok, set2_24_10_ok, set2_24_11_ok, set2_24_12_ok, set2_24_13_ok, set2_24_14_ok, set2_24_15_ok, set2_24_16_ok, set2_24_17_ok, set2_24_18_ok, set2_24_19_ok, set2_24_20_ok, set2_24_21_ok, set2_24_22_ok, set2_24_23_ok, Bool.and_true]

theorem verified2_24 : sliceCheck 2 matrixRows2 group2_24 = true := by
  rw [← quickCheck_eq]
  have h := join2_24
  simp only [set2_24_00, set2_24_01, set2_24_02, set2_24_03, set2_24_04, set2_24_05, set2_24_06, set2_24_07, set2_24_08, set2_24_09, set2_24_10, set2_24_11, set2_24_12, set2_24_13, set2_24_14, set2_24_15, set2_24_16, set2_24_17, set2_24_18, set2_24_19, set2_24_20, set2_24_21, set2_24_22, set2_24_23, Bool.and_assoc] at h
  simp only [quickCheck, group2_24, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_24
