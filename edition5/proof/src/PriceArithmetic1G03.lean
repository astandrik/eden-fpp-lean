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

private def set1_03_00 : Bool :=
  ((NextSparse.one [180,183,185,186,189,192] 1 fast_matrixRows1 72 19 106 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186,189] 1 fast_matrixRows1 72 19 109 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [180,183,185,186,189,192] 1 fast_matrixRows1 73 66 106 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189,192] 1 fast_matrixRows1 73 66 109 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_03_00_ok : set1_03_00 = true := by decide +kernel

private def set1_03_01 : Bool :=
  ((NextSparse.one [180,183,185,186,189,192,195,198] 1 fast_matrixRows1 73 26 125 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,183,185,186,189,192] 1 fast_matrixRows1 73 26 129 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [183,185,186,189,192] 1 fast_matrixRows1 73 26 136 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,183,186,189,190,192,193,194,195,197,198,199,200,201,203,204,205,206,207,208,209,210,211,212,213,214,215,216] 1 fast_matrixRows1 80 2 136 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_03_01_ok : set1_03_01 = true := by decide +kernel

private def set1_03_02 : Bool :=
  ((NextSparse.one [186,189,191,192] 1 fast_matrixRows1 74 19 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192] 1 fast_matrixRows1 74 19 15 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [189,192] 1 fast_matrixRows1 74 19 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 75 29 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_03_02_ok : set1_03_02 = true := by decide +kernel

private def set1_03_03 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 73 3 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 73 3 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 74 11 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192] 1 fast_matrixRows1 74 11 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_03_03_ok : set1_03_03 = true := by decide +kernel

private def set1_03_04 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 73 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 73 112 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 74 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 74 3 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_03_04_ok : set1_03_04 = true := by decide +kernel

private def set1_03_05 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 73 105 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 73 105 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 73 113 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 73 120 2 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_03_05_ok : set1_03_05 = true := by decide +kernel

private def set1_03_06 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 74 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 74 3 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 74 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 74 112 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_03_06_ok : set1_03_06 = true := by decide +kernel

private def set1_03_07 : Bool :=
  ((NextSparse.one [183,186,188,189,191,192] 1 fast_matrixRows1 74 18 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186,189,191,192] 1 fast_matrixRows1 74 18 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [192,198] 1 fast_matrixRows1 75 31 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192] 1 fast_matrixRows1 75 31 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_03_07_ok : set1_03_07 = true := by decide +kernel

private def set1_03_08 : Bool :=
  ((NextSparse.one [189] 1 fast_matrixRows1 72 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 75 11 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 75 11 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 75 11 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_03_08_ok : set1_03_08 = true := by decide +kernel

private def set1_03_09 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 74 21 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 74 22 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 74 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192,195] 1 fast_matrixRows1 74 11 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_03_09_ok : set1_03_09 = true := by decide +kernel

private def set1_03_10 : Bool :=
  ((NextSparse.one [188,189,192] 1 fast_matrixRows1 74 26 13 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,182,183,184,185,186,188,189,192,195,198,201] 1 fast_matrixRows1 74 26 14 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [189,192,193,195,198,199,200,201,202,203,204,205,206,207,208,209,210,211,212,213,215] 1 fast_matrixRows1 79 0 13 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192,195,198,200,201,203,204,205,206,207,208,209,210,211] 1 fast_matrixRows1 79 0 14 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_03_10_ok : set1_03_10 = true := by decide +kernel

private def set1_03_11 : Bool :=
  ((NextSparse.one [183,186,188,189] 1 fast_matrixRows1 72 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186,189] 1 fast_matrixRows1 72 11 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [183,186,189] 1 fast_matrixRows1 72 11 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186,188,189,192,195] 1 fast_matrixRows1 74 66 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_03_11_ok : set1_03_11 = true := by decide +kernel

private def set1_03_12 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 74 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 74 105 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 75 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 75 3 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_03_12_ok : set1_03_12 = true := by decide +kernel

private def set1_03_13 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 74 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 74 105 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 74 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 74 112 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_03_13_ok : set1_03_13 = true := by decide +kernel

private def set1_03_14 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 75 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 75 3 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 75 11 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195] 1 fast_matrixRows1 75 11 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_03_14_ok : set1_03_14 = true := by decide +kernel

private def set1_03_15 : Bool :=
  ((NextSparse.one [186,189] 1 fast_matrixRows1 74 23 4 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189,191,192] 1 fast_matrixRows1 74 23 7 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [183,185,186,188,189,192,195,198] 1 fast_matrixRows1 74 27 7 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210] 1 fast_matrixRows1 80 112 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_03_15_ok : set1_03_15 = true := by decide +kernel

private def set1_03_16 : Bool :=
  ((NextSparse.one [183,186,188,189,191,192,195] 1 fast_matrixRows1 74 18 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,189,191,192,194,195,198] 1 fast_matrixRows1 75 18 128 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [183,189,191,192,194,195,198] 1 fast_matrixRows1 75 18 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186,188,189,191,192] 1 fast_matrixRows1 74 18 121 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_03_16_ok : set1_03_16 = true := by decide +kernel

private def set1_03_17 : Bool :=
  ((NextSparse.one [186,188,189,191,192,195,198] 1 fast_matrixRows1 75 18 7 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195] 1 fast_matrixRows1 75 19 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [189,191,192,195,198,201] 1 fast_matrixRows1 75 19 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195] 1 fast_matrixRows1 75 19 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_03_17_ok : set1_03_17 = true := by decide +kernel

private def set1_03_18 : Bool :=
  ((NextSparse.one [180,183,184,185,186,188,189,192] 1 fast_matrixRows1 72 11 106 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186,188,189,192] 1 fast_matrixRows1 72 11 109 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [186,189,192,195,198] 1 fast_matrixRows1 75 28 106 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189,192,195,198] 1 fast_matrixRows1 75 28 109 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_03_18_ok : set1_03_18 = true := by decide +kernel

private def set1_03_19 : Bool :=
  ((NextSparse.one [204] 1 fast_matrixRows1 80 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 80 3 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [183,186,188] 1 fast_matrixRows1 71 4 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186] 1 fast_matrixRows1 71 7 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_03_19_ok : set1_03_19 = true := by decide +kernel

private def set1_03_20 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 75 30 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 75 105 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 75 32 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [188] 1 fast_matrixRows1 75 49 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_03_20_ok : set1_03_20 = true := by decide +kernel

private def set1_03_21 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 75 67 23 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,185,186,188,189,191] 1 fast_matrixRows1 75 67 27 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 69 121 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,195,198] 1 fast_matrixRows1 76 26 27 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_03_21_ok : set1_03_21 = true := by decide +kernel

private def set1_03_22 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 75 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 75 105 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [189,192,195,198,200,201,202,204,205,206,207,208,209,210,211,212,215] 1 fast_matrixRows1 79 1 16 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195,198,201,204,205,206,207,208,209,210,211] 1 fast_matrixRows1 79 1 17 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_03_22_ok : set1_03_22 = true := by decide +kernel

private def set1_03_23 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 75 87 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [191] 1 fast_matrixRows1 75 67 20 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 75 87 20 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 75 87 30 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_03_23_ok : set1_03_23 = true := by decide +kernel

private theorem join1_03 : ((((set1_03_00 &&
    (set1_03_01 &&
    set1_03_02)) &&
    (set1_03_03 &&
    (set1_03_04 &&
    set1_03_05))) &&
    ((set1_03_06 &&
    (set1_03_07 &&
    set1_03_08)) &&
    (set1_03_09 &&
    (set1_03_10 &&
    set1_03_11)))) &&
    (((set1_03_12 &&
    (set1_03_13 &&
    set1_03_14)) &&
    (set1_03_15 &&
    (set1_03_16 &&
    set1_03_17))) &&
    ((set1_03_18 &&
    (set1_03_19 &&
    set1_03_20)) &&
    (set1_03_21 &&
    (set1_03_22 &&
    set1_03_23))))) = true := by
  simp only [set1_03_00_ok, set1_03_01_ok, set1_03_02_ok, set1_03_03_ok, set1_03_04_ok, set1_03_05_ok, set1_03_06_ok, set1_03_07_ok, set1_03_08_ok, set1_03_09_ok, set1_03_10_ok, set1_03_11_ok, set1_03_12_ok, set1_03_13_ok, set1_03_14_ok, set1_03_15_ok, set1_03_16_ok, set1_03_17_ok, set1_03_18_ok, set1_03_19_ok, set1_03_20_ok, set1_03_21_ok, set1_03_22_ok, set1_03_23_ok, Bool.and_true]

theorem verified1_03 : sliceCheck 1 matrixRows1 group1_03 = true := by
  rw [← quickCheck_eq]
  have h := join1_03
  simp only [set1_03_00, set1_03_01, set1_03_02, set1_03_03, set1_03_04, set1_03_05, set1_03_06, set1_03_07, set1_03_08, set1_03_09, set1_03_10, set1_03_11, set1_03_12, set1_03_13, set1_03_14, set1_03_15, set1_03_16, set1_03_17, set1_03_18, set1_03_19, set1_03_20, set1_03_21, set1_03_22, set1_03_23, fast_matrixRows1_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows1 matrix1_well
  rw [matrix1_rows] at table0
  simp only [quickCheck, group1_03, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.one_imp [180,183,185,186,189,192] 1 (fromRows matrixRows1) (by decide) table0 72 19 106 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextSparse.one_imp [183,186,189] 1 (fromRows matrixRows1) (by decide) table0 72 19 109 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextSparse.one_imp [180,183,185,186,189,192] 1 (fromRows matrixRows1) (by decide) table0 73 66 106 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.one_imp [186,189,192] 1 (fromRows matrixRows1) (by decide) table0 73 66 109 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextSparse.one_imp [180,183,185,186,189,192,195,198] 1 (fromRows matrixRows1) (by decide) table0 73 26 125 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.one_imp [180,183,185,186,189,192] 1 (fromRows matrixRows1) (by decide) table0 73 26 129 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextSparse.one_imp [183,185,186,189,192] 1 (fromRows matrixRows1) (by decide) table0 73 26 136 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextSparse.one_imp [180,183,186,189,190,192,193,194,195,197,198,199,200,201,203,204,205,206,207,208,209,210,211,212,213,214,215,216] 1 (fromRows matrixRows1) (by decide) table0 80 2 136 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextSparse.one_imp [186,189,191,192] 1 (fromRows matrixRows1) (by decide) table0 74 19 12 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextSparse.one_imp [189,192] 1 (fromRows matrixRows1) (by decide) table0 74 19 15 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextSparse.one_imp [189,192] 1 (fromRows matrixRows1) (by decide) table0 74 19 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 29 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 73 3 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 73 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 74 11 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextSparse.one_imp [189,192] 1 (fromRows matrixRows1) (by decide) table0 74 11 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 73 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 73 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 74 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 74 3 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 73 105 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 73 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 73 113 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 73 120 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 74 3 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 74 3 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 74 112 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 74 112 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextSparse.one_imp [183,186,188,189,191,192] 1 (fromRows matrixRows1) (by decide) table0 74 18 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextSparse.one_imp [183,186,189,191,192] 1 (fromRows matrixRows1) (by decide) table0 74 18 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextSparse.one_imp [192,198] 1 (fromRows matrixRows1) (by decide) table0 75 31 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.one_imp [192] 1 (fromRows matrixRows1) (by decide) table0 75 31 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.one_imp [189] 1 (fromRows matrixRows1) (by decide) table0 72 112 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 11 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 11 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 11 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 74 21 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 74 22 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 74 11 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.one_imp [189,192,195] 1 (fromRows matrixRows1) (by decide) table0 74 11 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.one_imp [188,189,192] 1 (fromRows matrixRows1) (by decide) table0 74 26 13 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.one_imp [180,182,183,184,185,186,188,189,192,195,198,201] 1 (fromRows matrixRows1) (by decide) table0 74 26 14 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.one_imp [189,192,193,195,198,199,200,201,202,203,204,205,206,207,208,209,210,211,212,213,215] 1 (fromRows matrixRows1) (by decide) table0 79 0 13 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [189,192,195,198,200,201,203,204,205,206,207,208,209,210,211] 1 (fromRows matrixRows1) (by decide) table0 79 0 14 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.one_imp [183,186,188,189] 1 (fromRows matrixRows1) (by decide) table0 72 11 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextSparse.one_imp [183,186,189] 1 (fromRows matrixRows1) (by decide) table0 72 11 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.one_imp [183,186,189] 1 (fromRows matrixRows1) (by decide) table0 72 11 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.one_imp [183,186,188,189,192,195] 1 (fromRows matrixRows1) (by decide) table0 74 66 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 74 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 74 105 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 3 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 74 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 74 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 74 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 74 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextSparse.one_imp [192,195] 1 (fromRows matrixRows1) (by decide) table0 75 11 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.one_imp [186,189] 1 (fromRows matrixRows1) (by decide) table0 74 23 4 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.one_imp [186,189,191,192] 1 (fromRows matrixRows1) (by decide) table0 74 23 7 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.one_imp [183,185,186,188,189,192,195,198] 1 (fromRows matrixRows1) (by decide) table0 74 27 7 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.one_imp [210] 1 (fromRows matrixRows1) (by decide) table0 80 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.one_imp [183,186,188,189,191,192,195] 1 (fromRows matrixRows1) (by decide) table0 74 18 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.one_imp [183,189,191,192,194,195,198] 1 (fromRows matrixRows1) (by decide) table0 75 18 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.one_imp [183,189,191,192,194,195,198] 1 (fromRows matrixRows1) (by decide) table0 75 18 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.one_imp [183,186,188,189,191,192] 1 (fromRows matrixRows1) (by decide) table0 74 18 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.one_imp [186,188,189,191,192,195,198] 1 (fromRows matrixRows1) (by decide) table0 75 18 7 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.one_imp [195] 1 (fromRows matrixRows1) (by decide) table0 75 19 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [189,191,192,195,198,201] 1 (fromRows matrixRows1) (by decide) table0 75 19 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [192,195] 1 (fromRows matrixRows1) (by decide) table0 75 19 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.one_imp [180,183,184,185,186,188,189,192] 1 (fromRows matrixRows1) (by decide) table0 72 11 106 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.one_imp [183,186,188,189,192] 1 (fromRows matrixRows1) (by decide) table0 72 11 109 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextSparse.one_imp [186,189,192,195,198] 1 (fromRows matrixRows1) (by decide) table0 75 28 106 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [186,189,192,195,198] 1 (fromRows matrixRows1) (by decide) table0 75 28 109 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.one_imp [204] 1 (fromRows matrixRows1) (by decide) table0 80 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 80 3 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.one_imp [183,186,188] 1 (fromRows matrixRows1) (by decide) table0 71 4 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.one_imp [183,186] 1 (fromRows matrixRows1) (by decide) table0 71 7 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 30 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 105 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 32 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [188] 1 (fromRows matrixRows1) (by decide) table0 75 49 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 67 23 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextSparse.one_imp [183,185,186,188,189,191] 1 (fromRows matrixRows1) (by decide) table0 75 67 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 69 121 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.one_imp [189,195,198] 1 (fromRows matrixRows1) (by decide) table0 76 26 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 105 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.one_imp [189,192,195,198,200,201,202,204,205,206,207,208,209,210,211,212,215] 1 (fromRows matrixRows1) (by decide) table0 79 1 16 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [192,195,198,201,204,205,206,207,208,209,210,211] 1 (fromRows matrixRows1) (by decide) table0 79 1 17 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 87 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.one_imp [191] 1 (fromRows matrixRows1) (by decide) table0 75 67 20 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 87 20 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 87 30 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified1_03
