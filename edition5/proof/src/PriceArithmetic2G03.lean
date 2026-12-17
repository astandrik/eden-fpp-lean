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

private def set2_03_00 : Bool :=
  ((NextSparse.one [204] 2 fast_matrixRows2 79 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,210] 2 fast_matrixRows2 79 113 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210] 2 fast_matrixRows2 82 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,216] 2 fast_matrixRows2 83 11 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_03_00_ok : set2_03_00 = true := by decide +kernel

private def set2_03_01 : Bool :=
  ((NextSparse.one [237,240,243,246] 2 fast_matrixRows2 91 0 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213] 2 fast_matrixRows2 81 11 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207] 2 fast_matrixRows2 80 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 80 105 19 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_03_01_ok : set2_03_01 = true := by decide +kernel

private def set2_03_02 : Bool :=
  ((NextSparse.one [216,219] 2 fast_matrixRows2 82 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 82 105 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [213,216,217,219] 2 fast_matrixRows2 82 112 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216,219] 2 fast_matrixRows2 82 112 19 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_03_02_ok : set2_03_02 = true := by decide +kernel

private def set2_03_03 : Bool :=
  ((NextSparse.one [219] 2 fast_matrixRows2 84 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 84 3 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [216] 2 fast_matrixRows2 84 3 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,219] 2 fast_matrixRows2 84 11 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_03_03_ok : set2_03_03 = true := by decide +kernel

private def set2_03_04 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 84 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 84 105 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 84 105 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [219] 2 fast_matrixRows2 84 105 27 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_03_04_ok : set2_03_04 = true := by decide +kernel

private def set2_03_05 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 90 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 91 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 90 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 91 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_03_05_ok : set2_03_05 = true := by decide +kernel

private def set2_03_06 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 94 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 95 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 94 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 95 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_03_06_ok : set2_03_06 = true := by decide +kernel

private def set2_03_07 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 98 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 99 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 98 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 99 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_03_07_ok : set2_03_07 = true := by decide +kernel

private def set2_03_08 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 102 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 102 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 97 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 102 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_03_08_ok : set2_03_08 = true := by decide +kernel

private def set2_03_09 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 104 1 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 104 1 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 105 1 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 105 1 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_03_09_ok : set2_03_09 = true := by decide +kernel

private def set2_03_10 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 110 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 111 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 110 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 111 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_03_10_ok : set2_03_10 = true := by decide +kernel

private def set2_03_11 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 114 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 115 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 114 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 115 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_03_11_ok : set2_03_11 = true := by decide +kernel

private def set2_03_12 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 118 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 119 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 118 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 119 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_03_12_ok : set2_03_12 = true := by decide +kernel

private def set2_03_13 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 122 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 123 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [336] 2 fast_matrixRows2 122 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 123 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_03_13_ok : set2_03_13 = true := by decide +kernel

private def set2_03_14 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 126 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 127 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 126 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 127 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_03_14_ok : set2_03_14 = true := by decide +kernel

private def set2_03_15 : Bool :=
  ((NextSparse.one [198,201,202,204,206,207,209] 2 fast_matrixRows2 79 10 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195,198,200,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,216] 2 fast_matrixRows2 80 2 12 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [192,195,197,198,200,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,216] 2 fast_matrixRows2 80 2 29 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,212,213,216] 2 fast_matrixRows2 83 18 12 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_03_15_ok : set2_03_15 = true := by decide +kernel

private def set2_03_16 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 80 105 29 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 80 105 12 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [192,195,198,201,204,205,206,207,208,209,210,211,212,213,214,215,216] 2 fast_matrixRows2 80 0 16 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,206,207,209,210,211,212,213,214] 2 fast_matrixRows2 80 0 17 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_03_16_ok : set2_03_16 = true := by decide +kernel

private def set2_03_17 : Bool :=
  ((NextSparse.one [201,204,207,210,211,213,214,215,216,217,218,219,220,221,222,223,225,228,229] 2 fast_matrixRows2 85 0 9 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,213,214,216,217,218,219,220,221,222,223,225,226,228,231] 2 fast_matrixRows2 86 0 9 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,211,213,214,215,216,217,218,219,220,221,222,225,228] 2 fast_matrixRows2 85 0 13 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,213,214,216,217,219,221,222,223,225,226,228,231] 2 fast_matrixRows2 86 0 13 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_03_17_ok : set2_03_17 = true := by decide +kernel

private def set2_03_18 : Bool :=
  ((NextSparse.one [201,204,207,210,213] 2 fast_matrixRows2 81 18 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,210,211,212,213,214,215,216] 2 fast_matrixRows2 82 10 12 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [195,198,201,204,207,210,212,213] 2 fast_matrixRows2 81 18 15 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,210,212,213,215,216] 2 fast_matrixRows2 82 18 15 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_03_18_ok : set2_03_18 = true := by decide +kernel

private def set2_03_19 : Bool :=
  ((NextSparse.one [201,204,207,210,211,212,213,214,216,217,219,220,221,222,223,224,225,226,227,228,229,231] 2 fast_matrixRows2 87 2 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216,219,222,225,228,231] 2 fast_matrixRows2 88 0 12 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,211,212,213,214,215,216,217,219,220,221,222,223,224,225,226,227,228,229,230,231,232] 2 fast_matrixRows2 87 2 15 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,219,222,225,228,231] 2 fast_matrixRows2 88 0 15 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_03_19_ok : set2_03_19 = true := by decide +kernel

private def set2_03_20 : Bool :=
  ((NextSparse.one [207,210,213] 2 fast_matrixRows2 81 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216] 2 fast_matrixRows2 82 11 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,210,213,216] 2 fast_matrixRows2 81 3 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,213] 2 fast_matrixRows2 82 11 15 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_03_20_ok : set2_03_20 = true := by decide +kernel

private def set2_03_21 : Bool :=
  ((NextSparse.one [201,204,207,210,211,213,214,215,216,217,218,219,220,222,223,225,228] 2 fast_matrixRows2 85 0 16 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,213,214,216,217,219,221,222,223,225,226,228,231] 2 fast_matrixRows2 86 0 16 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,211,213,215,216,217,219,220,221,222,225,228] 2 fast_matrixRows2 85 0 17 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,213,214,216,219,221,222,223,225,226,228] 2 fast_matrixRows2 86 0 17 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_03_21_ok : set2_03_21 = true := by decide +kernel

private def set2_03_22 : Bool :=
  ((NextSparse.one [210] 2 fast_matrixRows2 80 112 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 77 105 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 77 113 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 77 120 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_03_22_ok : set2_03_22 = true := by decide +kernel

private def set2_03_23 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 76 27 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,201] 2 fast_matrixRows2 76 66 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201] 2 fast_matrixRows2 77 18 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201] 2 fast_matrixRows2 76 27 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_03_23_ok : set2_03_23 = true := by decide +kernel

private theorem join2_03 : ((((set2_03_00 &&
    (set2_03_01 &&
    set2_03_02)) &&
    (set2_03_03 &&
    (set2_03_04 &&
    set2_03_05))) &&
    ((set2_03_06 &&
    (set2_03_07 &&
    set2_03_08)) &&
    (set2_03_09 &&
    (set2_03_10 &&
    set2_03_11)))) &&
    (((set2_03_12 &&
    (set2_03_13 &&
    set2_03_14)) &&
    (set2_03_15 &&
    (set2_03_16 &&
    set2_03_17))) &&
    ((set2_03_18 &&
    (set2_03_19 &&
    set2_03_20)) &&
    (set2_03_21 &&
    (set2_03_22 &&
    set2_03_23))))) = true := by
  simp only [set2_03_00_ok, set2_03_01_ok, set2_03_02_ok, set2_03_03_ok, set2_03_04_ok, set2_03_05_ok, set2_03_06_ok, set2_03_07_ok, set2_03_08_ok, set2_03_09_ok, set2_03_10_ok, set2_03_11_ok, set2_03_12_ok, set2_03_13_ok, set2_03_14_ok, set2_03_15_ok, set2_03_16_ok, set2_03_17_ok, set2_03_18_ok, set2_03_19_ok, set2_03_20_ok, set2_03_21_ok, set2_03_22_ok, set2_03_23_ok, Bool.and_true]

theorem verified2_03 : sliceCheck 2 matrixRows2 group2_03 = true := by
  rw [← quickCheck_eq]
  have h := join2_03
  simp only [set2_03_00, set2_03_01, set2_03_02, set2_03_03, set2_03_04, set2_03_05, set2_03_06, set2_03_07, set2_03_08, set2_03_09, set2_03_10, set2_03_11, set2_03_12, set2_03_13, set2_03_14, set2_03_15, set2_03_16, set2_03_17, set2_03_18, set2_03_19, set2_03_20, set2_03_21, set2_03_22, set2_03_23, fast_matrixRows2_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows2 matrix2_well
  rw [matrix2_rows] at table0
  simp only [quickCheck, group2_03, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.one_imp [204] 2 (fromRows matrixRows2) (by decide) table0 79 105 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextSparse.one_imp [204,210] 2 (fromRows matrixRows2) (by decide) table0 79 113 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextSparse.one_imp [210] 2 (fromRows matrixRows2) (by decide) table0 82 3 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.one_imp [210,216] 2 (fromRows matrixRows2) (by decide) table0 83 11 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextSparse.one_imp [237,240,243,246] 2 (fromRows matrixRows2) (by decide) table0 91 0 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.one_imp [204,207,210,213] 2 (fromRows matrixRows2) (by decide) table0 81 11 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextSparse.one_imp [207] 2 (fromRows matrixRows2) (by decide) table0 80 105 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 105 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextSparse.one_imp [216,219] 2 (fromRows matrixRows2) (by decide) table0 82 112 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 82 105 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextSparse.one_imp [213,216,217,219] 2 (fromRows matrixRows2) (by decide) table0 82 112 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextSparse.one_imp [213,216,219] 2 (fromRows matrixRows2) (by decide) table0 82 112 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextSparse.one_imp [219] 2 (fromRows matrixRows2) (by decide) table0 84 11 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 84 3 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextSparse.one_imp [216] 2 (fromRows matrixRows2) (by decide) table0 84 3 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextSparse.one_imp [213,219] 2 (fromRows matrixRows2) (by decide) table0 84 11 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 84 105 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 84 105 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 84 105 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextSparse.one_imp [219] 2 (fromRows matrixRows2) (by decide) table0 84 105 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 90 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 91 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 90 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 91 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 94 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 95 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 94 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 95 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 98 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 99 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 98 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 99 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 102 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 102 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 97 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 102 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 104 1 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 104 1 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 105 1 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 105 1 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 110 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 111 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 110 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 111 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 114 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 115 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 114 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 115 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 118 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 119 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 118 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 119 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 122 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 123 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.one_imp [336] 2 (fromRows matrixRows2) (by decide) table0 122 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 123 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 126 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 127 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 126 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 127 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.one_imp [198,201,202,204,206,207,209] 2 (fromRows matrixRows2) (by decide) table0 79 10 12 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.one_imp [192,195,198,200,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,216] 2 (fromRows matrixRows2) (by decide) table0 80 2 12 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.one_imp [192,195,197,198,200,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,216] 2 (fromRows matrixRows2) (by decide) table0 80 2 29 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.one_imp [201,204,207,210,212,213,216] 2 (fromRows matrixRows2) (by decide) table0 83 18 12 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 105 29 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 105 12 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.one_imp [192,195,198,201,204,205,206,207,208,209,210,211,212,213,214,215,216] 2 (fromRows matrixRows2) (by decide) table0 80 0 16 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.one_imp [195,198,201,204,206,207,209,210,211,212,213,214] 2 (fromRows matrixRows2) (by decide) table0 80 0 17 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.one_imp [201,204,207,210,211,213,214,215,216,217,218,219,220,221,222,223,225,228,229] 2 (fromRows matrixRows2) (by decide) table0 85 0 9 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.one_imp [201,204,207,210,213,214,216,217,218,219,220,221,222,223,225,226,228,231] 2 (fromRows matrixRows2) (by decide) table0 86 0 9 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [201,204,207,210,211,213,214,215,216,217,218,219,220,221,222,225,228] 2 (fromRows matrixRows2) (by decide) table0 85 0 13 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [201,204,207,210,213,214,216,217,219,221,222,223,225,226,228,231] 2 (fromRows matrixRows2) (by decide) table0 86 0 13 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.one_imp [201,204,207,210,213] 2 (fromRows matrixRows2) (by decide) table0 81 18 12 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.one_imp [198,201,204,207,210,211,212,213,214,215,216] 2 (fromRows matrixRows2) (by decide) table0 82 10 12 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextSparse.one_imp [195,198,201,204,207,210,212,213] 2 (fromRows matrixRows2) (by decide) table0 81 18 15 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [198,201,204,207,210,212,213,215,216] 2 (fromRows matrixRows2) (by decide) table0 82 18 15 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.one_imp [201,204,207,210,211,212,213,214,216,217,219,220,221,222,223,224,225,226,227,228,229,231] 2 (fromRows matrixRows2) (by decide) table0 87 2 12 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.one_imp [210,213,216,219,222,225,228,231] 2 (fromRows matrixRows2) (by decide) table0 88 0 12 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.one_imp [201,204,207,210,211,212,213,214,215,216,217,219,220,221,222,223,224,225,226,227,228,229,230,231,232] 2 (fromRows matrixRows2) (by decide) table0 87 2 15 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.one_imp [207,210,213,216,219,222,225,228,231] 2 (fromRows matrixRows2) (by decide) table0 88 0 15 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextSparse.one_imp [207,210,213] 2 (fromRows matrixRows2) (by decide) table0 81 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.one_imp [207,210,213,216] 2 (fromRows matrixRows2) (by decide) table0 82 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.one_imp [207,210,213,216] 2 (fromRows matrixRows2) (by decide) table0 81 3 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [207,213] 2 (fromRows matrixRows2) (by decide) table0 82 11 15 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.one_imp [201,204,207,210,211,213,214,215,216,217,218,219,220,222,223,225,228] 2 (fromRows matrixRows2) (by decide) table0 85 0 16 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextSparse.one_imp [201,204,207,210,213,214,216,217,219,221,222,223,225,226,228,231] 2 (fromRows matrixRows2) (by decide) table0 86 0 16 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.one_imp [201,204,207,210,211,213,215,216,217,219,220,221,222,225,228] 2 (fromRows matrixRows2) (by decide) table0 85 0 17 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.one_imp [201,204,207,210,213,214,216,219,221,222,223,225,226,228] 2 (fromRows matrixRows2) (by decide) table0 86 0 17 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextSparse.one_imp [210] 2 (fromRows matrixRows2) (by decide) table0 80 112 12 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 77 105 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 77 113 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 77 120 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 27 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.one_imp [195,201] 2 (fromRows matrixRows2) (by decide) table0 76 66 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.one_imp [198,201] 2 (fromRows matrixRows2) (by decide) table0 77 18 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.one_imp [201] 2 (fromRows matrixRows2) (by decide) table0 76 27 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified2_03
