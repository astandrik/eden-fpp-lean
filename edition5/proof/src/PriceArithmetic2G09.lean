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

private def set2_09_00 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 73 120 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 74 3 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 74 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192] 2 fast_matrixRows2 74 11 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_09_00_ok : set2_09_00 = true := by decide +kernel

private def set2_09_01 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 74 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 74 112 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 74 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 74 112 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_09_01_ok : set2_09_01 = true := by decide +kernel

private def set2_09_02 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 75 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192,195] 2 fast_matrixRows2 75 19 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [186,189,191,192,195,198] 2 fast_matrixRows2 75 26 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,202,204,206,207] 2 fast_matrixRows2 78 10 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_09_02_ok : set2_09_02 = true := by decide +kernel

private def set2_09_03 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 75 11 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 75 11 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 76 19 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 76 19 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_09_03_ok : set2_09_03 = true := by decide +kernel

private def set2_09_04 : Bool :=
  ((NextSparse.one [192,195,198,201] 2 fast_matrixRows2 76 27 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186,189,190,192,195,198,201,204] 2 fast_matrixRows2 76 66 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [192,195,198,201] 2 fast_matrixRows2 76 27 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195,198,201] 2 fast_matrixRows2 76 66 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_09_04_ok : set2_09_04 = true := by decide +kernel

private def set2_09_05 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 77 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 78 3 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 78 3 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,206] 2 fast_matrixRows2 78 10 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_09_05_ok : set2_09_05 = true := by decide +kernel

private def set2_09_06 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 78 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 78 112 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 78 105 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 78 112 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_09_06_ok : set2_09_06 = true := by decide +kernel

private def set2_09_07 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 79 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 79 3 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207] 2 fast_matrixRows2 79 10 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210] 2 fast_matrixRows2 79 112 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_09_07_ok : set2_09_07 = true := by decide +kernel

private def set2_09_08 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 80 11 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 2 fast_matrixRows2 80 19 88 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207] 2 fast_matrixRows2 80 11 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207] 2 fast_matrixRows2 80 19 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_09_08_ok : set2_09_08 = true := by decide +kernel

private def set2_09_09 : Bool :=
  ((NextSparse.one [210,213] 2 fast_matrixRows2 81 11 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210] 2 fast_matrixRows2 81 19 88 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,210,213] 2 fast_matrixRows2 81 11 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210] 2 fast_matrixRows2 81 19 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_09_09_ok : set2_09_09 = true := by decide +kernel

private def set2_09_10 : Bool :=
  ((NextSparse.one [204,207,210] 2 fast_matrixRows2 81 28 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207,210,213] 2 fast_matrixRows2 81 31 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198] 2 fast_matrixRows2 81 69 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204] 2 fast_matrixRows2 81 86 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_09_10_ok : set2_09_10 = true := by decide +kernel

private def set2_09_11 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 81 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213] 2 fast_matrixRows2 81 112 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 81 105 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 81 112 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_09_11_ok : set2_09_11 = true := by decide +kernel

private def set2_09_12 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 82 105 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216,219] 2 fast_matrixRows2 82 112 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 82 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 82 112 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_09_12_ok : set2_09_12 = true := by decide +kernel

private def set2_09_13 : Bool :=
  ((NextSparse.one [204,207,210] 2 fast_matrixRows2 81 26 50 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 79 105 89 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,210] 2 fast_matrixRows2 80 26 89 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213] 2 fast_matrixRows2 81 26 89 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_09_13_ok : set2_09_13 = true := by decide +kernel

private def set2_09_14 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 83 105 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 83 113 86 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 83 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 83 113 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_09_14_ok : set2_09_14 = true := by decide +kernel

private def set2_09_15 : Bool :=
  ((NextSparse.one [213,216,219] 2 fast_matrixRows2 84 11 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 84 11 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 85 3 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 85 3 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_09_15_ok : set2_09_15 = true := by decide +kernel

private def set2_09_16 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 85 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 85 112 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 85 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 85 112 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_09_16_ok : set2_09_16 = true := by decide +kernel

private def set2_09_17 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 89 0 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 90 0 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [219,222,225,228] 2 fast_matrixRows2 89 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,217,219,222,225,228,231,234,237] 2 fast_matrixRows2 89 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_09_17_ok : set2_09_17 = true := by decide +kernel

private def set2_09_18 : Bool :=
  ((NextSparse.one [204,207,210,213,214,215,216,217,219,220,222,223,224,225,226,227,228,229,230,231,232,233,234,235,236,237,238] 2 fast_matrixRows2 88 0 71 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 88 0 87 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 88 0 89 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,214,216,219,222,225,228,229,231,234] 2 fast_matrixRows2 88 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_09_18_ok : set2_09_18 = true := by decide +kernel

private def set2_09_19 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 94 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 95 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 96 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 97 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_09_19_ok : set2_09_19 = true := by decide +kernel

private def set2_09_20 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 98 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 99 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 98 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 99 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_09_20_ok : set2_09_20 = true := by decide +kernel

private def set2_09_21 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 105 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 105 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 106 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 105 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_09_21_ok : set2_09_21 = true := by decide +kernel

private def set2_09_22 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 106 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 107 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 106 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 107 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_09_22_ok : set2_09_22 = true := by decide +kernel

private def set2_09_23 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 111 0 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 112 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 111 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 112 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_09_23_ok : set2_09_23 = true := by decide +kernel

private theorem join2_09 : ((((set2_09_00 &&
    (set2_09_01 &&
    set2_09_02)) &&
    (set2_09_03 &&
    (set2_09_04 &&
    set2_09_05))) &&
    ((set2_09_06 &&
    (set2_09_07 &&
    set2_09_08)) &&
    (set2_09_09 &&
    (set2_09_10 &&
    set2_09_11)))) &&
    (((set2_09_12 &&
    (set2_09_13 &&
    set2_09_14)) &&
    (set2_09_15 &&
    (set2_09_16 &&
    set2_09_17))) &&
    ((set2_09_18 &&
    (set2_09_19 &&
    set2_09_20)) &&
    (set2_09_21 &&
    (set2_09_22 &&
    set2_09_23))))) = true := by
  simp only [set2_09_00_ok, set2_09_01_ok, set2_09_02_ok, set2_09_03_ok, set2_09_04_ok, set2_09_05_ok, set2_09_06_ok, set2_09_07_ok, set2_09_08_ok, set2_09_09_ok, set2_09_10_ok, set2_09_11_ok, set2_09_12_ok, set2_09_13_ok, set2_09_14_ok, set2_09_15_ok, set2_09_16_ok, set2_09_17_ok, set2_09_18_ok, set2_09_19_ok, set2_09_20_ok, set2_09_21_ok, set2_09_22_ok, set2_09_23_ok, Bool.and_true]

theorem verified2_09 : sliceCheck 2 matrixRows2 group2_09 = true := by
  rw [← quickCheck_eq]
  have h := join2_09
  simp only [set2_09_00, set2_09_01, set2_09_02, set2_09_03, set2_09_04, set2_09_05, set2_09_06, set2_09_07, set2_09_08, set2_09_09, set2_09_10, set2_09_11, set2_09_12, set2_09_13, set2_09_14, set2_09_15, set2_09_16, set2_09_17, set2_09_18, set2_09_19, set2_09_20, set2_09_21, set2_09_22, set2_09_23, fast_matrixRows2_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows2 matrix2_well
  rw [matrix2_rows] at table0
  simp only [quickCheck, group2_09, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 73 120 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 74 3 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 74 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.one_imp [189,192] 2 (fromRows matrixRows2) (by decide) table0 74 11 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 74 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 74 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 74 105 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 74 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 75 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextSparse.one_imp [189,192,195] 2 (fromRows matrixRows2) (by decide) table0 75 19 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextSparse.one_imp [186,189,191,192,195,198] 2 (fromRows matrixRows2) (by decide) table0 75 26 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextSparse.one_imp [198,201,202,204,206,207] 2 (fromRows matrixRows2) (by decide) table0 78 10 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 75 11 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 75 11 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 19 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 19 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextSparse.one_imp [192,195,198,201] 2 (fromRows matrixRows2) (by decide) table0 76 27 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextSparse.one_imp [183,186,189,190,192,195,198,201,204] 2 (fromRows matrixRows2) (by decide) table0 76 66 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextSparse.one_imp [192,195,198,201] 2 (fromRows matrixRows2) (by decide) table0 76 27 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextSparse.one_imp [192,195,198,201] 2 (fromRows matrixRows2) (by decide) table0 76 66 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 77 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 78 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 78 3 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextSparse.one_imp [198,201,204,206] 2 (fromRows matrixRows2) (by decide) table0 78 10 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 78 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 78 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 78 105 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 78 112 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 79 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 79 3 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextSparse.one_imp [198,201,204,207] 2 (fromRows matrixRows2) (by decide) table0 79 10 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.one_imp [204,207,210] 2 (fromRows matrixRows2) (by decide) table0 79 112 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 11 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.one_imp [207] 2 (fromRows matrixRows2) (by decide) table0 80 19 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.one_imp [207] 2 (fromRows matrixRows2) (by decide) table0 80 11 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.one_imp [204,207] 2 (fromRows matrixRows2) (by decide) table0 80 19 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextSparse.one_imp [210,213] 2 (fromRows matrixRows2) (by decide) table0 81 11 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.one_imp [210] 2 (fromRows matrixRows2) (by decide) table0 81 19 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.one_imp [204,210,213] 2 (fromRows matrixRows2) (by decide) table0 81 11 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.one_imp [207,210] 2 (fromRows matrixRows2) (by decide) table0 81 19 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.one_imp [204,207,210] 2 (fromRows matrixRows2) (by decide) table0 81 28 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.one_imp [195,198,201,204,207,210,213] 2 (fromRows matrixRows2) (by decide) table0 81 31 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.one_imp [198] 2 (fromRows matrixRows2) (by decide) table0 81 69 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [198,201,204] 2 (fromRows matrixRows2) (by decide) table0 81 86 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 81 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextSparse.one_imp [213] 2 (fromRows matrixRows2) (by decide) table0 81 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 81 105 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 81 112 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 82 105 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.one_imp [213,216,219] 2 (fromRows matrixRows2) (by decide) table0 82 112 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 82 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 82 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.one_imp [204,207,210] 2 (fromRows matrixRows2) (by decide) table0 81 26 50 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 79 105 89 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.one_imp [198,201,204,207,210] 2 (fromRows matrixRows2) (by decide) table0 80 26 89 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.one_imp [204,207,210,213] 2 (fromRows matrixRows2) (by decide) table0 81 26 89 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 83 105 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 83 113 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 83 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 83 113 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.one_imp [213,216,219] 2 (fromRows matrixRows2) (by decide) table0 84 11 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 84 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 85 3 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 85 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 85 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 85 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 85 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 85 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 89 0 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 90 0 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [219,222,225,228] 2 (fromRows matrixRows2) (by decide) table0 89 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [207,210,213,216,217,219,222,225,228,231,234,237] 2 (fromRows matrixRows2) (by decide) table0 89 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.one_imp [204,207,210,213,214,215,216,217,219,220,222,223,224,225,226,227,228,229,230,231,232,233,234,235,236,237,238] 2 (fromRows matrixRows2) (by decide) table0 88 0 71 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 88 0 87 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 88 0 89 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [204,207,210,213,214,216,219,222,225,228,229,231,234] 2 (fromRows matrixRows2) (by decide) table0 88 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 94 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 95 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 96 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 97 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 98 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 99 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 98 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 99 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 105 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 105 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 106 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 105 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 106 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 107 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 106 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 107 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 111 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 112 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 111 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 112 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified2_09
