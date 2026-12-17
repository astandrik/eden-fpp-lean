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

private def set0_02_00 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 150 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 151 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 152 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 153 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_02_00_ok : set0_02_00 = true := by decide +kernel

private def set0_02_01 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 154 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 155 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 69 121 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 69 128 2 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_02_01_ok : set0_02_01 = true := by decide +kernel

private def set0_02_02 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 66 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 67 10 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 66 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [174,180,182,183,186,189] 0 fast_matrixRows0 71 18 2 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_02_02_ok : set0_02_02 = true := by decide +kernel

private def set0_02_03 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 67 3 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [330,333,336,337,338,339,340,341,342,345] 0 fast_matrixRows0 123 11 1 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 67 112 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [174] 0 fast_matrixRows0 67 112 2 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_02_03_ok : set0_02_03 = true := by decide +kernel

private def set0_02_04 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 70 121 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [185,188] 0 fast_matrixRows0 70 128 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 70 121 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 70 128 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_02_04_ok : set0_02_04 = true := by decide +kernel

private def set0_02_05 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 83 105 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 83 113 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 85 3 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216,219,222] 0 fast_matrixRows0 85 11 2 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_02_05_ok : set0_02_05 = true := by decide +kernel

private def set0_02_06 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 86 3 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 88 112 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 91 2 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 92 2 2 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_02_06_ok : set0_02_06 = true := by decide +kernel

private def set0_02_07 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 86 105 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 86 112 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 87 112 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 87 105 2 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_02_07_ok : set0_02_07 = true := by decide +kernel

private def set0_02_08 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 89 112 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 90 112 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [324,327,330] 0 fast_matrixRows0 120 2 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 120 105 2 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_02_08_ok : set0_02_08 = true := by decide +kernel

private def set0_02_09 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 91 105 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 91 112 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 92 105 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 92 112 2 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_02_09_ok : set0_02_09 = true := by decide +kernel

private def set0_02_10 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 120 112 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 121 3 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 121 105 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 121 112 2 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_02_10_ok : set0_02_10 = true := by decide +kernel

private def set0_02_11 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 121 10 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 123 18 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 122 105 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 123 18 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_02_11_ok : set0_02_11 = true := by decide +kernel

private def set0_02_12 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 122 112 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [174] 0 fast_matrixRows0 68 2 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 69 10 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [174,180,182,183] 0 fast_matrixRows0 70 10 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_02_12_ok : set0_02_12 = true := by decide +kernel

private def set0_02_13 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 68 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 69 3 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [177] 0 fast_matrixRows0 68 105 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [177,178,180,182,183] 0 fast_matrixRows0 69 3 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_02_13_ok : set0_02_13 = true := by decide +kernel

private def set0_02_14 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 69 113 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 69 105 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 69 105 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 69 113 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_02_14_ok : set0_02_14 = true := by decide +kernel

private def set0_02_15 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 70 113 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183] 0 fast_matrixRows0 71 3 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 70 113 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186] 0 fast_matrixRows0 71 3 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_02_15_ok : set0_02_15 = true := by decide +kernel

private def set0_02_16 : Bool :=
  ((NextSparse.one [186] 0 fast_matrixRows0 72 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183] 0 fast_matrixRows0 72 18 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [186,189] 0 fast_matrixRows0 72 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,184,185,186,187,188,189,190,191,192] 0 fast_matrixRows0 73 10 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_02_16_ok : set0_02_16 = true := by decide +kernel

private def set0_02_17 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 72 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 73 3 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 72 105 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 73 3 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_02_17_ok : set0_02_17 = true := by decide +kernel

private def set0_02_18 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 73 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 73 105 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 74 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 74 105 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_02_18_ok : set0_02_18 = true := by decide +kernel

private def set0_02_19 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 74 3 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,190,192] 0 fast_matrixRows0 74 11 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 75 3 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192] 0 fast_matrixRows0 75 11 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_02_19_ok : set0_02_19 = true := by decide +kernel

private def set0_02_20 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 75 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198] 0 fast_matrixRows0 77 10 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 75 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 75 112 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_02_20_ok : set0_02_20 = true := by decide +kernel

private def set0_02_21 : Bool :=
  ((NextSparse.one [189,192,195,197,198,200,203] 0 fast_matrixRows0 76 2 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 77 3 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 77 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195,198,201,204] 0 fast_matrixRows0 79 18 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_02_21_ok : set0_02_21 = true := by decide +kernel

private def set0_02_22 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 77 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 77 112 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 77 112 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195,198,201,203,204,207] 0 fast_matrixRows0 79 18 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_02_22_ok : set0_02_22 = true := by decide +kernel

private def set0_02_23 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 78 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 79 3 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 80 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 78 105 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_02_23_ok : set0_02_23 = true := by decide +kernel

private theorem join0_02 : ((((set0_02_00 &&
    (set0_02_01 &&
    set0_02_02)) &&
    (set0_02_03 &&
    (set0_02_04 &&
    set0_02_05))) &&
    ((set0_02_06 &&
    (set0_02_07 &&
    set0_02_08)) &&
    (set0_02_09 &&
    (set0_02_10 &&
    set0_02_11)))) &&
    (((set0_02_12 &&
    (set0_02_13 &&
    set0_02_14)) &&
    (set0_02_15 &&
    (set0_02_16 &&
    set0_02_17))) &&
    ((set0_02_18 &&
    (set0_02_19 &&
    set0_02_20)) &&
    (set0_02_21 &&
    (set0_02_22 &&
    set0_02_23))))) = true := by
  simp only [set0_02_00_ok, set0_02_01_ok, set0_02_02_ok, set0_02_03_ok, set0_02_04_ok, set0_02_05_ok, set0_02_06_ok, set0_02_07_ok, set0_02_08_ok, set0_02_09_ok, set0_02_10_ok, set0_02_11_ok, set0_02_12_ok, set0_02_13_ok, set0_02_14_ok, set0_02_15_ok, set0_02_16_ok, set0_02_17_ok, set0_02_18_ok, set0_02_19_ok, set0_02_20_ok, set0_02_21_ok, set0_02_22_ok, set0_02_23_ok, Bool.and_true]

theorem verified0_02 : sliceCheck 0 matrixRows0 group0_02 = true := by
  rw [← quickCheck_eq]
  have h := join0_02
  simp only [set0_02_00, set0_02_01, set0_02_02, set0_02_03, set0_02_04, set0_02_05, set0_02_06, set0_02_07, set0_02_08, set0_02_09, set0_02_10, set0_02_11, set0_02_12, set0_02_13, set0_02_14, set0_02_15, set0_02_16, set0_02_17, set0_02_18, set0_02_19, set0_02_20, set0_02_21, set0_02_22, set0_02_23, fast_matrixRows0_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows0 matrix0_well
  rw [matrix0_rows] at table0
  simp only [quickCheck, group0_02, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 150 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 151 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 152 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 153 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 154 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 155 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 69 121 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 69 128 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 66 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 67 10 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 66 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextSparse.one_imp [174,180,182,183,186,189] 0 (fromRows matrixRows0) (by decide) table0 71 18 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 67 3 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextSparse.one_imp [330,333,336,337,338,339,340,341,342,345] 0 (fromRows matrixRows0) (by decide) table0 123 11 1 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 67 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextSparse.one_imp [174] 0 (fromRows matrixRows0) (by decide) table0 67 112 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 70 121 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextSparse.one_imp [185,188] 0 (fromRows matrixRows0) (by decide) table0 70 128 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 70 121 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 70 128 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 83 105 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 83 113 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 85 3 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextSparse.one_imp [216,219,222] 0 (fromRows matrixRows0) (by decide) table0 85 11 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 86 3 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 88 112 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 91 2 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 92 2 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 86 105 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 86 112 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 87 112 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 87 105 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 89 112 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 90 112 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.one_imp [324,327,330] 0 (fromRows matrixRows0) (by decide) table0 120 2 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 120 105 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 91 105 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 91 112 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 92 105 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 92 112 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 120 112 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 121 3 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 121 105 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 121 112 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 121 10 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 123 18 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 122 105 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 123 18 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 122 112 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.one_imp [174] 0 (fromRows matrixRows0) (by decide) table0 68 2 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 69 10 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.one_imp [174,180,182,183] 0 (fromRows matrixRows0) (by decide) table0 70 10 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 68 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 69 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.one_imp [177] 0 (fromRows matrixRows0) (by decide) table0 68 105 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.one_imp [177,178,180,182,183] 0 (fromRows matrixRows0) (by decide) table0 69 3 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 69 113 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 69 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 69 105 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 69 113 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 70 113 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.one_imp [183] 0 (fromRows matrixRows0) (by decide) table0 71 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 70 113 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.one_imp [183,186] 0 (fromRows matrixRows0) (by decide) table0 71 3 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.one_imp [186] 0 (fromRows matrixRows0) (by decide) table0 72 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.one_imp [183] 0 (fromRows matrixRows0) (by decide) table0 72 18 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.one_imp [186,189] 0 (fromRows matrixRows0) (by decide) table0 72 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.one_imp [183,184,185,186,187,188,189,190,191,192] 0 (fromRows matrixRows0) (by decide) table0 73 10 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 72 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 73 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 72 105 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 73 3 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 73 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 73 105 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 74 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 74 105 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 74 3 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.one_imp [189,190,192] 0 (fromRows matrixRows0) (by decide) table0 74 11 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 75 3 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.one_imp [192] 0 (fromRows matrixRows0) (by decide) table0 75 11 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 75 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.one_imp [195,198] 0 (fromRows matrixRows0) (by decide) table0 77 10 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 75 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 75 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.one_imp [189,192,195,197,198,200,203] 0 (fromRows matrixRows0) (by decide) table0 76 2 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 77 3 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 77 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.one_imp [192,195,198,201,204] 0 (fromRows matrixRows0) (by decide) table0 79 18 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 77 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 77 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 77 112 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [192,195,198,201,203,204,207] 0 (fromRows matrixRows0) (by decide) table0 79 18 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 78 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 79 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 80 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 78 105 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified0_02
