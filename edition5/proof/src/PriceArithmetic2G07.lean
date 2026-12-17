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

private def set2_07_00 : Bool :=
  ((NextSparse.one [204,207] 2 fast_matrixRows2 79 11 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207] 2 fast_matrixRows2 79 19 27 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 79 11 67 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207] 2 fast_matrixRows2 79 19 67 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_07_00_ok : set2_07_00 = true := by decide +kernel

private def set2_07_01 : Bool :=
  ((NextSparse.one [204] 2 fast_matrixRows2 80 3 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 80 3 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 80 105 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 2 fast_matrixRows2 80 105 68 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_07_01_ok : set2_07_01 = true := by decide +kernel

private def set2_07_02 : Bool :=
  ((NextSparse.one [210,213] 2 fast_matrixRows2 80 112 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,211,213,214] 2 fast_matrixRows2 80 112 68 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 80 112 30 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,213] 2 fast_matrixRows2 81 3 68 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_07_02_ok : set2_07_02 = true := by decide +kernel

private def set2_07_03 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 82 105 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216,219] 2 fast_matrixRows2 82 112 28 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 82 105 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216] 2 fast_matrixRows2 82 112 68 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_07_03_ok : set2_07_03 = true := by decide +kernel

private def set2_07_04 : Bool :=
  ((NextSparse.one [213] 2 fast_matrixRows2 83 3 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 83 3 68 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,210,213] 2 fast_matrixRows2 82 19 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 83 3 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_07_04_ok : set2_07_04 = true := by decide +kernel

private def set2_07_05 : Bool :=
  ((NextSparse.one [201,204,207,210,212,213,215,216,217,219] 2 fast_matrixRows2 83 10 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,212,213,214,215,216,217,218,219,220,222,223,225] 2 fast_matrixRows2 84 2 68 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,213,219] 2 fast_matrixRows2 86 18 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,214,216,219,221,222,223,224,225] 2 fast_matrixRows2 86 18 69 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_07_05_ok : set2_07_05 = true := by decide +kernel

private def set2_07_06 : Bool :=
  ((NextSparse.one [207,210,213,216,219,222,225,228,230,231,234,236] 2 fast_matrixRows2 89 10 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [222,234,237,240] 2 fast_matrixRows2 90 1 27 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 89 10 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 90 1 68 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_07_06_ok : set2_07_06 = true := by decide +kernel

private def set2_07_07 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 78 27 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 78 67 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 78 86 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,210] 2 fast_matrixRows2 79 113 69 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_07_07_ok : set2_07_07 = true := by decide +kernel

private def set2_07_08 : Bool :=
  ((NextSparse.one [198,204] 2 fast_matrixRows2 79 27 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [193,195,198] 2 fast_matrixRows2 79 86 32 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,210] 2 fast_matrixRows2 79 27 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 79 86 69 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_07_08_ok : set2_07_08 = true := by decide +kernel

private def set2_07_09 : Bool :=
  ((NextSparse.one [207] 2 fast_matrixRows2 80 11 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210] 2 fast_matrixRows2 81 19 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 80 11 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 2 fast_matrixRows2 81 19 69 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_07_09_ok : set2_07_09 = true := by decide +kernel

private def set2_07_10 : Bool :=
  ((NextSparse.one [207] 2 fast_matrixRows2 80 28 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 80 68 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 80 28 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 80 68 69 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_07_10_ok : set2_07_10 = true := by decide +kernel

private def set2_07_11 : Bool :=
  ((NextSparse.one [195,198] 2 fast_matrixRows2 80 71 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 80 86 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 80 71 90 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 80 86 90 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_07_11_ok : set2_07_11 = true := by decide +kernel

private def set2_07_12 : Bool :=
  ((NextSparse.one [207,210,213] 2 fast_matrixRows2 80 105 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213] 2 fast_matrixRows2 80 113 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 81 105 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213] 2 fast_matrixRows2 80 113 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_07_12_ok : set2_07_12 = true := by decide +kernel

private def set2_07_13 : Bool :=
  ((NextSparse.one [213] 2 fast_matrixRows2 83 3 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,216] 2 fast_matrixRows2 83 11 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210] 2 fast_matrixRows2 82 3 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 84 11 69 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_07_13_ok : set2_07_13 = true := by decide +kernel

private def set2_07_14 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 83 105 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 83 112 68 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 83 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 83 112 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_07_14_ok : set2_07_14 = true := by decide +kernel

private def set2_07_15 : Bool :=
  ((NextSparse.one [213] 2 fast_matrixRows2 81 112 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 2 fast_matrixRows2 80 19 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,210,213] 2 fast_matrixRows2 81 11 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210] 2 fast_matrixRows2 79 113 88 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_07_15_ok : set2_07_15 = true := by decide +kernel

private def set2_07_16 : Bool :=
  ((NextSparse.one [207,213] 2 fast_matrixRows2 82 11 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [219,222] 2 fast_matrixRows2 83 112 70 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210] 2 fast_matrixRows2 80 120 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 83 112 71 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_07_16_ok : set2_07_16 = true := by decide +kernel

private def set2_07_17 : Bool :=
  ((NextSparse.one [198,201,204,207,209,210,212,213,215,216] 2 fast_matrixRows2 82 18 51 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,209,210,212,213,215,216,219] 2 fast_matrixRows2 83 18 51 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,210,212,213,215,216] 2 fast_matrixRows2 82 18 71 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,212,213,214,215,216,219] 2 fast_matrixRows2 83 18 71 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_07_17_ok : set2_07_17 = true := by decide +kernel

private def set2_07_18 : Bool :=
  ((NextSparse.one [225,228] 2 fast_matrixRows2 88 0 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,210] 2 fast_matrixRows2 81 66 70 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,213,216,219] 2 fast_matrixRows2 84 18 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,216,219] 2 fast_matrixRows2 84 18 71 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_07_18_ok : set2_07_18 = true := by decide +kernel

private def set2_07_19 : Bool :=
  ((NextSparse.one [204,207,210,212,213] 2 fast_matrixRows2 79 105 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 79 105 87 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204] 2 fast_matrixRows2 79 105 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210] 2 fast_matrixRows2 79 105 71 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_07_19_ok : set2_07_19 = true := by decide +kernel

private def set2_07_20 : Bool :=
  ((NextSparse.one [198,201,204,207,209,210,213] 2 fast_matrixRows2 81 66 71 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,209,210] 2 fast_matrixRows2 81 27 71 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,209,210,213] 2 fast_matrixRows2 81 27 90 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207,209,210,213,216] 2 fast_matrixRows2 81 66 90 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_07_20_ok : set2_07_20 = true := by decide +kernel

private def set2_07_21 : Bool :=
  ((NextSparse.one [207,210,213,216,219] 2 fast_matrixRows2 85 10 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,216,219,222] 2 fast_matrixRows2 85 10 71 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,210,213,216,219] 2 fast_matrixRows2 85 10 87 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213] 2 fast_matrixRows2 82 11 71 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_07_21_ok : set2_07_21 = true := by decide +kernel

private def set2_07_22 : Bool :=
  ((NextSparse.one [204,207,210,213,214,216,219,222,223,224,225] 2 fast_matrixRows2 86 18 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,212,213,214,216,217,219,221,222,224,225,226,228,229,230] 2 fast_matrixRows2 87 10 49 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 87 105 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,212,213,214,215,216,217,219,220,221,222,223,224,225,226,227,228,229,230,231,232,233,234,235,236,237] 2 fast_matrixRows2 88 2 49 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_07_22_ok : set2_07_22 = true := by decide +kernel

private def set2_07_23 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 79 11 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204] 2 fast_matrixRows2 79 19 86 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210] 2 fast_matrixRows2 79 120 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 81 105 86 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_07_23_ok : set2_07_23 = true := by decide +kernel

private theorem join2_07 : ((((set2_07_00 &&
    (set2_07_01 &&
    set2_07_02)) &&
    (set2_07_03 &&
    (set2_07_04 &&
    set2_07_05))) &&
    ((set2_07_06 &&
    (set2_07_07 &&
    set2_07_08)) &&
    (set2_07_09 &&
    (set2_07_10 &&
    set2_07_11)))) &&
    (((set2_07_12 &&
    (set2_07_13 &&
    set2_07_14)) &&
    (set2_07_15 &&
    (set2_07_16 &&
    set2_07_17))) &&
    ((set2_07_18 &&
    (set2_07_19 &&
    set2_07_20)) &&
    (set2_07_21 &&
    (set2_07_22 &&
    set2_07_23))))) = true := by
  simp only [set2_07_00_ok, set2_07_01_ok, set2_07_02_ok, set2_07_03_ok, set2_07_04_ok, set2_07_05_ok, set2_07_06_ok, set2_07_07_ok, set2_07_08_ok, set2_07_09_ok, set2_07_10_ok, set2_07_11_ok, set2_07_12_ok, set2_07_13_ok, set2_07_14_ok, set2_07_15_ok, set2_07_16_ok, set2_07_17_ok, set2_07_18_ok, set2_07_19_ok, set2_07_20_ok, set2_07_21_ok, set2_07_22_ok, set2_07_23_ok, Bool.and_true]

theorem verified2_07 : sliceCheck 2 matrixRows2 group2_07 = true := by
  rw [← quickCheck_eq]
  have h := join2_07
  simp only [set2_07_00, set2_07_01, set2_07_02, set2_07_03, set2_07_04, set2_07_05, set2_07_06, set2_07_07, set2_07_08, set2_07_09, set2_07_10, set2_07_11, set2_07_12, set2_07_13, set2_07_14, set2_07_15, set2_07_16, set2_07_17, set2_07_18, set2_07_19, set2_07_20, set2_07_21, set2_07_22, set2_07_23, fast_matrixRows2_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows2 matrix2_well
  rw [matrix2_rows] at table0
  simp only [quickCheck, group2_07, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.one_imp [204,207] 2 (fromRows matrixRows2) (by decide) table0 79 11 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextSparse.one_imp [201,204,207] 2 (fromRows matrixRows2) (by decide) table0 79 19 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 79 11 67 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.one_imp [201,204,207] 2 (fromRows matrixRows2) (by decide) table0 79 19 67 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextSparse.one_imp [204] 2 (fromRows matrixRows2) (by decide) table0 80 3 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 3 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 105 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextSparse.one_imp [207] 2 (fromRows matrixRows2) (by decide) table0 80 105 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextSparse.one_imp [210,213] 2 (fromRows matrixRows2) (by decide) table0 80 112 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextSparse.one_imp [207,210,211,213,214] 2 (fromRows matrixRows2) (by decide) table0 80 112 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 112 30 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextSparse.one_imp [207,213] 2 (fromRows matrixRows2) (by decide) table0 81 3 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 82 105 28 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextSparse.one_imp [216,219] 2 (fromRows matrixRows2) (by decide) table0 82 112 28 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 82 105 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextSparse.one_imp [216] 2 (fromRows matrixRows2) (by decide) table0 82 112 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextSparse.one_imp [213] 2 (fromRows matrixRows2) (by decide) table0 83 3 28 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 83 3 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextSparse.one_imp [207,210,213] 2 (fromRows matrixRows2) (by decide) table0 82 19 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 83 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextSparse.one_imp [201,204,207,210,212,213,215,216,217,219] 2 (fromRows matrixRows2) (by decide) table0 83 10 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextSparse.one_imp [201,204,207,210,212,213,214,215,216,217,218,219,220,222,223,225] 2 (fromRows matrixRows2) (by decide) table0 84 2 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextSparse.one_imp [210,213,219] 2 (fromRows matrixRows2) (by decide) table0 86 18 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextSparse.one_imp [204,207,210,213,214,216,219,221,222,223,224,225] 2 (fromRows matrixRows2) (by decide) table0 86 18 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextSparse.one_imp [207,210,213,216,219,222,225,228,230,231,234,236] 2 (fromRows matrixRows2) (by decide) table0 89 10 27 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextSparse.one_imp [222,234,237,240] 2 (fromRows matrixRows2) (by decide) table0 90 1 27 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 89 10 68 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 90 1 68 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 78 27 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 78 67 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 78 86 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.one_imp [204,210] 2 (fromRows matrixRows2) (by decide) table0 79 113 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.one_imp [198,204] 2 (fromRows matrixRows2) (by decide) table0 79 27 32 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.one_imp [193,195,198] 2 (fromRows matrixRows2) (by decide) table0 79 86 32 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.one_imp [198,201,204,210] 2 (fromRows matrixRows2) (by decide) table0 79 27 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 79 86 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextSparse.one_imp [207] 2 (fromRows matrixRows2) (by decide) table0 80 11 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.one_imp [207,210] 2 (fromRows matrixRows2) (by decide) table0 81 19 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 11 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.one_imp [207] 2 (fromRows matrixRows2) (by decide) table0 81 19 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.one_imp [207] 2 (fromRows matrixRows2) (by decide) table0 80 28 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 68 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 28 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 68 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.one_imp [195,198] 2 (fromRows matrixRows2) (by decide) table0 80 71 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 86 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 71 90 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 86 90 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.one_imp [207,210,213] 2 (fromRows matrixRows2) (by decide) table0 80 105 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.one_imp [207,210,213] 2 (fromRows matrixRows2) (by decide) table0 80 113 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 81 105 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.one_imp [207,210,213] 2 (fromRows matrixRows2) (by decide) table0 80 113 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.one_imp [213] 2 (fromRows matrixRows2) (by decide) table0 83 3 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.one_imp [210,216] 2 (fromRows matrixRows2) (by decide) table0 83 11 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.one_imp [210] 2 (fromRows matrixRows2) (by decide) table0 82 3 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 84 11 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 83 105 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 83 112 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 83 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 83 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.one_imp [213] 2 (fromRows matrixRows2) (by decide) table0 81 112 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.one_imp [207] 2 (fromRows matrixRows2) (by decide) table0 80 19 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.one_imp [207,210,213] 2 (fromRows matrixRows2) (by decide) table0 81 11 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.one_imp [204,207,210] 2 (fromRows matrixRows2) (by decide) table0 79 113 88 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.one_imp [207,213] 2 (fromRows matrixRows2) (by decide) table0 82 11 70 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.one_imp [219,222] 2 (fromRows matrixRows2) (by decide) table0 83 112 70 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.one_imp [210] 2 (fromRows matrixRows2) (by decide) table0 80 120 70 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 83 112 71 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.one_imp [198,201,204,207,209,210,212,213,215,216] 2 (fromRows matrixRows2) (by decide) table0 82 18 51 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.one_imp [204,207,209,210,212,213,215,216,219] 2 (fromRows matrixRows2) (by decide) table0 83 18 51 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [198,201,204,207,210,212,213,215,216] 2 (fromRows matrixRows2) (by decide) table0 82 18 71 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [204,207,210,212,213,214,215,216,219] 2 (fromRows matrixRows2) (by decide) table0 83 18 71 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.one_imp [225,228] 2 (fromRows matrixRows2) (by decide) table0 88 0 70 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.one_imp [198,201,204,207,210] 2 (fromRows matrixRows2) (by decide) table0 81 66 70 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextSparse.one_imp [204,207,210,213,216,219] 2 (fromRows matrixRows2) (by decide) table0 84 18 70 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [204,207,210,213,216,219] 2 (fromRows matrixRows2) (by decide) table0 84 18 71 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.one_imp [204,207,210,212,213] 2 (fromRows matrixRows2) (by decide) table0 79 105 32 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 79 105 87 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.one_imp [204] 2 (fromRows matrixRows2) (by decide) table0 79 105 70 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.one_imp [210] 2 (fromRows matrixRows2) (by decide) table0 79 105 71 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextSparse.one_imp [198,201,204,207,209,210,213] 2 (fromRows matrixRows2) (by decide) table0 81 66 71 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.one_imp [198,201,204,207,209,210] 2 (fromRows matrixRows2) (by decide) table0 81 27 71 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.one_imp [198,201,204,207,209,210,213] 2 (fromRows matrixRows2) (by decide) table0 81 27 90 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [195,198,201,204,207,209,210,213,216] 2 (fromRows matrixRows2) (by decide) table0 81 66 90 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.one_imp [207,210,213,216,219] 2 (fromRows matrixRows2) (by decide) table0 85 10 70 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextSparse.one_imp [204,207,210,213,216,219,222] 2 (fromRows matrixRows2) (by decide) table0 85 10 71 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.one_imp [207,210,213,216,219] 2 (fromRows matrixRows2) (by decide) table0 85 10 87 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.one_imp [213] 2 (fromRows matrixRows2) (by decide) table0 82 11 71 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextSparse.one_imp [204,207,210,213,214,216,219,222,223,224,225] 2 (fromRows matrixRows2) (by decide) table0 86 18 49 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextSparse.one_imp [201,204,207,210,212,213,214,216,217,219,221,222,224,225,226,228,229,230] 2 (fromRows matrixRows2) (by decide) table0 87 10 49 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 87 105 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [204,207,210,212,213,214,215,216,217,219,220,221,222,223,224,225,226,227,228,229,230,231,232,233,234,235,236,237] 2 (fromRows matrixRows2) (by decide) table0 88 2 49 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 79 11 86 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.one_imp [204] 2 (fromRows matrixRows2) (by decide) table0 79 19 86 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.one_imp [204,207,210] 2 (fromRows matrixRows2) (by decide) table0 79 120 86 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 81 105 86 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified2_07
