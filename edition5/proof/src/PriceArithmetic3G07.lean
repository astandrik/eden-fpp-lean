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

private def set3_07_00 : Bool :=
  ((NextSparse.one [207,210,213,215,216] 3 fast_matrixRows3 83 18 33 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,219] 3 fast_matrixRows3 84 18 33 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,212,213,215,216,218,219] 3 fast_matrixRows3 83 18 34 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,215,216,217,218,219,222] 3 fast_matrixRows3 84 18 34 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_07_00_ok : set3_07_00 = true := by decide +kernel

private def set3_07_01 : Bool :=
  ((NextSparse.one [201,207] 3 fast_matrixRows3 80 27 34 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,196,198,201] 3 fast_matrixRows3 80 69 34 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,213] 3 fast_matrixRows3 80 27 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [196] 3 fast_matrixRows3 80 69 49 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_07_01_ok : set3_07_01 = true := by decide +kernel

private def set3_07_02 : Bool :=
  ((NextSparse.one [201,204,207,210,213,216] 3 fast_matrixRows3 81 31 34 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 81 71 34 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210] 3 fast_matrixRows3 81 27 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 81 71 70 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_07_02_ok : set3_07_02 = true := by decide +kernel

private def set3_07_03 : Bool :=
  ((NextSparse.one [210,213,216,219] 3 fast_matrixRows3 85 18 33 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216,219] 3 fast_matrixRows3 86 18 33 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,210,213,216,219,220,222] 3 fast_matrixRows3 85 18 34 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216,219,222] 3 fast_matrixRows3 86 18 34 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_07_03_ok : set3_07_03 = true := by decide +kernel

private def set3_07_04 : Bool :=
  ((NextSparse.one [207] 3 fast_matrixRows3 80 105 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213] 3 fast_matrixRows3 80 105 33 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,212,213,216,219] 3 fast_matrixRows3 82 66 34 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,213] 3 fast_matrixRows3 80 105 34 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_07_04_ok : set3_07_04 = true := by decide +kernel

private def set3_07_05 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 80 68 34 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [196,198,201,204,205] 3 fast_matrixRows3 80 86 34 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 80 68 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204] 3 fast_matrixRows3 80 86 49 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_07_05_ok : set3_07_05 = true := by decide +kernel

private def set3_07_06 : Bool :=
  ((NextSparse.one [201,204,206,207,210,213,216] 3 fast_matrixRows3 81 31 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 81 72 49 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 81 72 90 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,213,216] 3 fast_matrixRows3 81 31 90 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_07_06_ok : set3_07_06 = true := by decide +kernel

private def set3_07_07 : Bool :=
  ((NextSparse.one [210] 3 fast_matrixRows3 81 105 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,216] 3 fast_matrixRows3 82 3 32 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,216] 3 fast_matrixRows3 81 105 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,216] 3 fast_matrixRows3 82 3 49 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_07_07_ok : set3_07_07 = true := by decide +kernel

private def set3_07_08 : Bool :=
  ((NextSparse.one [213,216] 3 fast_matrixRows3 82 11 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [222] 3 fast_matrixRows3 84 112 49 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,210,213] 3 fast_matrixRows3 81 3 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216] 3 fast_matrixRows3 82 11 69 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_07_08_ok : set3_07_08 = true := by decide +kernel

private def set3_07_09 : Bool :=
  ((NextSparse.one [225,228,234,237,240,243,246] 3 fast_matrixRows3 91 0 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 91 0 49 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 83 113 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 83 120 31 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_07_09_ok : set3_07_09 = true := by decide +kernel

private def set3_07_10 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 80 105 50 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 80 113 50 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,213] 3 fast_matrixRows3 80 105 52 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 80 113 52 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_07_10_ok : set3_07_10 = true := by decide +kernel

private def set3_07_11 : Bool :=
  ((NextSparse.one [201,207,210,212,213,216] 3 fast_matrixRows3 82 26 33 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216] 3 fast_matrixRows3 81 120 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,210,213] 3 fast_matrixRows3 82 26 50 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 81 120 50 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_07_11_ok : set3_07_11 = true := by decide +kernel

private def set3_07_12 : Bool :=
  ((NextSparse.one [210,213,216] 3 fast_matrixRows3 84 18 50 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,212,213,215,216,218,219,222] 3 fast_matrixRows3 84 18 51 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,213] 3 fast_matrixRows3 83 26 50 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,215,216] 3 fast_matrixRows3 83 26 51 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_07_12_ok : set3_07_12 = true := by decide +kernel

private def set3_07_13 : Bool :=
  ((NextSparse.one [210,213,216] 3 fast_matrixRows3 85 18 50 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,219,220,222] 3 fast_matrixRows3 85 18 51 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [213,216,219] 3 fast_matrixRows3 86 18 50 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,219,222,225] 3 fast_matrixRows3 86 18 51 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_07_13_ok : set3_07_13 = true := by decide +kernel

private def set3_07_14 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 81 70 34 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,212,213] 3 fast_matrixRows3 82 27 34 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,210,213] 3 fast_matrixRows3 80 105 54 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 80 105 68 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_07_14_ok : set3_07_14 = true := by decide +kernel

private def set3_07_15 : Bool :=
  ((NextSparse.one [201,207,210,212,213] 3 fast_matrixRows3 82 27 52 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,212,213] 3 fast_matrixRows3 82 66 52 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,212,213,216] 3 fast_matrixRows3 82 27 53 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,212,213,216,219] 3 fast_matrixRows3 82 66 53 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_07_15_ok : set3_07_15 = true := by decide +kernel

private def set3_07_16 : Bool :=
  ((NextSparse.one [207,210,212,213,214,215] 3 fast_matrixRows3 80 106 56 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,215] 3 fast_matrixRows3 80 106 57 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207] 3 fast_matrixRows3 79 11 66 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204] 3 fast_matrixRows3 79 19 66 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_07_16_ok : set3_07_16 = true := by decide +kernel

private def set3_07_17 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 86 105 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210] 3 fast_matrixRows3 80 3 66 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 86 105 66 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 93 112 27 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_07_17_ok : set3_07_17 = true := by decide +kernel

private def set3_07_18 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 86 3 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 86 11 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [213,216,219,222,225,228,231,234,237] 3 fast_matrixRows3 90 10 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [222,225] 3 fast_matrixRows3 86 3 67 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_07_18_ok : set3_07_18 = true := by decide +kernel

private def set3_07_19 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 87 3 67 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 87 3 27 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 86 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 87 3 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_07_19_ok : set3_07_19 = true := by decide +kernel

private def set3_07_20 : Bool :=
  ((NextSparse.one [207,210,213,215] 3 fast_matrixRows3 80 112 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 82 105 68 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [216,219] 3 fast_matrixRows3 82 112 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213] 3 fast_matrixRows3 83 3 68 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_07_20_ok : set3_07_20 = true := by decide +kernel

private def set3_07_21 : Bool :=
  ((NextSparse.one [210,213,216] 3 fast_matrixRows3 81 112 29 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210] 3 fast_matrixRows3 82 3 29 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,213,214,216,217] 3 fast_matrixRows3 81 112 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,216] 3 fast_matrixRows3 82 3 68 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_07_21_ok : set3_07_21 = true := by decide +kernel

private def set3_07_22 : Bool :=
  ((NextSparse.one [198,201,204,207,210,211,212,213,214,215,216,217,218,219] 3 fast_matrixRows3 82 10 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,211,212,213,214,215,216,217,218,219,222] 3 fast_matrixRows3 83 10 68 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,210,212,213,214,215,216] 3 fast_matrixRows3 82 10 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,213,214,215,216,217] 3 fast_matrixRows3 83 10 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_07_22_ok : set3_07_22 = true := by decide +kernel

private def set3_07_23 : Bool :=
  ((NextSparse.one [201,204] 3 fast_matrixRows3 79 26 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210] 3 fast_matrixRows3 80 26 68 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207] 3 fast_matrixRows3 80 26 87 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213] 3 fast_matrixRows3 81 112 87 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_07_23_ok : set3_07_23 = true := by decide +kernel

private theorem join3_07 : ((((set3_07_00 &&
    (set3_07_01 &&
    set3_07_02)) &&
    (set3_07_03 &&
    (set3_07_04 &&
    set3_07_05))) &&
    ((set3_07_06 &&
    (set3_07_07 &&
    set3_07_08)) &&
    (set3_07_09 &&
    (set3_07_10 &&
    set3_07_11)))) &&
    (((set3_07_12 &&
    (set3_07_13 &&
    set3_07_14)) &&
    (set3_07_15 &&
    (set3_07_16 &&
    set3_07_17))) &&
    ((set3_07_18 &&
    (set3_07_19 &&
    set3_07_20)) &&
    (set3_07_21 &&
    (set3_07_22 &&
    set3_07_23))))) = true := by
  simp only [set3_07_00_ok, set3_07_01_ok, set3_07_02_ok, set3_07_03_ok, set3_07_04_ok, set3_07_05_ok, set3_07_06_ok, set3_07_07_ok, set3_07_08_ok, set3_07_09_ok, set3_07_10_ok, set3_07_11_ok, set3_07_12_ok, set3_07_13_ok, set3_07_14_ok, set3_07_15_ok, set3_07_16_ok, set3_07_17_ok, set3_07_18_ok, set3_07_19_ok, set3_07_20_ok, set3_07_21_ok, set3_07_22_ok, set3_07_23_ok, Bool.and_true]

theorem verified3_07 : sliceCheck 3 matrixRows3 group3_07 = true := by
  rw [← quickCheck_eq]
  have h := join3_07
  simp only [set3_07_00, set3_07_01, set3_07_02, set3_07_03, set3_07_04, set3_07_05, set3_07_06, set3_07_07, set3_07_08, set3_07_09, set3_07_10, set3_07_11, set3_07_12, set3_07_13, set3_07_14, set3_07_15, set3_07_16, set3_07_17, set3_07_18, set3_07_19, set3_07_20, set3_07_21, set3_07_22, set3_07_23, fast_matrixRows3_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows3 matrix3_well
  rw [matrix3_rows] at table0
  simp only [quickCheck, group3_07, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.one_imp [207,210,213,215,216] 3 (fromRows matrixRows3) (by decide) table0 83 18 33 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextSparse.one_imp [207,210,213,216,219] 3 (fromRows matrixRows3) (by decide) table0 84 18 33 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextSparse.one_imp [201,204,207,210,212,213,215,216,218,219] 3 (fromRows matrixRows3) (by decide) table0 83 18 34 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.one_imp [207,210,213,215,216,217,218,219,222] 3 (fromRows matrixRows3) (by decide) table0 84 18 34 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextSparse.one_imp [201,207] 3 (fromRows matrixRows3) (by decide) table0 80 27 34 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.one_imp [195,196,198,201] 3 (fromRows matrixRows3) (by decide) table0 80 69 34 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextSparse.one_imp [201,204,207,210,213] 3 (fromRows matrixRows3) (by decide) table0 80 27 49 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextSparse.one_imp [196] 3 (fromRows matrixRows3) (by decide) table0 80 69 49 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextSparse.one_imp [201,204,207,210,213,216] 3 (fromRows matrixRows3) (by decide) table0 81 31 34 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 71 34 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextSparse.one_imp [201,204,207,210] 3 (fromRows matrixRows3) (by decide) table0 81 27 70 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 71 70 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextSparse.one_imp [210,213,216,219] 3 (fromRows matrixRows3) (by decide) table0 85 18 33 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextSparse.one_imp [213,216,219] 3 (fromRows matrixRows3) (by decide) table0 86 18 33 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextSparse.one_imp [207,210,213,216,219,220,222] 3 (fromRows matrixRows3) (by decide) table0 85 18 34 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextSparse.one_imp [210,213,216,219,222] 3 (fromRows matrixRows3) (by decide) table0 86 18 34 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextSparse.one_imp [207] 3 (fromRows matrixRows3) (by decide) table0 80 105 70 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextSparse.one_imp [213] 3 (fromRows matrixRows3) (by decide) table0 80 105 33 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextSparse.one_imp [201,204,207,210,212,213,216,219] 3 (fromRows matrixRows3) (by decide) table0 82 66 34 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextSparse.one_imp [207,213] 3 (fromRows matrixRows3) (by decide) table0 80 105 34 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 68 34 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextSparse.one_imp [196,198,201,204,205] 3 (fromRows matrixRows3) (by decide) table0 80 86 34 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 68 49 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextSparse.one_imp [198,201,204] 3 (fromRows matrixRows3) (by decide) table0 80 86 49 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextSparse.one_imp [201,204,206,207,210,213,216] 3 (fromRows matrixRows3) (by decide) table0 81 31 49 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 72 49 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 72 90 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.one_imp [201,204,207,210,213,216] 3 (fromRows matrixRows3) (by decide) table0 81 31 90 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextSparse.one_imp [210] 3 (fromRows matrixRows3) (by decide) table0 81 105 32 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextSparse.one_imp [210,216] 3 (fromRows matrixRows3) (by decide) table0 82 3 32 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextSparse.one_imp [210,216] 3 (fromRows matrixRows3) (by decide) table0 81 105 49 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.one_imp [210,216] 3 (fromRows matrixRows3) (by decide) table0 82 3 49 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.one_imp [213,216] 3 (fromRows matrixRows3) (by decide) table0 82 11 49 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.one_imp [222] 3 (fromRows matrixRows3) (by decide) table0 84 112 49 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.one_imp [207,210,213] 3 (fromRows matrixRows3) (by decide) table0 81 3 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.one_imp [210,213,216] 3 (fromRows matrixRows3) (by decide) table0 82 11 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextSparse.one_imp [225,228,234,237,240,243,246] 3 (fromRows matrixRows3) (by decide) table0 91 0 32 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 91 0 49 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 83 113 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 83 120 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 105 50 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 113 50 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.one_imp [207,213] 3 (fromRows matrixRows3) (by decide) table0 80 105 52 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 113 52 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.one_imp [201,207,210,212,213,216] 3 (fromRows matrixRows3) (by decide) table0 82 26 33 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextSparse.one_imp [210,213,216] 3 (fromRows matrixRows3) (by decide) table0 81 120 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.one_imp [207,210,213] 3 (fromRows matrixRows3) (by decide) table0 82 26 50 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 120 50 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.one_imp [210,213,216] 3 (fromRows matrixRows3) (by decide) table0 84 18 50 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.one_imp [201,204,207,210,212,213,215,216,218,219,222] 3 (fromRows matrixRows3) (by decide) table0 84 18 51 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.one_imp [210,213] 3 (fromRows matrixRows3) (by decide) table0 83 26 50 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.one_imp [207,210,213,215,216] 3 (fromRows matrixRows3) (by decide) table0 83 26 51 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.one_imp [210,213,216] 3 (fromRows matrixRows3) (by decide) table0 85 18 50 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.one_imp [207,210,213,216,219,220,222] 3 (fromRows matrixRows3) (by decide) table0 85 18 51 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.one_imp [213,216,219] 3 (fromRows matrixRows3) (by decide) table0 86 18 50 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.one_imp [207,210,213,216,219,222,225] 3 (fromRows matrixRows3) (by decide) table0 86 18 51 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 70 34 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextSparse.one_imp [201,204,207,210,212,213] 3 (fromRows matrixRows3) (by decide) table0 82 27 34 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextSparse.one_imp [207,210,213] 3 (fromRows matrixRows3) (by decide) table0 80 105 54 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 105 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.one_imp [201,207,210,212,213] 3 (fromRows matrixRows3) (by decide) table0 82 27 52 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.one_imp [201,204,207,210,212,213] 3 (fromRows matrixRows3) (by decide) table0 82 66 52 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.one_imp [201,204,207,210,212,213,216] 3 (fromRows matrixRows3) (by decide) table0 82 27 53 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.one_imp [201,204,207,210,212,213,216,219] 3 (fromRows matrixRows3) (by decide) table0 82 66 53 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.one_imp [207,210,212,213,214,215] 3 (fromRows matrixRows3) (by decide) table0 80 106 56 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.one_imp [207,210,213,215] 3 (fromRows matrixRows3) (by decide) table0 80 106 57 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.one_imp [204,207] 3 (fromRows matrixRows3) (by decide) table0 79 11 66 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.one_imp [204] 3 (fromRows matrixRows3) (by decide) table0 79 19 66 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 86 105 27 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.one_imp [210] 3 (fromRows matrixRows3) (by decide) table0 80 3 66 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 86 105 66 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 93 112 27 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 86 3 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 86 11 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextSparse.one_imp [213,216,219,222,225,228,231,234,237] 3 (fromRows matrixRows3) (by decide) table0 90 10 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [222,225] 3 (fromRows matrixRows3) (by decide) table0 86 3 67 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 87 3 67 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 87 3 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 86 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 87 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextSparse.one_imp [207,210,213,215] 3 (fromRows matrixRows3) (by decide) table0 80 112 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 82 105 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.one_imp [216,219] 3 (fromRows matrixRows3) (by decide) table0 82 112 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [213] 3 (fromRows matrixRows3) (by decide) table0 83 3 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.one_imp [210,213,216] 3 (fromRows matrixRows3) (by decide) table0 81 112 29 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextSparse.one_imp [210] 3 (fromRows matrixRows3) (by decide) table0 82 3 29 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.one_imp [210,213,214,216,217] 3 (fromRows matrixRows3) (by decide) table0 81 112 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.one_imp [210,216] 3 (fromRows matrixRows3) (by decide) table0 82 3 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextSparse.one_imp [198,201,204,207,210,211,212,213,214,215,216,217,218,219] 3 (fromRows matrixRows3) (by decide) table0 82 10 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextSparse.one_imp [201,204,207,210,211,212,213,214,215,216,217,218,219,222] 3 (fromRows matrixRows3) (by decide) table0 83 10 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.one_imp [198,201,204,207,210,212,213,214,215,216] 3 (fromRows matrixRows3) (by decide) table0 82 10 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [201,204,207,210,213,214,215,216,217] 3 (fromRows matrixRows3) (by decide) table0 83 10 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.one_imp [201,204] 3 (fromRows matrixRows3) (by decide) table0 79 26 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.one_imp [201,204,207,210] 3 (fromRows matrixRows3) (by decide) table0 80 26 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.one_imp [204,207] 3 (fromRows matrixRows3) (by decide) table0 80 26 87 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.one_imp [213] 3 (fromRows matrixRows3) (by decide) table0 81 112 87 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified3_07
