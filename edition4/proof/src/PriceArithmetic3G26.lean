import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_26_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 88 112 66 0x400000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 112 67 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 88 112 69 0x300000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 112 86 0x380000000000000000000))
private theorem set3_26_00_ok : set3_26_00 = true := by decide +kernel

private def set3_26_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 88 112 112 0x1e8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 88 112 113 0x10000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 88 112 120 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 89 0 0 0xffffffffffffffffffc01ffffffffffffffffff))
private theorem set3_26_01_ok : set3_26_01 = true := by decide +kernel

private def set3_26_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 89 0 2 0x2000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 89 0 3 0x3fc000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 89 0 10 0xc000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 89 0 11 0x3f0000000000000000000))
private theorem set3_26_02_ok : set3_26_02 = true := by decide +kernel

private def set3_26_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 89 0 18 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 89 0 19 0x3e0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 89 0 26 0x20000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 89 0 27 0x40000000000000000000))
private theorem set3_26_03_ok : set3_26_03 = true := by decide +kernel

private def set3_26_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 89 0 28 0x380000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 89 0 31 0x380000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 89 0 66 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 89 0 67 0x380000000000000000000))
private theorem set3_26_04_ok : set3_26_04 = true := by decide +kernel

private def set3_26_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 89 0 86 0x380000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 89 0 105 0x3fe000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 89 0 112 0x3e6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 89 0 113 0x10000000000000000000))
private theorem set3_26_05_ok : set3_26_05 = true := by decide +kernel

private def set3_26_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 89 0 120 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 89 2 112 0x8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 89 105 112 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 89 112 112 0x8000000000000000000))
private theorem set3_26_06_ok : set3_26_06 = true := by decide +kernel

private def set3_26_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 90 0 0 0xffffffffffffffffffc01ffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 90 0 2 0x2000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 90 0 3 0x3fc000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 90 0 10 0x20c000000000000000000))
private theorem set3_26_07_ok : set3_26_07 = true := by decide +kernel

private def set3_26_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 90 0 11 0x1f0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 90 0 18 0x30000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 90 0 19 0x1c0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 90 0 27 0x1c0000000000000000000))
private theorem set3_26_08_ok : set3_26_08 = true := by decide +kernel

private def set3_26_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 90 0 66 0xc0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 90 0 67 0x100000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 90 0 86 0x100000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 90 0 105 0x3fe000000000000000000))
private theorem set3_26_09_ok : set3_26_09 = true := by decide +kernel

private def set3_26_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 90 0 112 0x3ee000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 90 0 113 0x10000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 90 0 120 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 91 0 0 0xffffffffffffffffffe01ffffffffffffffffff))
private theorem set3_26_10_ok : set3_26_10 = true := by decide +kernel

private def set3_26_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 91 0 2 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 91 0 3 0x1f8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 91 0 10 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 91 0 11 0x1f0000000000000000000))
private theorem set3_26_11_ok : set3_26_11 = true := by decide +kernel

private def set3_26_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 91 0 18 0x30000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 91 0 19 0x1c0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 91 0 26 0x140000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 91 0 27 0x80000000000000000000))
private theorem set3_26_12_ok : set3_26_12 = true := by decide +kernel

private def set3_26_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 91 0 66 0x80000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 91 0 105 0x1fe000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 91 0 112 0x1fe000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 92 0 0 0xffffffffffffffffffe01ffffffffffffffffff))
private theorem set3_26_13_ok : set3_26_13 = true := by decide +kernel

private def set3_26_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 92 0 2 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 92 0 3 0x1f8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 92 0 10 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 92 0 11 0x1f0000000000000000000))
private theorem set3_26_14_ok : set3_26_14 = true := by decide +kernel

private def set3_26_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 92 0 18 0x130000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 92 0 19 0xc0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 92 0 26 0xc0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 92 0 105 0x1fe000000000000000000))
private theorem set3_26_15_ok : set3_26_15 = true := by decide +kernel

private def set3_26_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 92 0 112 0x1fe000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 93 0 0 0xffffffffffffffffffe01ffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 93 0 2 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 93 0 3 0x1f8000000000000000000))
private theorem set3_26_16_ok : set3_26_16 = true := by decide +kernel

private def set3_26_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 93 0 10 0x108000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 93 0 11 0xf0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 93 0 18 0x30000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 93 0 19 0xc0000000000000000000))
private theorem set3_26_17_ok : set3_26_17 = true := by decide +kernel

private def set3_26_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 93 0 26 0xc0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 93 0 105 0x1fe000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 93 0 112 0x1fe000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 94 0 0 0xfffffffffffffffffff01ffffffffffffffffff))
private theorem set3_26_18_ok : set3_26_18 = true := by decide +kernel

private def set3_26_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 94 0 2 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 94 0 3 0xf8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 94 0 10 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 94 0 11 0xf0000000000000000000))
private theorem set3_26_19_ok : set3_26_19 = true := by decide +kernel

private def set3_26_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 94 0 18 0x30000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 94 0 19 0xc0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 94 0 26 0xc0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 94 0 105 0xfe000000000000000000))
private theorem set3_26_20_ok : set3_26_20 = true := by decide +kernel

private def set3_26_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 94 0 112 0xfe000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 95 0 0 0xfffffffffffffffffff01ffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 95 0 2 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 95 0 3 0xf8000000000000000000))
private theorem set3_26_21_ok : set3_26_21 = true := by decide +kernel

private def set3_26_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 95 0 10 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 95 0 11 0xf0000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 95 0 18 0x30000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 95 0 19 0xc0000000000000000000))
private theorem set3_26_22_ok : set3_26_22 = true := by decide +kernel

private def set3_26_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 95 0 26 0xc0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 95 0 105 0xfe000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 95 0 112 0xfe000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 96 0 0 0xfffffffffffffffffff01ffffffffffffffffff))
private theorem set3_26_23_ok : set3_26_23 = true := by decide +kernel

private theorem join3_26 : ((((set3_26_00 &&
    (set3_26_01 &&
    set3_26_02)) &&
    (set3_26_03 &&
    (set3_26_04 &&
    set3_26_05))) &&
    ((set3_26_06 &&
    (set3_26_07 &&
    set3_26_08)) &&
    (set3_26_09 &&
    (set3_26_10 &&
    set3_26_11)))) &&
    (((set3_26_12 &&
    (set3_26_13 &&
    set3_26_14)) &&
    (set3_26_15 &&
    (set3_26_16 &&
    set3_26_17))) &&
    ((set3_26_18 &&
    (set3_26_19 &&
    set3_26_20)) &&
    (set3_26_21 &&
    (set3_26_22 &&
    set3_26_23))))) = true := by
  simp only [set3_26_00_ok, set3_26_01_ok, set3_26_02_ok, set3_26_03_ok, set3_26_04_ok, set3_26_05_ok, set3_26_06_ok, set3_26_07_ok, set3_26_08_ok, set3_26_09_ok, set3_26_10_ok, set3_26_11_ok, set3_26_12_ok, set3_26_13_ok, set3_26_14_ok, set3_26_15_ok, set3_26_16_ok, set3_26_17_ok, set3_26_18_ok, set3_26_19_ok, set3_26_20_ok, set3_26_21_ok, set3_26_22_ok, set3_26_23_ok, Bool.and_true]

theorem verified3_26 : sliceCheck 3 matrixRows3 group3_26 = true := by
  rw [← quickCheck_eq]
  have h := join3_26
  simp only [set3_26_00, set3_26_01, set3_26_02, set3_26_03, set3_26_04, set3_26_05, set3_26_06, set3_26_07, set3_26_08, set3_26_09, set3_26_10, set3_26_11, set3_26_12, set3_26_13, set3_26_14, set3_26_15, set3_26_16, set3_26_17, set3_26_18, set3_26_19, set3_26_20, set3_26_21, set3_26_22, set3_26_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_26, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_26
