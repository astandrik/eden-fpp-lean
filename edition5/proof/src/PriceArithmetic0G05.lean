import NextSparse
import NextRough
import HourRows0
import PriceWindow
import PriceData0
import PricePlan0

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set0_05_00 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 78 105 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 78 105 26 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 78 113 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 78 120 26 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_05_00_ok : set0_05_00 = true := by decide +kernel

private def set0_05_01 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 81 19 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195,198,201,203,204,205,207,209,210] 0 fast_matrixRows0 81 26 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 81 19 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,206,207,209,210] 0 fast_matrixRows0 81 26 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_05_01_ok : set0_05_01 = true := by decide +kernel

private def set0_05_02 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 80 11 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 80 11 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201] 0 fast_matrixRows0 79 3 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 0 fast_matrixRows0 80 11 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_05_02_ok : set0_05_02 = true := by decide +kernel

private def set0_05_03 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 85 26 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207] 0 fast_matrixRows0 83 26 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207] 0 fast_matrixRows0 83 26 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 85 26 19 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_05_03_ok : set0_05_03 = true := by decide +kernel

private def set0_05_04 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 81 11 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 78 3 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 79 19 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 78 3 26 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_05_04_ok : set0_05_04 = true := by decide +kernel

private def set0_05_05 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 79 3 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 79 3 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204] 0 fast_matrixRows0 79 3 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 79 3 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_05_05_ok : set0_05_05 = true := by decide +kernel

private def set0_05_06 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 79 120 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 80 120 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207] 0 fast_matrixRows0 79 120 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210] 0 fast_matrixRows0 80 120 26 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_05_06_ok : set0_05_06 = true := by decide +kernel

private def set0_05_07 : Bool :=
  ((NextSparse.one [201,204,207,210,216] 0 fast_matrixRows0 85 26 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,185,186,187,188,189,190,191,192,195,198,201] 0 fast_matrixRows0 75 18 26 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204] 0 fast_matrixRows0 81 28 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 0 fast_matrixRows0 83 31 26 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_05_07_ok : set0_05_07 = true := by decide +kernel

private def set0_05_08 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 81 19 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 81 19 66 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [195,198,200,201,204,207] 0 fast_matrixRows0 79 18 67 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 0 fast_matrixRows0 81 19 27 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_05_08_ok : set0_05_08 = true := by decide +kernel

private def set0_05_09 : Bool :=
  ((NextSparse.one [195,198,201,204] 0 fast_matrixRows0 79 18 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207] 0 fast_matrixRows0 80 26 28 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [195,198,200,201,204] 0 fast_matrixRows0 79 18 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,201,204,207] 0 fast_matrixRows0 80 26 31 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_05_09_ok : set0_05_09 = true := by decide +kernel

private def set0_05_10 : Bool :=
  ((NextSparse.one [201,204,207,210] 0 fast_matrixRows0 83 66 66 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 81 31 27 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207] 0 fast_matrixRows0 83 66 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204] 0 fast_matrixRows0 81 31 66 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_05_10_ok : set0_05_10 = true := by decide +kernel

private def set0_05_11 : Bool :=
  ((NextSparse.one [204,207] 0 fast_matrixRows0 82 26 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207] 0 fast_matrixRows0 82 26 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [195,198,201,204,207,208,210,212,213] 0 fast_matrixRows0 82 26 67 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207,210,213] 0 fast_matrixRows0 82 26 86 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_05_11_ok : set0_05_11 = true := by decide +kernel

private def set0_05_12 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 82 105 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 83 3 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [213] 0 fast_matrixRows0 83 3 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 83 3 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_05_12_ok : set0_05_12 = true := by decide +kernel

private def set0_05_13 : Bool :=
  ((NextSparse.one [168,174,177,180] 0 fast_matrixRows0 67 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,182,183] 0 fast_matrixRows0 70 10 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [180,182,183] 0 fast_matrixRows0 70 10 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,183,185,186] 0 fast_matrixRows0 71 11 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_05_13_ok : set0_05_13 = true := by decide +kernel

private def set0_05_14 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 69 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 69 105 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [180] 0 fast_matrixRows0 69 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,182] 0 fast_matrixRows0 69 112 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_05_14_ok : set0_05_14 = true := by decide +kernel

private def set0_05_15 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 72 113 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,190] 0 fast_matrixRows0 72 120 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [189,190] 0 fast_matrixRows0 72 120 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,187,189,190,191] 0 fast_matrixRows0 72 120 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_05_15_ok : set0_05_15 = true := by decide +kernel

private def set0_05_16 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 70 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,184,185,186,187,188,189,190,191,192] 0 fast_matrixRows0 73 10 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [183,185,186] 0 fast_matrixRows0 70 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 70 113 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_05_16_ok : set0_05_16 = true := by decide +kernel

private def set0_05_17 : Bool :=
  ((NextSparse.one [180,183,184,185,186,187,188] 0 fast_matrixRows0 70 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 72 105 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [183,186,187,189,190,191,192,194] 0 fast_matrixRows0 72 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189] 0 fast_matrixRows0 73 3 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_05_17_ok : set0_05_17 = true := by decide +kernel

private def set0_05_18 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 78 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 78 11 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 73 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 73 112 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_05_18_ok : set0_05_18 = true := by decide +kernel

private def set0_05_19 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 75 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192,195,197,198,200,203] 0 fast_matrixRows0 76 2 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [189,192,195,198,200,203] 0 fast_matrixRows0 76 2 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 77 3 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_05_19_ok : set0_05_19 = true := by decide +kernel

private def set0_05_20 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 74 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 74 105 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198] 0 fast_matrixRows0 75 112 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 77 11 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_05_20_ok : set0_05_20 = true := by decide +kernel

private def set0_05_21 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 77 105 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 77 105 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 77 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 77 105 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_05_21_ok : set0_05_21 = true := by decide +kernel

private def set0_05_22 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 77 11 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 77 19 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 78 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 78 105 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_05_22_ok : set0_05_22 = true := by decide +kernel

private def set0_05_23 : Bool :=
  ((NextSparse.one [201,204,207] 0 fast_matrixRows0 79 11 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 79 11 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207] 0 fast_matrixRows0 79 11 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201] 0 fast_matrixRows0 79 19 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_05_23_ok : set0_05_23 = true := by decide +kernel

private theorem join0_05 : ((((set0_05_00 &&
    (set0_05_01 &&
    set0_05_02)) &&
    (set0_05_03 &&
    (set0_05_04 &&
    set0_05_05))) &&
    ((set0_05_06 &&
    (set0_05_07 &&
    set0_05_08)) &&
    (set0_05_09 &&
    (set0_05_10 &&
    set0_05_11)))) &&
    (((set0_05_12 &&
    (set0_05_13 &&
    set0_05_14)) &&
    (set0_05_15 &&
    (set0_05_16 &&
    set0_05_17))) &&
    ((set0_05_18 &&
    (set0_05_19 &&
    set0_05_20)) &&
    (set0_05_21 &&
    (set0_05_22 &&
    set0_05_23))))) = true := by
  simp only [set0_05_00_ok, set0_05_01_ok, set0_05_02_ok, set0_05_03_ok, set0_05_04_ok, set0_05_05_ok, set0_05_06_ok, set0_05_07_ok, set0_05_08_ok, set0_05_09_ok, set0_05_10_ok, set0_05_11_ok, set0_05_12_ok, set0_05_13_ok, set0_05_14_ok, set0_05_15_ok, set0_05_16_ok, set0_05_17_ok, set0_05_18_ok, set0_05_19_ok, set0_05_20_ok, set0_05_21_ok, set0_05_22_ok, set0_05_23_ok, Bool.and_true]

theorem verified0_05 : sliceCheck 0 matrixRows0 group0_05 = true := by
  rw [← quickCheck_eq]
  have h := join0_05
  simp only [set0_05_00, set0_05_01, set0_05_02, set0_05_03, set0_05_04, set0_05_05, set0_05_06, set0_05_07, set0_05_08, set0_05_09, set0_05_10, set0_05_11, set0_05_12, set0_05_13, set0_05_14, set0_05_15, set0_05_16, set0_05_17, set0_05_18, set0_05_19, set0_05_20, set0_05_21, set0_05_22, set0_05_23, fast_matrixRows0_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows0 matrix0_well
  rw [matrix0_rows] at table0
  simp only [quickCheck, group0_05, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 78 105 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 78 105 26 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 78 113 26 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 78 120 26 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 19 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.one_imp [192,195,198,201,203,204,205,207,209,210] 0 (fromRows matrixRows0) (by decide) table0 81 26 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 19 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextSparse.one_imp [195,198,201,204,206,207,209,210] 0 (fromRows matrixRows0) (by decide) table0 81 26 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 80 11 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 80 11 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextSparse.one_imp [201] 0 (fromRows matrixRows0) (by decide) table0 79 3 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextSparse.one_imp [207] 0 (fromRows matrixRows0) (by decide) table0 80 11 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 85 26 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextSparse.one_imp [204,207] 0 (fromRows matrixRows0) (by decide) table0 83 26 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextSparse.one_imp [201,204,207] 0 (fromRows matrixRows0) (by decide) table0 83 26 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 85 26 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 11 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 78 3 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 79 19 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 78 3 26 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 79 3 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 79 3 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextSparse.one_imp [201,204] 0 (fromRows matrixRows0) (by decide) table0 79 3 26 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 79 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 79 120 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 80 120 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextSparse.one_imp [204,207] 0 (fromRows matrixRows0) (by decide) table0 79 120 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.one_imp [207,210] 0 (fromRows matrixRows0) (by decide) table0 80 120 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextSparse.one_imp [201,204,207,210,216] 0 (fromRows matrixRows0) (by decide) table0 85 26 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextSparse.one_imp [183,185,186,187,188,189,190,191,192,195,198,201] 0 (fromRows matrixRows0) (by decide) table0 75 18 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextSparse.one_imp [204] 0 (fromRows matrixRows0) (by decide) table0 81 28 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.one_imp [207] 0 (fromRows matrixRows0) (by decide) table0 83 31 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 19 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 19 66 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.one_imp [195,198,200,201,204,207] 0 (fromRows matrixRows0) (by decide) table0 79 18 67 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.one_imp [207] 0 (fromRows matrixRows0) (by decide) table0 81 19 27 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextSparse.one_imp [195,198,201,204] 0 (fromRows matrixRows0) (by decide) table0 79 18 28 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.one_imp [201,204,207] 0 (fromRows matrixRows0) (by decide) table0 80 26 28 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.one_imp [195,198,200,201,204] 0 (fromRows matrixRows0) (by decide) table0 79 18 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.one_imp [195,201,204,207] 0 (fromRows matrixRows0) (by decide) table0 80 26 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.one_imp [201,204,207,210] 0 (fromRows matrixRows0) (by decide) table0 83 66 66 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 31 27 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.one_imp [204,207] 0 (fromRows matrixRows0) (by decide) table0 83 66 27 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [204] 0 (fromRows matrixRows0) (by decide) table0 81 31 66 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.one_imp [204,207] 0 (fromRows matrixRows0) (by decide) table0 82 26 28 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextSparse.one_imp [201,204,207] 0 (fromRows matrixRows0) (by decide) table0 82 26 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.one_imp [195,198,201,204,207,208,210,212,213] 0 (fromRows matrixRows0) (by decide) table0 82 26 67 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.one_imp [195,198,201,204,207,210,213] 0 (fromRows matrixRows0) (by decide) table0 82 26 86 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 82 105 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 83 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.one_imp [213] 0 (fromRows matrixRows0) (by decide) table0 83 3 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 83 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.one_imp [168,174,177,180] 0 (fromRows matrixRows0) (by decide) table0 67 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.one_imp [180,182,183] 0 (fromRows matrixRows0) (by decide) table0 70 10 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.one_imp [180,182,183] 0 (fromRows matrixRows0) (by decide) table0 70 10 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.one_imp [180,183,185,186] 0 (fromRows matrixRows0) (by decide) table0 71 11 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 69 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 69 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextSparse.one_imp [180] 0 (fromRows matrixRows0) (by decide) table0 69 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextSparse.one_imp [180,182] 0 (fromRows matrixRows0) (by decide) table0 69 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 72 113 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.one_imp [189,190] 0 (fromRows matrixRows0) (by decide) table0 72 120 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.one_imp [189,190] 0 (fromRows matrixRows0) (by decide) table0 72 120 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.one_imp [186,187,189,190,191] 0 (fromRows matrixRows0) (by decide) table0 72 120 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 70 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.one_imp [183,184,185,186,187,188,189,190,191,192] 0 (fromRows matrixRows0) (by decide) table0 73 10 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.one_imp [183,185,186] 0 (fromRows matrixRows0) (by decide) table0 70 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 70 113 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.one_imp [180,183,184,185,186,187,188] 0 (fromRows matrixRows0) (by decide) table0 70 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 72 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [183,186,187,189,190,191,192,194] 0 (fromRows matrixRows0) (by decide) table0 72 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [189] 0 (fromRows matrixRows0) (by decide) table0 73 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 78 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 78 11 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 73 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 73 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 75 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.one_imp [189,192,195,197,198,200,203] 0 (fromRows matrixRows0) (by decide) table0 76 2 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.one_imp [189,192,195,198,200,203] 0 (fromRows matrixRows0) (by decide) table0 76 2 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 77 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 74 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 74 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.one_imp [198] 0 (fromRows matrixRows0) (by decide) table0 75 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 77 11 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 77 105 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 77 105 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 77 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 77 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 77 11 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 77 19 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 78 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 78 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.one_imp [201,204,207] 0 (fromRows matrixRows0) (by decide) table0 79 11 26 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 79 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.one_imp [204,207] 0 (fromRows matrixRows0) (by decide) table0 79 11 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.one_imp [201] 0 (fromRows matrixRows0) (by decide) table0 79 19 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified0_05
