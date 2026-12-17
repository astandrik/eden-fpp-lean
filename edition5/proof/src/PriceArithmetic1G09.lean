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

private def set1_09_00 : Bool :=
  ((NextSparse.one [213,216,219,222,225] 1 fast_matrixRows1 87 0 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,210,211,213,214,216,219,222,223,225,226,228] 1 fast_matrixRows1 86 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,210,213,214,216,219,222,223,225,226,228] 1 fast_matrixRows1 86 0 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216,219,222,225] 1 fast_matrixRows1 87 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_09_00_ok : set1_09_00 = true := by decide +kernel

private def set1_09_01 : Bool :=
  ((NextSparse.one [198,201,204,207,208,209,210,211,212,213,214,215,216,218,219,220,221,222,223,224,225,228] 1 fast_matrixRows1 86 26 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,219] 1 fast_matrixRows1 86 26 67 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,213,216,219,222,225,228] 1 fast_matrixRows1 87 2 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,211,213,216,219,221,222,225,228,229] 1 fast_matrixRows1 87 2 67 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_09_01_ok : set1_09_01 = true := by decide +kernel

private def set1_09_02 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 88 105 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 87 105 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 87 112 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 88 112 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_09_02_ok : set1_09_02 = true := by decide +kernel

private def set1_09_03 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 86 11 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216,222,225] 1 fast_matrixRows1 87 2 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 88 2 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216,219,222,225,228,231] 1 fast_matrixRows1 88 2 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_09_03_ok : set1_09_03 = true := by decide +kernel

private def set1_09_04 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 88 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 88 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 89 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 89 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_09_04_ok : set1_09_04 = true := by decide +kernel

private def set1_09_05 : Bool :=
  ((NextSparse.one [216,219,222,228,231,234] 1 fast_matrixRows1 89 2 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 90 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 93 1 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 93 1 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_09_05_ok : set1_09_05 = true := by decide +kernel

private def set1_09_06 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 90 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 90 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 91 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 91 0 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_09_06_ok : set1_09_06 = true := by decide +kernel

private def set1_09_07 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 90 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 90 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 91 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 91 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_09_07_ok : set1_09_07 = true := by decide +kernel

private def set1_09_08 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 91 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 92 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 92 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 92 0 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_09_08_ok : set1_09_08 = true := by decide +kernel

private def set1_09_09 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 92 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 92 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 93 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 93 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_09_09_ok : set1_09_09 = true := by decide +kernel

private def set1_09_10 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 89 105 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 89 112 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 96 112 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 98 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_09_10_ok : set1_09_10 = true := by decide +kernel

private def set1_09_11 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 93 112 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 94 112 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 95 112 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 97 112 2 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_09_11_ok : set1_09_11 = true := by decide +kernel

private def set1_09_12 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 94 1 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 94 1 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 95 1 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 95 1 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_09_12_ok : set1_09_12 = true := by decide +kernel

private def set1_09_13 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 95 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 95 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 94 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 94 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_09_13_ok : set1_09_13 = true := by decide +kernel

private def set1_09_14 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 96 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 96 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 97 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 97 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_09_14_ok : set1_09_14 = true := by decide +kernel

private def set1_09_15 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 96 1 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 96 1 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 97 1 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 97 1 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_09_15_ok : set1_09_15 = true := by decide +kernel

private def set1_09_16 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 99 1 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 99 1 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 98 1 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 98 1 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_09_16_ok : set1_09_16 = true := by decide +kernel

private def set1_09_17 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 98 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 98 112 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 99 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 99 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_09_17_ok : set1_09_17 = true := by decide +kernel

private def set1_09_18 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 101 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 101 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 100 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 100 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_09_18_ok : set1_09_18 = true := by decide +kernel

private def set1_09_19 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 99 112 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 100 112 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 101 112 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 102 112 2 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_09_19_ok : set1_09_19 = true := by decide +kernel

private def set1_09_20 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 100 1 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 100 1 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 101 1 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 101 1 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_09_20_ok : set1_09_20 = true := by decide +kernel

private def set1_09_21 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 102 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 102 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 103 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 103 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_09_21_ok : set1_09_21 = true := by decide +kernel

private def set1_09_22 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 102 1 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 102 1 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 103 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [270,273,276,278,279,281,282,283,284,285,287,288] 1 fast_matrixRows1 103 0 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_09_22_ok : set1_09_22 = true := by decide +kernel

private def set1_09_23 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 104 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [276,279,282,285] 1 fast_matrixRows1 104 0 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 105 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [285,288] 1 fast_matrixRows1 105 0 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_09_23_ok : set1_09_23 = true := by decide +kernel

private theorem join1_09 : ((((set1_09_00 &&
    (set1_09_01 &&
    set1_09_02)) &&
    (set1_09_03 &&
    (set1_09_04 &&
    set1_09_05))) &&
    ((set1_09_06 &&
    (set1_09_07 &&
    set1_09_08)) &&
    (set1_09_09 &&
    (set1_09_10 &&
    set1_09_11)))) &&
    (((set1_09_12 &&
    (set1_09_13 &&
    set1_09_14)) &&
    (set1_09_15 &&
    (set1_09_16 &&
    set1_09_17))) &&
    ((set1_09_18 &&
    (set1_09_19 &&
    set1_09_20)) &&
    (set1_09_21 &&
    (set1_09_22 &&
    set1_09_23))))) = true := by
  simp only [set1_09_00_ok, set1_09_01_ok, set1_09_02_ok, set1_09_03_ok, set1_09_04_ok, set1_09_05_ok, set1_09_06_ok, set1_09_07_ok, set1_09_08_ok, set1_09_09_ok, set1_09_10_ok, set1_09_11_ok, set1_09_12_ok, set1_09_13_ok, set1_09_14_ok, set1_09_15_ok, set1_09_16_ok, set1_09_17_ok, set1_09_18_ok, set1_09_19_ok, set1_09_20_ok, set1_09_21_ok, set1_09_22_ok, set1_09_23_ok, Bool.and_true]

theorem verified1_09 : sliceCheck 1 matrixRows1 group1_09 = true := by
  rw [← quickCheck_eq]
  have h := join1_09
  simp only [set1_09_00, set1_09_01, set1_09_02, set1_09_03, set1_09_04, set1_09_05, set1_09_06, set1_09_07, set1_09_08, set1_09_09, set1_09_10, set1_09_11, set1_09_12, set1_09_13, set1_09_14, set1_09_15, set1_09_16, set1_09_17, set1_09_18, set1_09_19, set1_09_20, set1_09_21, set1_09_22, set1_09_23, fast_matrixRows1_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows1 matrix1_well
  rw [matrix1_rows] at table0
  simp only [quickCheck, group1_09, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.one_imp [213,216,219,222,225] 1 (fromRows matrixRows1) (by decide) table0 87 0 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextSparse.one_imp [198,201,204,207,210,211,213,214,216,219,222,223,225,226,228] 1 (fromRows matrixRows1) (by decide) table0 86 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextSparse.one_imp [198,201,204,207,210,213,214,216,219,222,223,225,226,228] 1 (fromRows matrixRows1) (by decide) table0 86 0 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.one_imp [213,216,219,222,225] 1 (fromRows matrixRows1) (by decide) table0 87 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextSparse.one_imp [198,201,204,207,208,209,210,211,212,213,214,215,216,218,219,220,221,222,223,224,225,228] 1 (fromRows matrixRows1) (by decide) table0 86 26 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.one_imp [207,210,213,216,219] 1 (fromRows matrixRows1) (by decide) table0 86 26 67 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextSparse.one_imp [204,207,210,213,216,219,222,225,228] 1 (fromRows matrixRows1) (by decide) table0 87 2 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextSparse.one_imp [201,204,207,210,211,213,216,219,221,222,225,228,229] 1 (fromRows matrixRows1) (by decide) table0 87 2 67 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 88 105 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 87 105 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 87 112 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 88 112 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 86 11 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextSparse.one_imp [213,216,222,225] 1 (fromRows matrixRows1) (by decide) table0 87 2 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 88 2 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextSparse.one_imp [213,216,219,222,225,228,231] 1 (fromRows matrixRows1) (by decide) table0 88 2 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 88 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 88 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 89 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 89 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextSparse.one_imp [216,219,222,228,231,234] 1 (fromRows matrixRows1) (by decide) table0 89 2 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 90 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 93 1 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 93 1 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 90 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 90 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 91 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 91 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 90 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 90 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 91 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 91 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 91 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 92 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 92 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 92 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 92 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 92 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 93 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 93 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 89 105 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 89 112 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 96 112 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 98 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 93 112 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 94 112 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 95 112 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 97 112 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 94 1 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 94 1 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 95 1 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 95 1 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 95 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 95 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 94 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 94 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 96 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 96 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 97 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 97 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 96 1 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 96 1 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 97 1 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 97 1 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 99 1 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 99 1 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 98 1 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 98 1 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 98 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 98 112 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 99 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 99 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 101 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 101 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 100 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 100 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 99 112 2 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 100 112 2 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 101 112 2 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 102 112 2 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 100 1 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 100 1 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 101 1 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 101 1 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 102 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 102 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 103 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 103 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 102 1 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 102 1 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 103 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [270,273,276,278,279,281,282,283,284,285,287,288] 1 (fromRows matrixRows1) (by decide) table0 103 0 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 104 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.one_imp [276,279,282,285] 1 (fromRows matrixRows1) (by decide) table0 104 0 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 105 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.one_imp [285,288] 1 (fromRows matrixRows1) (by decide) table0 105 0 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified1_09
