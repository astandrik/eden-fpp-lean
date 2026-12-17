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

private def set3_03_00 : Bool :=
  ((NextSparse.one [207,210,213] 3 fast_matrixRows3 80 113 4 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213] 3 fast_matrixRows3 80 113 7 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,213] 3 fast_matrixRows3 80 113 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 3 fast_matrixRows3 80 113 19 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_03_00_ok : set3_03_00 = true := by decide +kernel

private def set3_03_01 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 71 12 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 71 15 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 71 15 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,183,186,189,192,195] 3 fast_matrixRows3 71 19 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_03_01_ok : set3_03_01 = true := by decide +kernel

private def set3_03_02 : Bool :=
  ((NextSparse.one [186,189] 3 fast_matrixRows3 71 105 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [197] 3 fast_matrixRows3 77 27 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 71 105 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [197,198,201,204] 3 fast_matrixRows3 77 27 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_03_02_ok : set3_03_02 = true := by decide +kernel

private def set3_03_03 : Bool :=
  ((NextSparse.one [201,204,207] 3 fast_matrixRows3 78 18 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,205] 3 fast_matrixRows3 77 112 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,209,210] 3 fast_matrixRows3 79 10 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 77 112 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_03_03_ok : set3_03_03 = true := by decide +kernel

private def set3_03_04 : Bool :=
  ((NextSparse.one [189,192,195,197,198,201,204,207] 3 fast_matrixRows3 77 66 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204] 3 fast_matrixRows3 78 18 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 77 31 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207] 3 fast_matrixRows3 78 18 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_03_04_ok : set3_03_04 = true := by decide +kernel

private def set3_03_05 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 79 105 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 79 112 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 79 105 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 79 112 19 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_03_05_ok : set3_03_05 = true := by decide +kernel

private def set3_03_06 : Bool :=
  ((NextSparse.one [207] 3 fast_matrixRows3 80 105 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 79 3 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 79 3 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 3 fast_matrixRows3 80 105 19 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_03_06_ok : set3_03_06 = true := by decide +kernel

private def set3_03_07 : Bool :=
  ((NextSparse.one [210,213,216] 3 fast_matrixRows3 82 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216,217,218,219] 3 fast_matrixRows3 82 3 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [213] 3 fast_matrixRows3 83 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213] 3 fast_matrixRows3 83 3 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_03_07_ok : set3_03_07 = true := by decide +kernel

private def set3_03_08 : Bool :=
  ((NextSparse.one [216] 3 fast_matrixRows3 84 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,219] 3 fast_matrixRows3 84 11 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [216] 3 fast_matrixRows3 84 3 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216,219] 3 fast_matrixRows3 84 11 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_03_08_ok : set3_03_08 = true := by decide +kernel

private def set3_03_09 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 85 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 85 105 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 85 105 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 85 112 19 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_03_09_ok : set3_03_09 = true := by decide +kernel

private def set3_03_10 : Bool :=
  ((NextSparse.one [216,219,222,225,228,231,234] 3 fast_matrixRows3 90 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 91 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [213,219,222,225,228,231,234] 3 fast_matrixRows3 90 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 91 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_03_10_ok : set3_03_10 = true := by decide +kernel

private def set3_03_11 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 94 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 95 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 94 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 95 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_03_11_ok : set3_03_11 = true := by decide +kernel

private def set3_03_12 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 98 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 99 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 98 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 99 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_03_12_ok : set3_03_12 = true := by decide +kernel

private def set3_03_13 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 102 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 103 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 102 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 103 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_03_13_ok : set3_03_13 = true := by decide +kernel

private def set3_03_14 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 106 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 107 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 106 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 107 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_03_14_ok : set3_03_14 = true := by decide +kernel

private def set3_03_15 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 110 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 111 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 110 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 111 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_03_15_ok : set3_03_15 = true := by decide +kernel

private def set3_03_16 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 114 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 114 0 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 115 1 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 114 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_03_16_ok : set3_03_16 = true := by decide +kernel

private def set3_03_17 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 118 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 119 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 118 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 119 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_03_17_ok : set3_03_17 = true := by decide +kernel

private def set3_03_18 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 122 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 122 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 122 0 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 117 0 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_03_18_ok : set3_03_18 = true := by decide +kernel

private def set3_03_19 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 129 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 129 0 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [195,198,201,204,207] 3 fast_matrixRows3 78 26 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,212,213] 3 fast_matrixRows3 81 18 19 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_03_19_ok : set3_03_19 = true := by decide +kernel

private def set3_03_20 : Bool :=
  ((NextSparse.one [198,201,204,205,206,207,209,210] 3 fast_matrixRows3 79 10 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,205,207,209,210,212,213] 3 fast_matrixRows3 80 10 12 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,205,207,209,210] 3 fast_matrixRows3 79 10 15 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,205,207,209,210,212] 3 fast_matrixRows3 80 10 15 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_03_20_ok : set3_03_20 = true := by decide +kernel

private def set3_03_21 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 71 12 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 81 105 12 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210] 3 fast_matrixRows3 81 105 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216] 3 fast_matrixRows3 82 3 19 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_03_21_ok : set3_03_21 = true := by decide +kernel

private def set3_03_22 : Bool :=
  ((NextSparse.one [204,207,210,213,214,216,217,218,219,220,221,222,223,224,225,226,228,231] 3 fast_matrixRows3 86 0 5 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,214,215,216,217,218,219,220,221,222,223,224,225,226,228,231,232] 3 fast_matrixRows3 86 0 6 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,213,214,216,217,218,219,220,221,222,223,224,225,228,231,232] 3 fast_matrixRows3 86 0 13 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,214,216,218,219,220,222,223,224,225,226,228,231] 3 fast_matrixRows3 86 0 14 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_03_22_ok : set3_03_22 = true := by decide +kernel

private def set3_03_23 : Bool :=
  ((NextSparse.one [204,207,210,213,216,217,219,220,222,223,224,225,226,228,229,231,234] 3 fast_matrixRows3 87 0 13 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,217,219,220,222,225,228,231,234] 3 fast_matrixRows3 88 0 13 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,213,216,217,219,222,224,225,226,228,229,231,234] 3 fast_matrixRows3 87 0 14 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,219,220,222,225,228,231,234] 3 fast_matrixRows3 88 0 14 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_03_23_ok : set3_03_23 = true := by decide +kernel

private theorem join3_03 : ((((set3_03_00 &&
    (set3_03_01 &&
    set3_03_02)) &&
    (set3_03_03 &&
    (set3_03_04 &&
    set3_03_05))) &&
    ((set3_03_06 &&
    (set3_03_07 &&
    set3_03_08)) &&
    (set3_03_09 &&
    (set3_03_10 &&
    set3_03_11)))) &&
    (((set3_03_12 &&
    (set3_03_13 &&
    set3_03_14)) &&
    (set3_03_15 &&
    (set3_03_16 &&
    set3_03_17))) &&
    ((set3_03_18 &&
    (set3_03_19 &&
    set3_03_20)) &&
    (set3_03_21 &&
    (set3_03_22 &&
    set3_03_23))))) = true := by
  simp only [set3_03_00_ok, set3_03_01_ok, set3_03_02_ok, set3_03_03_ok, set3_03_04_ok, set3_03_05_ok, set3_03_06_ok, set3_03_07_ok, set3_03_08_ok, set3_03_09_ok, set3_03_10_ok, set3_03_11_ok, set3_03_12_ok, set3_03_13_ok, set3_03_14_ok, set3_03_15_ok, set3_03_16_ok, set3_03_17_ok, set3_03_18_ok, set3_03_19_ok, set3_03_20_ok, set3_03_21_ok, set3_03_22_ok, set3_03_23_ok, Bool.and_true]

theorem verified3_03 : sliceCheck 3 matrixRows3 group3_03 = true := by
  rw [← quickCheck_eq]
  have h := join3_03
  simp only [set3_03_00, set3_03_01, set3_03_02, set3_03_03, set3_03_04, set3_03_05, set3_03_06, set3_03_07, set3_03_08, set3_03_09, set3_03_10, set3_03_11, set3_03_12, set3_03_13, set3_03_14, set3_03_15, set3_03_16, set3_03_17, set3_03_18, set3_03_19, set3_03_20, set3_03_21, set3_03_22, set3_03_23, fast_matrixRows3_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows3 matrix3_well
  rw [matrix3_rows] at table0
  simp only [quickCheck, group3_03, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.one_imp [207,210,213] 3 (fromRows matrixRows3) (by decide) table0 80 113 4 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextSparse.one_imp [207,210,213] 3 (fromRows matrixRows3) (by decide) table0 80 113 7 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextSparse.one_imp [207,213] 3 (fromRows matrixRows3) (by decide) table0 80 113 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.one_imp [207] 3 (fromRows matrixRows3) (by decide) table0 80 113 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 71 12 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 71 15 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 71 15 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextSparse.one_imp [180,183,186,189,192,195] 3 (fromRows matrixRows3) (by decide) table0 71 19 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextSparse.one_imp [186,189] 3 (fromRows matrixRows3) (by decide) table0 71 105 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextSparse.one_imp [197] 3 (fromRows matrixRows3) (by decide) table0 77 27 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 71 105 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextSparse.one_imp [197,198,201,204] 3 (fromRows matrixRows3) (by decide) table0 77 27 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextSparse.one_imp [201,204,207] 3 (fromRows matrixRows3) (by decide) table0 78 18 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextSparse.one_imp [204,205] 3 (fromRows matrixRows3) (by decide) table0 77 112 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextSparse.one_imp [198,201,204,207,209,210] 3 (fromRows matrixRows3) (by decide) table0 79 10 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 112 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextSparse.one_imp [189,192,195,197,198,201,204,207] 3 (fromRows matrixRows3) (by decide) table0 77 66 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextSparse.one_imp [201,204] 3 (fromRows matrixRows3) (by decide) table0 78 18 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 31 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextSparse.one_imp [195,198,201,204,207] 3 (fromRows matrixRows3) (by decide) table0 78 18 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 79 105 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 79 112 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 79 105 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 79 112 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextSparse.one_imp [207] 3 (fromRows matrixRows3) (by decide) table0 80 105 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 79 3 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 79 3 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.one_imp [207] 3 (fromRows matrixRows3) (by decide) table0 80 105 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextSparse.one_imp [210,213,216] 3 (fromRows matrixRows3) (by decide) table0 82 3 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextSparse.one_imp [210,213,216,217,218,219] 3 (fromRows matrixRows3) (by decide) table0 82 3 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextSparse.one_imp [213] 3 (fromRows matrixRows3) (by decide) table0 83 3 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.one_imp [213] 3 (fromRows matrixRows3) (by decide) table0 83 3 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.one_imp [216] 3 (fromRows matrixRows3) (by decide) table0 84 3 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.one_imp [213,219] 3 (fromRows matrixRows3) (by decide) table0 84 11 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.one_imp [216] 3 (fromRows matrixRows3) (by decide) table0 84 3 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.one_imp [213,216,219] 3 (fromRows matrixRows3) (by decide) table0 84 11 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 85 112 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 85 105 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 85 105 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 85 112 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.one_imp [216,219,222,225,228,231,234] 3 (fromRows matrixRows3) (by decide) table0 90 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 91 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.one_imp [213,219,222,225,228,231,234] 3 (fromRows matrixRows3) (by decide) table0 90 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 91 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 94 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 95 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 94 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 95 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 98 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 99 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 98 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 99 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 102 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 103 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 102 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 103 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 106 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 107 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 106 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 107 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 110 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 111 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 110 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 111 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 114 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 114 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 115 1 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 114 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 118 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 119 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 118 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 119 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 122 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 122 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 122 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 117 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 129 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 129 0 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.one_imp [195,198,201,204,207] 3 (fromRows matrixRows3) (by decide) table0 78 26 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.one_imp [201,204,207,210,212,213] 3 (fromRows matrixRows3) (by decide) table0 81 18 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextSparse.one_imp [198,201,204,205,206,207,209,210] 3 (fromRows matrixRows3) (by decide) table0 79 10 12 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.one_imp [201,204,205,207,209,210,212,213] 3 (fromRows matrixRows3) (by decide) table0 80 10 12 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.one_imp [198,201,204,205,207,209,210] 3 (fromRows matrixRows3) (by decide) table0 79 10 15 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [201,204,205,207,209,210,212] 3 (fromRows matrixRows3) (by decide) table0 80 10 15 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 71 12 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 105 12 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.one_imp [210] 3 (fromRows matrixRows3) (by decide) table0 81 105 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.one_imp [210,213,216] 3 (fromRows matrixRows3) (by decide) table0 82 3 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextSparse.one_imp [204,207,210,213,214,216,217,218,219,220,221,222,223,224,225,226,228,231] 3 (fromRows matrixRows3) (by decide) table0 86 0 5 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextSparse.one_imp [204,207,210,213,214,215,216,217,218,219,220,221,222,223,224,225,226,228,231,232] 3 (fromRows matrixRows3) (by decide) table0 86 0 6 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.one_imp [204,207,210,213,214,216,217,218,219,220,221,222,223,224,225,228,231,232] 3 (fromRows matrixRows3) (by decide) table0 86 0 13 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [204,207,210,213,214,216,218,219,220,222,223,224,225,226,228,231] 3 (fromRows matrixRows3) (by decide) table0 86 0 14 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.one_imp [204,207,210,213,216,217,219,220,222,223,224,225,226,228,229,231,234] 3 (fromRows matrixRows3) (by decide) table0 87 0 13 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.one_imp [207,210,213,216,217,219,220,222,225,228,231,234] 3 (fromRows matrixRows3) (by decide) table0 88 0 13 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.one_imp [204,207,210,213,216,217,219,222,224,225,226,228,229,231,234] 3 (fromRows matrixRows3) (by decide) table0 87 0 14 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.one_imp [207,210,213,216,219,220,222,225,228,231,234] 3 (fromRows matrixRows3) (by decide) table0 88 0 14 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified3_03
