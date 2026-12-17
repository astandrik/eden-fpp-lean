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

private def set1_08_00 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 82 105 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 82 105 67 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 83 3 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 83 3 67 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_08_00_ok : set1_08_00 = true := by decide +kernel

private def set1_08_01 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 83 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 83 11 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,216] 1 fast_matrixRows1 83 11 67 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216] 1 fast_matrixRows1 83 11 86 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_08_01_ok : set1_08_01 = true := by decide +kernel

private def set1_08_02 : Bool :=
  ((NextSparse.one [195,198,201,204,205,207,209,210,211,212,213,214,215,216,218,219] 1 fast_matrixRows1 83 18 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213] 1 fast_matrixRows1 83 18 68 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,211,213,214,215,216] 1 fast_matrixRows1 83 18 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210] 1 fast_matrixRows1 83 18 87 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_08_02_ok : set1_08_02 = true := by decide +kernel

private def set1_08_03 : Bool :=
  ((NextSparse.one [195,201,204,207,210] 1 fast_matrixRows1 80 26 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,210] 1 fast_matrixRows1 80 26 49 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,213,216] 1 fast_matrixRows1 83 26 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,211,213,215,216] 1 fast_matrixRows1 83 26 49 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_08_03_ok : set1_08_03 = true := by decide +kernel

private def set1_08_04 : Bool :=
  ((NextSparse.one [216] 1 fast_matrixRows1 84 3 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 84 3 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 83 105 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 83 105 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_08_04_ok : set1_08_04 = true := by decide +kernel

private def set1_08_05 : Bool :=
  ((NextSparse.one [219] 1 fast_matrixRows1 84 11 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,219] 1 fast_matrixRows1 84 11 66 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [216,219] 1 fast_matrixRows1 83 112 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216,219,222,223] 1 fast_matrixRows1 83 112 66 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_08_05_ok : set1_08_05 = true := by decide +kernel

private def set1_08_06 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 83 112 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,208,210,213,214,215,216,218,219,220,222,225] 1 fast_matrixRows1 84 0 5 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,208,210,211,213,214,215,216,217,218,219,220,222,225] 1 fast_matrixRows1 84 0 6 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,213,214,215,216,218,219,220,222,225] 1 fast_matrixRows1 84 0 8 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_08_06_ok : set1_08_06 = true := by decide +kernel

private def set1_08_07 : Bool :=
  ((NextSparse.one [198,201,204,207,209,210,211,212,213,214,215,216,219,220,221,222] 1 fast_matrixRows1 83 0 14 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195,198,200,201,204,205,206,207,208,209,210,211,212,213,214,215,216,217,218,219,220,221,222,223] 1 fast_matrixRows1 83 0 16 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,213,214,215,216,218,219,220,222,225] 1 fast_matrixRows1 84 0 14 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,208,210,213,214,215,216,219,220,222,225] 1 fast_matrixRows1 84 0 16 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_08_07_ok : set1_08_07 = true := by decide +kernel

private def set1_08_08 : Bool :=
  ((NextSparse.one [198,201,204,207,208,210,212,213,214,215,216,217,219,220,222] 1 fast_matrixRows1 84 2 23 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,210,212,213,214,215,216,217,218,219,220,222] 1 fast_matrixRows1 84 2 20 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201] 1 fast_matrixRows1 77 11 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198] 1 fast_matrixRows1 77 19 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_08_08_ok : set1_08_08 = true := by decide +kernel

private def set1_08_09 : Bool :=
  ((NextSparse.one [201,204,207,210,213,214,215,216] 1 fast_matrixRows1 83 2 29 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,213,216] 1 fast_matrixRows1 83 2 30 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,209,210,211,213,214,215,216,218,219] 1 fast_matrixRows1 83 2 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,213,216,219] 1 fast_matrixRows1 84 10 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_08_09_ok : set1_08_09 = true := by decide +kernel

private def set1_08_10 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 83 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 83 105 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 85 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 85 112 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_08_10_ok : set1_08_10 = true := by decide +kernel

private def set1_08_11 : Bool :=
  ((NextSparse.one [204,207,210,213,216] 1 fast_matrixRows1 84 18 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,213,216,219] 1 fast_matrixRows1 84 18 49 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,210,213] 1 fast_matrixRows1 84 18 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,216] 1 fast_matrixRows1 84 18 69 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_08_11_ok : set1_08_11 = true := by decide +kernel

private def set1_08_12 : Bool :=
  ((NextSparse.one [216,219,222,225] 1 fast_matrixRows1 85 11 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [222] 1 fast_matrixRows1 86 19 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [222] 1 fast_matrixRows1 85 105 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 85 105 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_08_12_ok : set1_08_12 = true := by decide +kernel

private def set1_08_13 : Bool :=
  ((NextSparse.one [195,198,201,203,204,206,207,208,209,210,211,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226] 1 fast_matrixRows1 84 0 106 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195,198,200,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226,227,228] 1 fast_matrixRows1 84 0 109 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,209,210,211,213,214,215,216,217,218,219,220,222,223,225,228,229] 1 fast_matrixRows1 85 0 106 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,206,207,209,210,211,213,214,215,216,217,218,219,220,222,223,225,228,229] 1 fast_matrixRows1 85 0 109 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_08_13_ok : set1_08_13 = true := by decide +kernel

private def set1_08_14 : Bool :=
  ((NextSparse.one [198,201,204,206,207,208,209,210,211,213,214,215,216,218,219,220,221,222,223,225,226] 1 fast_matrixRows1 85 2 4 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,210,211,213,215,216,218,219,220,222,223,225] 1 fast_matrixRows1 85 2 7 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,209,210,211,213,214,216,219,222,223,225,226,228] 1 fast_matrixRows1 86 0 4 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,213,214,216,219,222,225,228] 1 fast_matrixRows1 86 0 7 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_08_14_ok : set1_08_14 = true := by decide +kernel

private def set1_08_15 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 84 105 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 84 105 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 85 3 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 85 3 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_08_15_ok : set1_08_15 = true := by decide +kernel

private def set1_08_16 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 82 3 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,213,216,219] 1 fast_matrixRows1 84 18 28 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [219,222] 1 fast_matrixRows1 85 19 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,216] 1 fast_matrixRows1 85 26 28 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_08_16_ok : set1_08_16 = true := by decide +kernel

private def set1_08_17 : Bool :=
  ((NextSparse.one [210] 1 fast_matrixRows1 82 3 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 82 3 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,213,214,216,219,222,225,228] 1 fast_matrixRows1 86 0 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,210,213,214,216,219,222,223,225,228] 1 fast_matrixRows1 86 0 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_08_17_ok : set1_08_17 = true := by decide +kernel

private def set1_08_18 : Bool :=
  ((NextSparse.one [204,207,210,213,216,219,222] 1 fast_matrixRows1 85 10 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,206,207,208,209,210,211,213,214,215,216,217,218,219,220,222,223,225] 1 fast_matrixRows1 85 10 120 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,213,216,219,222,225,228] 1 fast_matrixRows1 87 0 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216,219,222,225] 1 fast_matrixRows1 87 0 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_08_18_ok : set1_08_18 = true := by decide +kernel

private def set1_08_19 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 85 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 85 112 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 88 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 89 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_08_19_ok : set1_08_19 = true := by decide +kernel

private def set1_08_20 : Bool :=
  ((NextSparse.one [201,204,207,210,213,214,216,219,222,223,225,228] 1 fast_matrixRows1 86 0 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,209,210,211,213,214,216,219,222,223,225,228] 1 fast_matrixRows1 86 0 15 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,209,210,211,213,214,215,216,218,219,220,221,222,223,225] 1 fast_matrixRows1 85 2 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,206,207,208,209,210,211,213,214,215,216,218,219,220,221,222,223,225,226] 1 fast_matrixRows1 85 2 15 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_08_20_ok : set1_08_20 = true := by decide +kernel

private def set1_08_21 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 86 105 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 86 112 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 86 3 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 85 112 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_08_21_ok : set1_08_21 = true := by decide +kernel

private def set1_08_22 : Bool :=
  ((NextSparse.one [204,207,210,213,216,219] 1 fast_matrixRows1 85 18 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,216] 1 fast_matrixRows1 85 26 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,211,213,214,215,216,218,219,221,222] 1 fast_matrixRows1 85 26 67 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,216,219,222] 1 fast_matrixRows1 85 26 86 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_08_22_ok : set1_08_22 = true := by decide +kernel

private def set1_08_23 : Bool :=
  ((NextSparse.one [210,213,219] 1 fast_matrixRows1 86 26 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,222] 1 fast_matrixRows1 87 2 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [222,225] 1 fast_matrixRows1 87 2 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,219] 1 fast_matrixRows1 86 26 86 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_08_23_ok : set1_08_23 = true := by decide +kernel

private theorem join1_08 : ((((set1_08_00 &&
    (set1_08_01 &&
    set1_08_02)) &&
    (set1_08_03 &&
    (set1_08_04 &&
    set1_08_05))) &&
    ((set1_08_06 &&
    (set1_08_07 &&
    set1_08_08)) &&
    (set1_08_09 &&
    (set1_08_10 &&
    set1_08_11)))) &&
    (((set1_08_12 &&
    (set1_08_13 &&
    set1_08_14)) &&
    (set1_08_15 &&
    (set1_08_16 &&
    set1_08_17))) &&
    ((set1_08_18 &&
    (set1_08_19 &&
    set1_08_20)) &&
    (set1_08_21 &&
    (set1_08_22 &&
    set1_08_23))))) = true := by
  simp only [set1_08_00_ok, set1_08_01_ok, set1_08_02_ok, set1_08_03_ok, set1_08_04_ok, set1_08_05_ok, set1_08_06_ok, set1_08_07_ok, set1_08_08_ok, set1_08_09_ok, set1_08_10_ok, set1_08_11_ok, set1_08_12_ok, set1_08_13_ok, set1_08_14_ok, set1_08_15_ok, set1_08_16_ok, set1_08_17_ok, set1_08_18_ok, set1_08_19_ok, set1_08_20_ok, set1_08_21_ok, set1_08_22_ok, set1_08_23_ok, Bool.and_true]

theorem verified1_08 : sliceCheck 1 matrixRows1 group1_08 = true := by
  rw [← quickCheck_eq]
  have h := join1_08
  simp only [set1_08_00, set1_08_01, set1_08_02, set1_08_03, set1_08_04, set1_08_05, set1_08_06, set1_08_07, set1_08_08, set1_08_09, set1_08_10, set1_08_11, set1_08_12, set1_08_13, set1_08_14, set1_08_15, set1_08_16, set1_08_17, set1_08_18, set1_08_19, set1_08_20, set1_08_21, set1_08_22, set1_08_23, fast_matrixRows1_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows1 matrix1_well
  rw [matrix1_rows] at table0
  simp only [quickCheck, group1_08, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 82 105 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 82 105 67 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 83 3 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 83 3 67 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 83 11 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 83 11 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextSparse.one_imp [210,216] 1 (fromRows matrixRows1) (by decide) table0 83 11 67 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextSparse.one_imp [216] 1 (fromRows matrixRows1) (by decide) table0 83 11 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextSparse.one_imp [195,198,201,204,205,207,209,210,211,212,213,214,215,216,218,219] 1 (fromRows matrixRows1) (by decide) table0 83 18 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextSparse.one_imp [204,207,210,213] 1 (fromRows matrixRows1) (by decide) table0 83 18 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextSparse.one_imp [201,204,207,210,211,213,214,215,216] 1 (fromRows matrixRows1) (by decide) table0 83 18 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextSparse.one_imp [204,207,210] 1 (fromRows matrixRows1) (by decide) table0 83 18 87 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextSparse.one_imp [195,201,204,207,210] 1 (fromRows matrixRows1) (by decide) table0 80 26 32 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextSparse.one_imp [198,201,204,207,210] 1 (fromRows matrixRows1) (by decide) table0 80 26 49 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextSparse.one_imp [201,204,207,210,213,216] 1 (fromRows matrixRows1) (by decide) table0 83 26 32 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextSparse.one_imp [201,204,207,210,211,213,215,216] 1 (fromRows matrixRows1) (by decide) table0 83 26 49 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextSparse.one_imp [216] 1 (fromRows matrixRows1) (by decide) table0 84 3 26 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 84 3 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 83 105 26 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 83 105 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextSparse.one_imp [219] 1 (fromRows matrixRows1) (by decide) table0 84 11 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextSparse.one_imp [213,219] 1 (fromRows matrixRows1) (by decide) table0 84 11 66 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextSparse.one_imp [216,219] 1 (fromRows matrixRows1) (by decide) table0 83 112 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextSparse.one_imp [216,219,222,223] 1 (fromRows matrixRows1) (by decide) table0 83 112 66 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 83 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextSparse.one_imp [198,201,204,207,208,210,213,214,215,216,218,219,220,222,225] 1 (fromRows matrixRows1) (by decide) table0 84 0 5 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextSparse.one_imp [198,201,204,207,208,210,211,213,214,215,216,217,218,219,220,222,225] 1 (fromRows matrixRows1) (by decide) table0 84 0 6 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.one_imp [201,204,207,210,213,214,215,216,218,219,220,222,225] 1 (fromRows matrixRows1) (by decide) table0 84 0 8 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextSparse.one_imp [198,201,204,207,209,210,211,212,213,214,215,216,219,220,221,222] 1 (fromRows matrixRows1) (by decide) table0 83 0 14 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextSparse.one_imp [192,195,198,200,201,204,205,206,207,208,209,210,211,212,213,214,215,216,217,218,219,220,221,222,223] 1 (fromRows matrixRows1) (by decide) table0 83 0 16 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextSparse.one_imp [201,204,207,210,213,214,215,216,218,219,220,222,225] 1 (fromRows matrixRows1) (by decide) table0 84 0 14 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.one_imp [198,201,204,207,208,210,213,214,215,216,219,220,222,225] 1 (fromRows matrixRows1) (by decide) table0 84 0 16 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.one_imp [198,201,204,207,208,210,212,213,214,215,216,217,219,220,222] 1 (fromRows matrixRows1) (by decide) table0 84 2 23 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.one_imp [198,201,204,207,210,212,213,214,215,216,217,218,219,220,222] 1 (fromRows matrixRows1) (by decide) table0 84 2 20 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.one_imp [198,201] 1 (fromRows matrixRows1) (by decide) table0 77 11 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.one_imp [195,198] 1 (fromRows matrixRows1) (by decide) table0 77 19 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextSparse.one_imp [201,204,207,210,213,214,215,216] 1 (fromRows matrixRows1) (by decide) table0 83 2 29 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.one_imp [201,204,207,210,213,216] 1 (fromRows matrixRows1) (by decide) table0 83 2 30 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.one_imp [198,201,204,207,209,210,211,213,214,215,216,218,219] 1 (fromRows matrixRows1) (by decide) table0 83 2 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.one_imp [201,204,207,210,213,216,219] 1 (fromRows matrixRows1) (by decide) table0 84 10 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 83 105 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 83 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 85 105 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 85 112 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.one_imp [204,207,210,213,216] 1 (fromRows matrixRows1) (by decide) table0 84 18 32 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextSparse.one_imp [201,204,207,210,213,216,219] 1 (fromRows matrixRows1) (by decide) table0 84 18 49 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.one_imp [207,210,213] 1 (fromRows matrixRows1) (by decide) table0 84 18 68 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.one_imp [204,207,210,213,216] 1 (fromRows matrixRows1) (by decide) table0 84 18 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.one_imp [216,219,222,225] 1 (fromRows matrixRows1) (by decide) table0 85 11 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.one_imp [222] 1 (fromRows matrixRows1) (by decide) table0 86 19 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.one_imp [222] 1 (fromRows matrixRows1) (by decide) table0 85 105 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 85 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.one_imp [195,198,201,203,204,206,207,208,209,210,211,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226] 1 (fromRows matrixRows1) (by decide) table0 84 0 106 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.one_imp [192,195,198,200,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226,227,228] 1 (fromRows matrixRows1) (by decide) table0 84 0 109 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.one_imp [198,201,204,207,209,210,211,213,214,215,216,217,218,219,220,222,223,225,228,229] 1 (fromRows matrixRows1) (by decide) table0 85 0 106 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.one_imp [198,201,204,206,207,209,210,211,213,214,215,216,217,218,219,220,222,223,225,228,229] 1 (fromRows matrixRows1) (by decide) table0 85 0 109 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextSparse.one_imp [198,201,204,206,207,208,209,210,211,213,214,215,216,218,219,220,221,222,223,225,226] 1 (fromRows matrixRows1) (by decide) table0 85 2 4 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextSparse.one_imp [198,201,204,207,210,211,213,215,216,218,219,220,222,223,225] 1 (fromRows matrixRows1) (by decide) table0 85 2 7 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextSparse.one_imp [198,201,204,207,209,210,211,213,214,216,219,222,223,225,226,228] 1 (fromRows matrixRows1) (by decide) table0 86 0 4 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextSparse.one_imp [201,204,207,210,213,214,216,219,222,225,228] 1 (fromRows matrixRows1) (by decide) table0 86 0 7 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 84 105 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 84 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 85 3 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 85 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 82 3 28 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.one_imp [201,204,207,210,213,216,219] 1 (fromRows matrixRows1) (by decide) table0 84 18 28 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.one_imp [219,222] 1 (fromRows matrixRows1) (by decide) table0 85 19 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.one_imp [210,216] 1 (fromRows matrixRows1) (by decide) table0 85 26 28 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.one_imp [210] 1 (fromRows matrixRows1) (by decide) table0 82 3 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 82 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [201,204,207,210,213,214,216,219,222,225,228] 1 (fromRows matrixRows1) (by decide) table0 86 0 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [198,201,204,207,210,213,214,216,219,222,223,225,228] 1 (fromRows matrixRows1) (by decide) table0 86 0 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.one_imp [204,207,210,213,216,219,222] 1 (fromRows matrixRows1) (by decide) table0 85 10 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.one_imp [195,198,201,204,206,207,208,209,210,211,213,214,215,216,217,218,219,220,222,223,225] 1 (fromRows matrixRows1) (by decide) table0 85 10 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextSparse.one_imp [210,213,216,219,222,225,228] 1 (fromRows matrixRows1) (by decide) table0 87 0 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [213,216,219,222,225] 1 (fromRows matrixRows1) (by decide) table0 87 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 85 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 85 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 88 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 89 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextSparse.one_imp [201,204,207,210,213,214,216,219,222,223,225,228] 1 (fromRows matrixRows1) (by decide) table0 86 0 12 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.one_imp [198,201,204,207,209,210,211,213,214,216,219,222,223,225,228] 1 (fromRows matrixRows1) (by decide) table0 86 0 15 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.one_imp [198,201,204,207,209,210,211,213,214,215,216,218,219,220,221,222,223,225] 1 (fromRows matrixRows1) (by decide) table0 85 2 12 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [198,201,204,206,207,208,209,210,211,213,214,215,216,218,219,220,221,222,223,225,226] 1 (fromRows matrixRows1) (by decide) table0 85 2 15 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 86 105 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 86 112 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 86 3 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 85 112 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextSparse.one_imp [204,207,210,213,216,219] 1 (fromRows matrixRows1) (by decide) table0 85 18 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextSparse.one_imp [204,207,210,213,216] 1 (fromRows matrixRows1) (by decide) table0 85 26 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.one_imp [201,204,207,210,211,213,214,215,216,218,219,221,222] 1 (fromRows matrixRows1) (by decide) table0 85 26 67 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [204,207,210,213,216,219,222] 1 (fromRows matrixRows1) (by decide) table0 85 26 86 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.one_imp [210,213,219] 1 (fromRows matrixRows1) (by decide) table0 86 26 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.one_imp [213,222] 1 (fromRows matrixRows1) (by decide) table0 87 2 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.one_imp [222,225] 1 (fromRows matrixRows1) (by decide) table0 87 2 86 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.one_imp [210,213,219] 1 (fromRows matrixRows1) (by decide) table0 86 26 86 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified1_08
