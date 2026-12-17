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

private def set2_06_00 : Bool :=
  ((NextSparse.one [210,213] 2 fast_matrixRows2 82 3 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216] 2 fast_matrixRows2 82 3 86 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,213,216,219] 2 fast_matrixRows2 83 11 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 82 113 86 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_06_00_ok : set2_06_00 = true := by decide +kernel

private def set2_06_01 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 83 105 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216] 2 fast_matrixRows2 84 3 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 83 105 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 84 3 69 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_06_01_ok : set2_06_01 = true := by decide +kernel

private def set2_06_02 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 84 112 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 79 68 32 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 79 70 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [222] 2 fast_matrixRows2 84 112 86 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_06_02_ok : set2_06_02 = true := by decide +kernel

private def set2_06_03 : Bool :=
  ((NextSparse.one [198,201,204,207] 2 fast_matrixRows2 78 66 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 79 71 32 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 79 68 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 79 69 69 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_06_03_ok : set2_06_03 = true := by decide +kernel

private def set2_06_04 : Bool :=
  ((NextSparse.one [204,210] 2 fast_matrixRows2 79 113 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210] 2 fast_matrixRows2 79 120 32 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,209,210,215] 2 fast_matrixRows2 79 113 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210] 2 fast_matrixRows2 79 120 49 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_06_04_ok : set2_06_04 = true := by decide +kernel

private def set2_06_05 : Bool :=
  ((NextSparse.one [207] 2 fast_matrixRows2 80 19 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,210] 2 fast_matrixRows2 80 3 32 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210] 2 fast_matrixRows2 80 3 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 2 fast_matrixRows2 80 19 49 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_06_05_ok : set2_06_05 = true := by decide +kernel

private def set2_06_06 : Bool :=
  ((NextSparse.one [207] 2 fast_matrixRows2 80 113 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 2 fast_matrixRows2 80 121 32 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207] 2 fast_matrixRows2 80 113 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210] 2 fast_matrixRows2 80 121 49 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_06_06_ok : set2_06_06 = true := by decide +kernel

private def set2_06_07 : Bool :=
  ((NextSparse.one [210] 2 fast_matrixRows2 81 11 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,213] 2 fast_matrixRows2 81 3 32 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,213] 2 fast_matrixRows2 81 3 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213] 2 fast_matrixRows2 81 11 49 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_06_07_ok : set2_06_07 = true := by decide +kernel

private def set2_06_08 : Bool :=
  ((NextSparse.one [210,213,216,219,222,225] 2 fast_matrixRows2 87 10 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216,219,225,228] 2 fast_matrixRows2 88 2 28 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,212,213,214,216,217,219,221,222,225,226,228] 2 fast_matrixRows2 87 10 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,214,215,216,217,219,220,222,224,225,226,227,228,229,230,231,232,233,234,235,236] 2 fast_matrixRows2 88 2 32 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_06_08_ok : set2_06_08 = true := by decide +kernel

private def set2_06_09 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 80 70 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 80 70 49 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207] 2 fast_matrixRows2 80 105 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 2 fast_matrixRows2 80 105 32 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_06_09_ok : set2_06_09 = true := by decide +kernel

private def set2_06_10 : Bool :=
  ((NextSparse.one [198,201,204,207,210,212,213,214,215,216,219] 2 fast_matrixRows2 83 18 15 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,212,213,215,216,217,219,222] 2 fast_matrixRows2 84 18 15 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,212,213,214,215,216] 2 fast_matrixRows2 83 18 34 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,216,217,219] 2 fast_matrixRows2 84 18 34 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_06_10_ok : set2_06_10 = true := by decide +kernel

private def set2_06_11 : Bool :=
  ((NextSparse.one [204,207,210,213,216,217,219] 2 fast_matrixRows2 84 18 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216] 2 fast_matrixRows2 84 18 33 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210] 2 fast_matrixRows2 80 112 87 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,202,204,206,207] 2 fast_matrixRows2 78 10 12 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_06_11_ok : set2_06_11 = true := by decide +kernel

private def set2_06_12 : Bool :=
  ((NextSparse.one [207] 2 fast_matrixRows2 80 31 33 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,210] 2 fast_matrixRows2 81 66 33 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,207] 2 fast_matrixRows2 78 66 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207] 2 fast_matrixRows2 80 31 49 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_06_12_ok : set2_06_12 = true := by decide +kernel

private def set2_06_13 : Bool :=
  ((NextSparse.one [198] 2 fast_matrixRows2 80 71 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 80 86 32 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 80 71 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 80 86 49 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_06_13_ok : set2_06_13 = true := by decide +kernel

private def set2_06_14 : Bool :=
  ((NextSparse.one [193,195,198,201,203,204,206,207,209,210,213,216] 2 fast_matrixRows2 81 27 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,211,212,213,214,215] 2 fast_matrixRows2 80 128 32 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [193,195,198,201,202,204,207,210] 2 fast_matrixRows2 79 26 51 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207,209,210,213,216] 2 fast_matrixRows2 81 27 51 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_06_14_ok : set2_06_14 = true := by decide +kernel

private def set2_06_15 : Bool :=
  ((NextSparse.one [207,210,213] 2 fast_matrixRows2 82 11 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,213] 2 fast_matrixRows2 82 11 49 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,211,212,213,214,215,216,217,219,221,222,223,224,225,226,227,228,229,230,231] 2 fast_matrixRows2 87 1 72 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216,222,225,228] 2 fast_matrixRows2 87 1 85 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_06_15_ok : set2_06_15 = true := by decide +kernel

private def set2_06_16 : Bool :=
  ((NextSparse.one [204] 2 fast_matrixRows2 79 105 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 79 105 50 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,212] 2 fast_matrixRows2 79 105 53 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,210] 2 fast_matrixRows2 79 105 52 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_06_16_ok : set2_06_16 = true := by decide +kernel

private def set2_06_17 : Bool :=
  ((NextSparse.one [204,207,210,213] 2 fast_matrixRows2 82 18 33 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,216] 2 fast_matrixRows2 83 18 33 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,210,213] 2 fast_matrixRows2 82 18 50 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213] 2 fast_matrixRows2 83 18 50 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_06_17_ok : set2_06_17 = true := by decide +kernel

private def set2_06_18 : Bool :=
  ((NextSparse.one [207,210,213] 2 fast_matrixRows2 84 18 50 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213] 2 fast_matrixRows2 85 26 50 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,213,216,217,219] 2 fast_matrixRows2 84 18 51 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216] 2 fast_matrixRows2 85 26 51 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_06_18_ok : set2_06_18 = true := by decide +kernel

private def set2_06_19 : Bool :=
  ((NextSparse.one [198,201,202,204,206] 2 fast_matrixRows2 78 10 15 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,206,207,209] 2 fast_matrixRows2 79 10 15 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,210,213] 2 fast_matrixRows2 80 120 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213] 2 fast_matrixRows2 80 120 71 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_06_19_ok : set2_06_19 = true := by decide +kernel

private def set2_06_20 : Bool :=
  ((NextSparse.one [204,207,210,211,212] 2 fast_matrixRows2 79 112 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210] 2 fast_matrixRows2 79 112 68 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 79 113 87 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210] 2 fast_matrixRows2 79 112 121 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_06_20_ok : set2_06_20 = true := by decide +kernel

private def set2_06_21 : Bool :=
  ((NextSparse.one [210] 2 fast_matrixRows2 80 128 52 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,209,210] 2 fast_matrixRows2 81 66 52 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,213] 2 fast_matrixRows2 80 128 53 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,209,210] 2 fast_matrixRows2 81 66 53 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_06_21_ok : set2_06_21 = true := by decide +kernel

private def set2_06_22 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 77 26 67 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204] 2 fast_matrixRows2 77 26 86 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204] 2 fast_matrixRows2 78 26 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 84 105 67 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_06_22_ok : set2_06_22 = true := by decide +kernel

private def set2_06_23 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 88 105 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 88 112 27 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 86 3 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 87 3 27 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_06_23_ok : set2_06_23 = true := by decide +kernel

private theorem join2_06 : ((((set2_06_00 &&
    (set2_06_01 &&
    set2_06_02)) &&
    (set2_06_03 &&
    (set2_06_04 &&
    set2_06_05))) &&
    ((set2_06_06 &&
    (set2_06_07 &&
    set2_06_08)) &&
    (set2_06_09 &&
    (set2_06_10 &&
    set2_06_11)))) &&
    (((set2_06_12 &&
    (set2_06_13 &&
    set2_06_14)) &&
    (set2_06_15 &&
    (set2_06_16 &&
    set2_06_17))) &&
    ((set2_06_18 &&
    (set2_06_19 &&
    set2_06_20)) &&
    (set2_06_21 &&
    (set2_06_22 &&
    set2_06_23))))) = true := by
  simp only [set2_06_00_ok, set2_06_01_ok, set2_06_02_ok, set2_06_03_ok, set2_06_04_ok, set2_06_05_ok, set2_06_06_ok, set2_06_07_ok, set2_06_08_ok, set2_06_09_ok, set2_06_10_ok, set2_06_11_ok, set2_06_12_ok, set2_06_13_ok, set2_06_14_ok, set2_06_15_ok, set2_06_16_ok, set2_06_17_ok, set2_06_18_ok, set2_06_19_ok, set2_06_20_ok, set2_06_21_ok, set2_06_22_ok, set2_06_23_ok, Bool.and_true]

theorem verified2_06 : sliceCheck 2 matrixRows2 group2_06 = true := by
  rw [← quickCheck_eq]
  have h := join2_06
  simp only [set2_06_00, set2_06_01, set2_06_02, set2_06_03, set2_06_04, set2_06_05, set2_06_06, set2_06_07, set2_06_08, set2_06_09, set2_06_10, set2_06_11, set2_06_12, set2_06_13, set2_06_14, set2_06_15, set2_06_16, set2_06_17, set2_06_18, set2_06_19, set2_06_20, set2_06_21, set2_06_22, set2_06_23, fast_matrixRows2_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows2 matrix2_well
  rw [matrix2_rows] at table0
  simp only [quickCheck, group2_06, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.one_imp [210,213] 2 (fromRows matrixRows2) (by decide) table0 82 3 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextSparse.one_imp [210,213,216] 2 (fromRows matrixRows2) (by decide) table0 82 3 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextSparse.one_imp [210,213,216,219] 2 (fromRows matrixRows2) (by decide) table0 83 11 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 82 113 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 83 105 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.one_imp [216] 2 (fromRows matrixRows2) (by decide) table0 84 3 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 83 105 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 84 3 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 84 112 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 79 68 32 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 79 70 32 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextSparse.one_imp [222] 2 (fromRows matrixRows2) (by decide) table0 84 112 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextSparse.one_imp [198,201,204,207] 2 (fromRows matrixRows2) (by decide) table0 78 66 32 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 79 71 32 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 79 68 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 79 69 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextSparse.one_imp [204,210] 2 (fromRows matrixRows2) (by decide) table0 79 113 32 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextSparse.one_imp [210] 2 (fromRows matrixRows2) (by decide) table0 79 120 32 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextSparse.one_imp [204,207,209,210,215] 2 (fromRows matrixRows2) (by decide) table0 79 113 49 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextSparse.one_imp [207,210] 2 (fromRows matrixRows2) (by decide) table0 79 120 49 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextSparse.one_imp [207] 2 (fromRows matrixRows2) (by decide) table0 80 19 32 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextSparse.one_imp [204,210] 2 (fromRows matrixRows2) (by decide) table0 80 3 32 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextSparse.one_imp [204,207,210] 2 (fromRows matrixRows2) (by decide) table0 80 3 49 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextSparse.one_imp [207] 2 (fromRows matrixRows2) (by decide) table0 80 19 49 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextSparse.one_imp [207] 2 (fromRows matrixRows2) (by decide) table0 80 113 32 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextSparse.one_imp [207] 2 (fromRows matrixRows2) (by decide) table0 80 121 32 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextSparse.one_imp [207] 2 (fromRows matrixRows2) (by decide) table0 80 113 49 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.one_imp [207,210] 2 (fromRows matrixRows2) (by decide) table0 80 121 49 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextSparse.one_imp [210] 2 (fromRows matrixRows2) (by decide) table0 81 11 32 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextSparse.one_imp [207,213] 2 (fromRows matrixRows2) (by decide) table0 81 3 32 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextSparse.one_imp [207,213] 2 (fromRows matrixRows2) (by decide) table0 81 3 49 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.one_imp [210,213] 2 (fromRows matrixRows2) (by decide) table0 81 11 49 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.one_imp [210,213,216,219,222,225] 2 (fromRows matrixRows2) (by decide) table0 87 10 28 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.one_imp [216,219,225,228] 2 (fromRows matrixRows2) (by decide) table0 88 2 28 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.one_imp [204,207,210,212,213,214,216,217,219,221,222,225,226,228] 2 (fromRows matrixRows2) (by decide) table0 87 10 32 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.one_imp [204,207,210,213,214,215,216,217,219,220,222,224,225,226,227,228,229,230,231,232,233,234,235,236] 2 (fromRows matrixRows2) (by decide) table0 88 2 32 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 70 32 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 70 49 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.one_imp [207] 2 (fromRows matrixRows2) (by decide) table0 80 105 49 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.one_imp [207] 2 (fromRows matrixRows2) (by decide) table0 80 105 32 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.one_imp [198,201,204,207,210,212,213,214,215,216,219] 2 (fromRows matrixRows2) (by decide) table0 83 18 15 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.one_imp [201,204,207,210,212,213,215,216,217,219,222] 2 (fromRows matrixRows2) (by decide) table0 84 18 15 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.one_imp [204,207,210,212,213,214,215,216] 2 (fromRows matrixRows2) (by decide) table0 83 18 34 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [204,207,210,213,216,217,219] 2 (fromRows matrixRows2) (by decide) table0 84 18 34 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.one_imp [204,207,210,213,216,217,219] 2 (fromRows matrixRows2) (by decide) table0 84 18 12 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextSparse.one_imp [207,210,213,216] 2 (fromRows matrixRows2) (by decide) table0 84 18 33 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.one_imp [210] 2 (fromRows matrixRows2) (by decide) table0 80 112 87 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.one_imp [198,201,202,204,206,207] 2 (fromRows matrixRows2) (by decide) table0 78 10 12 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.one_imp [207] 2 (fromRows matrixRows2) (by decide) table0 80 31 33 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.one_imp [204,210] 2 (fromRows matrixRows2) (by decide) table0 81 66 33 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.one_imp [198,201,207] 2 (fromRows matrixRows2) (by decide) table0 78 66 49 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.one_imp [198,201,204,207] 2 (fromRows matrixRows2) (by decide) table0 80 31 49 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.one_imp [198] 2 (fromRows matrixRows2) (by decide) table0 80 71 32 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 86 32 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 71 49 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 86 49 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextSparse.one_imp [193,195,198,201,203,204,206,207,209,210,213,216] 2 (fromRows matrixRows2) (by decide) table0 81 27 32 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextSparse.one_imp [207,210,211,212,213,214,215] 2 (fromRows matrixRows2) (by decide) table0 80 128 32 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextSparse.one_imp [193,195,198,201,202,204,207,210] 2 (fromRows matrixRows2) (by decide) table0 79 26 51 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextSparse.one_imp [195,198,201,204,207,209,210,213,216] 2 (fromRows matrixRows2) (by decide) table0 81 27 51 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.one_imp [207,210,213] 2 (fromRows matrixRows2) (by decide) table0 82 11 32 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.one_imp [207,213] 2 (fromRows matrixRows2) (by decide) table0 82 11 49 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.one_imp [201,204,207,210,211,212,213,214,215,216,217,219,221,222,223,224,225,226,227,228,229,230,231] 2 (fromRows matrixRows2) (by decide) table0 87 1 72 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.one_imp [213,216,222,225,228] 2 (fromRows matrixRows2) (by decide) table0 87 1 85 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.one_imp [204] 2 (fromRows matrixRows2) (by decide) table0 79 105 28 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 79 105 50 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.one_imp [204,207,210,212] 2 (fromRows matrixRows2) (by decide) table0 79 105 53 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.one_imp [204,210] 2 (fromRows matrixRows2) (by decide) table0 79 105 52 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.one_imp [204,207,210,213] 2 (fromRows matrixRows2) (by decide) table0 82 18 33 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.one_imp [204,207,210,213,216] 2 (fromRows matrixRows2) (by decide) table0 83 18 33 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [207,210,213] 2 (fromRows matrixRows2) (by decide) table0 82 18 50 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [207,210,213] 2 (fromRows matrixRows2) (by decide) table0 83 18 50 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.one_imp [207,210,213] 2 (fromRows matrixRows2) (by decide) table0 84 18 50 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.one_imp [210,213] 2 (fromRows matrixRows2) (by decide) table0 85 26 50 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextSparse.one_imp [204,207,210,213,216,217,219] 2 (fromRows matrixRows2) (by decide) table0 84 18 51 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [207,210,213,216] 2 (fromRows matrixRows2) (by decide) table0 85 26 51 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.one_imp [198,201,202,204,206] 2 (fromRows matrixRows2) (by decide) table0 78 10 15 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.one_imp [198,201,204,206,207,209] 2 (fromRows matrixRows2) (by decide) table0 79 10 15 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.one_imp [207,210,213] 2 (fromRows matrixRows2) (by decide) table0 80 120 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.one_imp [207,210,213] 2 (fromRows matrixRows2) (by decide) table0 80 120 71 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextSparse.one_imp [204,207,210,211,212] 2 (fromRows matrixRows2) (by decide) table0 79 112 28 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.one_imp [204,207,210] 2 (fromRows matrixRows2) (by decide) table0 79 112 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 79 113 87 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [207,210] 2 (fromRows matrixRows2) (by decide) table0 79 112 121 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.one_imp [210] 2 (fromRows matrixRows2) (by decide) table0 80 128 52 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextSparse.one_imp [201,204,207,209,210] 2 (fromRows matrixRows2) (by decide) table0 81 66 52 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.one_imp [210,213] 2 (fromRows matrixRows2) (by decide) table0 80 128 53 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.one_imp [198,201,204,207,209,210] 2 (fromRows matrixRows2) (by decide) table0 81 66 53 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 77 26 67 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextSparse.one_imp [198,201,204] 2 (fromRows matrixRows2) (by decide) table0 77 26 86 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.one_imp [198,201,204] 2 (fromRows matrixRows2) (by decide) table0 78 26 86 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 84 105 67 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 88 105 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 88 112 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 86 3 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 87 3 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified2_06
