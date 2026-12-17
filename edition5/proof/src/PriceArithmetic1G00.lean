import NextSparse
import NextRough
import HourRows1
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
  ((NextRough.one 1 fast_matrixRows1 0 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 1 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 2 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 3 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_00_ok : set1_00_00 = true := by decide +kernel

private def set1_00_01 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 4 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 5 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 6 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 7 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_01_ok : set1_00_01 = true := by decide +kernel

private def set1_00_02 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 8 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 9 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 10 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 11 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_02_ok : set1_00_02 = true := by decide +kernel

private def set1_00_03 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 12 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 13 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 14 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 15 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_03_ok : set1_00_03 = true := by decide +kernel

private def set1_00_04 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 16 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 17 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 18 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 19 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_04_ok : set1_00_04 = true := by decide +kernel

private def set1_00_05 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 20 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 21 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 22 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 23 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_05_ok : set1_00_05 = true := by decide +kernel

private def set1_00_06 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 24 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 25 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 26 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 27 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_06_ok : set1_00_06 = true := by decide +kernel

private def set1_00_07 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 28 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 29 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 30 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 31 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_07_ok : set1_00_07 = true := by decide +kernel

private def set1_00_08 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 32 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 33 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 34 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 35 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_08_ok : set1_00_08 = true := by decide +kernel

private def set1_00_09 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 36 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 37 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 38 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 39 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_09_ok : set1_00_09 = true := by decide +kernel

private def set1_00_10 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 40 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 41 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 42 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 43 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_10_ok : set1_00_10 = true := by decide +kernel

private def set1_00_11 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 44 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 45 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 46 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 47 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_11_ok : set1_00_11 = true := by decide +kernel

private def set1_00_12 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 48 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 49 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 50 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 51 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_12_ok : set1_00_12 = true := by decide +kernel

private def set1_00_13 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 52 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 53 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 54 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 55 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_13_ok : set1_00_13 = true := by decide +kernel

private def set1_00_14 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 56 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 57 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 58 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 59 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_14_ok : set1_00_14 = true := by decide +kernel

private def set1_00_15 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 60 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 61 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 62 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 63 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_15_ok : set1_00_15 = true := by decide +kernel

private def set1_00_16 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 64 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 65 1 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 65 112 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [168,171,174,177,179,180,183] 1 fast_matrixRows1 67 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_16_ok : set1_00_16 = true := by decide +kernel

private def set1_00_17 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 64 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 64 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 65 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 65 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_17_ok : set1_00_17 = true := by decide +kernel

private def set1_00_18 : Bool :=
  ((NextSparse.one [174] 1 fast_matrixRows1 66 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 66 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 67 2 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 67 105 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_18_ok : set1_00_18 = true := by decide +kernel

private def set1_00_19 : Bool :=
  ((NextSparse.one [171,177] 1 fast_matrixRows1 66 0 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [171,174,177] 1 fast_matrixRows1 66 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [168,171,174,177,179,183] 1 fast_matrixRows1 67 1 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [168,171,174,177] 1 fast_matrixRows1 67 1 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_19_ok : set1_00_19 = true := by decide +kernel

private def set1_00_20 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 67 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 67 112 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 67 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [177,178,180] 1 fast_matrixRows1 68 112 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_20_ok : set1_00_20 = true := by decide +kernel

private def set1_00_21 : Bool :=
  ((NextSparse.one [174,177] 1 fast_matrixRows1 68 2 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 68 2 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 68 2 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 68 105 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_21_ok : set1_00_21 = true := by decide +kernel

private def set1_00_22 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 68 105 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 68 105 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 68 113 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [177,178] 1 fast_matrixRows1 68 120 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_00_22_ok : set1_00_22 = true := by decide +kernel

private def set1_00_23 : Bool :=
  ((NextSparse.one [174,177,178,180,182] 1 fast_matrixRows1 69 2 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [174,178,182] 1 fast_matrixRows1 68 1 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [178,180,182] 1 fast_matrixRows1 69 2 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [182] 1 fast_matrixRows1 69 2 112 0xfffffffffffffffffffffffffffffffffffffff))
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
  simp only [set1_00_00, set1_00_01, set1_00_02, set1_00_03, set1_00_04, set1_00_05, set1_00_06, set1_00_07, set1_00_08, set1_00_09, set1_00_10, set1_00_11, set1_00_12, set1_00_13, set1_00_14, set1_00_15, set1_00_16, set1_00_17, set1_00_18, set1_00_19, set1_00_20, set1_00_21, set1_00_22, set1_00_23, fast_matrixRows1_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows1 matrix1_well
  rw [matrix1_rows] at table0
  simp only [quickCheck, group1_00, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 0 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 1 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 2 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 3 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 4 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 5 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 6 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 7 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 8 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 9 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 10 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 11 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 12 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 13 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 14 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 15 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 16 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 17 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 18 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 19 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 20 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 21 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 22 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 23 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 24 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 25 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 26 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 27 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 28 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 29 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 30 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 31 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 32 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 33 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 34 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 35 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 36 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 37 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 38 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 39 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 40 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 41 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 42 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 43 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 44 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 45 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 46 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 47 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 48 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 49 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 50 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 51 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 52 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 53 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 54 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 55 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 56 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 57 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 58 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 59 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 60 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 61 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 62 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 63 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 64 0 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 65 1 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 65 112 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.one_imp [168,171,174,177,179,180,183] 1 (fromRows matrixRows1) (by decide) table0 67 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 64 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 64 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 65 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 65 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.one_imp [174] 1 (fromRows matrixRows1) (by decide) table0 66 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 66 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 67 2 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 67 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.one_imp [171,177] 1 (fromRows matrixRows1) (by decide) table0 66 0 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.one_imp [171,174,177] 1 (fromRows matrixRows1) (by decide) table0 66 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.one_imp [168,171,174,177,179,183] 1 (fromRows matrixRows1) (by decide) table0 67 1 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.one_imp [168,171,174,177] 1 (fromRows matrixRows1) (by decide) table0 67 1 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 67 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 67 112 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 67 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [177,178,180] 1 (fromRows matrixRows1) (by decide) table0 68 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.one_imp [174,177] 1 (fromRows matrixRows1) (by decide) table0 68 2 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 68 2 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 68 2 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 68 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 68 105 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 68 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 68 113 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [177,178] 1 (fromRows matrixRows1) (by decide) table0 68 120 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.one_imp [174,177,178,180,182] 1 (fromRows matrixRows1) (by decide) table0 69 2 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.one_imp [174,178,182] 1 (fromRows matrixRows1) (by decide) table0 68 1 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.one_imp [178,180,182] 1 (fromRows matrixRows1) (by decide) table0 69 2 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.one_imp [182] 1 (fromRows matrixRows1) (by decide) table0 69 2 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified1_00
