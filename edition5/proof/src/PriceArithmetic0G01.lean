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

private def set0_01_00 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 106 112 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 107 3 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 107 105 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 109 10 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_01_00_ok : set0_01_00 = true := by decide +kernel

private def set0_01_01 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 107 112 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 108 3 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 108 105 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 110 10 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_01_01_ok : set0_01_01 = true := by decide +kernel

private def set0_01_02 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 108 112 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 109 3 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 109 105 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 111 10 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_01_02_ok : set0_01_02 = true := by decide +kernel

private def set0_01_03 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 109 112 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 110 3 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 110 105 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 112 10 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_01_03_ok : set0_01_03 = true := by decide +kernel

private def set0_01_04 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 110 112 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 111 3 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 111 105 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 113 10 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_01_04_ok : set0_01_04 = true := by decide +kernel

private def set0_01_05 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 111 112 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 112 3 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 112 105 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 114 10 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_01_05_ok : set0_01_05 = true := by decide +kernel

private def set0_01_06 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 112 112 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 113 3 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 113 105 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 115 10 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_01_06_ok : set0_01_06 = true := by decide +kernel

private def set0_01_07 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 113 112 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 114 3 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 114 105 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 116 10 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_01_07_ok : set0_01_07 = true := by decide +kernel

private def set0_01_08 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 114 112 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 115 3 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 115 105 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 117 10 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_01_08_ok : set0_01_08 = true := by decide +kernel

private def set0_01_09 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 115 112 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 116 3 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 116 105 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [315,318,321,324,326,327] 0 fast_matrixRows0 118 10 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_01_09_ok : set0_01_09 = true := by decide +kernel

private def set0_01_10 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 116 112 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 117 3 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 119 11 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 119 18 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_01_10_ok : set0_01_10 = true := by decide +kernel

private def set0_01_11 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 117 105 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 117 112 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 118 3 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 118 105 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_01_11_ok : set0_01_11 = true := by decide +kernel

private def set0_01_12 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 118 112 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 119 3 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 119 105 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [327,330] 0 fast_matrixRows0 119 112 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_01_12_ok : set0_01_12 = true := by decide +kernel

private def set0_01_13 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 123 3 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 124 11 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 124 19 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 124 27 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_01_13_ok : set0_01_13 = true := by decide +kernel

private def set0_01_14 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 123 105 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 123 113 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 123 120 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 124 3 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_01_14_ok : set0_01_14 = true := by decide +kernel

private def set0_01_15 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 124 66 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 125 11 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 125 19 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [336,339,342] 0 fast_matrixRows0 125 26 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_01_15_ok : set0_01_15 = true := by decide +kernel

private def set0_01_16 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 124 105 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 124 112 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 125 3 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 126 11 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_01_16_ok : set0_01_16 = true := by decide +kernel

private def set0_01_17 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 125 105 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 125 112 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 126 3 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 126 105 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_01_17_ok : set0_01_17 = true := by decide +kernel

private def set0_01_18 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 126 18 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 126 112 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 128 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 129 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_01_18_ok : set0_01_18 = true := by decide +kernel

private def set0_01_19 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 130 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 131 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 132 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 133 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_01_19_ok : set0_01_19 = true := by decide +kernel

private def set0_01_20 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 134 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 135 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 136 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 137 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_01_20_ok : set0_01_20 = true := by decide +kernel

private def set0_01_21 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 138 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 139 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 140 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 141 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_01_21_ok : set0_01_21 = true := by decide +kernel

private def set0_01_22 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 142 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 143 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 144 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 145 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_01_22_ok : set0_01_22 = true := by decide +kernel

private def set0_01_23 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 146 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 147 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 148 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 149 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_01_23_ok : set0_01_23 = true := by decide +kernel

private theorem join0_01 : ((((set0_01_00 &&
    (set0_01_01 &&
    set0_01_02)) &&
    (set0_01_03 &&
    (set0_01_04 &&
    set0_01_05))) &&
    ((set0_01_06 &&
    (set0_01_07 &&
    set0_01_08)) &&
    (set0_01_09 &&
    (set0_01_10 &&
    set0_01_11)))) &&
    (((set0_01_12 &&
    (set0_01_13 &&
    set0_01_14)) &&
    (set0_01_15 &&
    (set0_01_16 &&
    set0_01_17))) &&
    ((set0_01_18 &&
    (set0_01_19 &&
    set0_01_20)) &&
    (set0_01_21 &&
    (set0_01_22 &&
    set0_01_23))))) = true := by
  simp only [set0_01_00_ok, set0_01_01_ok, set0_01_02_ok, set0_01_03_ok, set0_01_04_ok, set0_01_05_ok, set0_01_06_ok, set0_01_07_ok, set0_01_08_ok, set0_01_09_ok, set0_01_10_ok, set0_01_11_ok, set0_01_12_ok, set0_01_13_ok, set0_01_14_ok, set0_01_15_ok, set0_01_16_ok, set0_01_17_ok, set0_01_18_ok, set0_01_19_ok, set0_01_20_ok, set0_01_21_ok, set0_01_22_ok, set0_01_23_ok, Bool.and_true]

theorem verified0_01 : sliceCheck 0 matrixRows0 group0_01 = true := by
  rw [← quickCheck_eq]
  have h := join0_01
  simp only [set0_01_00, set0_01_01, set0_01_02, set0_01_03, set0_01_04, set0_01_05, set0_01_06, set0_01_07, set0_01_08, set0_01_09, set0_01_10, set0_01_11, set0_01_12, set0_01_13, set0_01_14, set0_01_15, set0_01_16, set0_01_17, set0_01_18, set0_01_19, set0_01_20, set0_01_21, set0_01_22, set0_01_23, fast_matrixRows0_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows0 matrix0_well
  rw [matrix0_rows] at table0
  simp only [quickCheck, group0_01, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 106 112 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 107 3 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 107 105 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 109 10 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 107 112 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 108 3 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 108 105 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 110 10 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 108 112 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 109 3 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 109 105 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 111 10 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 109 112 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 110 3 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 110 105 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 112 10 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 110 112 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 111 3 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 111 105 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 113 10 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 111 112 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 112 3 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 112 105 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 114 10 0 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 112 112 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 113 3 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 113 105 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 115 10 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 113 112 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 114 3 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 114 105 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 116 10 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 114 112 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 115 3 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 115 105 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 117 10 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 115 112 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 116 3 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 116 105 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.one_imp [315,318,321,324,326,327] 0 (fromRows matrixRows0) (by decide) table0 118 10 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 116 112 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 117 3 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 119 11 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 119 18 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 117 105 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 117 112 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 118 3 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 118 105 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 118 112 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 119 3 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 119 105 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.one_imp [327,330] 0 (fromRows matrixRows0) (by decide) table0 119 112 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 123 3 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 124 11 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 124 19 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 124 27 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 123 105 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 123 113 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 123 120 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 124 3 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 124 66 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 125 11 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 125 19 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.one_imp [336,339,342] 0 (fromRows matrixRows0) (by decide) table0 125 26 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 124 105 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 124 112 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 125 3 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 126 11 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 125 105 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 125 112 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 126 3 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 126 105 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 126 18 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 126 112 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 128 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 129 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 130 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 131 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 132 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 133 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 134 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 135 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 136 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 137 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 138 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 139 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 140 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 141 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 142 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 143 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 144 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 145 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 146 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 147 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 148 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 149 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified0_01
