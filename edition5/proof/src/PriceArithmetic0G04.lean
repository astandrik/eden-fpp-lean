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

private def set0_04_00 : Bool :=
  ((NextSparse.one [174,177,178,182] 0 fast_matrixRows0 68 112 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [174,177,178,180,182,183] 0 fast_matrixRows0 68 112 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 82 112 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 83 3 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_04_00_ok : set0_04_00 = true := by decide +kernel

private def set0_04_01 : Bool :=
  ((NextSparse.one [185,186] 0 fast_matrixRows0 72 18 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,188,189] 0 fast_matrixRows0 73 18 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [183,185,186,189] 0 fast_matrixRows0 72 18 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [182,183,185,186,187,188,189,192] 0 fast_matrixRows0 73 18 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_04_01_ok : set0_04_01 = true := by decide +kernel

private def set0_04_02 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 76 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 76 112 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 76 105 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 76 112 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_04_02_ok : set0_04_02 = true := by decide +kernel

private def set0_04_03 : Bool :=
  ((NextSparse.one [195,198] 0 fast_matrixRows0 77 10 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195] 0 fast_matrixRows0 78 18 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [195,198] 0 fast_matrixRows0 77 10 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 78 18 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_04_03_ok : set0_04_03 = true := by decide +kernel

private def set0_04_04 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 78 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 79 11 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 78 3 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 79 11 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_04_04_ok : set0_04_04 = true := by decide +kernel

private def set0_04_05 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 78 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 78 112 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 79 105 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 78 112 19 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_04_05_ok : set0_04_05 = true := by decide +kernel

private def set0_04_06 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 80 19 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 80 19 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [174,177,178,183] 0 fast_matrixRows0 67 105 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207] 0 fast_matrixRows0 80 19 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_04_06_ok : set0_04_06 = true := by decide +kernel

private def set0_04_07 : Bool :=
  ((NextSparse.one [195,201,204,207] 0 fast_matrixRows0 80 26 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,201,204,207] 0 fast_matrixRows0 80 26 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 79 11 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,201,204] 0 fast_matrixRows0 81 27 19 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_04_07_ok : set0_04_07 = true := by decide +kernel

private def set0_04_08 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 81 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 81 112 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 82 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 82 11 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_04_08_ok : set0_04_08 = true := by decide +kernel

private def set0_04_09 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 83 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 83 11 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 83 11 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 84 11 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_04_09_ok : set0_04_09 = true := by decide +kernel

private def set0_04_10 : Bool :=
  ((NextSparse.one [189,192,195,198,200,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,216,219] 0 fast_matrixRows0 83 18 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207] 0 fast_matrixRows0 82 26 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207] 0 fast_matrixRows0 82 26 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210] 0 fast_matrixRows0 83 18 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_04_10_ok : set0_04_10 = true := by decide +kernel

private def set0_04_11 : Bool :=
  ((NextSparse.one [216] 0 fast_matrixRows0 87 2 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 86 10 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 87 2 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 86 10 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_04_11_ok : set0_04_11 = true := by decide +kernel

private def set0_04_12 : Bool :=
  ((NextSparse.one [183,188,189,191] 0 fast_matrixRows0 74 18 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,190,191,195,198] 0 fast_matrixRows0 75 18 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [188,189] 0 fast_matrixRows0 74 26 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,190,191,195] 0 fast_matrixRows0 75 18 19 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_04_12_ok : set0_04_12 = true := by decide +kernel

private def set0_04_13 : Bool :=
  ((NextSparse.one [186,189,192] 0 fast_matrixRows0 74 19 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 76 3 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 76 11 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,195,198] 0 fast_matrixRows0 76 18 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_04_13_ok : set0_04_13 = true := by decide +kernel

private def set0_04_14 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 76 105 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201] 0 fast_matrixRows0 76 112 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 76 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 76 112 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_04_14_ok : set0_04_14 = true := by decide +kernel

private def set0_04_15 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 77 3 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204] 0 fast_matrixRows0 78 11 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201] 0 fast_matrixRows0 78 19 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 78 11 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_04_15_ok : set0_04_15 = true := by decide +kernel

private def set0_04_16 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 77 113 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 77 120 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 79 105 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204] 0 fast_matrixRows0 79 113 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_04_16_ok : set0_04_16 = true := by decide +kernel

private def set0_04_17 : Bool :=
  ((NextSparse.one [207] 0 fast_matrixRows0 80 20 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 0 fast_matrixRows0 80 23 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 80 3 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 80 105 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_04_17_ok : set0_04_17 = true := by decide +kernel

private def set0_04_18 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 81 68 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195,198,200,201] 0 fast_matrixRows0 81 69 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 81 87 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192,195,198,199,200,201,202,203,204,206] 0 fast_matrixRows0 81 88 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_04_18_ok : set0_04_18 = true := by decide +kernel

private def set0_04_19 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 80 113 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 0 fast_matrixRows0 81 3 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 83 19 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 81 3 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_04_19_ok : set0_04_19 = true := by decide +kernel

private def set0_04_20 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 81 105 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 82 3 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 84 19 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 84 28 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_04_20_ok : set0_04_20 = true := by decide +kernel

private def set0_04_21 : Bool :=
  ((NextSparse.one [207,210,213,214,216] 0 fast_matrixRows0 82 11 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186] 0 fast_matrixRows0 72 11 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [188] 0 fast_matrixRows0 72 11 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,210] 0 fast_matrixRows0 82 19 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_04_21_ok : set0_04_21 = true := by decide +kernel

private def set0_04_22 : Bool :=
  ((NextSparse.one [201,204,207,210,216] 0 fast_matrixRows0 84 31 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207] 0 fast_matrixRows0 84 67 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204] 0 fast_matrixRows0 84 86 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,216] 0 fast_matrixRows0 86 10 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_04_22_ok : set0_04_22 = true := by decide +kernel

private def set0_04_23 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 77 26 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 78 26 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [195] 0 fast_matrixRows0 77 26 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189,192,195,198,200,201,204,207] 0 fast_matrixRows0 78 26 26 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_04_23_ok : set0_04_23 = true := by decide +kernel

private theorem join0_04 : ((((set0_04_00 &&
    (set0_04_01 &&
    set0_04_02)) &&
    (set0_04_03 &&
    (set0_04_04 &&
    set0_04_05))) &&
    ((set0_04_06 &&
    (set0_04_07 &&
    set0_04_08)) &&
    (set0_04_09 &&
    (set0_04_10 &&
    set0_04_11)))) &&
    (((set0_04_12 &&
    (set0_04_13 &&
    set0_04_14)) &&
    (set0_04_15 &&
    (set0_04_16 &&
    set0_04_17))) &&
    ((set0_04_18 &&
    (set0_04_19 &&
    set0_04_20)) &&
    (set0_04_21 &&
    (set0_04_22 &&
    set0_04_23))))) = true := by
  simp only [set0_04_00_ok, set0_04_01_ok, set0_04_02_ok, set0_04_03_ok, set0_04_04_ok, set0_04_05_ok, set0_04_06_ok, set0_04_07_ok, set0_04_08_ok, set0_04_09_ok, set0_04_10_ok, set0_04_11_ok, set0_04_12_ok, set0_04_13_ok, set0_04_14_ok, set0_04_15_ok, set0_04_16_ok, set0_04_17_ok, set0_04_18_ok, set0_04_19_ok, set0_04_20_ok, set0_04_21_ok, set0_04_22_ok, set0_04_23_ok, Bool.and_true]

theorem verified0_04 : sliceCheck 0 matrixRows0 group0_04 = true := by
  rw [← quickCheck_eq]
  have h := join0_04
  simp only [set0_04_00, set0_04_01, set0_04_02, set0_04_03, set0_04_04, set0_04_05, set0_04_06, set0_04_07, set0_04_08, set0_04_09, set0_04_10, set0_04_11, set0_04_12, set0_04_13, set0_04_14, set0_04_15, set0_04_16, set0_04_17, set0_04_18, set0_04_19, set0_04_20, set0_04_21, set0_04_22, set0_04_23, fast_matrixRows0_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows0 matrix0_well
  rw [matrix0_rows] at table0
  simp only [quickCheck, group0_04, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.one_imp [174,177,178,182] 0 (fromRows matrixRows0) (by decide) table0 68 112 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextSparse.one_imp [174,177,178,180,182,183] 0 (fromRows matrixRows0) (by decide) table0 68 112 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 82 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 83 3 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextSparse.one_imp [185,186] 0 (fromRows matrixRows0) (by decide) table0 72 18 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.one_imp [186,188,189] 0 (fromRows matrixRows0) (by decide) table0 73 18 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextSparse.one_imp [183,185,186,189] 0 (fromRows matrixRows0) (by decide) table0 72 18 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextSparse.one_imp [182,183,185,186,187,188,189,192] 0 (fromRows matrixRows0) (by decide) table0 73 18 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 76 105 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 76 112 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 76 105 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 76 112 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextSparse.one_imp [195,198] 0 (fromRows matrixRows0) (by decide) table0 77 10 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextSparse.one_imp [195] 0 (fromRows matrixRows0) (by decide) table0 78 18 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextSparse.one_imp [195,198] 0 (fromRows matrixRows0) (by decide) table0 77 10 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 78 18 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 78 3 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 79 11 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 78 3 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 79 11 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 78 112 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 78 112 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 79 105 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 78 112 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 80 19 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 80 19 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextSparse.one_imp [174,177,178,183] 0 (fromRows matrixRows0) (by decide) table0 67 105 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.one_imp [204,207] 0 (fromRows matrixRows0) (by decide) table0 80 19 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextSparse.one_imp [195,201,204,207] 0 (fromRows matrixRows0) (by decide) table0 80 26 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextSparse.one_imp [195,201,204,207] 0 (fromRows matrixRows0) (by decide) table0 80 26 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 79 11 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.one_imp [195,201,204] 0 (fromRows matrixRows0) (by decide) table0 81 27 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 112 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 82 3 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 82 11 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 83 11 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 83 11 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 83 11 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 84 11 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.one_imp [189,192,195,198,200,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,216,219] 0 (fromRows matrixRows0) (by decide) table0 83 18 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.one_imp [201,204,207] 0 (fromRows matrixRows0) (by decide) table0 82 26 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.one_imp [204,207] 0 (fromRows matrixRows0) (by decide) table0 82 26 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [204,207,210] 0 (fromRows matrixRows0) (by decide) table0 83 18 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.one_imp [216] 0 (fromRows matrixRows0) (by decide) table0 87 2 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 86 10 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 87 2 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 86 10 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.one_imp [183,188,189,191] 0 (fromRows matrixRows0) (by decide) table0 74 18 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.one_imp [189,190,191,195,198] 0 (fromRows matrixRows0) (by decide) table0 75 18 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.one_imp [188,189] 0 (fromRows matrixRows0) (by decide) table0 74 26 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.one_imp [189,190,191,195] 0 (fromRows matrixRows0) (by decide) table0 75 18 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.one_imp [186,189,192] 0 (fromRows matrixRows0) (by decide) table0 74 19 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 76 3 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 76 11 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.one_imp [189,195,198] 0 (fromRows matrixRows0) (by decide) table0 76 18 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 76 105 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextSparse.one_imp [201] 0 (fromRows matrixRows0) (by decide) table0 76 112 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 76 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 76 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 77 3 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.one_imp [195,198,201,204] 0 (fromRows matrixRows0) (by decide) table0 78 11 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.one_imp [201] 0 (fromRows matrixRows0) (by decide) table0 78 19 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 78 11 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 77 113 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 77 120 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 79 105 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.one_imp [204] 0 (fromRows matrixRows0) (by decide) table0 79 113 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.one_imp [207] 0 (fromRows matrixRows0) (by decide) table0 80 20 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.one_imp [207] 0 (fromRows matrixRows0) (by decide) table0 80 23 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 80 3 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 80 105 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 68 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.one_imp [192,195,198,200,201] 0 (fromRows matrixRows0) (by decide) table0 81 69 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 87 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [189,192,195,198,199,200,201,202,203,204,206] 0 (fromRows matrixRows0) (by decide) table0 81 88 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 80 113 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.one_imp [207] 0 (fromRows matrixRows0) (by decide) table0 81 3 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 83 19 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 105 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 82 3 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 84 19 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 84 28 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.one_imp [207,210,213,214,216] 0 (fromRows matrixRows0) (by decide) table0 82 11 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextSparse.one_imp [186] 0 (fromRows matrixRows0) (by decide) table0 72 11 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.one_imp [188] 0 (fromRows matrixRows0) (by decide) table0 72 11 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.one_imp [204,210] 0 (fromRows matrixRows0) (by decide) table0 82 19 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextSparse.one_imp [201,204,207,210,216] 0 (fromRows matrixRows0) (by decide) table0 84 31 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextSparse.one_imp [201,204,207] 0 (fromRows matrixRows0) (by decide) table0 84 67 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.one_imp [204] 0 (fromRows matrixRows0) (by decide) table0 84 86 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [207,210,216] 0 (fromRows matrixRows0) (by decide) table0 86 10 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 77 26 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 78 26 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.one_imp [195] 0 (fromRows matrixRows0) (by decide) table0 77 26 26 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.one_imp [186,189,192,195,198,200,201,204,207] 0 (fromRows matrixRows0) (by decide) table0 78 26 26 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified0_04
