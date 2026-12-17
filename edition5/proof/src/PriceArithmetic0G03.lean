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

private def set0_03_00 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 79 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 79 112 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207] 0 fast_matrixRows0 79 112 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 80 112 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_03_00_ok : set0_03_00 = true := by decide +kernel

private def set0_03_01 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 79 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 79 112 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 80 3 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 80 3 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_03_01_ok : set0_03_01 = true := by decide +kernel

private def set0_03_02 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 80 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 80 112 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 80 105 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 0 fast_matrixRows0 80 112 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_03_02_ok : set0_03_02 = true := by decide +kernel

private def set0_03_03 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 81 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 81 3 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 81 3 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 81 105 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_03_03_ok : set0_03_03 = true := by decide +kernel

private def set0_03_04 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 82 19 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 82 105 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 82 19 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 82 19 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_03_04_ok : set0_03_04 = true := by decide +kernel

private def set0_03_05 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 82 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195,198,200,201,202,203,204,206,207] 0 fast_matrixRows0 80 26 67 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 82 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 82 112 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_03_05_ok : set0_03_05 = true := by decide +kernel

private def set0_03_06 : Bool :=
  ((NextSparse.one [201,204,207,210,213,216,219] 0 fast_matrixRows0 84 10 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 85 18 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,216] 0 fast_matrixRows0 84 10 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,216] 0 fast_matrixRows0 85 2 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_03_06_ok : set0_03_06 = true := by decide +kernel

private def set0_03_07 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 88 1 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 89 1 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [216] 0 fast_matrixRows0 88 1 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 89 1 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_03_07_ok : set0_03_07 = true := by decide +kernel

private def set0_03_08 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 94 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 95 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 94 0 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 95 0 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_03_08_ok : set0_03_08 = true := by decide +kernel

private def set0_03_09 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 98 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 99 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 98 0 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 99 0 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_03_09_ok : set0_03_09 = true := by decide +kernel

private def set0_03_10 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 68 3 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [174] 0 fast_matrixRows0 68 10 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [174] 0 fast_matrixRows0 69 18 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,182,183] 0 fast_matrixRows0 70 10 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_03_10_ok : set0_03_10 = true := by decide +kernel

private def set0_03_11 : Bool :=
  ((NextSparse.one [174] 0 fast_matrixRows0 69 11 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183] 0 fast_matrixRows0 70 3 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [183] 0 fast_matrixRows0 70 3 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [177,178] 0 fast_matrixRows0 68 112 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_03_11_ok : set0_03_11 = true := by decide +kernel

private def set0_03_12 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 70 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,183] 0 fast_matrixRows0 71 11 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 70 105 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,183] 0 fast_matrixRows0 71 11 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_03_12_ok : set0_03_12 = true := by decide +kernel

private def set0_03_13 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 71 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183] 0 fast_matrixRows0 71 3 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 71 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 71 3 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_03_13_ok : set0_03_13 = true := by decide +kernel

private def set0_03_14 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 71 105 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189,190,191] 0 fast_matrixRows0 72 112 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 71 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186,189,190,194] 0 fast_matrixRows0 72 113 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_03_14_ok : set0_03_14 = true := by decide +kernel

private def set0_03_15 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 73 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 73 112 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 74 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,193,195] 0 fast_matrixRows0 74 112 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_03_15_ok : set0_03_15 = true := by decide +kernel

private def set0_03_16 : Bool :=
  ((NextSparse.one [183,185,186,187,188,189,190,191,192,193,194,195,196,197,198] 0 fast_matrixRows0 74 2 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,190,191,192,194,195,196,197,198,200] 0 fast_matrixRows0 75 2 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [183,186,187,188,189,190,191,192,194,195,197] 0 fast_matrixRows0 74 2 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,190,191,192,194,195,196,197,198,200] 0 fast_matrixRows0 75 2 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_03_16_ok : set0_03_16 = true := by decide +kernel

private def set0_03_17 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 75 105 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 75 113 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 75 120 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 81 128 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_03_17_ok : set0_03_17 = true := by decide +kernel

private def set0_03_18 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 81 113 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 81 121 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 82 113 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 82 121 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_03_18_ok : set0_03_18 = true := by decide +kernel

private def set0_03_19 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 83 120 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 84 3 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 83 120 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 84 3 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_03_19_ok : set0_03_19 = true := by decide +kernel

private def set0_03_20 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 82 128 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 84 11 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 85 19 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [185,186,188,189,192,195] 0 fast_matrixRows0 74 26 26 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_03_20_ok : set0_03_20 = true := by decide +kernel

private def set0_03_21 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 90 1 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 93 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 90 1 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 93 0 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_03_21_ok : set0_03_21 = true := by decide +kernel

private def set0_03_22 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 96 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 97 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 96 0 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 97 0 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_03_22_ok : set0_03_22 = true := by decide +kernel

private def set0_03_23 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 100 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 100 0 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 100 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 100 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_03_23_ok : set0_03_23 = true := by decide +kernel

private theorem join0_03 : ((((set0_03_00 &&
    (set0_03_01 &&
    set0_03_02)) &&
    (set0_03_03 &&
    (set0_03_04 &&
    set0_03_05))) &&
    ((set0_03_06 &&
    (set0_03_07 &&
    set0_03_08)) &&
    (set0_03_09 &&
    (set0_03_10 &&
    set0_03_11)))) &&
    (((set0_03_12 &&
    (set0_03_13 &&
    set0_03_14)) &&
    (set0_03_15 &&
    (set0_03_16 &&
    set0_03_17))) &&
    ((set0_03_18 &&
    (set0_03_19 &&
    set0_03_20)) &&
    (set0_03_21 &&
    (set0_03_22 &&
    set0_03_23))))) = true := by
  simp only [set0_03_00_ok, set0_03_01_ok, set0_03_02_ok, set0_03_03_ok, set0_03_04_ok, set0_03_05_ok, set0_03_06_ok, set0_03_07_ok, set0_03_08_ok, set0_03_09_ok, set0_03_10_ok, set0_03_11_ok, set0_03_12_ok, set0_03_13_ok, set0_03_14_ok, set0_03_15_ok, set0_03_16_ok, set0_03_17_ok, set0_03_18_ok, set0_03_19_ok, set0_03_20_ok, set0_03_21_ok, set0_03_22_ok, set0_03_23_ok, Bool.and_true]

theorem verified0_03 : sliceCheck 0 matrixRows0 group0_03 = true := by
  rw [← quickCheck_eq]
  have h := join0_03
  simp only [set0_03_00, set0_03_01, set0_03_02, set0_03_03, set0_03_04, set0_03_05, set0_03_06, set0_03_07, set0_03_08, set0_03_09, set0_03_10, set0_03_11, set0_03_12, set0_03_13, set0_03_14, set0_03_15, set0_03_16, set0_03_17, set0_03_18, set0_03_19, set0_03_20, set0_03_21, set0_03_22, set0_03_23, fast_matrixRows0_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows0 matrix0_well
  rw [matrix0_rows] at table0
  simp only [quickCheck, group0_03, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 79 105 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 79 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextSparse.one_imp [207] 0 (fromRows matrixRows0) (by decide) table0 79 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 80 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 79 112 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 79 112 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 80 3 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 80 3 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 80 105 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 80 112 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 80 105 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextSparse.one_imp [207] 0 (fromRows matrixRows0) (by decide) table0 80 112 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 105 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 3 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 3 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 105 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 82 19 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 82 105 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 82 19 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 82 19 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 82 112 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextSparse.one_imp [192,195,198,200,201,202,203,204,206,207] 0 (fromRows matrixRows0) (by decide) table0 80 26 67 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 82 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 82 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextSparse.one_imp [201,204,207,210,213,216,219] 0 (fromRows matrixRows0) (by decide) table0 84 10 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 85 18 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextSparse.one_imp [204,207,216] 0 (fromRows matrixRows0) (by decide) table0 84 10 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.one_imp [207,216] 0 (fromRows matrixRows0) (by decide) table0 85 2 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 88 1 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 89 1 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextSparse.one_imp [216] 0 (fromRows matrixRows0) (by decide) table0 88 1 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 89 1 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 94 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 95 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 94 0 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 95 0 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 98 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 99 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 98 0 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 99 0 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 68 3 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.one_imp [174] 0 (fromRows matrixRows0) (by decide) table0 68 10 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.one_imp [174] 0 (fromRows matrixRows0) (by decide) table0 69 18 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [180,182,183] 0 (fromRows matrixRows0) (by decide) table0 70 10 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.one_imp [174] 0 (fromRows matrixRows0) (by decide) table0 69 11 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextSparse.one_imp [183] 0 (fromRows matrixRows0) (by decide) table0 70 3 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.one_imp [183] 0 (fromRows matrixRows0) (by decide) table0 70 3 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.one_imp [177,178] 0 (fromRows matrixRows0) (by decide) table0 68 112 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 70 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.one_imp [180,183] 0 (fromRows matrixRows0) (by decide) table0 71 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 70 105 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.one_imp [180,183] 0 (fromRows matrixRows0) (by decide) table0 71 11 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 71 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.one_imp [183] 0 (fromRows matrixRows0) (by decide) table0 71 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 71 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 71 3 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 71 105 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextSparse.one_imp [186,189,190,191] 0 (fromRows matrixRows0) (by decide) table0 72 112 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 71 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextSparse.one_imp [183,186,189,190,194] 0 (fromRows matrixRows0) (by decide) table0 72 113 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 73 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 73 112 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 74 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.one_imp [192,193,195] 0 (fromRows matrixRows0) (by decide) table0 74 112 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.one_imp [183,185,186,187,188,189,190,191,192,193,194,195,196,197,198] 0 (fromRows matrixRows0) (by decide) table0 74 2 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.one_imp [189,190,191,192,194,195,196,197,198,200] 0 (fromRows matrixRows0) (by decide) table0 75 2 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.one_imp [183,186,187,188,189,190,191,192,194,195,197] 0 (fromRows matrixRows0) (by decide) table0 74 2 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.one_imp [189,190,191,192,194,195,196,197,198,200] 0 (fromRows matrixRows0) (by decide) table0 75 2 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 75 105 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 75 113 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 75 120 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 128 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 113 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 121 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 82 113 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 82 121 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 83 120 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 84 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 83 120 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 84 3 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 82 128 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 84 11 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 85 19 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [185,186,188,189,192,195] 0 (fromRows matrixRows0) (by decide) table0 74 26 26 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 90 1 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 93 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 90 1 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 93 0 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 96 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 97 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 96 0 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 97 0 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 100 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 100 0 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 100 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 100 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified0_03
