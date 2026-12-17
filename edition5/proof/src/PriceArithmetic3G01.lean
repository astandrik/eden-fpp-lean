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

private def set3_01_00 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 68 1 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 68 112 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [186,189] 3 fast_matrixRows3 72 19 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186,189,192] 3 fast_matrixRows3 72 26 2 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_01_00_ok : set3_01_00 = true := by decide +kernel

private def set3_01_01 : Bool :=
  ((NextSparse.one [186,189] 3 fast_matrixRows3 72 4 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189] 3 fast_matrixRows3 72 7 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 72 4 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 72 7 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_01_01_ok : set3_01_01 = true := by decide +kernel

private def set3_01_02 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 72 105 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 72 112 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 72 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 72 112 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_01_02_ok : set3_01_02 = true := by decide +kernel

private def set3_01_03 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 73 105 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 74 3 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 73 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 74 3 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_01_03_ok : set3_01_03 = true := by decide +kernel

private def set3_01_04 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 74 19 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192,195] 3 fast_matrixRows3 74 19 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 75 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195] 3 fast_matrixRows3 75 11 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_01_04_ok : set3_01_04 = true := by decide +kernel

private def set3_01_05 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 74 105 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 74 113 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 74 120 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 75 3 2 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_01_05_ok : set3_01_05 = true := by decide +kernel

private def set3_01_06 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 75 120 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 78 3 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 77 120 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204] 3 fast_matrixRows3 78 3 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_01_06_ok : set3_01_06 = true := by decide +kernel

private def set3_01_07 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 69 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 70 2 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [185] 3 fast_matrixRows3 70 2 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 70 2 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_01_07_ok : set3_01_07 = true := by decide +kernel

private def set3_01_08 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 70 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186] 3 fast_matrixRows3 71 4 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 70 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 71 4 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_01_08_ok : set3_01_08 = true := by decide +kernel

private def set3_01_09 : Bool :=
  ((NextSparse.one [183,186,189] 3 fast_matrixRows3 71 18 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 71 7 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 71 18 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 71 18 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_01_09_ok : set3_01_09 = true := by decide +kernel

private def set3_01_10 : Bool :=
  ((NextSparse.one [186,189] 3 fast_matrixRows3 71 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 71 112 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 76 88 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,187] 3 fast_matrixRows3 71 112 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_01_10_ok : set3_01_10 = true := by decide +kernel

private def set3_01_11 : Bool :=
  ((NextSparse.one [189,192,198] 3 fast_matrixRows3 75 23 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 11 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [192,195,198,201,204] 3 fast_matrixRows3 76 19 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 11 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_01_11_ok : set3_01_11 = true := by decide +kernel

private def set3_01_12 : Bool :=
  ((NextSparse.one [189,192,195,198,201] 3 fast_matrixRows3 76 28 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 87 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 76 87 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 88 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_01_12_ok : set3_01_12 = true := by decide +kernel

private def set3_01_13 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 76 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 112 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 76 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 112 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_01_13_ok : set3_01_13 = true := by decide +kernel

private def set3_01_14 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 77 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 77 105 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 78 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 79 3 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_01_14_ok : set3_01_14 = true := by decide +kernel

private def set3_01_15 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 78 105 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 78 112 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 78 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 78 112 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_01_15_ok : set3_01_15 = true := by decide +kernel

private def set3_01_16 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 79 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 79 112 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207] 3 fast_matrixRows3 80 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,213] 3 fast_matrixRows3 80 18 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_01_16_ok : set3_01_16 = true := by decide +kernel

private def set3_01_17 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 80 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210] 3 fast_matrixRows3 81 11 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210] 3 fast_matrixRows3 81 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210] 3 fast_matrixRows3 81 11 19 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_01_17_ok : set3_01_17 = true := by decide +kernel

private def set3_01_18 : Bool :=
  ((NextSparse.one [207,213] 3 fast_matrixRows3 80 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,212,213,215,216,218] 3 fast_matrixRows3 80 121 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,213] 3 fast_matrixRows3 80 129 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,215] 3 fast_matrixRows3 80 136 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_01_18_ok : set3_01_18 = true := by decide +kernel

private def set3_01_19 : Bool :=
  ((NextSparse.one [210] 3 fast_matrixRows3 81 113 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 81 86 49 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,216] 3 fast_matrixRows3 81 113 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,214,215,216] 3 fast_matrixRows3 81 121 51 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_01_19_ok : set3_01_19 = true := by decide +kernel

private def set3_01_20 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 82 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216,219] 3 fast_matrixRows3 82 112 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 82 105 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216,219] 3 fast_matrixRows3 82 112 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_01_20_ok : set3_01_20 = true := by decide +kernel

private def set3_01_21 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 83 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [219,222] 3 fast_matrixRows3 83 112 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 83 105 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216,219,220,222] 3 fast_matrixRows3 83 112 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_01_21_ok : set3_01_21 = true := by decide +kernel

private def set3_01_22 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 84 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [219,222,225] 3 fast_matrixRows3 84 112 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 84 105 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [219,222,223,225,226] 3 fast_matrixRows3 84 112 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_01_22_ok : set3_01_22 = true := by decide +kernel

private def set3_01_23 : Bool :=
  ((NextSparse.one [222] 3 fast_matrixRows3 85 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 85 3 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [219] 3 fast_matrixRows3 84 105 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [219] 3 fast_matrixRows3 85 3 31 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_01_23_ok : set3_01_23 = true := by decide +kernel

private theorem join3_01 : ((((set3_01_00 &&
    (set3_01_01 &&
    set3_01_02)) &&
    (set3_01_03 &&
    (set3_01_04 &&
    set3_01_05))) &&
    ((set3_01_06 &&
    (set3_01_07 &&
    set3_01_08)) &&
    (set3_01_09 &&
    (set3_01_10 &&
    set3_01_11)))) &&
    (((set3_01_12 &&
    (set3_01_13 &&
    set3_01_14)) &&
    (set3_01_15 &&
    (set3_01_16 &&
    set3_01_17))) &&
    ((set3_01_18 &&
    (set3_01_19 &&
    set3_01_20)) &&
    (set3_01_21 &&
    (set3_01_22 &&
    set3_01_23))))) = true := by
  simp only [set3_01_00_ok, set3_01_01_ok, set3_01_02_ok, set3_01_03_ok, set3_01_04_ok, set3_01_05_ok, set3_01_06_ok, set3_01_07_ok, set3_01_08_ok, set3_01_09_ok, set3_01_10_ok, set3_01_11_ok, set3_01_12_ok, set3_01_13_ok, set3_01_14_ok, set3_01_15_ok, set3_01_16_ok, set3_01_17_ok, set3_01_18_ok, set3_01_19_ok, set3_01_20_ok, set3_01_21_ok, set3_01_22_ok, set3_01_23_ok, Bool.and_true]

theorem verified3_01 : sliceCheck 3 matrixRows3 group3_01 = true := by
  rw [← quickCheck_eq]
  have h := join3_01
  simp only [set3_01_00, set3_01_01, set3_01_02, set3_01_03, set3_01_04, set3_01_05, set3_01_06, set3_01_07, set3_01_08, set3_01_09, set3_01_10, set3_01_11, set3_01_12, set3_01_13, set3_01_14, set3_01_15, set3_01_16, set3_01_17, set3_01_18, set3_01_19, set3_01_20, set3_01_21, set3_01_22, set3_01_23, fast_matrixRows3_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows3 matrix3_well
  rw [matrix3_rows] at table0
  simp only [quickCheck, group3_01, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 68 1 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 68 112 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextSparse.one_imp [186,189] 3 (fromRows matrixRows3) (by decide) table0 72 19 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.one_imp [183,186,189,192] 3 (fromRows matrixRows3) (by decide) table0 72 26 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextSparse.one_imp [186,189] 3 (fromRows matrixRows3) (by decide) table0 72 4 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.one_imp [186,189] 3 (fromRows matrixRows3) (by decide) table0 72 7 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 72 4 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 72 7 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 72 105 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 72 112 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 72 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 72 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 73 105 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 74 3 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 73 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 74 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 74 19 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextSparse.one_imp [189,192,195] 3 (fromRows matrixRows3) (by decide) table0 74 19 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 75 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextSparse.one_imp [192,195] 3 (fromRows matrixRows3) (by decide) table0 75 11 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 74 105 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 74 113 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 74 120 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 75 3 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 75 120 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 78 3 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 120 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.one_imp [204] 3 (fromRows matrixRows3) (by decide) table0 78 3 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 69 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 70 2 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextSparse.one_imp [185] 3 (fromRows matrixRows3) (by decide) table0 70 2 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 70 2 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 70 105 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.one_imp [186] 3 (fromRows matrixRows3) (by decide) table0 71 4 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 70 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 71 4 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextSparse.one_imp [183,186,189] 3 (fromRows matrixRows3) (by decide) table0 71 18 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 71 7 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 71 18 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 71 18 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.one_imp [186,189] 3 (fromRows matrixRows3) (by decide) table0 71 105 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 71 112 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 88 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [186,187] 3 (fromRows matrixRows3) (by decide) table0 71 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.one_imp [189,192,198] 3 (fromRows matrixRows3) (by decide) table0 75 23 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 11 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.one_imp [192,195,198,201,204] 3 (fromRows matrixRows3) (by decide) table0 76 19 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 11 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.one_imp [189,192,195,198,201] 3 (fromRows matrixRows3) (by decide) table0 76 28 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 87 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 87 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 88 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 105 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 78 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 79 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 78 105 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 78 112 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 78 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 78 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 79 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 79 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.one_imp [207] 3 (fromRows matrixRows3) (by decide) table0 80 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.one_imp [201,204,207,210,213] 3 (fromRows matrixRows3) (by decide) table0 80 18 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.one_imp [210] 3 (fromRows matrixRows3) (by decide) table0 81 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [210] 3 (fromRows matrixRows3) (by decide) table0 81 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [210] 3 (fromRows matrixRows3) (by decide) table0 81 11 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.one_imp [207,213] 3 (fromRows matrixRows3) (by decide) table0 80 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.one_imp [207,210,212,213,215,216,218] 3 (fromRows matrixRows3) (by decide) table0 80 121 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextSparse.one_imp [207,213] 3 (fromRows matrixRows3) (by decide) table0 80 129 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [210,213,215] 3 (fromRows matrixRows3) (by decide) table0 80 136 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.one_imp [210] 3 (fromRows matrixRows3) (by decide) table0 81 113 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 86 49 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.one_imp [210,216] 3 (fromRows matrixRows3) (by decide) table0 81 113 49 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.one_imp [210,213,214,215,216] 3 (fromRows matrixRows3) (by decide) table0 81 121 51 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 82 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.one_imp [216,219] 3 (fromRows matrixRows3) (by decide) table0 82 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 82 105 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [213,216,219] 3 (fromRows matrixRows3) (by decide) table0 82 112 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 83 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextSparse.one_imp [219,222] 3 (fromRows matrixRows3) (by decide) table0 83 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 83 105 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.one_imp [216,219,220,222] 3 (fromRows matrixRows3) (by decide) table0 83 112 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 84 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextSparse.one_imp [219,222,225] 3 (fromRows matrixRows3) (by decide) table0 84 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 84 105 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [219,222,223,225,226] 3 (fromRows matrixRows3) (by decide) table0 84 112 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.one_imp [222] 3 (fromRows matrixRows3) (by decide) table0 85 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 85 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.one_imp [219] 3 (fromRows matrixRows3) (by decide) table0 84 105 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.one_imp [219] 3 (fromRows matrixRows3) (by decide) table0 85 3 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified3_01
