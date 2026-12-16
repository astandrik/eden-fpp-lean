import PriceWindow
import PriceData0
import PricePlan0

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set0_10_00 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 82 3 18 0xf80000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 3 105 0x17f8000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 82 3 112 0x1ffc000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 10 1 0x800000000000000000))
private theorem set0_10_00_ok : set0_10_00 = true := by decide +kernel

private def set0_10_01 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 82 10 2 0x1000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 10 3 0x1800000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 82 10 105 0x140f000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 10 112 0x1807800000000000000000))
private theorem set0_10_01_ok : set0_10_01 = true := by decide +kernel

private def set0_10_02 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 82 11 0 0x6000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 11 2 0x1e000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 82 11 3 0x7e0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 11 10 0x1020000000000000000000))
private theorem set0_10_02_ok : set0_10_02 = true := by decide +kernel

private def set0_10_03 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 82 11 11 0xfc0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 11 18 0xfc0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 82 11 105 0x3f0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 11 112 0x7f8000000000000000000))
private theorem set0_10_03_ok : set0_10_03 = true := by decide +kernel

private def set0_10_04 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 82 18 0 0x4000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 18 2 0x2000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 82 18 3 0x73c000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 18 10 0xc000000000000000000))
private theorem set0_10_04_ok : set0_10_04 = true := by decide +kernel

private def set0_10_05 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 82 18 11 0x1e40000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 18 19 0x800000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 82 18 105 0x23b0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 18 112 0x2018000000000000000000))
private theorem set0_10_05_ok : set0_10_05 = true := by decide +kernel

private def set0_10_06 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 82 19 2 0x2000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 19 3 0xc0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 82 19 10 0x30000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 19 11 0x180000000000000000000))
private theorem set0_10_06_ok : set0_10_06 = true := by decide +kernel

private def set0_10_07 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 82 19 18 0x17c0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 19 26 0x800000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 82 19 105 0x40000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 19 112 0x7e0000000000000000000))
private theorem set0_10_07_ok : set0_10_07 = true := by decide +kernel

private def set0_10_08 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 82 26 3 0xc0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 26 11 0x1b0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 82 26 18 0x10000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 26 19 0x1780000000000000000000))
private theorem set0_10_08_ok : set0_10_08 = true := by decide +kernel

private def set0_10_09 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 82 26 105 0x40000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 26 112 0x260000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 82 27 2 0x2000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 27 18 0x60000000000000000000))
private theorem set0_10_09_ok : set0_10_09 = true := by decide +kernel

private def set0_10_10 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 82 27 26 0x1080000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 27 27 0xf00000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 82 27 66 0xf00000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 27 112 0x580000000000000000000))
private theorem set0_10_10_ok : set0_10_10 = true := by decide +kernel

private def set0_10_11 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 82 66 2 0x2000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 66 18 0x60000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 82 66 26 0x1000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 66 27 0xd80000000000000000000))
private theorem set0_10_11_ok : set0_10_11 = true := by decide +kernel

private def set0_10_12 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 82 66 66 0xd80000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 66 67 0x200000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 82 66 86 0x200000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 66 112 0x580000000000000000000))
private theorem set0_10_12_ok : set0_10_12 = true := by decide +kernel

private def set0_10_13 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 82 67 27 0x200000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 86 27 0x200000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 82 105 0 0xf00f800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 105 2 0x9f0000000000000000000))
private theorem set0_10_13_ok : set0_10_13 = true := by decide +kernel

private def set0_10_14 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 82 105 3 0x600000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 105 10 0x600000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 82 105 105 0xff0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 105 112 0xff0000000000000000000))
private theorem set0_10_14_ok : set0_10_14 = true := by decide +kernel

private def set0_10_15 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 82 112 0 0xe003c00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 112 2 0xc000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 82 112 3 0x1ff0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 112 10 0x1010000000000000000000))
private theorem set0_10_15_ok : set0_10_15 = true := by decide +kernel

private def set0_10_16 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 82 112 11 0xfe0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 112 18 0x860000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 82 112 19 0x780000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 112 27 0x780000000000000000000))
private theorem set0_10_16_ok : set0_10_16 = true := by decide +kernel

private def set0_10_17 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 82 112 66 0x780000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 82 112 105 0x1ffc000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 82 112 112 0x1ffc000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 0 0 0xfffffffffffffffffc0007fffffffffffffffff))
private theorem set0_10_17_ok : set0_10_17 = true := by decide +kernel

private def set0_10_18 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 83 0 112 0x3800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 1 1 0x800000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 83 1 105 0x2000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 2 2 0x3000000000000000000))
private theorem set0_10_18_ok : set0_10_18 = true := by decide +kernel

private def set0_10_19 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 83 2 105 0x1c05000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 2 112 0x1804000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 83 3 0 0x2000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 3 2 0x183c000000000000000000))
private theorem set0_10_19_ok : set0_10_19 = true := by decide +kernel

private def set0_10_20 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 83 3 3 0x7c0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 3 10 0x7c0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 83 3 105 0x3f8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 3 112 0x7f8000000000000000000))
private theorem set0_10_20_ok : set0_10_20 = true := by decide +kernel

private def set0_10_21 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 83 10 3 0x1808000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 10 105 0x318000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 83 10 112 0x8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 11 0 0x2000000000000000000000))
private theorem set0_10_21_ok : set0_10_21 = true := by decide +kernel

private def set0_10_22 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 83 11 2 0x14000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 11 3 0x7e0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 83 11 10 0x1868000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 11 11 0x780000000000000000000))
private theorem set0_10_22_ok : set0_10_22 = true := by decide +kernel

private def set0_10_23 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 83 11 18 0x780000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 11 105 0xe0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 83 11 112 0x7f0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 18 2 0x2004000000000000000000))
private theorem set0_10_23_ok : set0_10_23 = true := by decide +kernel

private theorem join0_10 : ((((set0_10_00 &&
    (set0_10_01 &&
    set0_10_02)) &&
    (set0_10_03 &&
    (set0_10_04 &&
    set0_10_05))) &&
    ((set0_10_06 &&
    (set0_10_07 &&
    set0_10_08)) &&
    (set0_10_09 &&
    (set0_10_10 &&
    set0_10_11)))) &&
    (((set0_10_12 &&
    (set0_10_13 &&
    set0_10_14)) &&
    (set0_10_15 &&
    (set0_10_16 &&
    set0_10_17))) &&
    ((set0_10_18 &&
    (set0_10_19 &&
    set0_10_20)) &&
    (set0_10_21 &&
    (set0_10_22 &&
    set0_10_23))))) = true := by
  simp only [set0_10_00_ok, set0_10_01_ok, set0_10_02_ok, set0_10_03_ok, set0_10_04_ok, set0_10_05_ok, set0_10_06_ok, set0_10_07_ok, set0_10_08_ok, set0_10_09_ok, set0_10_10_ok, set0_10_11_ok, set0_10_12_ok, set0_10_13_ok, set0_10_14_ok, set0_10_15_ok, set0_10_16_ok, set0_10_17_ok, set0_10_18_ok, set0_10_19_ok, set0_10_20_ok, set0_10_21_ok, set0_10_22_ok, set0_10_23_ok, Bool.and_true]

theorem verified0_10 : sliceCheck 0 matrixRows0 group0_10 = true := by
  rw [← quickCheck_eq]
  have h := join0_10
  simp only [set0_10_00, set0_10_01, set0_10_02, set0_10_03, set0_10_04, set0_10_05, set0_10_06, set0_10_07, set0_10_08, set0_10_09, set0_10_10, set0_10_11, set0_10_12, set0_10_13, set0_10_14, set0_10_15, set0_10_16, set0_10_17, set0_10_18, set0_10_19, set0_10_20, set0_10_21, set0_10_22, set0_10_23, Bool.and_assoc] at h
  simp only [quickCheck, group0_10, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified0_10
