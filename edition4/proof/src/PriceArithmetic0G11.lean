import PriceWindow
import PriceData0
import PricePlan0

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set0_11_00 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 83 18 3 0x7f0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 18 10 0x8000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 83 18 11 0x1e50000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 18 18 0x10000000000000000000))
private theorem set0_11_00_ok : set0_11_00 = true := by decide +kernel

private def set0_11_01 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 83 18 105 0x20e0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 18 112 0x2630000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 83 19 10 0x20000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 19 11 0x180000000000000000000))
private theorem set0_11_01_ok : set0_11_01 = true := by decide +kernel

private def set0_11_02 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 83 19 18 0x1fc0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 19 112 0x1c0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 83 26 11 0x1a0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 26 18 0x20000000000000000000))
private theorem set0_11_02_ok : set0_11_02 = true := by decide +kernel

private def set0_11_03 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 83 26 19 0x1f00000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 26 112 0x1c0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 83 27 18 0x40000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 27 19 0x80000000000000000000))
private theorem set0_11_03_ok : set0_11_03 = true := by decide +kernel

private def set0_11_04 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 83 27 26 0x1080000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 27 27 0xf00000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 83 27 66 0xf00000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 66 18 0x40000000000000000000))
private theorem set0_11_04_ok : set0_11_04 = true := by decide +kernel

private def set0_11_05 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 83 66 19 0x80000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 66 26 0x1080000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 83 66 27 0xf00000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 66 66 0xf00000000000000000000))
private theorem set0_11_05_ok : set0_11_05 = true := by decide +kernel

private def set0_11_06 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 83 105 0 0x3038000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 105 1 0x801000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 83 105 2 0x7c6000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 105 105 0x7c4000000000000000000))
private theorem set0_11_06_ok : set0_11_06 = true := by decide +kernel

private def set0_11_07 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 83 105 112 0xfc4000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 112 0 0x3008000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 83 112 1 0x3800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 112 2 0x834000000000000000000))
private theorem set0_11_07_ok : set0_11_07 = true := by decide +kernel

private def set0_11_08 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 83 112 3 0x7c0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 112 10 0x7c0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 83 112 105 0xff4000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 83 112 112 0xff4000000000000000000))
private theorem set0_11_08_ok : set0_11_08 = true := by decide +kernel

private def set0_11_09 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 84 0 0 0xfffffffffffffffffe001ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 84 0 2 0x2000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 84 0 3 0xc000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 84 0 10 0xc000000000000000000))
private theorem set0_11_09_ok : set0_11_09 = true := by decide +kernel

private def set0_11_10 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 84 0 105 0xc1e000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 84 0 112 0x80e000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 84 1 3 0x10000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 84 1 112 0x1000000000000000000000))
private theorem set0_11_10_ok : set0_11_10 = true := by decide +kernel

private def set0_11_11 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 84 2 3 0xc20000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 84 2 105 0x1320000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 84 3 2 0x1000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 84 3 3 0x3c0000000000000000000))
private theorem set0_11_11_ok : set0_11_11 = true := by decide +kernel

private def set0_11_12 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 84 3 10 0xff0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 84 3 105 0xc0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 84 3 112 0x7f0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 84 10 3 0x13c0000000000000000000))
private theorem set0_11_12_ok : set0_11_12 = true := by decide +kernel

private def set0_11_13 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 84 10 10 0x10000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 84 10 11 0xee0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 84 10 18 0x20000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 84 10 105 0xc0000000000000000000))
private theorem set0_11_13_ok : set0_11_13 = true := by decide +kernel

private def set0_11_14 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 84 10 112 0x730000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 84 11 10 0x1000000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 84 11 11 0x100000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 84 11 18 0xfc0000000000000000000))
private theorem set0_11_14_ok : set0_11_14 = true := by decide +kernel

private def set0_11_15 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 84 11 112 0xc0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 84 18 10 0x1000000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 84 18 11 0x100000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 84 18 18 0x40000000000000000000))
private theorem set0_11_15_ok : set0_11_15 = true := by decide +kernel

private def set0_11_16 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 84 18 19 0xf00000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 84 18 112 0xc0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 84 19 18 0x80000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 84 19 26 0xf00000000000000000000))
private theorem set0_11_16_ok : set0_11_16 = true := by decide +kernel

private def set0_11_17 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 84 26 19 0x80000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 84 26 26 0x80000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 84 26 27 0xf00000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 84 26 66 0xf00000000000000000000))
private theorem set0_11_17_ok : set0_11_17 = true := by decide +kernel

private def set0_11_18 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 84 105 1 0x1000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 84 105 2 0xbc0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 84 105 3 0x420000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 84 105 10 0x430000000000000000000))
private theorem set0_11_18_ok : set0_11_18 = true := by decide +kernel

private def set0_11_19 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 84 105 105 0x3e0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 84 105 112 0x7f0000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 84 112 0 0x1000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 84 112 2 0xbf0000000000000000000))
private theorem set0_11_19_ok : set0_11_19 = true := by decide +kernel

private def set0_11_20 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 84 112 3 0x400000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 84 112 10 0x400000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 84 112 105 0x3e0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 84 112 112 0x7f0000000000000000000))
private theorem set0_11_20_ok : set0_11_20 = true := by decide +kernel

private def set0_11_21 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 85 0 0 0xffffffffffffffffff003ffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 85 0 2 0x4000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 85 0 3 0xff8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 85 0 10 0x18000000000000000000))
private theorem set0_11_21_ok : set0_11_21 = true := by decide +kernel

private def set0_11_22 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 85 0 11 0xfe0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 85 0 18 0x20000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 85 0 105 0xffc000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 85 0 112 0xffc000000000000000000))
private theorem set0_11_22_ok : set0_11_22 = true := by decide +kernel

private def set0_11_23 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 85 1 18 0x40000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 85 1 19 0x100000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 85 2 18 0x880000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 85 2 19 0x600000000000000000000))
private theorem set0_11_23_ok : set0_11_23 = true := by decide +kernel

private theorem join0_11 : ((((set0_11_00 &&
    (set0_11_01 &&
    set0_11_02)) &&
    (set0_11_03 &&
    (set0_11_04 &&
    set0_11_05))) &&
    ((set0_11_06 &&
    (set0_11_07 &&
    set0_11_08)) &&
    (set0_11_09 &&
    (set0_11_10 &&
    set0_11_11)))) &&
    (((set0_11_12 &&
    (set0_11_13 &&
    set0_11_14)) &&
    (set0_11_15 &&
    (set0_11_16 &&
    set0_11_17))) &&
    ((set0_11_18 &&
    (set0_11_19 &&
    set0_11_20)) &&
    (set0_11_21 &&
    (set0_11_22 &&
    set0_11_23))))) = true := by
  simp only [set0_11_00_ok, set0_11_01_ok, set0_11_02_ok, set0_11_03_ok, set0_11_04_ok, set0_11_05_ok, set0_11_06_ok, set0_11_07_ok, set0_11_08_ok, set0_11_09_ok, set0_11_10_ok, set0_11_11_ok, set0_11_12_ok, set0_11_13_ok, set0_11_14_ok, set0_11_15_ok, set0_11_16_ok, set0_11_17_ok, set0_11_18_ok, set0_11_19_ok, set0_11_20_ok, set0_11_21_ok, set0_11_22_ok, set0_11_23_ok, Bool.and_true]

theorem verified0_11 : sliceCheck 0 matrixRows0 group0_11 = true := by
  rw [← quickCheck_eq]
  have h := join0_11
  simp only [set0_11_00, set0_11_01, set0_11_02, set0_11_03, set0_11_04, set0_11_05, set0_11_06, set0_11_07, set0_11_08, set0_11_09, set0_11_10, set0_11_11, set0_11_12, set0_11_13, set0_11_14, set0_11_15, set0_11_16, set0_11_17, set0_11_18, set0_11_19, set0_11_20, set0_11_21, set0_11_22, set0_11_23, Bool.and_assoc] at h
  simp only [quickCheck, group0_11, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified0_11
