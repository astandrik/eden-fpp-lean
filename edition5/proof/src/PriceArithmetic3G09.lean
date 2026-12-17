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

private def set3_09_00 : Bool :=
  ((NextSparse.one [231,234] 3 fast_matrixRows3 89 0 85 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [228] 3 fast_matrixRows3 89 0 87 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [213] 3 fast_matrixRows3 82 19 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210] 3 fast_matrixRows3 81 113 88 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_09_00_ok : set3_09_00 = true := by decide +kernel

private def set3_09_01 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 82 120 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216] 3 fast_matrixRows3 83 3 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [213,216,219,220,222] 3 fast_matrixRows3 84 11 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 82 120 86 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_09_01_ok : set3_09_01 = true := by decide +kernel

private def set3_09_02 : Bool :=
  ((NextSparse.one [213,216,219] 3 fast_matrixRows3 83 3 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 83 105 86 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 83 113 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 83 120 86 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_09_02_ok : set3_09_02 = true := by decide +kernel

private def set3_09_03 : Bool :=
  ((NextSparse.one [216,222] 3 fast_matrixRows3 84 3 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 84 105 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 84 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216,219] 3 fast_matrixRows3 84 3 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_09_03_ok : set3_09_03 = true := by decide +kernel

private def set3_09_04 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 86 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,215,216,218,219,220,222] 3 fast_matrixRows3 85 18 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 86 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 86 112 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_09_04_ok : set3_09_04 = true := by decide +kernel

private def set3_09_05 : Bool :=
  ((NextSparse.one [219,222] 3 fast_matrixRows3 85 3 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216,225,228,231,234,237,240,243,246,249] 3 fast_matrixRows3 92 1 86 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 92 112 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 93 1 86 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_09_05_ok : set3_09_05 = true := by decide +kernel

private def set3_09_06 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 84 112 71 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,215] 3 fast_matrixRows3 80 109 55 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 90 0 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216,219,222,225,228,231,234,237,240,243] 3 fast_matrixRows3 90 0 71 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_09_06_ok : set3_09_06 = true := by decide +kernel

private def set3_09_07 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 80 105 87 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 80 113 87 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 80 105 89 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 80 113 89 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_09_07_ok : set3_09_07 = true := by decide +kernel

private def set3_09_08 : Bool :=
  ((NextSparse.one [207,210,213,216,218,219,220,222,223] 3 fast_matrixRows3 85 10 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,215,216,217,219,220] 3 fast_matrixRows3 84 10 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,213,215,216,217,219,220,222] 3 fast_matrixRows3 85 10 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,212,213,215,216,218,219,220,222] 3 fast_matrixRows3 84 10 68 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_09_08_ok : set3_09_08 = true := by decide +kernel

private def set3_09_09 : Bool :=
  ((NextSparse.one [207,210,213,216,219,222] 3 fast_matrixRows3 85 18 71 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216,219] 3 fast_matrixRows3 85 18 87 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,213,215,216,217,219,220] 3 fast_matrixRows3 84 10 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,218,219,220] 3 fast_matrixRows3 84 10 87 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_09_09_ok : set3_09_09 = true := by decide +kernel

private def set3_09_10 : Bool :=
  ((NextSparse.one [201,204,207] 3 fast_matrixRows3 79 26 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,210] 3 fast_matrixRows3 79 26 86 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207] 3 fast_matrixRows3 80 11 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 3 fast_matrixRows3 80 19 86 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_09_10_ok : set3_09_10 = true := by decide +kernel

private def set3_09_11 : Bool :=
  ((NextSparse.one [207,210,213] 3 fast_matrixRows3 81 3 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216] 3 fast_matrixRows3 82 11 88 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,210,213] 3 fast_matrixRows3 81 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216] 3 fast_matrixRows3 82 11 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_09_11_ok : set3_09_11 = true := by decide +kernel

private def set3_09_12 : Bool :=
  ((NextSparse.one [210] 3 fast_matrixRows3 81 105 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,216] 3 fast_matrixRows3 82 3 88 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,213,216] 3 fast_matrixRows3 81 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216] 3 fast_matrixRows3 82 3 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_09_12_ok : set3_09_12 = true := by decide +kernel

private def set3_09_13 : Bool :=
  ((NextSparse.one [213,216] 3 fast_matrixRows3 83 19 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216] 3 fast_matrixRows3 83 19 88 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 84 11 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 85 19 88 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_09_13_ok : set3_09_13 = true := by decide +kernel

private def set3_09_14 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 90 0 87 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 91 0 87 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,213,216,219,220,222,225,226,228,231,233,234,236,237,239,240,243,244,246] 3 fast_matrixRows3 90 0 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 91 0 88 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_09_14_ok : set3_09_14 = true := by decide +kernel

private def set3_09_15 : Bool :=
  ((NextSparse.one [201,204,207,210,212,213,215,216,219] 3 fast_matrixRows3 83 26 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,215,216,218,219] 3 fast_matrixRows3 84 26 88 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,213,214,215,216,217,218,219,220,222,225] 3 fast_matrixRows3 85 26 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,215,216,218,219,222] 3 fast_matrixRows3 84 26 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_09_15_ok : set3_09_15 = true := by decide +kernel

private def set3_09_16 : Bool :=
  ((NextSparse.one [207,210,213,216,218,219,222,225,226] 3 fast_matrixRows3 86 10 71 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216,219,222] 3 fast_matrixRows3 86 10 87 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,210,213,214,215,216,217,218,219,220,222,223,225,226,228] 3 fast_matrixRows3 86 10 90 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,213] 3 fast_matrixRows3 80 113 90 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_09_16_ok : set3_09_16 = true := by decide +kernel

private def set3_09_17 : Bool :=
  ((NextSparse.one [213,216,219,222] 3 fast_matrixRows3 86 10 89 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216,219,222,225,228,231] 3 fast_matrixRows3 87 0 89 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [216,219,222,225,228,231] 3 fast_matrixRows3 88 0 89 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,214,216,217,219,220,221,222,223,224,225,226,228] 3 fast_matrixRows3 86 10 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_09_17_ok : set3_09_17 = true := by decide +kernel

private def set3_09_18 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 81 68 90 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 81 86 90 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210] 3 fast_matrixRows3 80 26 90 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 81 28 90 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_09_18_ok : set3_09_18 = true := by decide +kernel

private def set3_09_19 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 81 70 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 81 85 49 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 81 70 90 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 81 85 90 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_09_19_ok : set3_09_19 = true := by decide +kernel

private def set3_09_20 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 80 107 92 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207] 3 fast_matrixRows3 78 66 106 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 77 121 110 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,205] 3 fast_matrixRows3 77 128 110 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_09_20_ok : set3_09_20 = true := by decide +kernel

private def set3_09_21 : Bool :=
  ((NextSparse.one [210,213,216,219,222,225,228,231] 3 fast_matrixRows3 87 0 91 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216,219,222,225,228] 3 fast_matrixRows3 88 0 91 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,213,216,219,222,225,228] 3 fast_matrixRows3 87 0 93 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216,219,222,225,228] 3 fast_matrixRows3 88 0 93 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_09_21_ok : set3_09_21 = true := by decide +kernel

private def set3_09_22 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 80 108 92 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,205,207,210,212,213,216,219] 3 fast_matrixRows3 82 27 92 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,210,212] 3 fast_matrixRows3 82 67 92 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 82 86 92 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_09_22_ok : set3_09_22 = true := by decide +kernel

private def set3_09_23 : Bool :=
  ((NextSparse.one [207,210,213,215] 3 fast_matrixRows3 80 109 92 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [228] 3 fast_matrixRows3 89 0 89 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [228] 3 fast_matrixRows3 89 0 91 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216,219,222,225,228,231,234,237] 3 fast_matrixRows3 89 0 92 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_09_23_ok : set3_09_23 = true := by decide +kernel

private theorem join3_09 : ((((set3_09_00 &&
    (set3_09_01 &&
    set3_09_02)) &&
    (set3_09_03 &&
    (set3_09_04 &&
    set3_09_05))) &&
    ((set3_09_06 &&
    (set3_09_07 &&
    set3_09_08)) &&
    (set3_09_09 &&
    (set3_09_10 &&
    set3_09_11)))) &&
    (((set3_09_12 &&
    (set3_09_13 &&
    set3_09_14)) &&
    (set3_09_15 &&
    (set3_09_16 &&
    set3_09_17))) &&
    ((set3_09_18 &&
    (set3_09_19 &&
    set3_09_20)) &&
    (set3_09_21 &&
    (set3_09_22 &&
    set3_09_23))))) = true := by
  simp only [set3_09_00_ok, set3_09_01_ok, set3_09_02_ok, set3_09_03_ok, set3_09_04_ok, set3_09_05_ok, set3_09_06_ok, set3_09_07_ok, set3_09_08_ok, set3_09_09_ok, set3_09_10_ok, set3_09_11_ok, set3_09_12_ok, set3_09_13_ok, set3_09_14_ok, set3_09_15_ok, set3_09_16_ok, set3_09_17_ok, set3_09_18_ok, set3_09_19_ok, set3_09_20_ok, set3_09_21_ok, set3_09_22_ok, set3_09_23_ok, Bool.and_true]

theorem verified3_09 : sliceCheck 3 matrixRows3 group3_09 = true := by
  rw [← quickCheck_eq]
  have h := join3_09
  simp only [set3_09_00, set3_09_01, set3_09_02, set3_09_03, set3_09_04, set3_09_05, set3_09_06, set3_09_07, set3_09_08, set3_09_09, set3_09_10, set3_09_11, set3_09_12, set3_09_13, set3_09_14, set3_09_15, set3_09_16, set3_09_17, set3_09_18, set3_09_19, set3_09_20, set3_09_21, set3_09_22, set3_09_23, fast_matrixRows3_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows3 matrix3_well
  rw [matrix3_rows] at table0
  simp only [quickCheck, group3_09, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.one_imp [231,234] 3 (fromRows matrixRows3) (by decide) table0 89 0 85 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextSparse.one_imp [228] 3 (fromRows matrixRows3) (by decide) table0 89 0 87 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextSparse.one_imp [213] 3 (fromRows matrixRows3) (by decide) table0 82 19 88 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.one_imp [210] 3 (fromRows matrixRows3) (by decide) table0 81 113 88 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 82 120 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.one_imp [213,216] 3 (fromRows matrixRows3) (by decide) table0 83 3 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextSparse.one_imp [213,216,219,220,222] 3 (fromRows matrixRows3) (by decide) table0 84 11 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 82 120 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextSparse.one_imp [213,216,219] 3 (fromRows matrixRows3) (by decide) table0 83 3 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 83 105 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 83 113 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 83 120 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextSparse.one_imp [216,222] 3 (fromRows matrixRows3) (by decide) table0 84 3 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 84 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 84 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextSparse.one_imp [216,219] 3 (fromRows matrixRows3) (by decide) table0 84 3 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 86 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextSparse.one_imp [204,207,210,213,215,216,218,219,220,222] 3 (fromRows matrixRows3) (by decide) table0 85 18 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 86 105 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 86 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextSparse.one_imp [219,222] 3 (fromRows matrixRows3) (by decide) table0 85 3 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextSparse.one_imp [216,225,228,231,234,237,240,243,246,249] 3 (fromRows matrixRows3) (by decide) table0 92 1 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 92 112 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 93 1 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 84 112 71 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextSparse.one_imp [207,210,213,215] 3 (fromRows matrixRows3) (by decide) table0 80 109 55 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 90 0 70 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.one_imp [210,213,216,219,222,225,228,231,234,237,240,243] 3 (fromRows matrixRows3) (by decide) table0 90 0 71 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 105 87 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 113 87 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 105 89 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 113 89 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.one_imp [207,210,213,216,218,219,220,222,223] 3 (fromRows matrixRows3) (by decide) table0 85 10 68 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.one_imp [204,207,210,213,215,216,217,219,220] 3 (fromRows matrixRows3) (by decide) table0 84 10 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.one_imp [204,207,210,213,215,216,217,219,220,222] 3 (fromRows matrixRows3) (by decide) table0 85 10 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.one_imp [204,207,210,212,213,215,216,218,219,220,222] 3 (fromRows matrixRows3) (by decide) table0 84 10 68 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextSparse.one_imp [207,210,213,216,219,222] 3 (fromRows matrixRows3) (by decide) table0 85 18 71 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.one_imp [210,213,216,219] 3 (fromRows matrixRows3) (by decide) table0 85 18 87 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.one_imp [204,207,210,213,215,216,217,219,220] 3 (fromRows matrixRows3) (by decide) table0 84 10 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.one_imp [207,210,213,216,218,219,220] 3 (fromRows matrixRows3) (by decide) table0 84 10 87 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.one_imp [201,204,207] 3 (fromRows matrixRows3) (by decide) table0 79 26 28 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.one_imp [198,201,204,207,210] 3 (fromRows matrixRows3) (by decide) table0 79 26 86 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.one_imp [207] 3 (fromRows matrixRows3) (by decide) table0 80 11 86 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [207] 3 (fromRows matrixRows3) (by decide) table0 80 19 86 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.one_imp [207,210,213] 3 (fromRows matrixRows3) (by decide) table0 81 3 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextSparse.one_imp [213,216] 3 (fromRows matrixRows3) (by decide) table0 82 11 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.one_imp [207,210,213] 3 (fromRows matrixRows3) (by decide) table0 81 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.one_imp [207,210,213,216] 3 (fromRows matrixRows3) (by decide) table0 82 11 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.one_imp [210] 3 (fromRows matrixRows3) (by decide) table0 81 105 88 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.one_imp [210,216] 3 (fromRows matrixRows3) (by decide) table0 82 3 88 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.one_imp [210,213,216] 3 (fromRows matrixRows3) (by decide) table0 81 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.one_imp [210,213,216] 3 (fromRows matrixRows3) (by decide) table0 82 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.one_imp [213,216] 3 (fromRows matrixRows3) (by decide) table0 83 19 49 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.one_imp [213,216] 3 (fromRows matrixRows3) (by decide) table0 83 19 88 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 84 11 88 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 85 19 88 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 90 0 87 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 91 0 87 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextSparse.one_imp [210,213,216,219,220,222,225,226,228,231,233,234,236,237,239,240,243,244,246] 3 (fromRows matrixRows3) (by decide) table0 90 0 88 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 91 0 88 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.one_imp [201,204,207,210,212,213,215,216,219] 3 (fromRows matrixRows3) (by decide) table0 83 26 88 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.one_imp [207,210,213,215,216,218,219] 3 (fromRows matrixRows3) (by decide) table0 84 26 88 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.one_imp [204,207,210,213,214,215,216,217,218,219,220,222,225] 3 (fromRows matrixRows3) (by decide) table0 85 26 88 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.one_imp [204,207,210,213,215,216,218,219,222] 3 (fromRows matrixRows3) (by decide) table0 84 26 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.one_imp [207,210,213,216,218,219,222,225,226] 3 (fromRows matrixRows3) (by decide) table0 86 10 71 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.one_imp [210,213,216,219,222] 3 (fromRows matrixRows3) (by decide) table0 86 10 87 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.one_imp [207,210,213,214,215,216,217,218,219,220,222,223,225,226,228] 3 (fromRows matrixRows3) (by decide) table0 86 10 90 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.one_imp [207,213] 3 (fromRows matrixRows3) (by decide) table0 80 113 90 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.one_imp [213,216,219,222] 3 (fromRows matrixRows3) (by decide) table0 86 10 89 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.one_imp [210,213,216,219,222,225,228,231] 3 (fromRows matrixRows3) (by decide) table0 87 0 89 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [216,219,222,225,228,231] 3 (fromRows matrixRows3) (by decide) table0 88 0 89 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [204,207,210,213,214,216,217,219,220,221,222,223,224,225,226,228] 3 (fromRows matrixRows3) (by decide) table0 86 10 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 68 90 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 86 90 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextSparse.one_imp [201,204,207,210] 3 (fromRows matrixRows3) (by decide) table0 80 26 90 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 28 90 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 70 49 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 85 49 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 70 90 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 85 90 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 107 92 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.one_imp [195,198,201,204,207] 3 (fromRows matrixRows3) (by decide) table0 78 66 106 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 121 110 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [201,204,205] 3 (fromRows matrixRows3) (by decide) table0 77 128 110 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.one_imp [210,213,216,219,222,225,228,231] 3 (fromRows matrixRows3) (by decide) table0 87 0 91 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextSparse.one_imp [216,219,222,225,228] 3 (fromRows matrixRows3) (by decide) table0 88 0 91 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.one_imp [210,213,216,219,222,225,228] 3 (fromRows matrixRows3) (by decide) table0 87 0 93 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.one_imp [216,219,222,225,228] 3 (fromRows matrixRows3) (by decide) table0 88 0 93 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 108 92 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextSparse.one_imp [198,201,204,205,207,210,212,213,216,219] 3 (fromRows matrixRows3) (by decide) table0 82 27 92 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.one_imp [198,201,204,207,210,212] 3 (fromRows matrixRows3) (by decide) table0 82 67 92 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 82 86 92 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.one_imp [207,210,213,215] 3 (fromRows matrixRows3) (by decide) table0 80 109 92 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.one_imp [228] 3 (fromRows matrixRows3) (by decide) table0 89 0 89 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.one_imp [228] 3 (fromRows matrixRows3) (by decide) table0 89 0 91 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.one_imp [216,219,222,225,228,231,234,237] 3 (fromRows matrixRows3) (by decide) table0 89 0 92 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified3_09
