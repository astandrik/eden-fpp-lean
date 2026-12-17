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

private def set1_05_00 : Bool :=
  ((NextSparse.one [201] 1 fast_matrixRows1 78 27 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192,195,197,198,200,201,204,207] 1 fast_matrixRows1 78 66 27 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204] 1 fast_matrixRows1 78 3 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201] 1 fast_matrixRows1 78 11 27 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_05_00_ok : set1_05_00 = true := by decide +kernel

private def set1_05_01 : Bool :=
  ((NextSparse.one [195,198,201] 1 fast_matrixRows1 78 18 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201] 1 fast_matrixRows1 78 18 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [195,198,201,204] 1 fast_matrixRows1 78 18 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,209,210,211,212,213,214,215,216,219,220,221,222] 1 fast_matrixRows1 83 0 25 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_05_01_ok : set1_05_01 = true := by decide +kernel

private def set1_05_02 : Bool :=
  ((NextSparse.one [195,198,201] 1 fast_matrixRows1 77 26 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198] 1 fast_matrixRows1 77 26 86 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [189,195,198,201,204,207] 1 fast_matrixRows1 78 26 67 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201] 1 fast_matrixRows1 78 26 86 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_05_02_ok : set1_05_02 = true := by decide +kernel

private def set1_05_03 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 78 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 78 105 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207] 1 fast_matrixRows1 78 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207] 1 fast_matrixRows1 78 112 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_05_03_ok : set1_05_03 = true := by decide +kernel

private def set1_05_04 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 78 105 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 78 105 49 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 78 105 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 78 105 69 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_05_04_ok : set1_05_04 = true := by decide +kernel

private def set1_05_05 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 78 105 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201] 1 fast_matrixRows1 78 113 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201] 1 fast_matrixRows1 78 113 67 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 78 113 86 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_05_05_ok : set1_05_05 = true := by decide +kernel

private def set1_05_06 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 78 105 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 78 105 28 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207] 1 fast_matrixRows1 78 112 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207] 1 fast_matrixRows1 78 112 28 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_05_06_ok : set1_05_06 = true := by decide +kernel

private def set1_05_07 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 78 105 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 78 105 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207] 1 fast_matrixRows1 78 112 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207] 1 fast_matrixRows1 78 112 121 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_05_07_ok : set1_05_07 = true := by decide +kernel

private def set1_05_08 : Bool :=
  ((NextSparse.one [201] 1 fast_matrixRows1 78 105 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 78 105 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207] 1 fast_matrixRows1 78 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207] 1 fast_matrixRows1 78 112 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_05_08_ok : set1_05_08 = true := by decide +kernel

private def set1_05_09 : Bool :=
  ((NextSparse.one [183,186,188,189,192,195] 1 fast_matrixRows1 74 26 15 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,185,186,188,189,192,195,198] 1 fast_matrixRows1 74 26 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [219,222,225] 1 fast_matrixRows1 84 112 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 84 112 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_05_09_ok : set1_05_09 = true := by decide +kernel

private def set1_05_10 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 75 86 23 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 75 86 29 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [192,195,198,200,201,202,204,205,206,207,208,209,210,212] 1 fast_matrixRows1 79 2 29 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207] 1 fast_matrixRows1 79 2 30 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_05_10_ok : set1_05_10 = true := by decide +kernel

private def set1_05_11 : Bool :=
  ((NextSparse.one [201] 1 fast_matrixRows1 79 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 79 3 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 79 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 79 105 19 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_05_11_ok : set1_05_11 = true := by decide +kernel

private def set1_05_12 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 79 3 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 79 3 68 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201] 1 fast_matrixRows1 79 3 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,207] 1 fast_matrixRows1 79 3 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_05_12_ok : set1_05_12 = true := by decide +kernel

private def set1_05_13 : Bool :=
  ((NextSparse.one [207] 1 fast_matrixRows1 79 3 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201] 1 fast_matrixRows1 79 3 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 79 105 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 79 105 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_05_13_ok : set1_05_13 = true := by decide +kernel

private def set1_05_14 : Bool :=
  ((NextSparse.one [201,204,207] 1 fast_matrixRows1 79 3 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 79 11 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207] 1 fast_matrixRows1 79 11 67 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 79 11 86 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_05_14_ok : set1_05_14 = true := by decide +kernel

private def set1_05_15 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 79 11 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 79 11 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207] 1 fast_matrixRows1 79 18 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192,195,198,200,201,204,206,207] 1 fast_matrixRows1 79 18 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_05_15_ok : set1_05_15 = true := by decide +kernel

private def set1_05_16 : Bool :=
  ((NextSparse.one [195,201,204,207] 1 fast_matrixRows1 79 18 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207] 1 fast_matrixRows1 79 18 49 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207] 1 fast_matrixRows1 79 18 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,206,207] 1 fast_matrixRows1 79 18 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_05_16_ok : set1_05_16 = true := by decide +kernel

private def set1_05_17 : Bool :=
  ((NextSparse.one [204] 1 fast_matrixRows1 79 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,210] 1 fast_matrixRows1 79 11 120 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207] 1 fast_matrixRows1 81 3 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,206,207,208,209,210,211,212,213,214,215,216,217,218,219,220,222] 1 fast_matrixRows1 84 10 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_05_17_ok : set1_05_17 = true := by decide +kernel

private def set1_05_18 : Bool :=
  ((NextSparse.one [195,198,201,204,207] 1 fast_matrixRows1 79 26 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 79 26 68 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207] 1 fast_matrixRows1 79 26 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,200,201,203,204,207] 1 fast_matrixRows1 79 26 86 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_05_18_ok : set1_05_18 = true := by decide +kernel

private def set1_05_19 : Bool :=
  ((NextSparse.one [204] 1 fast_matrixRows1 79 105 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 79 105 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207] 1 fast_matrixRows1 80 3 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207] 1 fast_matrixRows1 80 3 86 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_05_19_ok : set1_05_19 = true := by decide +kernel

private def set1_05_20 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 79 3 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192,195,198,200,201,204,207] 1 fast_matrixRows1 79 10 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204] 1 fast_matrixRows1 80 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204] 1 fast_matrixRows1 80 3 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_05_20_ok : set1_05_20 = true := by decide +kernel

private def set1_05_21 : Bool :=
  ((NextSparse.one [204,207,208,210,211] 1 fast_matrixRows1 79 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 1 fast_matrixRows1 79 112 15 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,211] 1 fast_matrixRows1 79 112 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210] 1 fast_matrixRows1 79 112 29 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_05_21_ok : set1_05_21 = true := by decide +kernel

private def set1_05_22 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 79 112 30 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,208,210] 1 fast_matrixRows1 79 112 32 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,208,209,210,211,213] 1 fast_matrixRows1 79 112 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210] 1 fast_matrixRows1 79 112 68 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_05_22_ok : set1_05_22 = true := by decide +kernel

private def set1_05_23 : Bool :=
  ((NextSparse.one [207,213] 1 fast_matrixRows1 84 18 87 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,216,219] 1 fast_matrixRows1 84 18 88 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204] 1 fast_matrixRows1 80 19 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,213,214,215,216] 1 fast_matrixRows1 83 18 88 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_05_23_ok : set1_05_23 = true := by decide +kernel

private theorem join1_05 : ((((set1_05_00 &&
    (set1_05_01 &&
    set1_05_02)) &&
    (set1_05_03 &&
    (set1_05_04 &&
    set1_05_05))) &&
    ((set1_05_06 &&
    (set1_05_07 &&
    set1_05_08)) &&
    (set1_05_09 &&
    (set1_05_10 &&
    set1_05_11)))) &&
    (((set1_05_12 &&
    (set1_05_13 &&
    set1_05_14)) &&
    (set1_05_15 &&
    (set1_05_16 &&
    set1_05_17))) &&
    ((set1_05_18 &&
    (set1_05_19 &&
    set1_05_20)) &&
    (set1_05_21 &&
    (set1_05_22 &&
    set1_05_23))))) = true := by
  simp only [set1_05_00_ok, set1_05_01_ok, set1_05_02_ok, set1_05_03_ok, set1_05_04_ok, set1_05_05_ok, set1_05_06_ok, set1_05_07_ok, set1_05_08_ok, set1_05_09_ok, set1_05_10_ok, set1_05_11_ok, set1_05_12_ok, set1_05_13_ok, set1_05_14_ok, set1_05_15_ok, set1_05_16_ok, set1_05_17_ok, set1_05_18_ok, set1_05_19_ok, set1_05_20_ok, set1_05_21_ok, set1_05_22_ok, set1_05_23_ok, Bool.and_true]

theorem verified1_05 : sliceCheck 1 matrixRows1 group1_05 = true := by
  rw [← quickCheck_eq]
  have h := join1_05
  simp only [set1_05_00, set1_05_01, set1_05_02, set1_05_03, set1_05_04, set1_05_05, set1_05_06, set1_05_07, set1_05_08, set1_05_09, set1_05_10, set1_05_11, set1_05_12, set1_05_13, set1_05_14, set1_05_15, set1_05_16, set1_05_17, set1_05_18, set1_05_19, set1_05_20, set1_05_21, set1_05_22, set1_05_23, fast_matrixRows1_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows1 matrix1_well
  rw [matrix1_rows] at table0
  simp only [quickCheck, group1_05, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.one_imp [201] 1 (fromRows matrixRows1) (by decide) table0 78 27 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextSparse.one_imp [189,192,195,197,198,200,201,204,207] 1 (fromRows matrixRows1) (by decide) table0 78 66 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextSparse.one_imp [204] 1 (fromRows matrixRows1) (by decide) table0 78 3 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.one_imp [201] 1 (fromRows matrixRows1) (by decide) table0 78 11 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextSparse.one_imp [195,198,201] 1 (fromRows matrixRows1) (by decide) table0 78 18 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.one_imp [195,198,201] 1 (fromRows matrixRows1) (by decide) table0 78 18 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextSparse.one_imp [195,198,201,204] 1 (fromRows matrixRows1) (by decide) table0 78 18 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextSparse.one_imp [198,201,204,207,209,210,211,212,213,214,215,216,219,220,221,222] 1 (fromRows matrixRows1) (by decide) table0 83 0 25 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextSparse.one_imp [195,198,201] 1 (fromRows matrixRows1) (by decide) table0 77 26 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextSparse.one_imp [198] 1 (fromRows matrixRows1) (by decide) table0 77 26 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextSparse.one_imp [189,195,198,201,204,207] 1 (fromRows matrixRows1) (by decide) table0 78 26 67 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextSparse.one_imp [201] 1 (fromRows matrixRows1) (by decide) table0 78 26 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 78 105 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 78 105 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextSparse.one_imp [204,207] 1 (fromRows matrixRows1) (by decide) table0 78 112 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextSparse.one_imp [204,207] 1 (fromRows matrixRows1) (by decide) table0 78 112 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 78 105 32 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 78 105 49 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 78 105 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 78 105 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 78 105 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextSparse.one_imp [201] 1 (fromRows matrixRows1) (by decide) table0 78 113 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextSparse.one_imp [201] 1 (fromRows matrixRows1) (by decide) table0 78 113 67 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 78 113 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 78 105 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 78 105 28 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextSparse.one_imp [207] 1 (fromRows matrixRows1) (by decide) table0 78 112 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.one_imp [204,207] 1 (fromRows matrixRows1) (by decide) table0 78 112 28 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 78 105 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 78 105 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextSparse.one_imp [207] 1 (fromRows matrixRows1) (by decide) table0 78 112 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.one_imp [204,207] 1 (fromRows matrixRows1) (by decide) table0 78 112 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.one_imp [201] 1 (fromRows matrixRows1) (by decide) table0 78 105 128 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 78 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.one_imp [204,207] 1 (fromRows matrixRows1) (by decide) table0 78 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.one_imp [201,204,207] 1 (fromRows matrixRows1) (by decide) table0 78 112 128 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextSparse.one_imp [183,186,188,189,192,195] 1 (fromRows matrixRows1) (by decide) table0 74 26 15 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.one_imp [183,185,186,188,189,192,195,198] 1 (fromRows matrixRows1) (by decide) table0 74 26 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.one_imp [219,222,225] 1 (fromRows matrixRows1) (by decide) table0 84 112 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 84 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 86 23 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 86 29 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.one_imp [192,195,198,200,201,202,204,205,206,207,208,209,210,212] 1 (fromRows matrixRows1) (by decide) table0 79 2 29 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [195,198,201,204,207] 1 (fromRows matrixRows1) (by decide) table0 79 2 30 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.one_imp [201] 1 (fromRows matrixRows1) (by decide) table0 79 3 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 79 3 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 79 105 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 79 105 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 79 3 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 79 3 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.one_imp [201] 1 (fromRows matrixRows1) (by decide) table0 79 3 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.one_imp [201,207] 1 (fromRows matrixRows1) (by decide) table0 79 3 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.one_imp [207] 1 (fromRows matrixRows1) (by decide) table0 79 3 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.one_imp [201] 1 (fromRows matrixRows1) (by decide) table0 79 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 79 105 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 79 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextSparse.one_imp [201,204,207] 1 (fromRows matrixRows1) (by decide) table0 79 3 31 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 79 11 31 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextSparse.one_imp [204,207] 1 (fromRows matrixRows1) (by decide) table0 79 11 67 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 79 11 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 79 11 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 79 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.one_imp [198,201,204,207] 1 (fromRows matrixRows1) (by decide) table0 79 18 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.one_imp [189,192,195,198,200,201,204,206,207] 1 (fromRows matrixRows1) (by decide) table0 79 18 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.one_imp [195,201,204,207] 1 (fromRows matrixRows1) (by decide) table0 79 18 32 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.one_imp [195,198,201,204,207] 1 (fromRows matrixRows1) (by decide) table0 79 18 49 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.one_imp [198,201,204,207] 1 (fromRows matrixRows1) (by decide) table0 79 18 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.one_imp [195,198,201,204,206,207] 1 (fromRows matrixRows1) (by decide) table0 79 18 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.one_imp [204] 1 (fromRows matrixRows1) (by decide) table0 79 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.one_imp [198,201,204,207,210] 1 (fromRows matrixRows1) (by decide) table0 79 11 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [207] 1 (fromRows matrixRows1) (by decide) table0 81 3 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [195,198,201,204,206,207,208,209,210,211,212,213,214,215,216,217,218,219,220,222] 1 (fromRows matrixRows1) (by decide) table0 84 10 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.one_imp [195,198,201,204,207] 1 (fromRows matrixRows1) (by decide) table0 79 26 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 79 26 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextSparse.one_imp [201,204,207] 1 (fromRows matrixRows1) (by decide) table0 79 26 69 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [195,198,200,201,203,204,207] 1 (fromRows matrixRows1) (by decide) table0 79 26 86 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.one_imp [204] 1 (fromRows matrixRows1) (by decide) table0 79 105 28 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 79 105 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.one_imp [204,207] 1 (fromRows matrixRows1) (by decide) table0 80 3 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.one_imp [204,207] 1 (fromRows matrixRows1) (by decide) table0 80 3 86 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 79 3 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.one_imp [189,192,195,198,200,201,204,207] 1 (fromRows matrixRows1) (by decide) table0 79 10 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.one_imp [204] 1 (fromRows matrixRows1) (by decide) table0 80 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [204] 1 (fromRows matrixRows1) (by decide) table0 80 3 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.one_imp [204,207,208,210,211] 1 (fromRows matrixRows1) (by decide) table0 79 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextSparse.one_imp [207] 1 (fromRows matrixRows1) (by decide) table0 79 112 15 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.one_imp [204,207,210,211] 1 (fromRows matrixRows1) (by decide) table0 79 112 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.one_imp [207,210] 1 (fromRows matrixRows1) (by decide) table0 79 112 29 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 79 112 30 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextSparse.one_imp [204,207,208,210] 1 (fromRows matrixRows1) (by decide) table0 79 112 32 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.one_imp [204,207,208,209,210,211,213] 1 (fromRows matrixRows1) (by decide) table0 79 112 49 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [204,207,210] 1 (fromRows matrixRows1) (by decide) table0 79 112 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.one_imp [207,213] 1 (fromRows matrixRows1) (by decide) table0 84 18 87 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.one_imp [204,207,210,213,216,219] 1 (fromRows matrixRows1) (by decide) table0 84 18 88 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.one_imp [204] 1 (fromRows matrixRows1) (by decide) table0 80 19 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.one_imp [201,204,207,210,213,214,215,216] 1 (fromRows matrixRows1) (by decide) table0 83 18 88 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified1_05
