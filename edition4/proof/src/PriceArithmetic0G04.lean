import PriceWindow
import PriceData0
import PricePlan0

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set0_04_00 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 74 2 18 0x900000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 2 105 0x83d200000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 74 2 112 0xff1500000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 3 0 0x1000000000000000000000))
private theorem set0_04_00_ok : set0_04_00 = true := by decide +kernel

private def set0_04_01 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 74 3 1 0x100000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 3 2 0x4200000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 74 3 10 0xfb000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 3 18 0x600000000000000000000))
private theorem set0_04_01_ok : set0_04_01 = true := by decide +kernel

private def set0_04_02 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 74 3 112 0xa00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 10 0 0x1000000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 74 10 2 0x100000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 10 3 0x4200000000000000000))
private theorem set0_04_02_ok : set0_04_02 = true := by decide +kernel

private def set0_04_03 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 74 10 10 0xe0200000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 10 11 0x3000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 74 10 18 0x600000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 10 105 0x100000000000000000))
private theorem set0_04_03_ok : set0_04_03 = true := by decide +kernel

private def set0_04_04 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 74 10 112 0x800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 10 113 0x200000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 74 10 120 0x200000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 11 10 0x1c000000000000000000))
private theorem set0_04_04_ok : set0_04_04 = true := by decide +kernel

private def set0_04_05 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 74 11 18 0x3000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 18 10 0x10000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 74 18 11 0xc000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 18 18 0x3000000000000000000))
private theorem set0_04_05_ok : set0_04_05 = true := by decide +kernel

private def set0_04_06 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 74 19 18 0xc000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 26 18 0x8000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 74 26 19 0x4000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 26 26 0x4000000000000000000))
private theorem set0_04_06_ok : set0_04_06 = true := by decide +kernel

private def set0_04_07 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 74 105 0 0x1e00000003030000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 105 1 0xc300000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 74 105 2 0x9c3800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 105 3 0x200000000000000000000))
private theorem set0_04_07_ok : set0_04_07 = true := by decide +kernel

private def set0_04_08 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 74 105 10 0x600000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 105 105 0x801000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 74 105 112 0xfc1f00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 112 0 0x1f0000000703e980000000000000000))
private theorem set0_04_08_ok : set0_04_08 = true := by decide +kernel

private def set0_04_09 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 74 112 1 0x600000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 112 2 0x8c1000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 74 112 3 0x700000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 112 10 0x700000000000000000000))
private theorem set0_04_09_ok : set0_04_09 = true := by decide +kernel

private def set0_04_10 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 74 112 105 0x841000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 74 112 112 0xfc1600000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 75 0 0 0xfffffffffc0000000000007ffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 75 0 3 0x100000000000000000000))
private theorem set0_04_10_ok : set0_04_10 = true := by decide +kernel

private def set0_04_11 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 75 0 105 0xfc1800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 75 0 112 0x806c00000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 75 1 0 0x200000000000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 75 1 2 0xc00000000000000000))
private theorem set0_04_11_ok : set0_04_11 = true := by decide +kernel

private def set0_04_12 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 75 1 3 0x200000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 75 1 105 0x36400000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 75 1 112 0x38000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 75 2 0 0x1fffffffc000080000000000000000))
private theorem set0_04_12_ok : set0_04_12 = true := by decide +kernel

private def set0_04_13 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 75 2 2 0x300000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 75 2 3 0xc83000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 75 2 11 0x600000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 75 2 105 0x8300000000000000000))
private theorem set0_04_13_ok : set0_04_13 = true := by decide +kernel

private def set0_04_14 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 75 2 112 0x6c0100000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 75 3 0 0x3000000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 75 3 2 0x7c000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 75 3 10 0x983000000000000000000))
private theorem set0_04_14_ok : set0_04_14 = true := by decide +kernel

private def set0_04_15 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 75 3 18 0x600000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 75 3 112 0x101200000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 75 10 0 0x3000000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 75 10 3 0x7c000000000000000000))
private theorem set0_04_15_ok : set0_04_15 = true := by decide +kernel

private def set0_04_16 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 75 10 10 0xe0000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 75 10 11 0x917000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 75 10 18 0xf01000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 75 10 112 0x101000000000000000000))
private theorem set0_04_16_ok : set0_04_16 = true := by decide +kernel

private def set0_04_17 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 75 10 113 0x200000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 75 10 120 0x200000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 75 11 10 0x8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 75 11 18 0x16000000000000000000))
private theorem set0_04_17_ok : set0_04_17 = true := by decide +kernel

private def set0_04_18 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 75 18 11 0x8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 75 18 18 0x12000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 75 18 19 0x4000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 75 18 26 0x4000000000000000000))
private theorem set0_04_18_ok : set0_04_18 = true := by decide +kernel

private def set0_04_19 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 75 19 18 0x8000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 75 26 18 0x8000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 75 105 0 0x1ffffffff000080000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 75 105 1 0x8300000000000000000))
private theorem set0_04_19_ok : set0_04_19 = true := by decide +kernel

private def set0_04_20 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 75 105 2 0xf7000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 75 105 3 0xc00000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 75 105 10 0xf00000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 75 105 112 0x7c1300000000000000000))
private theorem set0_04_20_ok : set0_04_20 = true := by decide +kernel

private def set0_04_21 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 75 112 0 0x3ffffffff038080000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 75 112 1 0x6700000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 75 112 2 0xc1800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 75 112 3 0xe00000000000000000000))
private theorem set0_04_21_ok : set0_04_21 = true := by decide +kernel

private def set0_04_22 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 75 112 10 0xb00000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 75 112 11 0x400000000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 75 112 18 0x400000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 75 112 112 0x7c1300000000000000000))
private theorem set0_04_22_ok : set0_04_22 = true := by decide +kernel

private def set0_04_23 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 76 0 0 0xffffffffffc000000000007ffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 76 0 2 0x800000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 76 0 3 0x3000000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 76 0 105 0x887800000000000000000))
private theorem set0_04_23_ok : set0_04_23 = true := by decide +kernel

private theorem join0_04 : ((((set0_04_00 &&
    (set0_04_01 &&
    set0_04_02)) &&
    (set0_04_03 &&
    (set0_04_04 &&
    set0_04_05))) &&
    ((set0_04_06 &&
    (set0_04_07 &&
    set0_04_08)) &&
    (set0_04_09 &&
    (set0_04_10 &&
    set0_04_11)))) &&
    (((set0_04_12 &&
    (set0_04_13 &&
    set0_04_14)) &&
    (set0_04_15 &&
    (set0_04_16 &&
    set0_04_17))) &&
    ((set0_04_18 &&
    (set0_04_19 &&
    set0_04_20)) &&
    (set0_04_21 &&
    (set0_04_22 &&
    set0_04_23))))) = true := by
  simp only [set0_04_00_ok, set0_04_01_ok, set0_04_02_ok, set0_04_03_ok, set0_04_04_ok, set0_04_05_ok, set0_04_06_ok, set0_04_07_ok, set0_04_08_ok, set0_04_09_ok, set0_04_10_ok, set0_04_11_ok, set0_04_12_ok, set0_04_13_ok, set0_04_14_ok, set0_04_15_ok, set0_04_16_ok, set0_04_17_ok, set0_04_18_ok, set0_04_19_ok, set0_04_20_ok, set0_04_21_ok, set0_04_22_ok, set0_04_23_ok, Bool.and_true]

theorem verified0_04 : sliceCheck 0 matrixRows0 group0_04 = true := by
  rw [← quickCheck_eq]
  have h := join0_04
  simp only [set0_04_00, set0_04_01, set0_04_02, set0_04_03, set0_04_04, set0_04_05, set0_04_06, set0_04_07, set0_04_08, set0_04_09, set0_04_10, set0_04_11, set0_04_12, set0_04_13, set0_04_14, set0_04_15, set0_04_16, set0_04_17, set0_04_18, set0_04_19, set0_04_20, set0_04_21, set0_04_22, set0_04_23, Bool.and_assoc] at h
  simp only [quickCheck, group0_04, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified0_04
