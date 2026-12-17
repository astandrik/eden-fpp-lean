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

private def set2_05_00 : Bool :=
  ((NextSparse.one [198,201,204,207,209,210,212,213] 2 fast_matrixRows2 81 10 20 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,210,211,212,213,214,216] 2 fast_matrixRows2 82 10 20 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,213] 2 fast_matrixRows2 81 10 23 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,212,213,214,216] 2 fast_matrixRows2 82 10 23 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_05_00_ok : set2_05_00 = true := by decide +kernel

private def set2_05_01 : Bool :=
  ((NextSparse.one [177] 2 fast_matrixRows2 68 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180] 2 fast_matrixRows2 70 10 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [177] 2 fast_matrixRows2 68 0 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 70 18 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_05_01_ok : set2_05_01 = true := by decide +kernel

private def set2_05_02 : Bool :=
  ((NextSparse.one [204,207,210,213,215,216,217,219,220,221,222,223,225,228] 2 fast_matrixRows2 85 0 21 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,215,216,217,219,220,222,223,225,228] 2 fast_matrixRows2 85 0 22 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,209,210,211,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226,228,229] 2 fast_matrixRows2 86 2 23 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216,219,222,225,228] 2 fast_matrixRows2 88 0 23 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_05_02_ok : set2_05_02 = true := by decide +kernel

private def set2_05_03 : Bool :=
  ((NextSparse.one [204,207,210,212,213,216] 2 fast_matrixRows2 83 18 20 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,212,213,215,216,217,219,220] 2 fast_matrixRows2 84 10 20 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,213,216] 2 fast_matrixRows2 83 18 23 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,212,213,214,215,216,217,219,220] 2 fast_matrixRows2 84 10 23 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_05_03_ok : set2_05_03 = true := by decide +kernel

private def set2_05_04 : Bool :=
  ((NextSparse.one [198,201,204,206,207,209] 2 fast_matrixRows2 79 2 24 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,215,216,217,219,220,221,222,223,225,228] 2 fast_matrixRows2 85 0 24 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,209,210,212] 2 fast_matrixRows2 79 2 25 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,215,216,217,219,220,222,223,225,228] 2 fast_matrixRows2 85 0 25 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_05_04_ok : set2_05_04 = true := by decide +kernel

private def set2_05_05 : Bool :=
  ((NextSparse.one [195,198,201,204,207,210] 2 fast_matrixRows2 80 18 4 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,210] 2 fast_matrixRows2 80 18 7 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,209,210] 2 fast_matrixRows2 80 18 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207,209,210,213] 2 fast_matrixRows2 80 18 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_05_05_ok : set2_05_05 = true := by decide +kernel

private def set2_05_06 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 70 113 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 70 120 26 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 70 113 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 70 120 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_05_06_ok : set2_05_06 = true := by decide +kernel

private def set2_05_07 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 85 105 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 85 113 26 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 86 113 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [225,228,229,231] 2 fast_matrixRows2 86 120 26 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_05_07_ok : set2_05_07 = true := by decide +kernel

private def set2_05_08 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 86 105 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [225] 2 fast_matrixRows2 86 105 26 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [222] 2 fast_matrixRows2 84 112 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [228,231,232,234,235,236] 2 fast_matrixRows2 87 112 67 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_05_08_ok : set2_05_08 = true := by decide +kernel

private def set2_05_09 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 89 105 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 89 113 26 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 89 120 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [243] 2 fast_matrixRows2 90 112 26 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_05_09_ok : set2_05_09 = true := by decide +kernel

private def set2_05_10 : Bool :=
  ((NextSparse.one [201,204,207,210] 2 fast_matrixRows2 79 3 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201] 2 fast_matrixRows2 78 11 66 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207] 2 fast_matrixRows2 79 3 66 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [222] 2 fast_matrixRows2 86 3 66 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_05_10_ok : set2_05_10 = true := by decide +kernel

private def set2_05_11 : Bool :=
  ((NextSparse.one [219] 2 fast_matrixRows2 85 3 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 86 11 27 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [219] 2 fast_matrixRows2 85 3 67 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [225] 2 fast_matrixRows2 86 11 67 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_05_11_ok : set2_05_11 = true := by decide +kernel

private def set2_05_12 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 87 105 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 87 112 27 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 87 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 87 112 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_05_12_ok : set2_05_12 = true := by decide +kernel

private def set2_05_13 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 91 0 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 91 0 27 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [216,225,228] 2 fast_matrixRows2 88 0 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 91 0 68 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_05_13_ok : set2_05_13 = true := by decide +kernel

private def set2_05_14 : Bool :=
  ((NextSparse.one [189,192,193,195,198,201,202,203,204,207,210,213] 2 fast_matrixRows2 79 26 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204] 2 fast_matrixRows2 79 26 50 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201] 2 fast_matrixRows2 78 26 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204] 2 fast_matrixRows2 79 26 68 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_05_14_ok : set2_05_14 = true := by decide +kernel

private def set2_05_15 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 81 105 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 81 105 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 81 105 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216,219,222,225,228] 2 fast_matrixRows2 87 1 68 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_05_15_ok : set2_05_15 = true := by decide +kernel

private def set2_05_16 : Bool :=
  ((NextSparse.one [216] 2 fast_matrixRows2 84 3 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 86 112 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 83 105 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 83 105 28 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_05_16_ok : set2_05_16 = true := by decide +kernel

private def set2_05_17 : Bool :=
  ((NextSparse.one [207,210,213,216,219,222,225] 2 fast_matrixRows2 86 18 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201] 2 fast_matrixRows2 78 26 28 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,211,213,215,216,217,219,222] 2 fast_matrixRows2 85 26 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216,219,222] 2 fast_matrixRows2 86 18 32 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_05_17_ok : set2_05_17 = true := by decide +kernel

private def set2_05_18 : Bool :=
  ((NextSparse.one [210] 2 fast_matrixRows2 82 3 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,210,213] 2 fast_matrixRows2 80 31 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 80 70 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216] 2 fast_matrixRows2 81 112 28 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_05_18_ok : set2_05_18 = true := by decide +kernel

private def set2_05_19 : Bool :=
  ((NextSparse.one [198,201,204,207,209,210,211,212,213,214,215,216,217] 2 fast_matrixRows2 82 2 29 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,212,213,215,216,217] 2 fast_matrixRows2 83 10 29 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,209,210,212,213,214,215,216] 2 fast_matrixRows2 82 2 30 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,212,213,216] 2 fast_matrixRows2 83 10 30 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_05_19_ok : set2_05_19 = true := by decide +kernel

private def set2_05_20 : Bool :=
  ((NextSparse.one [204,207,210,212,213,215,216,217,219,220,222] 2 fast_matrixRows2 84 2 29 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,219] 2 fast_matrixRows2 85 10 29 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,212,213,215,216,217,219,222] 2 fast_matrixRows2 84 2 30 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,219] 2 fast_matrixRows2 85 10 30 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_05_20_ok : set2_05_20 = true := by decide +kernel

private def set2_05_21 : Bool :=
  ((NextSparse.one [204,207,210] 2 fast_matrixRows2 80 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213] 2 fast_matrixRows2 81 11 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204] 2 fast_matrixRows2 80 3 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,210] 2 fast_matrixRows2 80 3 69 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_05_21_ok : set2_05_21 = true := by decide +kernel

private def set2_05_22 : Bool :=
  ((NextSparse.one [213,216] 2 fast_matrixRows2 81 112 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216] 2 fast_matrixRows2 81 112 68 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,213,214,215,216,217,219] 2 fast_matrixRows2 81 112 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,214,215,216,217,218,219,221] 2 fast_matrixRows2 81 112 86 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_05_22_ok : set2_05_22 = true := by decide +kernel

private def set2_05_23 : Bool :=
  ((NextSparse.one [198,201,207] 2 fast_matrixRows2 78 27 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 81 105 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 82 113 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,219] 2 fast_matrixRows2 84 11 31 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_05_23_ok : set2_05_23 = true := by decide +kernel

private theorem join2_05 : ((((set2_05_00 &&
    (set2_05_01 &&
    set2_05_02)) &&
    (set2_05_03 &&
    (set2_05_04 &&
    set2_05_05))) &&
    ((set2_05_06 &&
    (set2_05_07 &&
    set2_05_08)) &&
    (set2_05_09 &&
    (set2_05_10 &&
    set2_05_11)))) &&
    (((set2_05_12 &&
    (set2_05_13 &&
    set2_05_14)) &&
    (set2_05_15 &&
    (set2_05_16 &&
    set2_05_17))) &&
    ((set2_05_18 &&
    (set2_05_19 &&
    set2_05_20)) &&
    (set2_05_21 &&
    (set2_05_22 &&
    set2_05_23))))) = true := by
  simp only [set2_05_00_ok, set2_05_01_ok, set2_05_02_ok, set2_05_03_ok, set2_05_04_ok, set2_05_05_ok, set2_05_06_ok, set2_05_07_ok, set2_05_08_ok, set2_05_09_ok, set2_05_10_ok, set2_05_11_ok, set2_05_12_ok, set2_05_13_ok, set2_05_14_ok, set2_05_15_ok, set2_05_16_ok, set2_05_17_ok, set2_05_18_ok, set2_05_19_ok, set2_05_20_ok, set2_05_21_ok, set2_05_22_ok, set2_05_23_ok, Bool.and_true]

theorem verified2_05 : sliceCheck 2 matrixRows2 group2_05 = true := by
  rw [← quickCheck_eq]
  have h := join2_05
  simp only [set2_05_00, set2_05_01, set2_05_02, set2_05_03, set2_05_04, set2_05_05, set2_05_06, set2_05_07, set2_05_08, set2_05_09, set2_05_10, set2_05_11, set2_05_12, set2_05_13, set2_05_14, set2_05_15, set2_05_16, set2_05_17, set2_05_18, set2_05_19, set2_05_20, set2_05_21, set2_05_22, set2_05_23, fast_matrixRows2_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows2 matrix2_well
  rw [matrix2_rows] at table0
  simp only [quickCheck, group2_05, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.one_imp [198,201,204,207,209,210,212,213] 2 (fromRows matrixRows2) (by decide) table0 81 10 20 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextSparse.one_imp [198,201,204,207,210,211,212,213,214,216] 2 (fromRows matrixRows2) (by decide) table0 82 10 20 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextSparse.one_imp [201,204,207,210,213] 2 (fromRows matrixRows2) (by decide) table0 81 10 23 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.one_imp [201,204,207,210,212,213,214,216] 2 (fromRows matrixRows2) (by decide) table0 82 10 23 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextSparse.one_imp [177] 2 (fromRows matrixRows2) (by decide) table0 68 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.one_imp [180] 2 (fromRows matrixRows2) (by decide) table0 70 10 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextSparse.one_imp [177] 2 (fromRows matrixRows2) (by decide) table0 68 0 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 70 18 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextSparse.one_imp [204,207,210,213,215,216,217,219,220,221,222,223,225,228] 2 (fromRows matrixRows2) (by decide) table0 85 0 21 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextSparse.one_imp [204,207,210,213,215,216,217,219,220,222,223,225,228] 2 (fromRows matrixRows2) (by decide) table0 85 0 22 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextSparse.one_imp [201,204,207,209,210,211,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226,228,229] 2 (fromRows matrixRows2) (by decide) table0 86 2 23 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextSparse.one_imp [213,216,219,222,225,228] 2 (fromRows matrixRows2) (by decide) table0 88 0 23 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextSparse.one_imp [204,207,210,212,213,216] 2 (fromRows matrixRows2) (by decide) table0 83 18 20 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextSparse.one_imp [201,204,207,210,212,213,215,216,217,219,220] 2 (fromRows matrixRows2) (by decide) table0 84 10 20 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextSparse.one_imp [204,207,210,213,216] 2 (fromRows matrixRows2) (by decide) table0 83 18 23 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextSparse.one_imp [204,207,210,212,213,214,215,216,217,219,220] 2 (fromRows matrixRows2) (by decide) table0 84 10 23 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextSparse.one_imp [198,201,204,206,207,209] 2 (fromRows matrixRows2) (by decide) table0 79 2 24 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextSparse.one_imp [204,207,210,213,215,216,217,219,220,221,222,223,225,228] 2 (fromRows matrixRows2) (by decide) table0 85 0 24 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextSparse.one_imp [198,201,204,207,209,210,212] 2 (fromRows matrixRows2) (by decide) table0 79 2 25 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextSparse.one_imp [204,207,210,213,215,216,217,219,220,222,223,225,228] 2 (fromRows matrixRows2) (by decide) table0 85 0 25 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextSparse.one_imp [195,198,201,204,207,210] 2 (fromRows matrixRows2) (by decide) table0 80 18 4 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextSparse.one_imp [198,201,204,207,210] 2 (fromRows matrixRows2) (by decide) table0 80 18 7 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextSparse.one_imp [198,201,204,207,209,210] 2 (fromRows matrixRows2) (by decide) table0 80 18 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextSparse.one_imp [195,198,201,204,207,209,210,213] 2 (fromRows matrixRows2) (by decide) table0 80 18 128 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 70 113 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 70 120 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 70 113 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 70 120 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 85 105 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 85 113 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 86 113 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.one_imp [225,228,229,231] 2 (fromRows matrixRows2) (by decide) table0 86 120 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 86 105 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.one_imp [225] 2 (fromRows matrixRows2) (by decide) table0 86 105 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.one_imp [222] 2 (fromRows matrixRows2) (by decide) table0 84 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.one_imp [228,231,232,234,235,236] 2 (fromRows matrixRows2) (by decide) table0 87 112 67 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 89 105 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 89 113 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 89 120 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.one_imp [243] 2 (fromRows matrixRows2) (by decide) table0 90 112 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.one_imp [201,204,207,210] 2 (fromRows matrixRows2) (by decide) table0 79 3 27 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.one_imp [201] 2 (fromRows matrixRows2) (by decide) table0 78 11 66 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.one_imp [207] 2 (fromRows matrixRows2) (by decide) table0 79 3 66 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [222] 2 (fromRows matrixRows2) (by decide) table0 86 3 66 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.one_imp [219] 2 (fromRows matrixRows2) (by decide) table0 85 3 27 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 86 11 27 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.one_imp [219] 2 (fromRows matrixRows2) (by decide) table0 85 3 67 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.one_imp [225] 2 (fromRows matrixRows2) (by decide) table0 86 11 67 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 87 105 27 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 87 112 27 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 87 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 87 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 91 0 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 91 0 27 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.one_imp [216,225,228] 2 (fromRows matrixRows2) (by decide) table0 88 0 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 91 0 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextSparse.one_imp [189,192,193,195,198,201,202,203,204,207,210,213] 2 (fromRows matrixRows2) (by decide) table0 79 26 28 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextSparse.one_imp [201,204] 2 (fromRows matrixRows2) (by decide) table0 79 26 50 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextSparse.one_imp [201] 2 (fromRows matrixRows2) (by decide) table0 78 26 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextSparse.one_imp [198,201,204] 2 (fromRows matrixRows2) (by decide) table0 79 26 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 81 105 28 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 81 105 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 81 105 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.one_imp [210,213,216,219,222,225,228] 2 (fromRows matrixRows2) (by decide) table0 87 1 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.one_imp [216] 2 (fromRows matrixRows2) (by decide) table0 84 3 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 86 112 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 83 105 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 83 105 28 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.one_imp [207,210,213,216,219,222,225] 2 (fromRows matrixRows2) (by decide) table0 86 18 28 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.one_imp [198,201] 2 (fromRows matrixRows2) (by decide) table0 78 26 28 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [204,207,210,211,213,215,216,217,219,222] 2 (fromRows matrixRows2) (by decide) table0 85 26 32 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [210,213,216,219,222] 2 (fromRows matrixRows2) (by decide) table0 86 18 32 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.one_imp [210] 2 (fromRows matrixRows2) (by decide) table0 82 3 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.one_imp [198,201,204,207,210,213] 2 (fromRows matrixRows2) (by decide) table0 80 31 69 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 70 69 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [210,213,216] 2 (fromRows matrixRows2) (by decide) table0 81 112 28 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.one_imp [198,201,204,207,209,210,211,212,213,214,215,216,217] 2 (fromRows matrixRows2) (by decide) table0 82 2 29 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.one_imp [201,204,207,210,212,213,215,216,217] 2 (fromRows matrixRows2) (by decide) table0 83 10 29 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.one_imp [201,204,207,209,210,212,213,214,215,216] 2 (fromRows matrixRows2) (by decide) table0 82 2 30 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.one_imp [204,207,210,212,213,216] 2 (fromRows matrixRows2) (by decide) table0 83 10 30 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextSparse.one_imp [204,207,210,212,213,215,216,217,219,220,222] 2 (fromRows matrixRows2) (by decide) table0 84 2 29 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.one_imp [207,210,213,216,219] 2 (fromRows matrixRows2) (by decide) table0 85 10 29 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.one_imp [204,207,210,212,213,215,216,217,219,222] 2 (fromRows matrixRows2) (by decide) table0 84 2 30 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [207,210,213,216,219] 2 (fromRows matrixRows2) (by decide) table0 85 10 30 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.one_imp [204,207,210] 2 (fromRows matrixRows2) (by decide) table0 80 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextSparse.one_imp [204,207,210,213] 2 (fromRows matrixRows2) (by decide) table0 81 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.one_imp [204] 2 (fromRows matrixRows2) (by decide) table0 80 3 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.one_imp [204,210] 2 (fromRows matrixRows2) (by decide) table0 80 3 69 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextSparse.one_imp [213,216] 2 (fromRows matrixRows2) (by decide) table0 81 112 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextSparse.one_imp [213,216] 2 (fromRows matrixRows2) (by decide) table0 81 112 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.one_imp [210,213,214,215,216,217,219] 2 (fromRows matrixRows2) (by decide) table0 81 112 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [210,213,214,215,216,217,218,219,221] 2 (fromRows matrixRows2) (by decide) table0 81 112 86 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.one_imp [198,201,207] 2 (fromRows matrixRows2) (by decide) table0 78 27 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 81 105 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 82 113 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.one_imp [213,219] 2 (fromRows matrixRows2) (by decide) table0 84 11 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified2_05
