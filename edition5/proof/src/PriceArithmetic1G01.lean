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

private def set1_01_00 : Bool :=
  ((NextSparse.one [177,178,180,182] 1 fast_matrixRows1 68 112 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [177] 1 fast_matrixRows1 68 112 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 69 120 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 69 120 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_01_00_ok : set1_01_00 = true := by decide +kernel

private def set1_01_01 : Bool :=
  ((NextSparse.one [180] 1 fast_matrixRows1 69 3 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [174,177,178,179,180,182,183,186,189] 1 fast_matrixRows1 69 3 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [177,180] 1 fast_matrixRows1 69 10 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180] 1 fast_matrixRows1 69 10 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_01_01_ok : set1_01_01 = true := by decide +kernel

private def set1_01_02 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 69 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,183] 1 fast_matrixRows1 69 105 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 70 121 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 71 13 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_01_02_ok : set1_01_02 = true := by decide +kernel

private def set1_01_03 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 69 105 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 69 105 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 69 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195,198,201] 1 fast_matrixRows1 76 18 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_01_03_ok : set1_01_03 = true := by decide +kernel

private def set1_01_04 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 69 113 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 69 113 26 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 69 113 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 69 113 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_01_04_ok : set1_01_04 = true := by decide +kernel

private def set1_01_05 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 69 128 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,182,183,186] 1 fast_matrixRows1 70 3 12 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [180,183,186] 1 fast_matrixRows1 70 3 16 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,182,183,186] 1 fast_matrixRows1 70 3 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_01_05_ok : set1_01_05 = true := by decide +kernel

private def set1_01_06 : Bool :=
  ((NextSparse.one [174,177,180,182,183,184,185,186,189,192] 1 fast_matrixRows1 70 3 17 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183] 1 fast_matrixRows1 70 3 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 70 3 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 70 105 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_01_06_ok : set1_01_06 = true := by decide +kernel

private def set1_01_07 : Bool :=
  ((NextSparse.one [180,182,183,186] 1 fast_matrixRows1 70 4 5 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [174,180,182,183,185,186,189,192] 1 fast_matrixRows1 70 4 8 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 70 8 5 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 70 8 8 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_01_07_ok : set1_01_07 = true := by decide +kernel

private def set1_01_08 : Bool :=
  ((NextSparse.one [180,183,186] 1 fast_matrixRows1 70 4 6 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,182,183,186] 1 fast_matrixRows1 70 4 9 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 70 8 6 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 70 8 9 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_01_08_ok : set1_01_08 = true := by decide +kernel

private def set1_01_09 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 70 9 7 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 70 9 4 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [177,180,183,186] 1 fast_matrixRows1 70 12 4 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [177,178,180,183,186] 1 fast_matrixRows1 70 15 4 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_01_09_ok : set1_01_09 = true := by decide +kernel

private def set1_01_10 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 70 107 109 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 70 107 107 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 70 107 108 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [174,177,180,183,186] 1 fast_matrixRows1 70 27 7 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_01_10_ok : set1_01_10 = true := by decide +kernel

private def set1_01_11 : Bool :=
  ((NextSparse.one [177,180,182,183,186] 1 fast_matrixRows1 70 11 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [174,177,178,180,182,183,186,189,192] 1 fast_matrixRows1 70 11 17 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [177,180,183,186] 1 fast_matrixRows1 70 11 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,185,186] 1 fast_matrixRows1 70 105 5 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_01_11_ok : set1_01_11 = true := by decide +kernel

private def set1_01_12 : Bool :=
  ((NextSparse.one [174,177,178,179,180,183,186,189,192] 1 fast_matrixRows1 70 18 5 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [174,177,178,179,180,183,186] 1 fast_matrixRows1 70 18 6 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [177,180,183,186] 1 fast_matrixRows1 70 18 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [177,180,183,186] 1 fast_matrixRows1 70 18 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_01_12_ok : set1_01_12 = true := by decide +kernel

private def set1_01_13 : Bool :=
  ((NextSparse.one [174,177,180,183,186,189,192] 1 fast_matrixRows1 70 19 8 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [174,177,180,183,186] 1 fast_matrixRows1 70 19 9 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [174,177,180,183,186] 1 fast_matrixRows1 70 19 17 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [174,177,180,183,186,189] 1 fast_matrixRows1 70 26 17 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_01_13_ok : set1_01_13 = true := by decide +kernel

private def set1_01_14 : Bool :=
  ((NextSparse.one [180,183,186] 1 fast_matrixRows1 70 15 8 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,183,186] 1 fast_matrixRows1 70 15 9 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [180,183,186] 1 fast_matrixRows1 70 66 8 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [177,183,186] 1 fast_matrixRows1 70 66 9 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_01_14_ok : set1_01_14 = true := by decide +kernel

private def set1_01_15 : Bool :=
  ((NextSparse.one [183,185,186] 1 fast_matrixRows1 70 105 6 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,185] 1 fast_matrixRows1 70 105 8 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [183,185,186] 1 fast_matrixRows1 70 105 9 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183] 1 fast_matrixRows1 70 105 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_01_15_ok : set1_01_15 = true := by decide +kernel

private def set1_01_16 : Bool :=
  ((NextSparse.one [174,177,178,180,182,183,186,189,192] 1 fast_matrixRows1 70 12 7 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 71 8 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 71 9 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [177,180,182,183,185,186,189,192,195] 1 fast_matrixRows1 71 11 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_01_16_ok : set1_01_16 = true := by decide +kernel

private def set1_01_17 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 70 108 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [174,177,178,180,182,183,186] 1 fast_matrixRows1 70 10 16 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [177,178,180,182,183] 1 fast_matrixRows1 70 10 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,182] 1 fast_matrixRows1 70 10 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_01_17_ok : set1_01_17 = true := by decide +kernel

private def set1_01_18 : Bool :=
  ((NextSparse.one [177,180,182,183,184,185,186,188,189,192] 1 fast_matrixRows1 70 113 8 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,183,184,185,186,188,189] 1 fast_matrixRows1 70 113 9 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 70 113 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 70 113 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_01_18_ok : set1_01_18 = true := by decide +kernel

private def set1_01_19 : Bool :=
  ((NextSparse.one [188] 1 fast_matrixRows1 70 114 5 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [188] 1 fast_matrixRows1 70 114 6 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [183,188] 1 fast_matrixRows1 70 117 5 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [188] 1 fast_matrixRows1 70 117 6 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_01_19_ok : set1_01_19 = true := by decide +kernel

private def set1_01_20 : Bool :=
  ((NextSparse.one [180] 1 fast_matrixRows1 69 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180] 1 fast_matrixRows1 69 112 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [180,183,186,189] 1 fast_matrixRows1 71 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,183,186,189] 1 fast_matrixRows1 71 3 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_01_20_ok : set1_01_20 = true := by decide +kernel

private def set1_01_21 : Bool :=
  ((NextSparse.one [183] 1 fast_matrixRows1 70 121 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 70 121 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [180,183,184,185,188] 1 fast_matrixRows1 70 128 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 70 128 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_01_21_ok : set1_01_21 = true := by decide +kernel

private def set1_01_22 : Bool :=
  ((NextSparse.one [183,185] 1 fast_matrixRows1 70 109 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186,188] 1 fast_matrixRows1 70 112 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 71 5 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [184] 1 fast_matrixRows1 70 112 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_01_22_ok : set1_01_22 = true := by decide +kernel

private def set1_01_23 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 71 6 107 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 71 6 108 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 71 6 109 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 71 30 108 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_01_23_ok : set1_01_23 = true := by decide +kernel

private theorem join1_01 : ((((set1_01_00 &&
    (set1_01_01 &&
    set1_01_02)) &&
    (set1_01_03 &&
    (set1_01_04 &&
    set1_01_05))) &&
    ((set1_01_06 &&
    (set1_01_07 &&
    set1_01_08)) &&
    (set1_01_09 &&
    (set1_01_10 &&
    set1_01_11)))) &&
    (((set1_01_12 &&
    (set1_01_13 &&
    set1_01_14)) &&
    (set1_01_15 &&
    (set1_01_16 &&
    set1_01_17))) &&
    ((set1_01_18 &&
    (set1_01_19 &&
    set1_01_20)) &&
    (set1_01_21 &&
    (set1_01_22 &&
    set1_01_23))))) = true := by
  simp only [set1_01_00_ok, set1_01_01_ok, set1_01_02_ok, set1_01_03_ok, set1_01_04_ok, set1_01_05_ok, set1_01_06_ok, set1_01_07_ok, set1_01_08_ok, set1_01_09_ok, set1_01_10_ok, set1_01_11_ok, set1_01_12_ok, set1_01_13_ok, set1_01_14_ok, set1_01_15_ok, set1_01_16_ok, set1_01_17_ok, set1_01_18_ok, set1_01_19_ok, set1_01_20_ok, set1_01_21_ok, set1_01_22_ok, set1_01_23_ok, Bool.and_true]

theorem verified1_01 : sliceCheck 1 matrixRows1 group1_01 = true := by
  rw [← quickCheck_eq]
  have h := join1_01
  simp only [set1_01_00, set1_01_01, set1_01_02, set1_01_03, set1_01_04, set1_01_05, set1_01_06, set1_01_07, set1_01_08, set1_01_09, set1_01_10, set1_01_11, set1_01_12, set1_01_13, set1_01_14, set1_01_15, set1_01_16, set1_01_17, set1_01_18, set1_01_19, set1_01_20, set1_01_21, set1_01_22, set1_01_23, fast_matrixRows1_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows1 matrix1_well
  rw [matrix1_rows] at table0
  simp only [quickCheck, group1_01, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.one_imp [177,178,180,182] 1 (fromRows matrixRows1) (by decide) table0 68 112 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextSparse.one_imp [177] 1 (fromRows matrixRows1) (by decide) table0 68 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 69 120 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 69 120 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextSparse.one_imp [180] 1 (fromRows matrixRows1) (by decide) table0 69 3 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.one_imp [174,177,178,179,180,182,183,186,189] 1 (fromRows matrixRows1) (by decide) table0 69 3 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextSparse.one_imp [177,180] 1 (fromRows matrixRows1) (by decide) table0 69 10 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextSparse.one_imp [180] 1 (fromRows matrixRows1) (by decide) table0 69 10 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 69 105 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextSparse.one_imp [180,183] 1 (fromRows matrixRows1) (by decide) table0 69 105 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 70 121 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 13 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 69 105 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 69 105 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 69 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextSparse.one_imp [192,195,198,201] 1 (fromRows matrixRows1) (by decide) table0 76 18 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 69 113 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 69 113 26 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 69 113 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 69 113 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 69 128 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextSparse.one_imp [180,182,183,186] 1 (fromRows matrixRows1) (by decide) table0 70 3 12 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextSparse.one_imp [180,183,186] 1 (fromRows matrixRows1) (by decide) table0 70 3 16 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextSparse.one_imp [180,182,183,186] 1 (fromRows matrixRows1) (by decide) table0 70 3 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextSparse.one_imp [174,177,180,182,183,184,185,186,189,192] 1 (fromRows matrixRows1) (by decide) table0 70 3 17 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextSparse.one_imp [183] 1 (fromRows matrixRows1) (by decide) table0 70 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 70 3 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 70 105 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextSparse.one_imp [180,182,183,186] 1 (fromRows matrixRows1) (by decide) table0 70 4 5 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextSparse.one_imp [174,180,182,183,185,186,189,192] 1 (fromRows matrixRows1) (by decide) table0 70 4 8 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 70 8 5 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 70 8 8 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.one_imp [180,183,186] 1 (fromRows matrixRows1) (by decide) table0 70 4 6 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.one_imp [180,182,183,186] 1 (fromRows matrixRows1) (by decide) table0 70 4 9 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 70 8 6 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 70 8 9 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 70 9 7 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 70 9 4 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.one_imp [177,180,183,186] 1 (fromRows matrixRows1) (by decide) table0 70 12 4 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.one_imp [177,178,180,183,186] 1 (fromRows matrixRows1) (by decide) table0 70 15 4 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 70 107 109 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 70 107 107 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 70 107 108 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [174,177,180,183,186] 1 (fromRows matrixRows1) (by decide) table0 70 27 7 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.one_imp [177,180,182,183,186] 1 (fromRows matrixRows1) (by decide) table0 70 11 12 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextSparse.one_imp [174,177,178,180,182,183,186,189,192] 1 (fromRows matrixRows1) (by decide) table0 70 11 17 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.one_imp [177,180,183,186] 1 (fromRows matrixRows1) (by decide) table0 70 11 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.one_imp [183,185,186] 1 (fromRows matrixRows1) (by decide) table0 70 105 5 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.one_imp [174,177,178,179,180,183,186,189,192] 1 (fromRows matrixRows1) (by decide) table0 70 18 5 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.one_imp [174,177,178,179,180,183,186] 1 (fromRows matrixRows1) (by decide) table0 70 18 6 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.one_imp [177,180,183,186] 1 (fromRows matrixRows1) (by decide) table0 70 18 12 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.one_imp [177,180,183,186] 1 (fromRows matrixRows1) (by decide) table0 70 18 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.one_imp [174,177,180,183,186,189,192] 1 (fromRows matrixRows1) (by decide) table0 70 19 8 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.one_imp [174,177,180,183,186] 1 (fromRows matrixRows1) (by decide) table0 70 19 9 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.one_imp [174,177,180,183,186] 1 (fromRows matrixRows1) (by decide) table0 70 19 17 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.one_imp [174,177,180,183,186,189] 1 (fromRows matrixRows1) (by decide) table0 70 26 17 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextSparse.one_imp [180,183,186] 1 (fromRows matrixRows1) (by decide) table0 70 15 8 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextSparse.one_imp [180,183,186] 1 (fromRows matrixRows1) (by decide) table0 70 15 9 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextSparse.one_imp [180,183,186] 1 (fromRows matrixRows1) (by decide) table0 70 66 8 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextSparse.one_imp [177,183,186] 1 (fromRows matrixRows1) (by decide) table0 70 66 9 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.one_imp [183,185,186] 1 (fromRows matrixRows1) (by decide) table0 70 105 6 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.one_imp [183,185] 1 (fromRows matrixRows1) (by decide) table0 70 105 8 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.one_imp [183,185,186] 1 (fromRows matrixRows1) (by decide) table0 70 105 9 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.one_imp [183] 1 (fromRows matrixRows1) (by decide) table0 70 105 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.one_imp [174,177,178,180,182,183,186,189,192] 1 (fromRows matrixRows1) (by decide) table0 70 12 7 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 8 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 9 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.one_imp [177,180,182,183,185,186,189,192,195] 1 (fromRows matrixRows1) (by decide) table0 71 11 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 70 108 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.one_imp [174,177,178,180,182,183,186] 1 (fromRows matrixRows1) (by decide) table0 70 10 16 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [177,178,180,182,183] 1 (fromRows matrixRows1) (by decide) table0 70 10 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [180,182] 1 (fromRows matrixRows1) (by decide) table0 70 10 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.one_imp [177,180,182,183,184,185,186,188,189,192] 1 (fromRows matrixRows1) (by decide) table0 70 113 8 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.one_imp [180,183,184,185,186,188,189] 1 (fromRows matrixRows1) (by decide) table0 70 113 9 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 70 113 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 70 113 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.one_imp [188] 1 (fromRows matrixRows1) (by decide) table0 70 114 5 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.one_imp [188] 1 (fromRows matrixRows1) (by decide) table0 70 114 6 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.one_imp [183,188] 1 (fromRows matrixRows1) (by decide) table0 70 117 5 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.one_imp [188] 1 (fromRows matrixRows1) (by decide) table0 70 117 6 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextSparse.one_imp [180] 1 (fromRows matrixRows1) (by decide) table0 69 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.one_imp [180] 1 (fromRows matrixRows1) (by decide) table0 69 112 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.one_imp [180,183,186,189] 1 (fromRows matrixRows1) (by decide) table0 71 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [180,183,186,189] 1 (fromRows matrixRows1) (by decide) table0 71 3 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.one_imp [183] 1 (fromRows matrixRows1) (by decide) table0 70 121 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 70 121 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.one_imp [180,183,184,185,188] 1 (fromRows matrixRows1) (by decide) table0 70 128 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 70 128 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextSparse.one_imp [183,185] 1 (fromRows matrixRows1) (by decide) table0 70 109 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextSparse.one_imp [183,186,188] 1 (fromRows matrixRows1) (by decide) table0 70 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 5 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [184] 1 (fromRows matrixRows1) (by decide) table0 70 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 6 107 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 6 108 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 6 109 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 71 30 108 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified1_01
