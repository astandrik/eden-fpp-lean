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

private def set1_07_00 : Bool :=
  ((NextSparse.one [195,198,201,204,207,210] 1 fast_matrixRows1 80 18 7 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,209] 1 fast_matrixRows1 80 18 70 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204] 1 fast_matrixRows1 80 19 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213] 1 fast_matrixRows1 82 19 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_07_00_ok : set1_07_00 = true := by decide +kernel

private def set1_07_01 : Bool :=
  ((NextSparse.one [204,210] 1 fast_matrixRows1 81 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210] 1 fast_matrixRows1 81 11 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 81 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 81 105 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_07_01_ok : set1_07_01 = true := by decide +kernel

private def set1_07_02 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 80 105 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,214,215,216] 1 fast_matrixRows1 80 105 67 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 81 105 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210] 1 fast_matrixRows1 81 105 67 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_07_02_ok : set1_07_02 = true := by decide +kernel

private def set1_07_03 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 80 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213] 1 fast_matrixRows1 80 105 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 81 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 81 105 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_07_03_ok : set1_07_03 = true := by decide +kernel

private def set1_07_04 : Bool :=
  ((NextSparse.one [213,216] 1 fast_matrixRows1 81 112 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213] 1 fast_matrixRows1 81 112 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210] 1 fast_matrixRows1 82 3 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210] 1 fast_matrixRows1 82 3 19 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_07_04_ok : set1_07_04 = true := by decide +kernel

private def set1_07_05 : Bool :=
  ((NextSparse.one [210,213,216] 1 fast_matrixRows1 81 112 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 81 112 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,213,216] 1 fast_matrixRows1 81 112 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210] 1 fast_matrixRows1 81 120 67 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_07_05_ok : set1_07_05 = true := by decide +kernel

private def set1_07_06 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 81 113 67 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 82 105 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 83 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,209,210,211,213,214,215,216,218,219] 1 fast_matrixRows1 83 10 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_07_06_ok : set1_07_06 = true := by decide +kernel

private def set1_07_07 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 81 112 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216] 1 fast_matrixRows1 81 112 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 82 3 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210] 1 fast_matrixRows1 82 3 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_07_07_ok : set1_07_07 = true := by decide +kernel

private def set1_07_08 : Bool :=
  ((NextSparse.one [195,198,201,204,207,208,209,210,211,213] 1 fast_matrixRows1 81 10 20 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207,209,210,211] 1 fast_matrixRows1 81 10 23 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,209,210,211,213,214,216] 1 fast_matrixRows1 82 10 20 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,209,210,211,213,214] 1 fast_matrixRows1 82 10 23 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_07_08_ok : set1_07_08 = true := by decide +kernel

private def set1_07_09 : Bool :=
  ((NextSparse.one [195,198,201,204,206,207,208,209,210,211,212,213,215] 1 fast_matrixRows1 81 10 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207,208,209,210,211] 1 fast_matrixRows1 81 10 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,209,210,211,213,214,216] 1 fast_matrixRows1 82 10 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,209,210,213,214] 1 fast_matrixRows1 82 10 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_07_09_ok : set1_07_09 = true := by decide +kernel

private def set1_07_10 : Bool :=
  ((NextSparse.one [207] 1 fast_matrixRows1 79 120 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,201,204,207,209,210,211,212,213,214,216] 1 fast_matrixRows1 82 10 70 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [195,198,201,204,207,208,209,210,211,212,213,214,215,216] 1 fast_matrixRows1 82 10 71 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,209,210,211,213,214] 1 fast_matrixRows1 82 10 121 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_07_10_ok : set1_07_10 = true := by decide +kernel

private def set1_07_11 : Bool :=
  ((NextSparse.one [195,198,201,204,206,207,208,209,210,211,213,215] 1 fast_matrixRows1 81 10 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207,208,209,210,211] 1 fast_matrixRows1 81 10 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,209,210,211,213,214,215,216,218] 1 fast_matrixRows1 83 2 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,206,207,208,209,210,211,212,213,214,215,216,217,218,219] 1 fast_matrixRows1 83 2 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_07_11_ok : set1_07_11 = true := by decide +kernel

private def set1_07_12 : Bool :=
  ((NextSparse.one [198,201,204,207,210] 1 fast_matrixRows1 81 18 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207,208,209,210,213] 1 fast_matrixRows1 81 18 15 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,213] 1 fast_matrixRows1 82 18 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,210,211,213,216] 1 fast_matrixRows1 82 18 15 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_07_12_ok : set1_07_12 = true := by decide +kernel

private def set1_07_13 : Bool :=
  ((NextSparse.one [204,207,209,210] 1 fast_matrixRows1 81 18 51 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,201,204,207,210] 1 fast_matrixRows1 81 18 70 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210] 1 fast_matrixRows1 82 18 33 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210] 1 fast_matrixRows1 82 18 51 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_07_13_ok : set1_07_13 = true := by decide +kernel

private def set1_07_14 : Bool :=
  ((NextSparse.one [207,210] 1 fast_matrixRows1 81 19 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210] 1 fast_matrixRows1 82 18 87 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,209,210,211,213,215,216] 1 fast_matrixRows1 82 18 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,209,210,211,213,216] 1 fast_matrixRows1 82 18 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_07_14_ok : set1_07_14 = true := by decide +kernel

private def set1_07_15 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 82 105 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216] 1 fast_matrixRows1 82 112 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 82 112 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 82 105 19 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_07_15_ok : set1_07_15 = true := by decide +kernel

private def set1_07_16 : Bool :=
  ((NextSparse.one [213] 1 fast_matrixRows1 82 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,213] 1 fast_matrixRows1 82 11 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,213] 1 fast_matrixRows1 82 11 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 82 113 31 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_07_16_ok : set1_07_16 = true := by decide +kernel

private def set1_07_17 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 82 105 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 82 105 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [213,216] 1 fast_matrixRows1 82 112 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216] 1 fast_matrixRows1 82 112 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_07_17_ok : set1_07_17 = true := by decide +kernel

private def set1_07_18 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 82 3 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 82 3 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 82 112 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216,219] 1 fast_matrixRows1 82 112 69 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_07_18_ok : set1_07_18 = true := by decide +kernel

private def set1_07_19 : Bool :=
  ((NextSparse.one [192,195,198,201,202,204,205,206,207,208,209,210,211,212,213,216,219] 1 fast_matrixRows1 82 26 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216] 1 fast_matrixRows1 82 112 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [213,216,219] 1 fast_matrixRows1 82 112 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 82 112 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_07_19_ok : set1_07_19 = true := by decide +kernel

private def set1_07_20 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 82 120 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,209,210,211,212,213,214,215,216,217,218,219,220,221,222] 1 fast_matrixRows1 83 0 13 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,208,210,213,214,215,216,218,219,220,222,225] 1 fast_matrixRows1 84 0 9 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,208,210,213,214,215,216,219,220,222,225] 1 fast_matrixRows1 84 0 13 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_07_20_ok : set1_07_20 = true := by decide +kernel

private def set1_07_21 : Bool :=
  ((NextSparse.one [198,201,204,207,209,210,211,212,213,214,215,216,217,218,219,220,221,222,223] 1 fast_matrixRows1 83 0 17 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,209,210,211,212,213,214,215,216,217,218,219,221,222,223] 1 fast_matrixRows1 83 0 21 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,209,210,211,212,213,214,215,216,217,219,221,222] 1 fast_matrixRows1 83 0 22 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,209,210,211,212,213,214,215,216,217,218,219,220,221,222] 1 fast_matrixRows1 83 0 24 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_07_21_ok : set1_07_21 = true := by decide +kernel

private def set1_07_22 : Bool :=
  ((NextSparse.one [201] 1 fast_matrixRows1 78 19 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 78 120 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,209] 1 fast_matrixRows1 78 120 66 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,213,214,215,216,219,220,222,225] 1 fast_matrixRows1 84 0 17 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_07_22_ok : set1_07_22 = true := by decide +kernel

private def set1_07_23 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 82 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 82 105 86 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 83 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 83 3 86 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_07_23_ok : set1_07_23 = true := by decide +kernel

private theorem join1_07 : ((((set1_07_00 &&
    (set1_07_01 &&
    set1_07_02)) &&
    (set1_07_03 &&
    (set1_07_04 &&
    set1_07_05))) &&
    ((set1_07_06 &&
    (set1_07_07 &&
    set1_07_08)) &&
    (set1_07_09 &&
    (set1_07_10 &&
    set1_07_11)))) &&
    (((set1_07_12 &&
    (set1_07_13 &&
    set1_07_14)) &&
    (set1_07_15 &&
    (set1_07_16 &&
    set1_07_17))) &&
    ((set1_07_18 &&
    (set1_07_19 &&
    set1_07_20)) &&
    (set1_07_21 &&
    (set1_07_22 &&
    set1_07_23))))) = true := by
  simp only [set1_07_00_ok, set1_07_01_ok, set1_07_02_ok, set1_07_03_ok, set1_07_04_ok, set1_07_05_ok, set1_07_06_ok, set1_07_07_ok, set1_07_08_ok, set1_07_09_ok, set1_07_10_ok, set1_07_11_ok, set1_07_12_ok, set1_07_13_ok, set1_07_14_ok, set1_07_15_ok, set1_07_16_ok, set1_07_17_ok, set1_07_18_ok, set1_07_19_ok, set1_07_20_ok, set1_07_21_ok, set1_07_22_ok, set1_07_23_ok, Bool.and_true]

theorem verified1_07 : sliceCheck 1 matrixRows1 group1_07 = true := by
  rw [← quickCheck_eq]
  have h := join1_07
  simp only [set1_07_00, set1_07_01, set1_07_02, set1_07_03, set1_07_04, set1_07_05, set1_07_06, set1_07_07, set1_07_08, set1_07_09, set1_07_10, set1_07_11, set1_07_12, set1_07_13, set1_07_14, set1_07_15, set1_07_16, set1_07_17, set1_07_18, set1_07_19, set1_07_20, set1_07_21, set1_07_22, set1_07_23, fast_matrixRows1_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows1 matrix1_well
  rw [matrix1_rows] at table0
  simp only [quickCheck, group1_07, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.one_imp [195,198,201,204,207,210] 1 (fromRows matrixRows1) (by decide) table0 80 18 7 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextSparse.one_imp [201,204,207,209] 1 (fromRows matrixRows1) (by decide) table0 80 18 70 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextSparse.one_imp [204] 1 (fromRows matrixRows1) (by decide) table0 80 19 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.one_imp [210,213] 1 (fromRows matrixRows1) (by decide) table0 82 19 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextSparse.one_imp [204,210] 1 (fromRows matrixRows1) (by decide) table0 81 11 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.one_imp [204,207,210] 1 (fromRows matrixRows1) (by decide) table0 81 11 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 81 105 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 81 105 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 80 105 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextSparse.one_imp [207,210,213,214,215,216] 1 (fromRows matrixRows1) (by decide) table0 80 105 67 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 81 105 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextSparse.one_imp [210] 1 (fromRows matrixRows1) (by decide) table0 81 105 67 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 80 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextSparse.one_imp [207,210,213] 1 (fromRows matrixRows1) (by decide) table0 80 105 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 81 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 81 105 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextSparse.one_imp [213,216] 1 (fromRows matrixRows1) (by decide) table0 81 112 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextSparse.one_imp [213] 1 (fromRows matrixRows1) (by decide) table0 81 112 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextSparse.one_imp [210] 1 (fromRows matrixRows1) (by decide) table0 82 3 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextSparse.one_imp [210] 1 (fromRows matrixRows1) (by decide) table0 82 3 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextSparse.one_imp [210,213,216] 1 (fromRows matrixRows1) (by decide) table0 81 112 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 81 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextSparse.one_imp [210,213,216] 1 (fromRows matrixRows1) (by decide) table0 81 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextSparse.one_imp [210] 1 (fromRows matrixRows1) (by decide) table0 81 120 67 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 81 113 67 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 82 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 83 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.one_imp [198,201,204,207,209,210,211,213,214,215,216,218,219] 1 (fromRows matrixRows1) (by decide) table0 83 10 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 81 112 28 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextSparse.one_imp [216] 1 (fromRows matrixRows1) (by decide) table0 81 112 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 82 3 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.one_imp [210] 1 (fromRows matrixRows1) (by decide) table0 82 3 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.one_imp [195,198,201,204,207,208,209,210,211,213] 1 (fromRows matrixRows1) (by decide) table0 81 10 20 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.one_imp [195,198,201,204,207,209,210,211] 1 (fromRows matrixRows1) (by decide) table0 81 10 23 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.one_imp [198,201,204,207,209,210,211,213,214,216] 1 (fromRows matrixRows1) (by decide) table0 82 10 20 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.one_imp [198,201,204,207,209,210,211,213,214] 1 (fromRows matrixRows1) (by decide) table0 82 10 23 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextSparse.one_imp [195,198,201,204,206,207,208,209,210,211,212,213,215] 1 (fromRows matrixRows1) (by decide) table0 81 10 68 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.one_imp [195,198,201,204,207,208,209,210,211] 1 (fromRows matrixRows1) (by decide) table0 81 10 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.one_imp [198,201,204,207,209,210,211,213,214,216] 1 (fromRows matrixRows1) (by decide) table0 82 10 68 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.one_imp [198,201,204,207,209,210,213,214] 1 (fromRows matrixRows1) (by decide) table0 82 10 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.one_imp [207] 1 (fromRows matrixRows1) (by decide) table0 79 120 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.one_imp [195,201,204,207,209,210,211,212,213,214,216] 1 (fromRows matrixRows1) (by decide) table0 82 10 70 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.one_imp [195,198,201,204,207,208,209,210,211,212,213,214,215,216] 1 (fromRows matrixRows1) (by decide) table0 82 10 71 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [198,201,204,207,209,210,211,213,214] 1 (fromRows matrixRows1) (by decide) table0 82 10 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.one_imp [195,198,201,204,206,207,208,209,210,211,213,215] 1 (fromRows matrixRows1) (by decide) table0 81 10 128 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextSparse.one_imp [195,198,201,204,207,208,209,210,211] 1 (fromRows matrixRows1) (by decide) table0 81 10 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.one_imp [198,201,204,207,209,210,211,213,214,215,216,218] 1 (fromRows matrixRows1) (by decide) table0 83 2 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.one_imp [195,198,201,204,206,207,208,209,210,211,212,213,214,215,216,217,218,219] 1 (fromRows matrixRows1) (by decide) table0 83 2 128 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.one_imp [198,201,204,207,210] 1 (fromRows matrixRows1) (by decide) table0 81 18 12 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.one_imp [195,198,201,204,207,208,209,210,213] 1 (fromRows matrixRows1) (by decide) table0 81 18 15 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.one_imp [201,204,207,210,213] 1 (fromRows matrixRows1) (by decide) table0 82 18 12 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.one_imp [198,201,204,207,210,211,213,216] 1 (fromRows matrixRows1) (by decide) table0 82 18 15 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.one_imp [204,207,209,210] 1 (fromRows matrixRows1) (by decide) table0 81 18 51 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.one_imp [195,201,204,207,210] 1 (fromRows matrixRows1) (by decide) table0 81 18 70 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.one_imp [204,207,210] 1 (fromRows matrixRows1) (by decide) table0 82 18 33 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.one_imp [201,204,207,210] 1 (fromRows matrixRows1) (by decide) table0 82 18 51 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextSparse.one_imp [207,210] 1 (fromRows matrixRows1) (by decide) table0 81 19 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextSparse.one_imp [204,207,210] 1 (fromRows matrixRows1) (by decide) table0 82 18 87 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextSparse.one_imp [198,201,204,207,209,210,211,213,215,216] 1 (fromRows matrixRows1) (by decide) table0 82 18 88 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextSparse.one_imp [198,201,204,207,209,210,211,213,216] 1 (fromRows matrixRows1) (by decide) table0 82 18 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 82 105 28 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.one_imp [216] 1 (fromRows matrixRows1) (by decide) table0 82 112 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 82 112 28 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 82 105 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.one_imp [213] 1 (fromRows matrixRows1) (by decide) table0 82 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.one_imp [207,213] 1 (fromRows matrixRows1) (by decide) table0 82 11 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.one_imp [207,213] 1 (fromRows matrixRows1) (by decide) table0 82 11 31 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 82 113 31 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 82 105 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 82 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [213,216] 1 (fromRows matrixRows1) (by decide) table0 82 112 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [216] 1 (fromRows matrixRows1) (by decide) table0 82 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 82 3 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 82 3 69 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 82 112 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [213,216,219] 1 (fromRows matrixRows1) (by decide) table0 82 112 69 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.one_imp [192,195,198,201,202,204,205,206,207,208,209,210,211,212,213,216,219] 1 (fromRows matrixRows1) (by decide) table0 82 26 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.one_imp [216] 1 (fromRows matrixRows1) (by decide) table0 82 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.one_imp [213,216,219] 1 (fromRows matrixRows1) (by decide) table0 82 112 86 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 82 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 82 120 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.one_imp [198,201,204,207,209,210,211,212,213,214,215,216,217,218,219,220,221,222] 1 (fromRows matrixRows1) (by decide) table0 83 0 13 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.one_imp [198,201,204,207,208,210,213,214,215,216,218,219,220,222,225] 1 (fromRows matrixRows1) (by decide) table0 84 0 9 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [198,201,204,207,208,210,213,214,215,216,219,220,222,225] 1 (fromRows matrixRows1) (by decide) table0 84 0 13 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.one_imp [198,201,204,207,209,210,211,212,213,214,215,216,217,218,219,220,221,222,223] 1 (fromRows matrixRows1) (by decide) table0 83 0 17 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextSparse.one_imp [198,201,204,207,209,210,211,212,213,214,215,216,217,218,219,221,222,223] 1 (fromRows matrixRows1) (by decide) table0 83 0 21 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.one_imp [198,201,204,207,209,210,211,212,213,214,215,216,217,219,221,222] 1 (fromRows matrixRows1) (by decide) table0 83 0 22 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.one_imp [198,201,204,207,209,210,211,212,213,214,215,216,217,218,219,220,221,222] 1 (fromRows matrixRows1) (by decide) table0 83 0 24 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextSparse.one_imp [201] 1 (fromRows matrixRows1) (by decide) table0 78 19 26 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 78 120 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.one_imp [201,204,207,209] 1 (fromRows matrixRows1) (by decide) table0 78 120 66 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [201,204,207,210,213,214,215,216,219,220,222,225] 1 (fromRows matrixRows1) (by decide) table0 84 0 17 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 82 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 82 105 86 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 83 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 83 3 86 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified1_07
