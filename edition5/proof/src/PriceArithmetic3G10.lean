import NextSparse
import NextRough
import HourRows3
import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_10_00 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 1 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 1 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 1 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,205,207,209] 3 fast_matrixRows3 77 121 117 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_10_00_ok : set3_10_00 = true := by decide +kernel

private def set3_10_01 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 6 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 7 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 6 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 7 0 2 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_10_01_ok : set3_10_01 = true := by decide +kernel

private def set3_10_02 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 9 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 9 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 13 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 13 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_10_02_ok : set3_10_02 = true := by decide +kernel

private def set3_10_03 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 14 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 15 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 14 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 15 0 2 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_10_03_ok : set3_10_03 = true := by decide +kernel

private def set3_10_04 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 17 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 17 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 21 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 21 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_10_04_ok : set3_10_04 = true := by decide +kernel

private def set3_10_05 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 22 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 23 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 22 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 23 0 2 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_10_05_ok : set3_10_05 = true := by decide +kernel

private def set3_10_06 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 25 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 25 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 29 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 29 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_10_06_ok : set3_10_06 = true := by decide +kernel

private def set3_10_07 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 26 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 27 0 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 26 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 27 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_10_07_ok : set3_10_07 = true := by decide +kernel

private def set3_10_08 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 33 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 33 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 37 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 37 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_10_08_ok : set3_10_08 = true := by decide +kernel

private def set3_10_09 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 34 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 35 0 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 34 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 35 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_10_09_ok : set3_10_09 = true := by decide +kernel

private def set3_10_10 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 41 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 41 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 45 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 45 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_10_10_ok : set3_10_10 = true := by decide +kernel

private def set3_10_11 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 42 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 43 0 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 42 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 43 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_10_11_ok : set3_10_11 = true := by decide +kernel

private def set3_10_12 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 49 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 49 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 53 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 53 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_10_12_ok : set3_10_12 = true := by decide +kernel

private def set3_10_13 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 50 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 51 0 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 50 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 51 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_10_13_ok : set3_10_13 = true := by decide +kernel

private def set3_10_14 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 57 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 57 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 61 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 61 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_10_14_ok : set3_10_14 = true := by decide +kernel

private def set3_10_15 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 58 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 59 0 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 58 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 59 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_10_15_ok : set3_10_15 = true := by decide +kernel

private def set3_10_16 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 65 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 66 0 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 65 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 66 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_10_16_ok : set3_10_16 = true := by decide +kernel

private def set3_10_17 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 67 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 67 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 66 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 67 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_10_17_ok : set3_10_17 = true := by decide +kernel

private def set3_10_18 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 70 105 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 70 2 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 70 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186] 3 fast_matrixRows3 71 3 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_10_18_ok : set3_10_18 = true := by decide +kernel

private def set3_10_19 : Bool :=
  ((NextSparse.one [189,192] 3 fast_matrixRows3 75 20 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195] 3 fast_matrixRows3 75 11 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 75 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 3 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_10_19_ok : set3_10_19 = true := by decide +kernel

private def set3_10_20 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 71 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 73 3 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [186] 3 fast_matrixRows3 71 105 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 72 4 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_10_20_ok : set3_10_20 = true := by decide +kernel

private def set3_10_21 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 73 3 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189] 3 fast_matrixRows3 74 11 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 73 113 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 73 120 2 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_10_21_ok : set3_10_21 = true := by decide +kernel

private def set3_10_22 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 73 10 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 73 10 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [189,192] 3 fast_matrixRows3 75 26 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192] 3 fast_matrixRows3 75 26 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_10_22_ok : set3_10_22 = true := by decide +kernel

private def set3_10_23 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 73 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 75 3 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 74 3 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195,198,201] 3 fast_matrixRows3 76 19 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_10_23_ok : set3_10_23 = true := by decide +kernel

private theorem join3_10 : ((((set3_10_00 &&
    (set3_10_01 &&
    set3_10_02)) &&
    (set3_10_03 &&
    (set3_10_04 &&
    set3_10_05))) &&
    ((set3_10_06 &&
    (set3_10_07 &&
    set3_10_08)) &&
    (set3_10_09 &&
    (set3_10_10 &&
    set3_10_11)))) &&
    (((set3_10_12 &&
    (set3_10_13 &&
    set3_10_14)) &&
    (set3_10_15 &&
    (set3_10_16 &&
    set3_10_17))) &&
    ((set3_10_18 &&
    (set3_10_19 &&
    set3_10_20)) &&
    (set3_10_21 &&
    (set3_10_22 &&
    set3_10_23))))) = true := by
  simp only [set3_10_00_ok, set3_10_01_ok, set3_10_02_ok, set3_10_03_ok, set3_10_04_ok, set3_10_05_ok, set3_10_06_ok, set3_10_07_ok, set3_10_08_ok, set3_10_09_ok, set3_10_10_ok, set3_10_11_ok, set3_10_12_ok, set3_10_13_ok, set3_10_14_ok, set3_10_15_ok, set3_10_16_ok, set3_10_17_ok, set3_10_18_ok, set3_10_19_ok, set3_10_20_ok, set3_10_21_ok, set3_10_22_ok, set3_10_23_ok, Bool.and_true]

theorem verified3_10 : sliceCheck 3 matrixRows3 group3_10 = true := by
  rw [← quickCheck_eq]
  have h := join3_10
  simp only [set3_10_00, set3_10_01, set3_10_02, set3_10_03, set3_10_04, set3_10_05, set3_10_06, set3_10_07, set3_10_08, set3_10_09, set3_10_10, set3_10_11, set3_10_12, set3_10_13, set3_10_14, set3_10_15, set3_10_16, set3_10_17, set3_10_18, set3_10_19, set3_10_20, set3_10_21, set3_10_22, set3_10_23, fast_matrixRows3_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows3 matrix3_well
  rw [matrix3_rows] at table0
  simp only [quickCheck, group3_10, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 1 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 1 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 1 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.one_imp [198,201,204,205,207,209] 3 (fromRows matrixRows3) (by decide) table0 77 121 117 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 6 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 7 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 6 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 7 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 9 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 9 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 13 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 13 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 14 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 15 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 14 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 15 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 17 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 17 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 21 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 21 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 22 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 23 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 22 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 23 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 25 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 25 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 29 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 29 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 26 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 27 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 26 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 27 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 33 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 33 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 37 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 37 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 34 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 35 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 34 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 35 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 41 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 41 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 45 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 45 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 42 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 43 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 42 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 43 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 49 0 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 49 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 53 0 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 53 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 50 0 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 51 0 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 50 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 51 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 57 0 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 57 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 61 0 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 61 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 58 0 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 59 0 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 58 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 59 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 65 0 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 66 0 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 65 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 66 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 67 0 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 67 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 66 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 67 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 70 105 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 70 2 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 70 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [186] 3 (fromRows matrixRows3) (by decide) table0 71 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.one_imp [189,192] 3 (fromRows matrixRows3) (by decide) table0 75 20 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.one_imp [192,195] 3 (fromRows matrixRows3) (by decide) table0 75 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 75 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 71 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 73 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.one_imp [186] 3 (fromRows matrixRows3) (by decide) table0 71 105 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 72 4 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 73 3 2 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextSparse.one_imp [189] 3 (fromRows matrixRows3) (by decide) table0 74 11 2 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 73 113 2 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 73 120 2 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 73 10 2 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 73 10 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.one_imp [189,192] 3 (fromRows matrixRows3) (by decide) table0 75 26 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [189,192] 3 (fromRows matrixRows3) (by decide) table0 75 26 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 73 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 75 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 74 3 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.one_imp [192,195,198,201] 3 (fromRows matrixRows3) (by decide) table0 76 19 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified3_10
