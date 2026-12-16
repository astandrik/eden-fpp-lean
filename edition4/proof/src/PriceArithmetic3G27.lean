import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_27_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 96 0 2 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 96 0 3 0xf8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 96 0 10 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 96 0 11 0xf0000000000000000000))
private theorem set3_27_00_ok : set3_27_00 = true := by decide +kernel

private def set3_27_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 96 0 18 0xb0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 96 0 19 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 96 0 26 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 96 0 105 0xfe000000000000000000))
private theorem set3_27_01_ok : set3_27_01 = true := by decide +kernel

private def set3_27_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 96 0 112 0xfe000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 97 0 0 0xfffffffffffffffffff01ffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 97 0 2 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 97 0 3 0xf8000000000000000000))
private theorem set3_27_02_ok : set3_27_02 = true := by decide +kernel

private def set3_27_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 97 0 10 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 97 0 11 0xf0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 97 0 18 0xb0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 97 0 19 0x40000000000000000000))
private theorem set3_27_03_ok : set3_27_03 = true := by decide +kernel

private def set3_27_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 97 0 26 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 97 0 105 0xfe000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 97 0 112 0xfe000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 98 0 0 0xfffffffffffffffffff01ffffffffffffffffff))
private theorem set3_27_04_ok : set3_27_04 = true := by decide +kernel

private def set3_27_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 98 0 2 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 98 0 3 0xf8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 98 0 10 0x88000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 98 0 11 0x70000000000000000000))
private theorem set3_27_05_ok : set3_27_05 = true := by decide +kernel

private def set3_27_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 98 0 18 0x30000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 98 0 19 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 98 0 26 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 98 0 105 0xfe000000000000000000))
private theorem set3_27_06_ok : set3_27_06 = true := by decide +kernel

private def set3_27_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 98 0 112 0xfe000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 99 0 0 0xfffffffffffffffffff01ffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 99 0 2 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 99 0 3 0xf8000000000000000000))
private theorem set3_27_07_ok : set3_27_07 = true := by decide +kernel

private def set3_27_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 99 0 10 0x88000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 99 0 11 0x70000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 99 0 18 0x70000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 99 0 105 0xfe000000000000000000))
private theorem set3_27_08_ok : set3_27_08 = true := by decide +kernel

private def set3_27_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 99 0 112 0xfe000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 100 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 100 0 2 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 100 0 3 0x78000000000000000000))
private theorem set3_27_09_ok : set3_27_09 = true := by decide +kernel

private def set3_27_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 100 0 10 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 100 0 11 0x70000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 100 0 18 0x70000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 100 0 105 0x7e000000000000000000))
private theorem set3_27_10_ok : set3_27_10 = true := by decide +kernel

private def set3_27_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 100 0 112 0x7e000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 101 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 101 0 2 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 101 0 3 0x78000000000000000000))
private theorem set3_27_11_ok : set3_27_11 = true := by decide +kernel

private def set3_27_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 101 0 10 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 101 0 11 0x70000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 101 0 18 0x70000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 101 0 105 0x7e000000000000000000))
private theorem set3_27_12_ok : set3_27_12 = true := by decide +kernel

private def set3_27_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 101 0 112 0x7e000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 102 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 102 0 2 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 102 0 3 0x78000000000000000000))
private theorem set3_27_13_ok : set3_27_13 = true := by decide +kernel

private def set3_27_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 102 0 10 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 102 0 11 0x70000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 102 0 18 0x70000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 102 0 105 0x7e000000000000000000))
private theorem set3_27_14_ok : set3_27_14 = true := by decide +kernel

private def set3_27_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 102 0 112 0x7e000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 103 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 103 0 2 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 103 0 3 0x78000000000000000000))
private theorem set3_27_15_ok : set3_27_15 = true := by decide +kernel

private def set3_27_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 103 0 10 0x48000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 103 0 11 0x30000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 103 0 18 0x30000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 103 0 105 0x7e000000000000000000))
private theorem set3_27_16_ok : set3_27_16 = true := by decide +kernel

private def set3_27_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 103 0 112 0x7e000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 104 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 104 0 2 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 104 0 3 0x78000000000000000000))
private theorem set3_27_17_ok : set3_27_17 = true := by decide +kernel

private def set3_27_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 104 0 10 0x48000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 104 0 11 0x30000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 104 0 18 0x30000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 104 0 105 0x7e000000000000000000))
private theorem set3_27_18_ok : set3_27_18 = true := by decide +kernel

private def set3_27_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 104 0 112 0x7e000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 105 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 105 0 2 0x46000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 105 0 3 0x38000000000000000000))
private theorem set3_27_19_ok : set3_27_19 = true := by decide +kernel

private def set3_27_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 105 0 10 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 105 0 11 0x30000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 105 0 18 0x30000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 105 0 105 0x7e000000000000000000))
private theorem set3_27_20_ok : set3_27_20 = true := by decide +kernel

private def set3_27_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 105 0 112 0x7e000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 106 0 0 0xfffffffffffffffffffc1ffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 106 0 2 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 106 0 3 0x38000000000000000000))
private theorem set3_27_21_ok : set3_27_21 = true := by decide +kernel

private def set3_27_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 106 0 10 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 106 0 11 0x30000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 106 0 18 0x30000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 106 0 105 0x3e000000000000000000))
private theorem set3_27_22_ok : set3_27_22 = true := by decide +kernel

private def set3_27_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 106 0 112 0x3e000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 107 0 0 0xfffffffffffffffffffc1ffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 107 0 2 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 107 0 3 0x38000000000000000000))
private theorem set3_27_23_ok : set3_27_23 = true := by decide +kernel

private theorem join3_27 : ((((set3_27_00 &&
    (set3_27_01 &&
    set3_27_02)) &&
    (set3_27_03 &&
    (set3_27_04 &&
    set3_27_05))) &&
    ((set3_27_06 &&
    (set3_27_07 &&
    set3_27_08)) &&
    (set3_27_09 &&
    (set3_27_10 &&
    set3_27_11)))) &&
    (((set3_27_12 &&
    (set3_27_13 &&
    set3_27_14)) &&
    (set3_27_15 &&
    (set3_27_16 &&
    set3_27_17))) &&
    ((set3_27_18 &&
    (set3_27_19 &&
    set3_27_20)) &&
    (set3_27_21 &&
    (set3_27_22 &&
    set3_27_23))))) = true := by
  simp only [set3_27_00_ok, set3_27_01_ok, set3_27_02_ok, set3_27_03_ok, set3_27_04_ok, set3_27_05_ok, set3_27_06_ok, set3_27_07_ok, set3_27_08_ok, set3_27_09_ok, set3_27_10_ok, set3_27_11_ok, set3_27_12_ok, set3_27_13_ok, set3_27_14_ok, set3_27_15_ok, set3_27_16_ok, set3_27_17_ok, set3_27_18_ok, set3_27_19_ok, set3_27_20_ok, set3_27_21_ok, set3_27_22_ok, set3_27_23_ok, Bool.and_true]

theorem verified3_27 : sliceCheck 3 matrixRows3 group3_27 = true := by
  rw [← quickCheck_eq]
  have h := join3_27
  simp only [set3_27_00, set3_27_01, set3_27_02, set3_27_03, set3_27_04, set3_27_05, set3_27_06, set3_27_07, set3_27_08, set3_27_09, set3_27_10, set3_27_11, set3_27_12, set3_27_13, set3_27_14, set3_27_15, set3_27_16, set3_27_17, set3_27_18, set3_27_19, set3_27_20, set3_27_21, set3_27_22, set3_27_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_27, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_27
