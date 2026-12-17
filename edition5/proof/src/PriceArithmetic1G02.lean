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

private def set1_02_00 : Bool :=
  ((NextSparse.one [183,186,188,189] 1 fast_matrixRows1 71 4 114 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186] 1 fast_matrixRows1 71 4 117 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [183,186,189,192,195,198] 1 fast_matrixRows1 75 66 114 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186,189,191,192,195,198] 1 fast_matrixRows1 75 66 117 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_02_00_ok : set1_02_00 = true := by decide +kernel

private def set1_02_01 : Bool :=
  ((NextSparse.one [180,182,183,184,185,186,188,189,192] 1 fast_matrixRows1 71 7 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [177,180,182,183,185,186,189,192,195] 1 fast_matrixRows1 71 11 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [180,183,185,186,189] 1 fast_matrixRows1 71 11 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,183,186] 1 fast_matrixRows1 71 11 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_02_01_ok : set1_02_01 = true := by decide +kernel

private def set1_02_02 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 71 13 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 71 14 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 71 14 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [174,177,180,182,183,184,185,186,189,192] 1 fast_matrixRows1 71 15 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_02_02_ok : set1_02_02 = true := by decide +kernel

private def set1_02_03 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 71 16 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 71 30 5 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 71 30 6 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 71 30 8 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_02_03_ok : set1_02_03 = true := by decide +kernel

private def set1_02_04 : Bool :=
  ((NextSparse.one [177,178,180,182,183,186,189] 1 fast_matrixRows1 71 18 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [177,178,180,182,183,186,189] 1 fast_matrixRows1 71 18 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [177,180,182,183,186] 1 fast_matrixRows1 71 18 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,183,186] 1 fast_matrixRows1 71 18 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_02_04_ok : set1_02_04 = true := by decide +kernel

private def set1_02_05 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 71 21 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [177,180,182,183,186,189] 1 fast_matrixRows1 71 20 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [180,183,186] 1 fast_matrixRows1 71 23 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,183,186] 1 fast_matrixRows1 71 23 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_02_05_ok : set1_02_05 = true := by decide +kernel

private def set1_02_06 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 71 22 4 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 71 22 8 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 71 22 9 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186,188,189,192] 1 fast_matrixRows1 74 27 4 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_02_06_ok : set1_02_06 = true := by decide +kernel

private def set1_02_07 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 71 29 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 71 17 106 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 71 17 109 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 71 29 106 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_02_07_ok : set1_02_07 = true := by decide +kernel

private def set1_02_08 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 71 30 9 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 71 30 107 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 71 49 9 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 71 49 106 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_02_08_ok : set1_02_08 = true := by decide +kernel

private def set1_02_09 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 70 128 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 71 49 5 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 71 49 6 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 71 49 8 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_02_09_ok : set1_02_09 = true := by decide +kernel

private def set1_02_10 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 71 32 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 71 32 106 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [180,183,186,189] 1 fast_matrixRows1 71 66 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,183,186,189] 1 fast_matrixRows1 71 66 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_02_10_ok : set1_02_10 = true := by decide +kernel

private def set1_02_11 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 71 105 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 71 105 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 72 3 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 72 3 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_02_11_ok : set1_02_11 = true := by decide +kernel

private def set1_02_12 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 71 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 71 112 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 71 112 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186,188,189,191] 1 fast_matrixRows1 72 3 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_02_12_ok : set1_02_12 = true := by decide +kernel

private def set1_02_13 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 71 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,192] 1 fast_matrixRows1 73 27 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 73 67 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189,192,195,198,201] 1 fast_matrixRows1 75 28 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_02_13_ok : set1_02_13 = true := by decide +kernel

private def set1_02_14 : Bool :=
  ((NextSparse.one [180,183,186,189] 1 fast_matrixRows1 71 27 109 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186,188,189,192] 1 fast_matrixRows1 73 19 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [183,186,188,189,192] 1 fast_matrixRows1 73 19 129 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,183,184,185,186,188,189,192,195,198,201] 1 fast_matrixRows1 73 19 136 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_02_14_ok : set1_02_14 = true := by decide +kernel

private def set1_02_15 : Bool :=
  ((NextSparse.one [183,186,189] 1 fast_matrixRows1 72 15 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,182,183,184,185,186,188,189,192,198] 1 fast_matrixRows1 72 15 128 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [186,189,192] 1 fast_matrixRows1 73 11 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189,191,192] 1 fast_matrixRows1 73 11 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_02_15_ok : set1_02_15 = true := by decide +kernel

private def set1_02_16 : Bool :=
  ((NextSparse.one [183,186,189] 1 fast_matrixRows1 72 12 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [177,180,182,183,185,186,189,192] 1 fast_matrixRows1 72 18 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [180,182,183,185,186,189] 1 fast_matrixRows1 72 18 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,182,183,185,186,189] 1 fast_matrixRows1 72 18 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_02_16_ok : set1_02_16 = true := by decide +kernel

private def set1_02_17 : Bool :=
  ((NextSparse.one [180,182,183,186,189] 1 fast_matrixRows1 72 26 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,183,186,189,192] 1 fast_matrixRows1 72 26 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [183,186,188,189,190,191,192] 1 fast_matrixRows1 72 112 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,191] 1 fast_matrixRows1 72 112 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_02_17_ok : set1_02_17 = true := by decide +kernel

private def set1_02_18 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 72 113 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 72 113 120 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 72 105 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189] 1 fast_matrixRows1 72 105 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_02_18_ok : set1_02_18 = true := by decide +kernel

private def set1_02_19 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 72 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,183,184,185,186,188,189,192,198] 1 fast_matrixRows1 72 11 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 72 105 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 72 105 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_02_19_ok : set1_02_19 = true := by decide +kernel

private def set1_02_20 : Bool :=
  ((NextSparse.one [183,189] 1 fast_matrixRows1 72 120 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 73 3 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 73 86 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 73 105 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_02_20_ok : set1_02_20 = true := by decide +kernel

private def set1_02_21 : Bool :=
  ((NextSparse.one [186] 1 fast_matrixRows1 73 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 73 11 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [183,186,189,192] 1 fast_matrixRows1 73 19 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186,188,189,192] 1 fast_matrixRows1 73 19 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_02_21_ok : set1_02_21 = true := by decide +kernel

private def set1_02_22 : Bool :=
  ((NextSparse.one [186,189,192] 1 fast_matrixRows1 73 11 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189,192] 1 fast_matrixRows1 73 11 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [183,186,188,189,192] 1 fast_matrixRows1 73 19 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186,188,189,192] 1 fast_matrixRows1 73 19 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_02_22_ok : set1_02_22 = true := by decide +kernel

private def set1_02_23 : Bool :=
  ((NextSparse.one [180,182,183,185,186,189,192] 1 fast_matrixRows1 72 19 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,185,186,189,192] 1 fast_matrixRows1 73 26 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [180,183,185,186,189,192] 1 fast_matrixRows1 73 26 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,182,183,185,186,189,192,195,198] 1 fast_matrixRows1 73 26 122 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_02_23_ok : set1_02_23 = true := by decide +kernel

private theorem join1_02 : ((((set1_02_00 &&
    (set1_02_01 &&
    set1_02_02)) &&
    (set1_02_03 &&
    (set1_02_04 &&
    set1_02_05))) &&
    ((set1_02_06 &&
    (set1_02_07 &&
    set1_02_08)) &&
    (set1_02_09 &&
    (set1_02_10 &&
    set1_02_11)))) &&
    (((set1_02_12 &&
    (set1_02_13 &&
    set1_02_14)) &&
    (set1_02_15 &&
    (set1_02_16 &&
    set1_02_17))) &&
    ((set1_02_18 &&
    (set1_02_19 &&
    set1_02_20)) &&
    (set1_02_21 &&
    (set1_02_22 &&
    set1_02_23))))) = true := by
  simp only [set1_02_00_ok, set1_02_01_ok, set1_02_02_ok, set1_02_03_ok, set1_02_04_ok, set1_02_05_ok, set1_02_06_ok, set1_02_07_ok, set1_02_08_ok, set1_02_09_ok, set1_02_10_ok, set1_02_11_ok, set1_02_12_ok, set1_02_13_ok, set1_02_14_ok, set1_02_15_ok, set1_02_16_ok, set1_02_17_ok, set1_02_18_ok, set1_02_19_ok, set1_02_20_ok, set1_02_21_ok, set1_02_22_ok, set1_02_23_ok, Bool.and_true]

theorem verified1_02 : sliceCheck 1 matrixRows1 group1_02 = true := by
  rw [← quickCheck_eq]
  have h := join1_02
  simp only [set1_02_00, set1_02_01, set1_02_02, set1_02_03, set1_02_04, set1_02_05, set1_02_06, set1_02_07, set1_02_08, set1_02_09, set1_02_10, set1_02_11, set1_02_12, set1_02_13, set1_02_14, set1_02_15, set1_02_16, set1_02_17, set1_02_18, set1_02_19, set1_02_20, set1_02_21, set1_02_22, set1_02_23, fast_matrixRows1_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows1 matrix1_well
  rw [matrix1_rows] at table0
  simp only [quickCheck, group1_02, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.one_imp [183,186,188,189] 1 (fromRows matrixRows1) (by decide) table0 71 4 114 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextSparse.one_imp [183,186] 1 (fromRows matrixRows1) (by decide) table0 71 4 117 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextSparse.one_imp [183,186,189,192,195,198] 1 (fromRows matrixRows1) (by decide) table0 75 66 114 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.one_imp [183,186,189,191,192,195,198] 1 (fromRows matrixRows1) (by decide) table0 75 66 117 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextSparse.one_imp [180,182,183,184,185,186,188,189,192] 1 (fromRows matrixRows1) (by decide) table0 71 7 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.one_imp [177,180,182,183,185,186,189,192,195] 1 (fromRows matrixRows1) (by decide) table0 71 11 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextSparse.one_imp [180,183,185,186,189] 1 (fromRows matrixRows1) (by decide) table0 71 11 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextSparse.one_imp [180,183,186] 1 (fromRows matrixRows1) (by decide) table0 71 11 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 13 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 14 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 14 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextSparse.one_imp [174,177,180,182,183,184,185,186,189,192] 1 (fromRows matrixRows1) (by decide) table0 71 15 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 16 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 30 5 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 30 6 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 30 8 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextSparse.one_imp [177,178,180,182,183,186,189] 1 (fromRows matrixRows1) (by decide) table0 71 18 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextSparse.one_imp [177,178,180,182,183,186,189] 1 (fromRows matrixRows1) (by decide) table0 71 18 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextSparse.one_imp [177,180,182,183,186] 1 (fromRows matrixRows1) (by decide) table0 71 18 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextSparse.one_imp [180,183,186] 1 (fromRows matrixRows1) (by decide) table0 71 18 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 21 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextSparse.one_imp [177,180,182,183,186,189] 1 (fromRows matrixRows1) (by decide) table0 71 20 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextSparse.one_imp [180,183,186] 1 (fromRows matrixRows1) (by decide) table0 71 23 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextSparse.one_imp [180,183,186] 1 (fromRows matrixRows1) (by decide) table0 71 23 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 22 4 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 22 8 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 22 9 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.one_imp [183,186,188,189,192] 1 (fromRows matrixRows1) (by decide) table0 74 27 4 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 29 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 17 106 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 17 109 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 29 106 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 30 9 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 30 107 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 49 9 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 49 106 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 70 128 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 49 5 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 49 6 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 49 8 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 32 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 32 106 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.one_imp [180,183,186,189] 1 (fromRows matrixRows1) (by decide) table0 71 66 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [180,183,186,189] 1 (fromRows matrixRows1) (by decide) table0 71 66 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 105 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 72 3 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 72 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 112 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.one_imp [183,186,188,189,191] 1 (fromRows matrixRows1) (by decide) table0 72 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.one_imp [186,192] 1 (fromRows matrixRows1) (by decide) table0 73 27 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 73 67 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.one_imp [186,189,192,195,198,201] 1 (fromRows matrixRows1) (by decide) table0 75 28 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextSparse.one_imp [180,183,186,189] 1 (fromRows matrixRows1) (by decide) table0 71 27 109 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextSparse.one_imp [183,186,188,189,192] 1 (fromRows matrixRows1) (by decide) table0 73 19 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextSparse.one_imp [183,186,188,189,192] 1 (fromRows matrixRows1) (by decide) table0 73 19 129 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextSparse.one_imp [180,183,184,185,186,188,189,192,195,198,201] 1 (fromRows matrixRows1) (by decide) table0 73 19 136 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.one_imp [183,186,189] 1 (fromRows matrixRows1) (by decide) table0 72 15 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.one_imp [180,182,183,184,185,186,188,189,192,198] 1 (fromRows matrixRows1) (by decide) table0 72 15 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.one_imp [186,189,192] 1 (fromRows matrixRows1) (by decide) table0 73 11 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.one_imp [186,189,191,192] 1 (fromRows matrixRows1) (by decide) table0 73 11 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.one_imp [183,186,189] 1 (fromRows matrixRows1) (by decide) table0 72 12 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.one_imp [177,180,182,183,185,186,189,192] 1 (fromRows matrixRows1) (by decide) table0 72 18 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.one_imp [180,182,183,185,186,189] 1 (fromRows matrixRows1) (by decide) table0 72 18 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.one_imp [180,182,183,185,186,189] 1 (fromRows matrixRows1) (by decide) table0 72 18 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.one_imp [180,182,183,186,189] 1 (fromRows matrixRows1) (by decide) table0 72 26 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.one_imp [180,183,186,189,192] 1 (fromRows matrixRows1) (by decide) table0 72 26 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [183,186,188,189,190,191,192] 1 (fromRows matrixRows1) (by decide) table0 72 112 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [189,191] 1 (fromRows matrixRows1) (by decide) table0 72 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 72 113 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 72 113 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 72 105 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [189] 1 (fromRows matrixRows1) (by decide) table0 72 105 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 72 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.one_imp [180,183,184,185,186,188,189,192,198] 1 (fromRows matrixRows1) (by decide) table0 72 11 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 72 105 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 72 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextSparse.one_imp [183,189] 1 (fromRows matrixRows1) (by decide) table0 72 120 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 73 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 73 86 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 73 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.one_imp [186] 1 (fromRows matrixRows1) (by decide) table0 73 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 73 11 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.one_imp [183,186,189,192] 1 (fromRows matrixRows1) (by decide) table0 73 19 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.one_imp [183,186,188,189,192] 1 (fromRows matrixRows1) (by decide) table0 73 19 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextSparse.one_imp [186,189,192] 1 (fromRows matrixRows1) (by decide) table0 73 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextSparse.one_imp [186,189,192] 1 (fromRows matrixRows1) (by decide) table0 73 11 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.one_imp [183,186,188,189,192] 1 (fromRows matrixRows1) (by decide) table0 73 19 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [183,186,188,189,192] 1 (fromRows matrixRows1) (by decide) table0 73 19 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.one_imp [180,182,183,185,186,189,192] 1 (fromRows matrixRows1) (by decide) table0 72 19 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.one_imp [183,185,186,189,192] 1 (fromRows matrixRows1) (by decide) table0 73 26 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.one_imp [180,183,185,186,189,192] 1 (fromRows matrixRows1) (by decide) table0 73 26 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.one_imp [180,182,183,185,186,189,192,195,198] 1 (fromRows matrixRows1) (by decide) table0 73 26 122 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified1_02
