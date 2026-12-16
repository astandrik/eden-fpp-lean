import PriceWindow
import PriceData1
import PricePlan1

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set1_00_00 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 0 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 1 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 2 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 3 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_00_ok : set1_00_00 = true := by decide +kernel

private def set1_00_01 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 4 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 5 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 6 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 7 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_01_ok : set1_00_01 = true := by decide +kernel

private def set1_00_02 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 8 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 9 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 10 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 11 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_02_ok : set1_00_02 = true := by decide +kernel

private def set1_00_03 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 12 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 13 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 14 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 15 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_03_ok : set1_00_03 = true := by decide +kernel

private def set1_00_04 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 16 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 17 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 18 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 19 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_04_ok : set1_00_04 = true := by decide +kernel

private def set1_00_05 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 20 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 21 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 22 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 23 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_05_ok : set1_00_05 = true := by decide +kernel

private def set1_00_06 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 24 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 25 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 26 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 27 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_06_ok : set1_00_06 = true := by decide +kernel

private def set1_00_07 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 28 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 29 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 30 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 31 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_07_ok : set1_00_07 = true := by decide +kernel

private def set1_00_08 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 32 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 33 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 34 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 35 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_08_ok : set1_00_08 = true := by decide +kernel

private def set1_00_09 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 36 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 37 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 38 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 39 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_09_ok : set1_00_09 = true := by decide +kernel

private def set1_00_10 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 40 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 41 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 42 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 43 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_10_ok : set1_00_10 = true := by decide +kernel

private def set1_00_11 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 44 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 45 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 46 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 47 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_11_ok : set1_00_11 = true := by decide +kernel

private def set1_00_12 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 48 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 49 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 50 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 51 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_12_ok : set1_00_12 = true := by decide +kernel

private def set1_00_13 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 52 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 53 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 54 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 55 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_13_ok : set1_00_13 = true := by decide +kernel

private def set1_00_14 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 56 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 57 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 58 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 59 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_14_ok : set1_00_14 = true := by decide +kernel

private def set1_00_15 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 60 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 61 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 62 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 63 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_15_ok : set1_00_15 = true := by decide +kernel

private def set1_00_16 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 64 0 0 0xfffffffffffffffffffffcfffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 64 0 1 0x200000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 64 0 2 0x100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 64 0 105 0x100000000000000000))
private theorem set1_00_16_ok : set1_00_16 = true := by decide +kernel

private def set1_00_17 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 64 0 112 0x300000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 65 0 0 0xfffffffffffffffffffffcfffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 65 0 2 0x100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 65 0 3 0x200000000000000000))
private theorem set1_00_17_ok : set1_00_17 = true := by decide +kernel

private def set1_00_18 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 65 0 10 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 65 0 105 0x300000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 65 0 112 0x300000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 66 0 0 0xfffffffffffffffffffefcfffffffffffffffff))
private theorem set1_00_18_ok : set1_00_18 = true := by decide +kernel

private def set1_00_19 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 66 0 1 0x10000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 66 0 3 0x300000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 66 0 10 0x300000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 66 0 105 0x300000000000000000))
private theorem set1_00_19_ok : set1_00_19 = true := by decide +kernel

private def set1_00_20 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 66 0 112 0x10300000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 67 0 0 0xfffffffffffffffffff87c7ffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 67 0 1 0x60000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 67 0 2 0x8080000000000000000))
private theorem set1_00_20_ok : set1_00_20 = true := by decide +kernel

private def set1_00_21 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 67 0 3 0x10000000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 67 0 10 0x10000000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 67 0 105 0x18280000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 67 0 112 0x78380000000000000000))
private theorem set1_00_21_ok : set1_00_21 = true := by decide +kernel

private def set1_00_22 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 67 1 3 0x100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 67 1 10 0x300000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 67 1 105 0x100000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 67 2 3 0x200000000000000000))
private theorem set1_00_22_ok : set1_00_22 = true := by decide +kernel

private def set1_00_23 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 67 105 3 0x200000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 67 112 3 0x300000000000000000) &&
    (quickJob 1 (fromRows matrixRows1) 67 112 10 0x300000000000000000 &&
    quickJob 1 (fromRows matrixRows1) 67 112 105 0x100000000000000000))
private theorem set1_00_23_ok : set1_00_23 = true := by decide +kernel

private theorem join1_00 : ((((set1_00_00 &&
    (set1_00_01 &&
    set1_00_02)) &&
    (set1_00_03 &&
    (set1_00_04 &&
    set1_00_05))) &&
    ((set1_00_06 &&
    (set1_00_07 &&
    set1_00_08)) &&
    (set1_00_09 &&
    (set1_00_10 &&
    set1_00_11)))) &&
    (((set1_00_12 &&
    (set1_00_13 &&
    set1_00_14)) &&
    (set1_00_15 &&
    (set1_00_16 &&
    set1_00_17))) &&
    ((set1_00_18 &&
    (set1_00_19 &&
    set1_00_20)) &&
    (set1_00_21 &&
    (set1_00_22 &&
    set1_00_23))))) = true := by
  simp only [set1_00_00_ok, set1_00_01_ok, set1_00_02_ok, set1_00_03_ok, set1_00_04_ok, set1_00_05_ok, set1_00_06_ok, set1_00_07_ok, set1_00_08_ok, set1_00_09_ok, set1_00_10_ok, set1_00_11_ok, set1_00_12_ok, set1_00_13_ok, set1_00_14_ok, set1_00_15_ok, set1_00_16_ok, set1_00_17_ok, set1_00_18_ok, set1_00_19_ok, set1_00_20_ok, set1_00_21_ok, set1_00_22_ok, set1_00_23_ok, Bool.and_true]

theorem verified1_00 : sliceCheck 1 matrixRows1 group1_00 = true := by
  rw [← quickCheck_eq]
  have h := join1_00
  simp only [set1_00_00, set1_00_01, set1_00_02, set1_00_03, set1_00_04, set1_00_05, set1_00_06, set1_00_07, set1_00_08, set1_00_09, set1_00_10, set1_00_11, set1_00_12, set1_00_13, set1_00_14, set1_00_15, set1_00_16, set1_00_17, set1_00_18, set1_00_19, set1_00_20, set1_00_21, set1_00_22, set1_00_23, Bool.and_assoc] at h
  simp only [quickCheck, group1_00, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified1_00
