import NextSparse
import NextRough
import HourRows2
import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_00_00 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 0 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 1 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 2 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 3 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_00_ok : set2_00_00 = true := by decide +kernel

private def set2_00_01 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 4 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 5 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 6 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 7 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_01_ok : set2_00_01 = true := by decide +kernel

private def set2_00_02 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 8 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 9 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 10 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 11 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_02_ok : set2_00_02 = true := by decide +kernel

private def set2_00_03 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 12 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 13 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 14 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 15 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_03_ok : set2_00_03 = true := by decide +kernel

private def set2_00_04 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 16 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 17 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 18 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 19 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_04_ok : set2_00_04 = true := by decide +kernel

private def set2_00_05 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 20 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 21 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 22 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 23 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_05_ok : set2_00_05 = true := by decide +kernel

private def set2_00_06 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 24 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 25 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 26 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 27 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_06_ok : set2_00_06 = true := by decide +kernel

private def set2_00_07 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 28 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 29 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 30 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 31 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_07_ok : set2_00_07 = true := by decide +kernel

private def set2_00_08 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 32 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 33 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 34 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 35 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_08_ok : set2_00_08 = true := by decide +kernel

private def set2_00_09 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 36 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 37 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 38 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 39 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_09_ok : set2_00_09 = true := by decide +kernel

private def set2_00_10 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 40 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 41 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 42 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 43 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_10_ok : set2_00_10 = true := by decide +kernel

private def set2_00_11 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 44 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 45 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 46 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 47 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_11_ok : set2_00_11 = true := by decide +kernel

private def set2_00_12 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 48 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 49 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 50 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 51 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_12_ok : set2_00_12 = true := by decide +kernel

private def set2_00_13 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 52 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 53 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 54 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 55 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_13_ok : set2_00_13 = true := by decide +kernel

private def set2_00_14 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 56 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 57 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 58 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 59 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_14_ok : set2_00_14 = true := by decide +kernel

private def set2_00_15 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 60 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 61 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 62 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 63 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_15_ok : set2_00_15 = true := by decide +kernel

private def set2_00_16 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 64 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 65 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 66 1 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 66 112 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_16_ok : set2_00_16 = true := by decide +kernel

private def set2_00_17 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 130 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 131 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 132 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 133 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_17_ok : set2_00_17 = true := by decide +kernel

private def set2_00_18 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 134 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 135 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 136 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 137 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_18_ok : set2_00_18 = true := by decide +kernel

private def set2_00_19 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 138 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 139 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 140 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 141 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_19_ok : set2_00_19 = true := by decide +kernel

private def set2_00_20 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 142 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 143 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 144 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 145 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_20_ok : set2_00_20 = true := by decide +kernel

private def set2_00_21 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 146 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 147 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 148 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 149 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_21_ok : set2_00_21 = true := by decide +kernel

private def set2_00_22 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 150 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 151 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 152 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 153 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_22_ok : set2_00_22 = true := by decide +kernel

private def set2_00_23 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 154 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 155 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 156 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 157 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_23_ok : set2_00_23 = true := by decide +kernel

private theorem join2_00 : ((((set2_00_00 &&
    (set2_00_01 &&
    set2_00_02)) &&
    (set2_00_03 &&
    (set2_00_04 &&
    set2_00_05))) &&
    ((set2_00_06 &&
    (set2_00_07 &&
    set2_00_08)) &&
    (set2_00_09 &&
    (set2_00_10 &&
    set2_00_11)))) &&
    (((set2_00_12 &&
    (set2_00_13 &&
    set2_00_14)) &&
    (set2_00_15 &&
    (set2_00_16 &&
    set2_00_17))) &&
    ((set2_00_18 &&
    (set2_00_19 &&
    set2_00_20)) &&
    (set2_00_21 &&
    (set2_00_22 &&
    set2_00_23))))) = true := by
  simp only [set2_00_00_ok, set2_00_01_ok, set2_00_02_ok, set2_00_03_ok, set2_00_04_ok, set2_00_05_ok, set2_00_06_ok, set2_00_07_ok, set2_00_08_ok, set2_00_09_ok, set2_00_10_ok, set2_00_11_ok, set2_00_12_ok, set2_00_13_ok, set2_00_14_ok, set2_00_15_ok, set2_00_16_ok, set2_00_17_ok, set2_00_18_ok, set2_00_19_ok, set2_00_20_ok, set2_00_21_ok, set2_00_22_ok, set2_00_23_ok, Bool.and_true]

theorem verified2_00 : sliceCheck 2 matrixRows2 group2_00 = true := by
  rw [← quickCheck_eq]
  have h := join2_00
  simp only [set2_00_00, set2_00_01, set2_00_02, set2_00_03, set2_00_04, set2_00_05, set2_00_06, set2_00_07, set2_00_08, set2_00_09, set2_00_10, set2_00_11, set2_00_12, set2_00_13, set2_00_14, set2_00_15, set2_00_16, set2_00_17, set2_00_18, set2_00_19, set2_00_20, set2_00_21, set2_00_22, set2_00_23, fast_matrixRows2_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows2 matrix2_well
  rw [matrix2_rows] at table0
  simp only [quickCheck, group2_00, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 0 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 1 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 2 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 3 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 4 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 5 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 6 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 7 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 8 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 9 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 10 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 11 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 12 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 13 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 14 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 15 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 16 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 17 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 18 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 19 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 20 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 21 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 22 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 23 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 24 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 25 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 26 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 27 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 28 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 29 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 30 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 31 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 32 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 33 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 34 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 35 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 36 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 37 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 38 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 39 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 40 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 41 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 42 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 43 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 44 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 45 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 46 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 47 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 48 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 49 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 50 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 51 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 52 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 53 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 54 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 55 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 56 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 57 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 58 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 59 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 60 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 61 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 62 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 63 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 64 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 65 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 66 1 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 66 112 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 130 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 131 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 132 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 133 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 134 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 135 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 136 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 137 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 138 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 139 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 140 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 141 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 142 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 143 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 144 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 145 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 146 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 147 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 148 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 149 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 150 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 151 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 152 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 153 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 154 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 155 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 156 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 157 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified2_00
