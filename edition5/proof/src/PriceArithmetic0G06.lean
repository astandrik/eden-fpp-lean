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

private def set0_06_00 : Bool :=
  ((NextSparse.one [201,204,207] 0 fast_matrixRows0 80 11 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 81 11 26 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 83 28 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 81 11 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_06_00_ok : set0_06_00 = true := by decide +kernel

private def set0_06_01 : Bool :=
  ((NextSparse.one [195,198,200,201,202,204,207] 0 fast_matrixRows0 79 18 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,200,201,204,207] 0 fast_matrixRows0 80 26 86 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [195,198,201,204] 0 fast_matrixRows0 79 18 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207] 0 fast_matrixRows0 80 26 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_06_01_ok : set0_06_01 = true := by decide +kernel

private def set0_06_02 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 81 11 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 81 19 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 81 11 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 0 fast_matrixRows0 81 19 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_06_02_ok : set0_06_02 = true := by decide +kernel

private def set0_06_03 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 82 3 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 82 11 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 82 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 82 11 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_06_03_ok : set0_06_03 = true := by decide +kernel

private def set0_06_04 : Bool :=
  ((NextSparse.one [201,204,207] 0 fast_matrixRows0 82 26 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,210] 0 fast_matrixRows0 82 26 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 83 19 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 83 19 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_06_04_ok : set0_06_04 = true := by decide +kernel

private def set0_06_05 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 80 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 80 112 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 80 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 81 3 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_06_05_ok : set0_06_05 = true := by decide +kernel

private def set0_06_06 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 83 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 83 112 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 83 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 83 112 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_06_06_ok : set0_06_06 = true := by decide +kernel

private def set0_06_07 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 86 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 87 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 86 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 87 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_06_07_ok : set0_06_07 = true := by decide +kernel

private def set0_06_08 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 90 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 91 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 90 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 91 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_06_08_ok : set0_06_08 = true := by decide +kernel

private def set0_06_09 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 94 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 95 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 94 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 95 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_06_09_ok : set0_06_09 = true := by decide +kernel

private def set0_06_10 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 120 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 122 2 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 122 2 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 120 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_06_10_ok : set0_06_10 = true := by decide +kernel

private def set0_06_11 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 121 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 122 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 121 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [336,339] 0 fast_matrixRows0 122 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_06_11_ok : set0_06_11 = true := by decide +kernel

private def set0_06_12 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 65 0 1 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 65 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 66 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 67 1 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_06_12_ok : set0_06_12 = true := by decide +kernel

private def set0_06_13 : Bool :=
  ((NextSparse.one [174,178,182] 0 fast_matrixRows0 68 1 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [174,178,180,182] 0 fast_matrixRows0 69 2 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [174,178] 0 fast_matrixRows0 68 1 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [174,178,182] 0 fast_matrixRows0 69 2 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_06_13_ok : set0_06_13 = true := by decide +kernel

private def set0_06_14 : Bool :=
  ((NextSparse.one [178] 0 fast_matrixRows0 68 112 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [178] 0 fast_matrixRows0 68 112 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [183] 0 fast_matrixRows0 70 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 70 3 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_06_14_ok : set0_06_14 = true := by decide +kernel

private def set0_06_15 : Bool :=
  ((NextSparse.one [174,177,180,182,183,184,185,186,189] 0 fast_matrixRows0 71 10 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,183,184,185,188] 0 fast_matrixRows0 72 10 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [174,178,180,182,183,186,189] 0 fast_matrixRows0 71 18 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,183,184,185,188,189] 0 fast_matrixRows0 72 10 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_06_15_ok : set0_06_15 = true := by decide +kernel

private def set0_06_16 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 71 113 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 71 113 120 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 84 113 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 84 120 2 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_06_16_ok : set0_06_16 = true := by decide +kernel

private def set0_06_17 : Bool :=
  ((NextSparse.one [183,189,190,191,192] 0 fast_matrixRows0 72 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 73 105 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 73 112 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 74 3 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_06_17_ok : set0_06_17 = true := by decide +kernel

private def set0_06_18 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 74 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 78 11 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [195] 0 fast_matrixRows0 78 18 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195] 0 fast_matrixRows0 74 112 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_06_18_ok : set0_06_18 = true := by decide +kernel

private def set0_06_19 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 76 3 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 76 105 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 76 112 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 77 3 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_06_19_ok : set0_06_19 = true := by decide +kernel

private def set0_06_20 : Bool :=
  ((NextSparse.one [198] 0 fast_matrixRows0 78 3 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 77 112 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 78 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 77 112 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_06_20_ok : set0_06_20 = true := by decide +kernel

private def set0_06_21 : Bool :=
  ((NextSparse.one [189,192,195,197,198,200] 0 fast_matrixRows0 76 10 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198] 0 fast_matrixRows0 77 18 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 78 19 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204] 0 fast_matrixRows0 78 26 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_06_21_ok : set0_06_21 = true := by decide +kernel

private def set0_06_22 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 78 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 80 11 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 80 19 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207] 0 fast_matrixRows0 78 112 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_06_22_ok : set0_06_22 = true := by decide +kernel

private def set0_06_23 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 79 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 80 3 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 79 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 80 3 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_06_23_ok : set0_06_23 = true := by decide +kernel

private theorem join0_06 : ((((set0_06_00 &&
    (set0_06_01 &&
    set0_06_02)) &&
    (set0_06_03 &&
    (set0_06_04 &&
    set0_06_05))) &&
    ((set0_06_06 &&
    (set0_06_07 &&
    set0_06_08)) &&
    (set0_06_09 &&
    (set0_06_10 &&
    set0_06_11)))) &&
    (((set0_06_12 &&
    (set0_06_13 &&
    set0_06_14)) &&
    (set0_06_15 &&
    (set0_06_16 &&
    set0_06_17))) &&
    ((set0_06_18 &&
    (set0_06_19 &&
    set0_06_20)) &&
    (set0_06_21 &&
    (set0_06_22 &&
    set0_06_23))))) = true := by
  simp only [set0_06_00_ok, set0_06_01_ok, set0_06_02_ok, set0_06_03_ok, set0_06_04_ok, set0_06_05_ok, set0_06_06_ok, set0_06_07_ok, set0_06_08_ok, set0_06_09_ok, set0_06_10_ok, set0_06_11_ok, set0_06_12_ok, set0_06_13_ok, set0_06_14_ok, set0_06_15_ok, set0_06_16_ok, set0_06_17_ok, set0_06_18_ok, set0_06_19_ok, set0_06_20_ok, set0_06_21_ok, set0_06_22_ok, set0_06_23_ok, Bool.and_true]

theorem verified0_06 : sliceCheck 0 matrixRows0 group0_06 = true := by
  rw [← quickCheck_eq]
  have h := join0_06
  simp only [set0_06_00, set0_06_01, set0_06_02, set0_06_03, set0_06_04, set0_06_05, set0_06_06, set0_06_07, set0_06_08, set0_06_09, set0_06_10, set0_06_11, set0_06_12, set0_06_13, set0_06_14, set0_06_15, set0_06_16, set0_06_17, set0_06_18, set0_06_19, set0_06_20, set0_06_21, set0_06_22, set0_06_23, fast_matrixRows0_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows0 matrix0_well
  rw [matrix0_rows] at table0
  simp only [quickCheck, group0_06, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.one_imp [201,204,207] 0 (fromRows matrixRows0) (by decide) table0 80 11 26 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 11 26 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 83 28 26 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 11 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextSparse.one_imp [195,198,200,201,202,204,207] 0 (fromRows matrixRows0) (by decide) table0 79 18 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.one_imp [195,200,201,204,207] 0 (fromRows matrixRows0) (by decide) table0 80 26 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextSparse.one_imp [195,198,201,204] 0 (fromRows matrixRows0) (by decide) table0 79 18 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextSparse.one_imp [201,204,207] 0 (fromRows matrixRows0) (by decide) table0 80 26 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 11 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 19 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 11 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextSparse.one_imp [207] 0 (fromRows matrixRows0) (by decide) table0 81 19 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 82 3 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 82 11 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 82 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 82 11 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextSparse.one_imp [201,204,207] 0 (fromRows matrixRows0) (by decide) table0 82 26 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextSparse.one_imp [198,201,204,207,210] 0 (fromRows matrixRows0) (by decide) table0 82 26 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 83 19 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 83 19 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 80 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 80 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 80 105 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 3 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 83 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 83 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 83 105 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 83 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 86 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 87 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 86 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 87 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 90 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 91 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 90 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 91 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 94 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 95 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 94 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 95 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 120 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 122 2 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 122 2 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 120 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 121 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 122 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 121 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.one_imp [336,339] 0 (fromRows matrixRows0) (by decide) table0 122 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 65 0 1 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 65 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 66 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 67 1 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.one_imp [174,178,182] 0 (fromRows matrixRows0) (by decide) table0 68 1 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.one_imp [174,178,180,182] 0 (fromRows matrixRows0) (by decide) table0 69 2 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.one_imp [174,178] 0 (fromRows matrixRows0) (by decide) table0 68 1 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.one_imp [174,178,182] 0 (fromRows matrixRows0) (by decide) table0 69 2 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextSparse.one_imp [178] 0 (fromRows matrixRows0) (by decide) table0 68 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextSparse.one_imp [178] 0 (fromRows matrixRows0) (by decide) table0 68 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextSparse.one_imp [183] 0 (fromRows matrixRows0) (by decide) table0 70 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 70 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.one_imp [174,177,180,182,183,184,185,186,189] 0 (fromRows matrixRows0) (by decide) table0 71 10 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.one_imp [180,183,184,185,188] 0 (fromRows matrixRows0) (by decide) table0 72 10 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.one_imp [174,178,180,182,183,186,189] 0 (fromRows matrixRows0) (by decide) table0 71 18 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.one_imp [180,183,184,185,188,189] 0 (fromRows matrixRows0) (by decide) table0 72 10 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 71 113 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 71 113 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 84 113 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 84 120 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.one_imp [183,189,190,191,192] 0 (fromRows matrixRows0) (by decide) table0 72 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 73 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 73 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 74 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 74 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 78 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextSparse.one_imp [195] 0 (fromRows matrixRows0) (by decide) table0 78 18 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [195] 0 (fromRows matrixRows0) (by decide) table0 74 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 76 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 76 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 76 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 77 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextSparse.one_imp [198] 0 (fromRows matrixRows0) (by decide) table0 78 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 77 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 78 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 77 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.one_imp [189,192,195,197,198,200] 0 (fromRows matrixRows0) (by decide) table0 76 10 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextSparse.one_imp [195,198] 0 (fromRows matrixRows0) (by decide) table0 77 18 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 78 19 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.one_imp [195,198,201,204] 0 (fromRows matrixRows0) (by decide) table0 78 26 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 78 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 80 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 80 19 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [204,207] 0 (fromRows matrixRows0) (by decide) table0 78 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 79 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 80 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 79 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 80 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified0_06
