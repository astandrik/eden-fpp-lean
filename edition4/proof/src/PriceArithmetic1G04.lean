import PriceWindow
import PriceData1
import PricePlan1

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set1_04_00 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 71 112 0 0xeff8000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 112 1 0x11000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 71 112 2 0x20000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 71 112 112 0x1000000000000000000))
private theorem set1_04_00_ok : set1_04_00 = true := by decide +kernel

private def set1_04_01 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 72 0 0 0xffffffff9fffffffff80001ffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 72 0 2 0x6000000000000000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 72 0 3 0x7c0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 0 10 0x6c0000000000000000000))
private theorem set1_04_01_ok : set1_04_01 = true := by decide +kernel

private def set1_04_02 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 72 0 11 0x100000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 0 18 0x100000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 72 0 105 0x60000000007f8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 0 112 0x60000000007ec000000000000000000))
private theorem set1_04_02_ok : set1_04_02 = true := by decide +kernel

private def set1_04_03 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 72 1 112 0x10000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 2 2 0x30000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 72 2 3 0x8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 2 10 0x8000000000000000000))
private theorem set1_04_03_ok : set1_04_03 = true := by decide +kernel

private def set1_04_04 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 72 2 105 0x7000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 2 112 0x2000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 72 3 0 0x7e0000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 3 2 0x7800000000000000000))
private theorem set1_04_04_ok : set1_04_04 = true := by decide +kernel

private def set1_04_05 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 72 3 105 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 3 112 0x1800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 72 10 0 0x60000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 10 2 0x6000000000000000000))
private theorem set1_04_05_ok : set1_04_05 = true := by decide +kernel

private def set1_04_06 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 72 10 3 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 10 10 0x1800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 72 10 112 0x1080000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 10 113 0x800000000000000000))
private theorem set1_04_06_ok : set1_04_06 = true := by decide +kernel

private def set1_04_07 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 72 10 120 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 11 2 0x480000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 72 11 3 0xb00000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 11 10 0x100000000000000000))
private theorem set1_04_07_ok : set1_04_07 = true := by decide +kernel

private def set1_04_08 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 72 11 11 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 11 18 0x200000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 72 11 105 0xb80000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 11 112 0x300000000000000000))
private theorem set1_04_08_ok : set1_04_08 = true := by decide +kernel

private def set1_04_09 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 72 11 113 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 12 105 0x400000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 72 12 120 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 15 105 0x400000000000000000))
private theorem set1_04_09_ok : set1_04_09 = true := by decide +kernel

private def set1_04_10 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 72 15 121 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 15 128 0x400000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 72 18 2 0x480000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 18 3 0xb00000000000000000))
private theorem set1_04_10_ok : set1_04_10 = true := by decide +kernel

private def set1_04_11 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 72 18 105 0x680000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 18 112 0x200000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 72 18 113 0x400000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 18 120 0x400000000000000000))
private theorem set1_04_11_ok : set1_04_11 = true := by decide +kernel

private def set1_04_12 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 72 19 10 0x300000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 19 105 0x100000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 72 19 112 0x100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 20 105 0x800000000000000000))
private theorem set1_04_12_ok : set1_04_12 = true := by decide +kernel

private def set1_04_13 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 72 23 105 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 26 10 0x300000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 72 26 105 0x900000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 26 112 0x100000000000000000))
private theorem set1_04_13_ok : set1_04_13 = true := by decide +kernel

private def set1_04_14 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 72 105 0 0x7e0000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 105 2 0x39800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 72 105 3 0x6000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 105 10 0x6000000000000000000))
private theorem set1_04_14_ok : set1_04_14 = true := by decide +kernel

private def set1_04_15 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 72 105 105 0x7800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 105 112 0x2800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 72 105 113 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 105 120 0x1000000000000000000))
private theorem set1_04_15_ok : set1_04_15 = true := by decide +kernel

private def set1_04_16 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 72 112 0 0x7e0000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 112 2 0x38800000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 72 112 3 0x7000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 112 10 0x7000000000000000000))
private theorem set1_04_16_ok : set1_04_16 = true := by decide +kernel

private def set1_04_17 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 72 112 105 0x7800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 112 112 0x12000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 72 112 113 0x800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 112 120 0x800000000000000000))
private theorem set1_04_17_ok : set1_04_17 = true := by decide +kernel

private def set1_04_18 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 72 113 113 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 72 113 120 0x1000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 72 120 112 0x1000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 0 0 0xffffffffcfffffffff00003ffffffffffffffff))
private theorem set1_04_18_ok : set1_04_18 = true := by decide +kernel

private def set1_04_19 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 73 0 1 0x1000000000000000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 0 2 0x2000000000800000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 73 0 3 0x7c0000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 0 11 0x300000000000000000000))
private theorem set1_04_19_ok : set1_04_19 = true := by decide +kernel

private def set1_04_20 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 73 0 18 0x300000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 0 105 0x2000000000ff8000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 73 0 112 0x3000000000fec000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 1 0 0x40000000000000000))
private theorem set1_04_20_ok : set1_04_20 = true := by decide +kernel

private def set1_04_21 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 73 1 3 0x30000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 1 11 0x480000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 73 1 18 0x480000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 1 105 0x4000000000000000000))
private theorem set1_04_21_ok : set1_04_21 = true := by decide +kernel

private def set1_04_22 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 73 2 3 0x8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 2 10 0x70000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 73 2 112 0x12000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 3 0 0x780000000000000000))
private theorem set1_04_22_ok : set1_04_22 = true := by decide +kernel

private def set1_04_23 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 73 3 1 0x2800000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 3 2 0x5000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 73 3 10 0x8000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 73 3 105 0x1000000000000000000))
private theorem set1_04_23_ok : set1_04_23 = true := by decide +kernel

private theorem join1_04 : ((((set1_04_00 &&
    (set1_04_01 &&
    set1_04_02)) &&
    (set1_04_03 &&
    (set1_04_04 &&
    set1_04_05))) &&
    ((set1_04_06 &&
    (set1_04_07 &&
    set1_04_08)) &&
    (set1_04_09 &&
    (set1_04_10 &&
    set1_04_11)))) &&
    (((set1_04_12 &&
    (set1_04_13 &&
    set1_04_14)) &&
    (set1_04_15 &&
    (set1_04_16 &&
    set1_04_17))) &&
    ((set1_04_18 &&
    (set1_04_19 &&
    set1_04_20)) &&
    (set1_04_21 &&
    (set1_04_22 &&
    set1_04_23))))) = true := by
  simp only [set1_04_00_ok, set1_04_01_ok, set1_04_02_ok, set1_04_03_ok, set1_04_04_ok, set1_04_05_ok, set1_04_06_ok, set1_04_07_ok, set1_04_08_ok, set1_04_09_ok, set1_04_10_ok, set1_04_11_ok, set1_04_12_ok, set1_04_13_ok, set1_04_14_ok, set1_04_15_ok, set1_04_16_ok, set1_04_17_ok, set1_04_18_ok, set1_04_19_ok, set1_04_20_ok, set1_04_21_ok, set1_04_22_ok, set1_04_23_ok, Bool.and_true]

theorem verified1_04 : sliceCheck 1 matrixRows1 group1_04 = true := by
  rw [← quickCheck_eq]
  have h := join1_04
  simp only [set1_04_00, set1_04_01, set1_04_02, set1_04_03, set1_04_04, set1_04_05, set1_04_06, set1_04_07, set1_04_08, set1_04_09, set1_04_10, set1_04_11, set1_04_12, set1_04_13, set1_04_14, set1_04_15, set1_04_16, set1_04_17, set1_04_18, set1_04_19, set1_04_20, set1_04_21, set1_04_22, set1_04_23, Bool.and_assoc] at h
  simp only [quickCheck, group1_04, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified1_04
