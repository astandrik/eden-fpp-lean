import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_07_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 66 3 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 66 11 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 66 19 0x2000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 66 26 0x2000000000000000000))
private theorem set3_07_00_ok : set3_07_00 = true := by decide +kernel

private def set3_07_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 66 121 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 66 128 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 67 19 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 67 26 0x1000000000000000000))
private theorem set3_07_01_ok : set3_07_01 = true := by decide +kernel

private def set3_07_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 67 105 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 67 113 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 86 19 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 86 26 0x1000000000000000000))
private theorem set3_07_02_ok : set3_07_02 = true := by decide +kernel

private def set3_07_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 86 105 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 86 113 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 105 0 0x3000780000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 105 1 0x800000000000000000))
private theorem set3_07_03_ok : set3_07_03 = true := by decide +kernel

private def set3_07_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 105 3 0x7000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 105 10 0x819000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 105 11 0x46000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 105 18 0x7e6000000000000000000))
private theorem set3_07_04_ok : set3_07_04 = true := by decide +kernel

private def set3_07_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 105 106 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 105 109 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 105 112 0x1d0800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 105 113 0x1000000000000000000))
private theorem set3_07_05_ok : set3_07_05 = true := by decide +kernel

private def set3_07_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 105 121 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 105 128 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 112 0 0xc00000003000580000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 112 1 0x200000000000000000))
private theorem set3_07_06_ok : set3_07_06 = true := by decide +kernel

private def set3_07_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 112 2 0x800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 112 3 0x867000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 112 10 0x800000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 112 11 0xdf000000000000000000))
private theorem set3_07_07_ok : set3_07_07 = true := by decide +kernel

private def set3_07_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 112 18 0x7f1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 112 19 0xe000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 112 26 0xe000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 112 105 0x10800000000000000000))
private theorem set3_07_08_ok : set3_07_08 = true := by decide +kernel

private def set3_07_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 112 112 0x1d0a00000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 113 106 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 113 109 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 113 114 0x1000000000000000000))
private theorem set3_07_09_ok : set3_07_09 = true := by decide +kernel

private def set3_07_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 113 117 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 113 121 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 113 128 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 121 106 0x1000000000000000000))
private theorem set3_07_10_ok : set3_07_10 = true := by decide +kernel

private def set3_07_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 121 110 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 121 111 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 121 114 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 121 117 0x1000000000000000000))
private theorem set3_07_11_ok : set3_07_11 = true := by decide +kernel

private def set3_07_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 121 121 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 121 128 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 128 107 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 128 108 0x1000000000000000000))
private theorem set3_07_12_ok : set3_07_12 = true := by decide +kernel

private def set3_07_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 128 110 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 128 111 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 128 121 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 128 129 0x1000000000000000000))
private theorem set3_07_13_ok : set3_07_13 = true := by decide +kernel

private def set3_07_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 128 136 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 129 115 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 129 116 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 129 118 0x1000000000000000000))
private theorem set3_07_14_ok : set3_07_14 = true := by decide +kernel

private def set3_07_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 129 119 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 136 115 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 77 136 116 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 77 136 118 0x1000000000000000000))
private theorem set3_07_15_ok : set3_07_15 = true := by decide +kernel

private def set3_07_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 77 136 119 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 0 0 0xffffffffffff00000000007ffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 78 0 3 0xf18000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 0 105 0xf9e000000000000000000))
private theorem set3_07_16_ok : set3_07_16 = true := by decide +kernel

private def set3_07_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 78 0 112 0x80c800000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 1 0 0xfffff8000000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 78 1 11 0x620000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 1 105 0x800000000000000000))
private theorem set3_07_17_ok : set3_07_17 = true := by decide +kernel

private def set3_07_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 78 1 112 0x2400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 2 0 0x6000000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 78 2 1 0x400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 2 2 0x800000000000000000))
private theorem set3_07_18_ok : set3_07_18 = true := by decide +kernel

private def set3_07_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 78 2 3 0xe5000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 2 11 0x9d8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 78 2 19 0x7e0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 2 26 0x400000000000000000000))
private theorem set3_07_19_ok : set3_07_19 = true := by decide +kernel

private def set3_07_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 78 2 27 0x200000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 2 66 0x200000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 78 2 105 0x60000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 2 112 0x1670000000000000000000))
private theorem set3_07_20_ok : set3_07_20 = true := by decide +kernel

private def set3_07_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 78 3 0 0x80000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 3 1 0x1000300000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 78 3 3 0x2000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 3 10 0x1000000000000000000))
private theorem set3_07_21_ok : set3_07_21 = true := by decide +kernel

private def set3_07_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 78 3 11 0x6000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 3 18 0x81e000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 78 3 26 0x1e0000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 3 105 0x1000000000000000000))
private theorem set3_07_22_ok : set3_07_22 = true := by decide +kernel

private def set3_07_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 78 3 112 0x180300000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 3 113 0x1000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 78 3 120 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 78 10 0 0x80000000000000000))
private theorem set3_07_23_ok : set3_07_23 = true := by decide +kernel

private theorem join3_07 : ((((set3_07_00 &&
    (set3_07_01 &&
    set3_07_02)) &&
    (set3_07_03 &&
    (set3_07_04 &&
    set3_07_05))) &&
    ((set3_07_06 &&
    (set3_07_07 &&
    set3_07_08)) &&
    (set3_07_09 &&
    (set3_07_10 &&
    set3_07_11)))) &&
    (((set3_07_12 &&
    (set3_07_13 &&
    set3_07_14)) &&
    (set3_07_15 &&
    (set3_07_16 &&
    set3_07_17))) &&
    ((set3_07_18 &&
    (set3_07_19 &&
    set3_07_20)) &&
    (set3_07_21 &&
    (set3_07_22 &&
    set3_07_23))))) = true := by
  simp only [set3_07_00_ok, set3_07_01_ok, set3_07_02_ok, set3_07_03_ok, set3_07_04_ok, set3_07_05_ok, set3_07_06_ok, set3_07_07_ok, set3_07_08_ok, set3_07_09_ok, set3_07_10_ok, set3_07_11_ok, set3_07_12_ok, set3_07_13_ok, set3_07_14_ok, set3_07_15_ok, set3_07_16_ok, set3_07_17_ok, set3_07_18_ok, set3_07_19_ok, set3_07_20_ok, set3_07_21_ok, set3_07_22_ok, set3_07_23_ok, Bool.and_true]

theorem verified3_07 : sliceCheck 3 matrixRows3 group3_07 = true := by
  rw [← quickCheck_eq]
  have h := join3_07
  simp only [set3_07_00, set3_07_01, set3_07_02, set3_07_03, set3_07_04, set3_07_05, set3_07_06, set3_07_07, set3_07_08, set3_07_09, set3_07_10, set3_07_11, set3_07_12, set3_07_13, set3_07_14, set3_07_15, set3_07_16, set3_07_17, set3_07_18, set3_07_19, set3_07_20, set3_07_21, set3_07_22, set3_07_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_07, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_07
