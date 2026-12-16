import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_25_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 102 0 3 0x78000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 102 0 10 0x58000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 102 0 11 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 102 0 18 0x20000000000000000000))
private theorem set2_25_00_ok : set2_25_00 = true := by decide +kernel

private def set2_25_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 102 0 105 0x7e000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 102 0 112 0x7e000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 103 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 103 0 2 0x6000000000000000000))
private theorem set2_25_01_ok : set2_25_01 = true := by decide +kernel

private def set2_25_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 103 0 3 0x78000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 103 0 10 0x58000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 103 0 11 0x20000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 103 0 18 0x20000000000000000000))
private theorem set2_25_02_ok : set2_25_02 = true := by decide +kernel

private def set2_25_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 103 0 105 0x7e000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 103 0 112 0x7e000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 104 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 104 0 2 0x46000000000000000000))
private theorem set2_25_03_ok : set2_25_03 = true := by decide +kernel

private def set2_25_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 104 0 3 0x38000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 104 0 10 0x38000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 104 0 105 0x7e000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 104 0 112 0x7e000000000000000000))
private theorem set2_25_04_ok : set2_25_04 = true := by decide +kernel

private def set2_25_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 105 0 0 0xfffffffffffffffffffc1ffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 105 0 2 0x6000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 105 0 3 0x38000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 105 0 10 0x38000000000000000000))
private theorem set2_25_05_ok : set2_25_05 = true := by decide +kernel

private def set2_25_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 105 0 105 0x3e000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 105 0 112 0x3e000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 106 0 0 0xfffffffffffffffffffc1ffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 106 0 2 0x6000000000000000000))
private theorem set2_25_06_ok : set2_25_06 = true := by decide +kernel

private def set2_25_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 106 0 3 0x38000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 106 0 10 0x38000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 106 0 105 0x3e000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 106 0 112 0x3e000000000000000000))
private theorem set2_25_07_ok : set2_25_07 = true := by decide +kernel

private def set2_25_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 107 0 0 0xfffffffffffffffffffc1ffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 107 0 2 0x6000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 107 0 3 0x38000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 107 0 10 0x38000000000000000000))
private theorem set2_25_08_ok : set2_25_08 = true := by decide +kernel

private def set2_25_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 107 0 105 0x3e000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 107 0 112 0x3e000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 108 0 0 0xfffffffffffffffffffc1ffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 108 0 2 0x26000000000000000000))
private theorem set2_25_09_ok : set2_25_09 = true := by decide +kernel

private def set2_25_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 108 0 3 0x18000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 108 0 10 0x18000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 108 0 105 0x3e000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 108 0 112 0x3e000000000000000000))
private theorem set2_25_10_ok : set2_25_10 = true := by decide +kernel

private def set2_25_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 109 0 0 0xfffffffffffffffffffc1ffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 109 0 2 0x26000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 109 0 3 0x18000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 109 0 10 0x18000000000000000000))
private theorem set2_25_11_ok : set2_25_11 = true := by decide +kernel

private def set2_25_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 109 0 105 0x3e000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 109 0 112 0x3e000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 110 0 0 0xfffffffffffffffffffe1ffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 110 0 2 0x6000000000000000000))
private theorem set2_25_12_ok : set2_25_12 = true := by decide +kernel

private def set2_25_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 110 0 3 0x18000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 110 0 10 0x18000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 110 0 105 0x1e000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 110 0 112 0x1e000000000000000000))
private theorem set2_25_13_ok : set2_25_13 = true := by decide +kernel

private def set2_25_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 111 0 0 0xfffffffffffffffffffe1ffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 111 0 2 0x6000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 111 0 3 0x18000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 111 0 10 0x18000000000000000000))
private theorem set2_25_14_ok : set2_25_14 = true := by decide +kernel

private def set2_25_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 111 0 105 0x1e000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 111 0 112 0x1e000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 112 0 0 0xfffffffffffffffffffe1ffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 112 0 2 0x6000000000000000000))
private theorem set2_25_15_ok : set2_25_15 = true := by decide +kernel

private def set2_25_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 112 0 3 0x18000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 112 0 10 0x18000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 112 0 105 0x1e000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 112 0 112 0x1e000000000000000000))
private theorem set2_25_16_ok : set2_25_16 = true := by decide +kernel

private def set2_25_17 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 113 0 0 0xfffffffffffffffffffe1ffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 113 0 2 0x16000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 113 0 3 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 113 0 10 0x8000000000000000000))
private theorem set2_25_17_ok : set2_25_17 = true := by decide +kernel

private def set2_25_18 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 113 0 105 0x1e000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 113 0 112 0x1e000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 114 0 0 0xfffffffffffffffffffe1ffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 114 0 1 0x10000000000000000000))
private theorem set2_25_18_ok : set2_25_18 = true := by decide +kernel

private def set2_25_19 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 114 0 2 0x6000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 114 0 3 0x8000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 114 0 10 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 114 0 105 0xe000000000000000000))
private theorem set2_25_19_ok : set2_25_19 = true := by decide +kernel

private def set2_25_20 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 114 0 112 0x1e000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 115 0 0 0xffffffffffffffffffff1ffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 115 0 2 0x6000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 115 0 3 0x8000000000000000000))
private theorem set2_25_20_ok : set2_25_20 = true := by decide +kernel

private def set2_25_21 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 115 0 10 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 115 0 105 0xe000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 115 0 112 0xe000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 116 0 0 0xffffffffffffffffffff1ffffffffffffffffff))
private theorem set2_25_21_ok : set2_25_21 = true := by decide +kernel

private def set2_25_22 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 116 0 2 0x6000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 116 0 3 0x8000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 116 0 10 0x8000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 116 0 105 0xe000000000000000000))
private theorem set2_25_22_ok : set2_25_22 = true := by decide +kernel

private def set2_25_23 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 116 0 112 0xe000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 117 0 0 0xffffffffffffffffffff1ffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 117 0 2 0xe000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 117 0 105 0xe000000000000000000))
private theorem set2_25_23_ok : set2_25_23 = true := by decide +kernel

private theorem join2_25 : ((((set2_25_00 &&
    (set2_25_01 &&
    set2_25_02)) &&
    (set2_25_03 &&
    (set2_25_04 &&
    set2_25_05))) &&
    ((set2_25_06 &&
    (set2_25_07 &&
    set2_25_08)) &&
    (set2_25_09 &&
    (set2_25_10 &&
    set2_25_11)))) &&
    (((set2_25_12 &&
    (set2_25_13 &&
    set2_25_14)) &&
    (set2_25_15 &&
    (set2_25_16 &&
    set2_25_17))) &&
    ((set2_25_18 &&
    (set2_25_19 &&
    set2_25_20)) &&
    (set2_25_21 &&
    (set2_25_22 &&
    set2_25_23))))) = true := by
  simp only [set2_25_00_ok, set2_25_01_ok, set2_25_02_ok, set2_25_03_ok, set2_25_04_ok, set2_25_05_ok, set2_25_06_ok, set2_25_07_ok, set2_25_08_ok, set2_25_09_ok, set2_25_10_ok, set2_25_11_ok, set2_25_12_ok, set2_25_13_ok, set2_25_14_ok, set2_25_15_ok, set2_25_16_ok, set2_25_17_ok, set2_25_18_ok, set2_25_19_ok, set2_25_20_ok, set2_25_21_ok, set2_25_22_ok, set2_25_23_ok, Bool.and_true]

theorem verified2_25 : sliceCheck 2 matrixRows2 group2_25 = true := by
  rw [← quickCheck_eq]
  have h := join2_25
  simp only [set2_25_00, set2_25_01, set2_25_02, set2_25_03, set2_25_04, set2_25_05, set2_25_06, set2_25_07, set2_25_08, set2_25_09, set2_25_10, set2_25_11, set2_25_12, set2_25_13, set2_25_14, set2_25_15, set2_25_16, set2_25_17, set2_25_18, set2_25_19, set2_25_20, set2_25_21, set2_25_22, set2_25_23, Bool.and_assoc] at h
  simp only [quickCheck, group2_25, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_25
