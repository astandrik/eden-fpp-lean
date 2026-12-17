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

private def set3_05_00 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 82 105 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216,219] 3 fast_matrixRows3 82 112 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 82 105 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216,219,220] 3 fast_matrixRows3 82 112 28 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_05_00_ok : set3_05_00 = true := by decide +kernel

private def set3_05_01 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 83 105 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216,219,222] 3 fast_matrixRows3 83 112 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 83 105 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216,219,222] 3 fast_matrixRows3 83 112 28 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_05_01_ok : set3_05_01 = true := by decide +kernel

private def set3_05_02 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 85 105 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 85 112 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 85 112 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 85 112 31 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_05_02_ok : set3_05_02 = true := by decide +kernel

private def set3_05_03 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 87 105 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 87 112 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 87 105 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 87 112 27 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_05_03_ok : set3_05_03 = true := by decide +kernel

private def set3_05_04 : Bool :=
  ((NextSparse.one [219,222,225,228,231,234] 3 fast_matrixRows3 90 0 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 90 0 68 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 94 0 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 94 0 68 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_05_04_ok : set3_05_04 = true := by decide +kernel

private def set3_05_05 : Bool :=
  ((NextSparse.one [216,219,222,228,231] 3 fast_matrixRows3 89 0 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204] 3 fast_matrixRows3 79 27 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,213,215,216,219] 3 fast_matrixRows3 84 18 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,219] 3 fast_matrixRows3 84 18 23 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_05_05_ok : set3_05_05 = true := by decide +kernel

private def set3_05_06 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 98 2 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 97 10 26 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 97 105 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 98 2 26 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_05_06_ok : set3_05_06 = true := by decide +kernel

private def set3_05_07 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 107 0 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 108 0 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 107 0 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 108 0 26 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_05_07_ok : set3_05_07 = true := by decide +kernel

private def set3_05_08 : Bool :=
  ((NextSparse.one [201,204,207,210,212,213,214,215,216,217,218,219] 3 fast_matrixRows3 83 10 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,213,214,215,216,217,219] 3 fast_matrixRows3 83 10 20 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,210,213,215,216,219] 3 fast_matrixRows3 84 18 20 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,215,216,217,219] 3 fast_matrixRows3 83 10 23 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_05_08_ok : set3_05_08 = true := by decide +kernel

private def set3_05_09 : Bool :=
  ((NextSparse.one [204,207,210,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226,228,229,231,232] 3 fast_matrixRows3 87 2 20 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,219,220,222,225,228,231] 3 fast_matrixRows3 88 2 20 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226,227,228,229,230,231,232] 3 fast_matrixRows3 87 2 23 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,215,216,217,219,220,222,224,225,228,231] 3 fast_matrixRows3 88 2 23 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_05_09_ok : set3_05_09 = true := by decide +kernel

private def set3_05_10 : Bool :=
  ((NextSparse.one [204,207,210,213,216,218,219,220,222,223,224,225,226,228,231] 3 fast_matrixRows3 86 0 21 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,218,219,220,222,223,224,225,226,228,231] 3 fast_matrixRows3 86 0 22 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,210,213,216,218,219,220,222,223,224,225,226,228,231] 3 fast_matrixRows3 86 0 24 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,218,219,220,222,223,224,225,226,228,231] 3 fast_matrixRows3 86 0 25 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_05_10_ok : set3_05_10 = true := by decide +kernel

private def set3_05_11 : Bool :=
  ((NextSparse.one [201,204,207] 3 fast_matrixRows3 79 10 20 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,203,204,206,207,208,209,210,211,212,213,215] 3 fast_matrixRows3 80 2 20 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,209,210,212,215] 3 fast_matrixRows3 80 2 25 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,209,210,212,215] 3 fast_matrixRows3 80 2 24 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_05_11_ok : set3_05_11 = true := by decide +kernel

private def set3_05_12 : Bool :=
  ((NextSparse.one [204,207,210,213,215,216,218,219,220,222,223,225] 3 fast_matrixRows3 85 10 20 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,215,216,217,218,219,220,222,223,225] 3 fast_matrixRows3 85 10 23 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,212,213,215,216] 3 fast_matrixRows3 82 10 20 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,216] 3 fast_matrixRows3 82 10 23 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_05_12_ok : set3_05_12 = true := by decide +kernel

private def set3_05_13 : Bool :=
  ((NextSparse.one [201,204,205,207,209] 3 fast_matrixRows3 79 10 23 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,205,207,209,210] 3 fast_matrixRows3 79 10 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,209] 3 fast_matrixRows3 79 10 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210] 3 fast_matrixRows3 80 18 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_05_13_ok : set3_05_13 = true := by decide +kernel

private def set3_05_14 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 78 28 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,207] 3 fast_matrixRows3 78 31 26 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 78 67 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 78 86 26 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_05_14_ok : set3_05_14 = true := by decide +kernel

private def set3_05_15 : Bool :=
  ((NextSparse.one [225] 3 fast_matrixRows3 86 113 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 86 121 26 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 86 128 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [252] 3 fast_matrixRows3 96 10 26 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_05_15_ok : set3_05_15 = true := by decide +kernel

private def set3_05_16 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 96 3 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 96 105 26 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 96 112 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 97 3 26 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_05_16_ok : set3_05_16 = true := by decide +kernel

private def set3_05_17 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 104 0 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 105 0 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [282,285] 3 fast_matrixRows3 104 0 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [285,288] 3 fast_matrixRows3 105 0 26 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_05_17_ok : set3_05_17 = true := by decide +kernel

private def set3_05_18 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 106 0 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 97 112 26 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [288] 3 fast_matrixRows3 106 0 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 106 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_05_18_ok : set3_05_18 = true := by decide +kernel

private def set3_05_19 : Bool :=
  ((NextSparse.one [213,216,219,222,225,228,231,234] 3 fast_matrixRows3 89 0 20 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,217,219,222,225,228,231,234] 3 fast_matrixRows3 89 0 23 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204] 3 fast_matrixRows3 79 11 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204] 3 fast_matrixRows3 79 19 27 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_05_19_ok : set3_05_19 = true := by decide +kernel

private def set3_05_20 : Bool :=
  ((NextSparse.one [207] 3 fast_matrixRows3 80 11 67 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210] 3 fast_matrixRows3 80 19 67 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,207,210] 3 fast_matrixRows3 80 11 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,205,207,210,213] 3 fast_matrixRows3 80 19 27 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_05_20_ok : set3_05_20 = true := by decide +kernel

private def set3_05_21 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 88 105 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 88 112 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 88 105 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 88 112 27 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_05_21_ok : set3_05_21 = true := by decide +kernel

private def set3_05_22 : Bool :=
  ((NextSparse.one [222,228] 3 fast_matrixRows3 87 11 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 88 11 27 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 88 11 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,219,220,222,225,228,229,231,234] 3 fast_matrixRows3 88 18 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_05_22_ok : set3_05_22 = true := by decide +kernel

private def set3_05_23 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 89 105 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 89 112 27 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 90 3 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 90 105 27 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_05_23_ok : set3_05_23 = true := by decide +kernel

private theorem join3_05 : ((((set3_05_00 &&
    (set3_05_01 &&
    set3_05_02)) &&
    (set3_05_03 &&
    (set3_05_04 &&
    set3_05_05))) &&
    ((set3_05_06 &&
    (set3_05_07 &&
    set3_05_08)) &&
    (set3_05_09 &&
    (set3_05_10 &&
    set3_05_11)))) &&
    (((set3_05_12 &&
    (set3_05_13 &&
    set3_05_14)) &&
    (set3_05_15 &&
    (set3_05_16 &&
    set3_05_17))) &&
    ((set3_05_18 &&
    (set3_05_19 &&
    set3_05_20)) &&
    (set3_05_21 &&
    (set3_05_22 &&
    set3_05_23))))) = true := by
  simp only [set3_05_00_ok, set3_05_01_ok, set3_05_02_ok, set3_05_03_ok, set3_05_04_ok, set3_05_05_ok, set3_05_06_ok, set3_05_07_ok, set3_05_08_ok, set3_05_09_ok, set3_05_10_ok, set3_05_11_ok, set3_05_12_ok, set3_05_13_ok, set3_05_14_ok, set3_05_15_ok, set3_05_16_ok, set3_05_17_ok, set3_05_18_ok, set3_05_19_ok, set3_05_20_ok, set3_05_21_ok, set3_05_22_ok, set3_05_23_ok, Bool.and_true]

theorem verified3_05 : sliceCheck 3 matrixRows3 group3_05 = true := by
  rw [← quickCheck_eq]
  have h := join3_05
  simp only [set3_05_00, set3_05_01, set3_05_02, set3_05_03, set3_05_04, set3_05_05, set3_05_06, set3_05_07, set3_05_08, set3_05_09, set3_05_10, set3_05_11, set3_05_12, set3_05_13, set3_05_14, set3_05_15, set3_05_16, set3_05_17, set3_05_18, set3_05_19, set3_05_20, set3_05_21, set3_05_22, set3_05_23, fast_matrixRows3_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows3 matrix3_well
  rw [matrix3_rows] at table0
  simp only [quickCheck, group3_05, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 82 105 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextSparse.one_imp [213,216,219] 3 (fromRows matrixRows3) (by decide) table0 82 112 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 82 105 28 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.one_imp [213,216,219,220] 3 (fromRows matrixRows3) (by decide) table0 82 112 28 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 83 105 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.one_imp [216,219,222] 3 (fromRows matrixRows3) (by decide) table0 83 112 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 83 105 28 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextSparse.one_imp [216,219,222] 3 (fromRows matrixRows3) (by decide) table0 83 112 28 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 85 105 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 85 112 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 85 112 28 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 85 112 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 87 105 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 87 112 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 87 105 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 87 112 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextSparse.one_imp [219,222,225,228,231,234] 3 (fromRows matrixRows3) (by decide) table0 90 0 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 90 0 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 94 0 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 94 0 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextSparse.one_imp [216,219,222,228,231] 3 (fromRows matrixRows3) (by decide) table0 89 0 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextSparse.one_imp [201,204] 3 (fromRows matrixRows3) (by decide) table0 79 27 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextSparse.one_imp [204,207,210,213,215,216,219] 3 (fromRows matrixRows3) (by decide) table0 84 18 12 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextSparse.one_imp [207,210,213,216,219] 3 (fromRows matrixRows3) (by decide) table0 84 18 23 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 98 2 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 97 10 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 97 105 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 98 2 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 107 0 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 108 0 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 107 0 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 108 0 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.one_imp [201,204,207,210,212,213,214,215,216,217,218,219] 3 (fromRows matrixRows3) (by decide) table0 83 10 12 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.one_imp [201,204,207,210,213,214,215,216,217,219] 3 (fromRows matrixRows3) (by decide) table0 83 10 20 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.one_imp [207,210,213,215,216,219] 3 (fromRows matrixRows3) (by decide) table0 84 18 20 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.one_imp [204,207,210,213,215,216,217,219] 3 (fromRows matrixRows3) (by decide) table0 83 10 23 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextSparse.one_imp [204,207,210,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226,228,229,231,232] 3 (fromRows matrixRows3) (by decide) table0 87 2 20 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.one_imp [207,210,213,216,219,220,222,225,228,231] 3 (fromRows matrixRows3) (by decide) table0 88 2 20 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.one_imp [201,204,207,210,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226,227,228,229,230,231,232] 3 (fromRows matrixRows3) (by decide) table0 87 2 23 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.one_imp [207,210,213,215,216,217,219,220,222,224,225,228,231] 3 (fromRows matrixRows3) (by decide) table0 88 2 23 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.one_imp [204,207,210,213,216,218,219,220,222,223,224,225,226,228,231] 3 (fromRows matrixRows3) (by decide) table0 86 0 21 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.one_imp [207,210,213,216,218,219,220,222,223,224,225,226,228,231] 3 (fromRows matrixRows3) (by decide) table0 86 0 22 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.one_imp [207,210,213,216,218,219,220,222,223,224,225,226,228,231] 3 (fromRows matrixRows3) (by decide) table0 86 0 24 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [207,210,213,216,218,219,220,222,223,224,225,226,228,231] 3 (fromRows matrixRows3) (by decide) table0 86 0 25 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.one_imp [201,204,207] 3 (fromRows matrixRows3) (by decide) table0 79 10 20 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextSparse.one_imp [198,201,203,204,206,207,208,209,210,211,212,213,215] 3 (fromRows matrixRows3) (by decide) table0 80 2 20 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.one_imp [201,204,207,209,210,212,215] 3 (fromRows matrixRows3) (by decide) table0 80 2 25 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.one_imp [201,204,207,209,210,212,215] 3 (fromRows matrixRows3) (by decide) table0 80 2 24 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.one_imp [204,207,210,213,215,216,218,219,220,222,223,225] 3 (fromRows matrixRows3) (by decide) table0 85 10 20 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.one_imp [207,210,213,215,216,217,218,219,220,222,223,225] 3 (fromRows matrixRows3) (by decide) table0 85 10 23 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.one_imp [201,204,207,210,212,213,215,216] 3 (fromRows matrixRows3) (by decide) table0 82 10 20 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.one_imp [204,207,210,213,216] 3 (fromRows matrixRows3) (by decide) table0 82 10 23 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.one_imp [201,204,205,207,209] 3 (fromRows matrixRows3) (by decide) table0 79 10 23 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.one_imp [198,201,204,205,207,209,210] 3 (fromRows matrixRows3) (by decide) table0 79 10 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.one_imp [201,204,207,209] 3 (fromRows matrixRows3) (by decide) table0 79 10 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.one_imp [201,204,207,210] 3 (fromRows matrixRows3) (by decide) table0 80 18 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 78 28 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextSparse.one_imp [201,207] 3 (fromRows matrixRows3) (by decide) table0 78 31 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 78 67 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 78 86 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.one_imp [225] 3 (fromRows matrixRows3) (by decide) table0 86 113 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 86 121 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 86 128 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.one_imp [252] 3 (fromRows matrixRows3) (by decide) table0 96 10 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 96 3 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 96 105 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 96 112 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 97 3 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 104 0 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 105 0 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [282,285] 3 (fromRows matrixRows3) (by decide) table0 104 0 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [285,288] 3 (fromRows matrixRows3) (by decide) table0 105 0 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 106 0 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 97 112 26 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextSparse.one_imp [288] 3 (fromRows matrixRows3) (by decide) table0 106 0 26 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 106 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.one_imp [213,216,219,222,225,228,231,234] 3 (fromRows matrixRows3) (by decide) table0 89 0 20 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.one_imp [207,210,213,216,217,219,222,225,228,231,234] 3 (fromRows matrixRows3) (by decide) table0 89 0 23 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.one_imp [204] 3 (fromRows matrixRows3) (by decide) table0 79 11 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.one_imp [204] 3 (fromRows matrixRows3) (by decide) table0 79 19 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextSparse.one_imp [207] 3 (fromRows matrixRows3) (by decide) table0 80 11 67 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.one_imp [204,207,210] 3 (fromRows matrixRows3) (by decide) table0 80 19 67 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.one_imp [201,207,210] 3 (fromRows matrixRows3) (by decide) table0 80 11 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [201,204,205,207,210,213] 3 (fromRows matrixRows3) (by decide) table0 80 19 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 88 105 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 88 112 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 88 105 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 88 112 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextSparse.one_imp [222,228] 3 (fromRows matrixRows3) (by decide) table0 87 11 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 88 11 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 88 11 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [207,210,213,216,219,220,222,225,228,229,231,234] 3 (fromRows matrixRows3) (by decide) table0 88 18 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 89 105 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 89 112 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 90 3 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 90 105 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified3_05
