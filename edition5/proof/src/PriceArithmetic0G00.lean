import NextSparse
import NextRough
import HourRows0
import PriceWindow
import PriceData0
import PricePlan0

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set0_00_00 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 0 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 1 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 2 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 3 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_00_00_ok : set0_00_00 = true := by decide +kernel

private def set0_00_01 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 4 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 5 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 6 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 7 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_00_01_ok : set0_00_01 = true := by decide +kernel

private def set0_00_02 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 8 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 9 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 10 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 11 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_00_02_ok : set0_00_02 = true := by decide +kernel

private def set0_00_03 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 12 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 13 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 14 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 15 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_00_03_ok : set0_00_03 = true := by decide +kernel

private def set0_00_04 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 16 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 17 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 18 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 19 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_00_04_ok : set0_00_04 = true := by decide +kernel

private def set0_00_05 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 20 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 21 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 22 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 23 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_00_05_ok : set0_00_05 = true := by decide +kernel

private def set0_00_06 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 24 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 25 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 26 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 27 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_00_06_ok : set0_00_06 = true := by decide +kernel

private def set0_00_07 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 28 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 29 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 30 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 31 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_00_07_ok : set0_00_07 = true := by decide +kernel

private def set0_00_08 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 32 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 33 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 34 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 35 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_00_08_ok : set0_00_08 = true := by decide +kernel

private def set0_00_09 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 36 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 37 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 38 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 39 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_00_09_ok : set0_00_09 = true := by decide +kernel

private def set0_00_10 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 40 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 41 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 42 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 43 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_00_10_ok : set0_00_10 = true := by decide +kernel

private def set0_00_11 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 44 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 45 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 46 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 47 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_00_11_ok : set0_00_11 = true := by decide +kernel

private def set0_00_12 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 48 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 49 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 50 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 51 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_00_12_ok : set0_00_12 = true := by decide +kernel

private def set0_00_13 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 52 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 53 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 54 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 55 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_00_13_ok : set0_00_13 = true := by decide +kernel

private def set0_00_14 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 56 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 57 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 58 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 59 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_00_14_ok : set0_00_14 = true := by decide +kernel

private def set0_00_15 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 60 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 61 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 62 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 63 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_00_15_ok : set0_00_15 = true := by decide +kernel

private def set0_00_16 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 64 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 84 106 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 84 109 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 101 3 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_00_16_ok : set0_00_16 = true := by decide +kernel

private def set0_00_17 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 85 105 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 85 113 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 85 121 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 85 128 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_00_17_ok : set0_00_17 = true := by decide +kernel

private def set0_00_18 : Bool :=
  ((NextSparse.one [261,264,267,268,269,270,271,272,273,275,276,279] 0 fast_matrixRows0 101 10 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 101 105 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [270,273,276,279] 0 fast_matrixRows0 102 10 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [273] 0 fast_matrixRows0 103 10 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_00_18_ok : set0_00_18 = true := by decide +kernel

private def set0_00_19 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 101 112 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 102 3 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 102 105 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 104 10 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_00_19_ok : set0_00_19 = true := by decide +kernel

private def set0_00_20 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 102 112 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 103 3 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 103 105 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 105 10 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_00_20_ok : set0_00_20 = true := by decide +kernel

private def set0_00_21 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 103 112 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 104 3 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 104 105 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 106 10 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_00_21_ok : set0_00_21 = true := by decide +kernel

private def set0_00_22 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 104 112 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 105 3 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 105 105 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 107 10 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_00_22_ok : set0_00_22 = true := by decide +kernel

private def set0_00_23 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 105 112 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 106 3 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 106 105 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 108 10 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_00_23_ok : set0_00_23 = true := by decide +kernel

private theorem join0_00 : ((((set0_00_00 &&
    (set0_00_01 &&
    set0_00_02)) &&
    (set0_00_03 &&
    (set0_00_04 &&
    set0_00_05))) &&
    ((set0_00_06 &&
    (set0_00_07 &&
    set0_00_08)) &&
    (set0_00_09 &&
    (set0_00_10 &&
    set0_00_11)))) &&
    (((set0_00_12 &&
    (set0_00_13 &&
    set0_00_14)) &&
    (set0_00_15 &&
    (set0_00_16 &&
    set0_00_17))) &&
    ((set0_00_18 &&
    (set0_00_19 &&
    set0_00_20)) &&
    (set0_00_21 &&
    (set0_00_22 &&
    set0_00_23))))) = true := by
  simp only [set0_00_00_ok, set0_00_01_ok, set0_00_02_ok, set0_00_03_ok, set0_00_04_ok, set0_00_05_ok, set0_00_06_ok, set0_00_07_ok, set0_00_08_ok, set0_00_09_ok, set0_00_10_ok, set0_00_11_ok, set0_00_12_ok, set0_00_13_ok, set0_00_14_ok, set0_00_15_ok, set0_00_16_ok, set0_00_17_ok, set0_00_18_ok, set0_00_19_ok, set0_00_20_ok, set0_00_21_ok, set0_00_22_ok, set0_00_23_ok, Bool.and_true]

theorem verified0_00 : sliceCheck 0 matrixRows0 group0_00 = true := by
  rw [← quickCheck_eq]
  have h := join0_00
  simp only [set0_00_00, set0_00_01, set0_00_02, set0_00_03, set0_00_04, set0_00_05, set0_00_06, set0_00_07, set0_00_08, set0_00_09, set0_00_10, set0_00_11, set0_00_12, set0_00_13, set0_00_14, set0_00_15, set0_00_16, set0_00_17, set0_00_18, set0_00_19, set0_00_20, set0_00_21, set0_00_22, set0_00_23, fast_matrixRows0_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows0 matrix0_well
  rw [matrix0_rows] at table0
  simp only [quickCheck, group0_00, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 0 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 1 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 2 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 3 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 4 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 5 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 6 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 7 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 8 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 9 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 10 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 11 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 12 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 13 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 14 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 15 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 16 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 17 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 18 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 19 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 20 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 21 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 22 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 23 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 24 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 25 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 26 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 27 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 28 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 29 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 30 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 31 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 32 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 33 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 34 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 35 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 36 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 37 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 38 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 39 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 40 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 41 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 42 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 43 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 44 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 45 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 46 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 47 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 48 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 49 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 50 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 51 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 52 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 53 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 54 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 55 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 56 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 57 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 58 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 59 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 60 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 61 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 62 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 63 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 64 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 84 106 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 84 109 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 101 3 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 85 105 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 85 113 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 85 121 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 85 128 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.one_imp [261,264,267,268,269,270,271,272,273,275,276,279] 0 (fromRows matrixRows0) (by decide) table0 101 10 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 101 105 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextSparse.one_imp [270,273,276,279] 0 (fromRows matrixRows0) (by decide) table0 102 10 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [273] 0 (fromRows matrixRows0) (by decide) table0 103 10 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 101 112 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 102 3 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 102 105 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 104 10 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 102 112 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 103 3 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 103 105 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 105 10 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 103 112 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 104 3 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 104 105 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 106 10 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 104 112 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 105 3 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 105 105 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 107 10 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 105 112 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 106 3 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 106 105 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 108 10 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified0_00
