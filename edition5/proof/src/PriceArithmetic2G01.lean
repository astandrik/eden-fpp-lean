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

private def set2_01_00 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 67 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 69 3 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 69 10 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189] 2 fast_matrixRows2 72 18 2 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_01_00_ok : set2_01_00 = true := by decide +kernel

private def set2_01_01 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 69 105 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 69 113 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 69 120 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186] 2 fast_matrixRows2 72 11 2 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_01_01_ok : set2_01_01 = true := by decide +kernel

private def set2_01_02 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 71 105 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 71 112 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 71 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 71 112 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_01_02_ok : set2_01_02 = true := by decide +kernel

private def set2_01_03 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 72 105 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 73 3 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 72 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 73 3 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_01_03_ok : set2_01_03 = true := by decide +kernel

private def set2_01_04 : Bool :=
  ((NextSparse.one [186,189,192] 2 fast_matrixRows2 73 19 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,195,197,198] 2 fast_matrixRows2 74 105 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [186] 2 fast_matrixRows2 73 12 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189,192] 2 fast_matrixRows2 73 19 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_01_04_ok : set2_01_04 = true := by decide +kernel

private def set2_01_05 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 73 105 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 73 113 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 73 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 73 112 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_01_05_ok : set2_01_05 = true := by decide +kernel

private def set2_01_06 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 74 113 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 70 3 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [180] 2 fast_matrixRows2 70 3 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,219,222,225,228] 2 fast_matrixRows2 87 0 24 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_01_06_ok : set2_01_06 = true := by decide +kernel

private def set2_01_07 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 74 120 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 128 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [183] 2 fast_matrixRows2 70 105 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 76 105 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_01_07_ok : set2_01_07 = true := by decide +kernel

private def set2_01_08 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 70 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183] 2 fast_matrixRows2 70 112 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [189] 2 fast_matrixRows2 74 19 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189] 2 fast_matrixRows2 74 19 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_01_08_ok : set2_01_08 = true := by decide +kernel

private def set2_01_09 : Bool :=
  ((NextSparse.one [180,183,186] 2 fast_matrixRows2 71 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,186] 2 fast_matrixRows2 71 11 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [183,186] 2 fast_matrixRows2 71 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186] 2 fast_matrixRows2 71 3 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_01_09_ok : set2_01_09 = true := by decide +kernel

private def set2_01_10 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 75 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 75 11 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 75 3 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 76 11 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_01_10_ok : set2_01_10 = true := by decide +kernel

private def set2_01_11 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 75 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 75 112 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 75 105 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,199,201] 2 fast_matrixRows2 75 112 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_01_11_ok : set2_01_11 = true := by decide +kernel

private def set2_01_12 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 76 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 76 11 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 76 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 76 11 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_01_12_ok : set2_01_12 = true := by decide +kernel

private def set2_01_13 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 77 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204] 2 fast_matrixRows2 79 11 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207] 2 fast_matrixRows2 79 18 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 2 fast_matrixRows2 80 11 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_01_13_ok : set2_01_13 = true := by decide +kernel

private def set2_01_14 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 78 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 78 3 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 78 105 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 78 105 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_01_14_ok : set2_01_14 = true := by decide +kernel

private def set2_01_15 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 78 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 79 3 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 78 112 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 79 3 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_01_15_ok : set2_01_15 = true := by decide +kernel

private def set2_01_16 : Bool :=
  ((NextSparse.one [204,207,209,210,211,212,213] 2 fast_matrixRows2 79 120 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,208,209,210,211,212,213,214,215] 2 fast_matrixRows2 80 1 30 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,210,212,213,214] 2 fast_matrixRows2 81 2 30 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 79 120 69 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_01_16_ok : set2_01_16 = true := by decide +kernel

private def set2_01_17 : Bool :=
  ((NextSparse.one [207] 2 fast_matrixRows2 80 113 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207] 2 fast_matrixRows2 80 31 34 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,209,210,213] 2 fast_matrixRows2 81 66 34 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,204,207,210,212,213,215,216] 2 fast_matrixRows2 82 18 34 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_01_17_ok : set2_01_17 = true := by decide +kernel

private def set2_01_18 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 81 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216] 2 fast_matrixRows2 81 112 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 81 105 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216] 2 fast_matrixRows2 81 112 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_01_18_ok : set2_01_18 = true := by decide +kernel

private def set2_01_19 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 82 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213] 2 fast_matrixRows2 83 3 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 82 105 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213] 2 fast_matrixRows2 83 3 19 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_01_19_ok : set2_01_19 = true := by decide +kernel

private def set2_01_20 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 83 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [219,222] 2 fast_matrixRows2 83 112 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 83 105 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216,219,220,222] 2 fast_matrixRows2 83 112 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_01_20_ok : set2_01_20 = true := by decide +kernel

private def set2_01_21 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 84 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 84 112 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 84 112 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 84 112 28 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_01_21_ok : set2_01_21 = true := by decide +kernel

private def set2_01_22 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 92 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 93 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 92 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 93 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_01_22_ok : set2_01_22 = true := by decide +kernel

private def set2_01_23 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 96 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 97 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 96 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 97 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_01_23_ok : set2_01_23 = true := by decide +kernel

private theorem join2_01 : ((((set2_01_00 &&
    (set2_01_01 &&
    set2_01_02)) &&
    (set2_01_03 &&
    (set2_01_04 &&
    set2_01_05))) &&
    ((set2_01_06 &&
    (set2_01_07 &&
    set2_01_08)) &&
    (set2_01_09 &&
    (set2_01_10 &&
    set2_01_11)))) &&
    (((set2_01_12 &&
    (set2_01_13 &&
    set2_01_14)) &&
    (set2_01_15 &&
    (set2_01_16 &&
    set2_01_17))) &&
    ((set2_01_18 &&
    (set2_01_19 &&
    set2_01_20)) &&
    (set2_01_21 &&
    (set2_01_22 &&
    set2_01_23))))) = true := by
  simp only [set2_01_00_ok, set2_01_01_ok, set2_01_02_ok, set2_01_03_ok, set2_01_04_ok, set2_01_05_ok, set2_01_06_ok, set2_01_07_ok, set2_01_08_ok, set2_01_09_ok, set2_01_10_ok, set2_01_11_ok, set2_01_12_ok, set2_01_13_ok, set2_01_14_ok, set2_01_15_ok, set2_01_16_ok, set2_01_17_ok, set2_01_18_ok, set2_01_19_ok, set2_01_20_ok, set2_01_21_ok, set2_01_22_ok, set2_01_23_ok, Bool.and_true]

theorem verified2_01 : sliceCheck 2 matrixRows2 group2_01 = true := by
  rw [← quickCheck_eq]
  have h := join2_01
  simp only [set2_01_00, set2_01_01, set2_01_02, set2_01_03, set2_01_04, set2_01_05, set2_01_06, set2_01_07, set2_01_08, set2_01_09, set2_01_10, set2_01_11, set2_01_12, set2_01_13, set2_01_14, set2_01_15, set2_01_16, set2_01_17, set2_01_18, set2_01_19, set2_01_20, set2_01_21, set2_01_22, set2_01_23, fast_matrixRows2_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows2 matrix2_well
  rw [matrix2_rows] at table0
  simp only [quickCheck, group2_01, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 67 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 69 3 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 69 10 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.one_imp [186,189] 2 (fromRows matrixRows2) (by decide) table0 72 18 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 69 105 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 69 113 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 69 120 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextSparse.one_imp [186] 2 (fromRows matrixRows2) (by decide) table0 72 11 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 71 105 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 71 112 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 71 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 71 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 72 105 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 73 3 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 72 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 73 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextSparse.one_imp [186,189,192] 2 (fromRows matrixRows2) (by decide) table0 73 19 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextSparse.one_imp [189,195,197,198] 2 (fromRows matrixRows2) (by decide) table0 74 105 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextSparse.one_imp [186] 2 (fromRows matrixRows2) (by decide) table0 73 12 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextSparse.one_imp [186,189,192] 2 (fromRows matrixRows2) (by decide) table0 73 19 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 73 105 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 73 113 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 73 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 73 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 74 113 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 70 3 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextSparse.one_imp [180] 2 (fromRows matrixRows2) (by decide) table0 70 3 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.one_imp [207,210,213,216,219,222,225,228] 2 (fromRows matrixRows2) (by decide) table0 87 0 24 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 74 120 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 128 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextSparse.one_imp [183] 2 (fromRows matrixRows2) (by decide) table0 70 105 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 105 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 70 105 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.one_imp [183] 2 (fromRows matrixRows2) (by decide) table0 70 112 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.one_imp [189] 2 (fromRows matrixRows2) (by decide) table0 74 19 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.one_imp [186,189] 2 (fromRows matrixRows2) (by decide) table0 74 19 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextSparse.one_imp [180,183,186] 2 (fromRows matrixRows2) (by decide) table0 71 11 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.one_imp [180,186] 2 (fromRows matrixRows2) (by decide) table0 71 11 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.one_imp [183,186] 2 (fromRows matrixRows2) (by decide) table0 71 3 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.one_imp [186] 2 (fromRows matrixRows2) (by decide) table0 71 3 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 75 3 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 75 11 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 75 3 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 11 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 75 105 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 75 112 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 75 105 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.one_imp [195,198,199,201] 2 (fromRows matrixRows2) (by decide) table0 75 112 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 77 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.one_imp [204] 2 (fromRows matrixRows2) (by decide) table0 79 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.one_imp [198,201,204,207] 2 (fromRows matrixRows2) (by decide) table0 79 18 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.one_imp [207] 2 (fromRows matrixRows2) (by decide) table0 80 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 78 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 78 3 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 78 105 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 78 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 78 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 79 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 78 112 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 79 3 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.one_imp [204,207,209,210,211,212,213] 2 (fromRows matrixRows2) (by decide) table0 79 120 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.one_imp [198,201,204,207,208,209,210,211,212,213,214,215] 2 (fromRows matrixRows2) (by decide) table0 80 1 30 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.one_imp [198,201,204,207,210,212,213,214] 2 (fromRows matrixRows2) (by decide) table0 81 2 30 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 79 120 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.one_imp [207] 2 (fromRows matrixRows2) (by decide) table0 80 113 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.one_imp [198,201,204,207] 2 (fromRows matrixRows2) (by decide) table0 80 31 34 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [198,201,204,207,209,210,213] 2 (fromRows matrixRows2) (by decide) table0 81 66 34 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [198,204,207,210,212,213,215,216] 2 (fromRows matrixRows2) (by decide) table0 82 18 34 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 81 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.one_imp [213,216] 2 (fromRows matrixRows2) (by decide) table0 81 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 81 105 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [210,213,216] 2 (fromRows matrixRows2) (by decide) table0 81 112 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 82 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.one_imp [213] 2 (fromRows matrixRows2) (by decide) table0 83 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 82 105 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.one_imp [213] 2 (fromRows matrixRows2) (by decide) table0 83 3 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 83 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.one_imp [219,222] 2 (fromRows matrixRows2) (by decide) table0 83 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 83 105 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [216,219,220,222] 2 (fromRows matrixRows2) (by decide) table0 83 112 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 84 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 84 112 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 84 112 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 84 112 28 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 92 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 93 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 92 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 93 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 96 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 97 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 96 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 97 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified2_01
