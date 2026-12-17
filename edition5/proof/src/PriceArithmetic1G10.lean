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

private def set1_10_00 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 104 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 104 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 105 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 105 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_10_00_ok : set1_10_00 = true := by decide +kernel

private def set1_10_01 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 106 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [288] 1 fast_matrixRows1 106 0 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 107 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 107 0 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_10_01_ok : set1_10_01 = true := by decide +kernel

private def set1_10_02 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 106 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 106 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 107 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 107 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_10_02_ok : set1_10_02 = true := by decide +kernel

private def set1_10_03 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 108 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 108 0 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 109 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 109 0 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_10_03_ok : set1_10_03 = true := by decide +kernel

private def set1_10_04 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 108 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 108 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 109 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 109 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_10_04_ok : set1_10_04 = true := by decide +kernel

private def set1_10_05 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 110 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 110 0 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 111 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 111 0 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_10_05_ok : set1_10_05 = true := by decide +kernel

private def set1_10_06 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 110 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 110 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 111 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 111 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_10_06_ok : set1_10_06 = true := by decide +kernel

private def set1_10_07 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 112 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 112 0 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 113 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 113 0 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_10_07_ok : set1_10_07 = true := by decide +kernel

private def set1_10_08 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 112 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 112 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 113 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 113 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_10_08_ok : set1_10_08 = true := by decide +kernel

private def set1_10_09 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 114 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 114 0 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 115 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 115 0 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_10_09_ok : set1_10_09 = true := by decide +kernel

private def set1_10_10 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 114 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 114 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 115 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 115 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_10_10_ok : set1_10_10 = true := by decide +kernel

private def set1_10_11 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 116 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 116 0 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 117 1 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 117 1 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_10_11_ok : set1_10_11 = true := by decide +kernel

private def set1_10_12 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 116 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 116 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 117 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 117 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_10_12_ok : set1_10_12 = true := by decide +kernel

private def set1_10_13 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 117 112 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 118 112 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 124 105 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 124 112 2 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_10_13_ok : set1_10_13 = true := by decide +kernel

private def set1_10_14 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 119 0 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 118 1 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 119 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 119 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_10_14_ok : set1_10_14 = true := by decide +kernel

private def set1_10_15 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 118 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 118 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 119 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 119 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_10_15_ok : set1_10_15 = true := by decide +kernel

private def set1_10_16 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 120 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 120 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 122 1 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [336] 1 fast_matrixRows1 122 1 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_10_16_ok : set1_10_16 = true := by decide +kernel

private def set1_10_17 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 121 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 121 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [333] 1 fast_matrixRows1 121 0 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [330,333,336,339] 1 fast_matrixRows1 121 0 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_10_17_ok : set1_10_17 = true := by decide +kernel

private def set1_10_18 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 118 1 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [321,324,327,329,330,332,333,334,335,336,338,339] 1 fast_matrixRows1 121 2 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 121 105 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 121 112 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_10_18_ok : set1_10_18 = true := by decide +kernel

private def set1_10_19 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 120 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [327,330,333] 1 fast_matrixRows1 120 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 122 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [330,333,336,339] 1 fast_matrixRows1 122 2 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_10_19_ok : set1_10_19 = true := by decide +kernel

private def set1_10_20 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 122 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [333,336,339,342] 1 fast_matrixRows1 123 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 122 112 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [336,339] 1 fast_matrixRows1 122 112 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_10_20_ok : set1_10_20 = true := by decide +kernel

private def set1_10_21 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 123 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 123 0 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [333,336,339] 1 fast_matrixRows1 123 0 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 123 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_10_21_ok : set1_10_21 = true := by decide +kernel

private def set1_10_22 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 123 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 125 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 125 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [339,342,345] 1 fast_matrixRows1 125 0 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_10_22_ok : set1_10_22 = true := by decide +kernel

private def set1_10_23 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 124 2 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [339] 1 fast_matrixRows1 124 2 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 127 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 127 0 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_10_23_ok : set1_10_23 = true := by decide +kernel

private theorem join1_10 : ((((set1_10_00 &&
    (set1_10_01 &&
    set1_10_02)) &&
    (set1_10_03 &&
    (set1_10_04 &&
    set1_10_05))) &&
    ((set1_10_06 &&
    (set1_10_07 &&
    set1_10_08)) &&
    (set1_10_09 &&
    (set1_10_10 &&
    set1_10_11)))) &&
    (((set1_10_12 &&
    (set1_10_13 &&
    set1_10_14)) &&
    (set1_10_15 &&
    (set1_10_16 &&
    set1_10_17))) &&
    ((set1_10_18 &&
    (set1_10_19 &&
    set1_10_20)) &&
    (set1_10_21 &&
    (set1_10_22 &&
    set1_10_23))))) = true := by
  simp only [set1_10_00_ok, set1_10_01_ok, set1_10_02_ok, set1_10_03_ok, set1_10_04_ok, set1_10_05_ok, set1_10_06_ok, set1_10_07_ok, set1_10_08_ok, set1_10_09_ok, set1_10_10_ok, set1_10_11_ok, set1_10_12_ok, set1_10_13_ok, set1_10_14_ok, set1_10_15_ok, set1_10_16_ok, set1_10_17_ok, set1_10_18_ok, set1_10_19_ok, set1_10_20_ok, set1_10_21_ok, set1_10_22_ok, set1_10_23_ok, Bool.and_true]

theorem verified1_10 : sliceCheck 1 matrixRows1 group1_10 = true := by
  rw [← quickCheck_eq]
  have h := join1_10
  simp only [set1_10_00, set1_10_01, set1_10_02, set1_10_03, set1_10_04, set1_10_05, set1_10_06, set1_10_07, set1_10_08, set1_10_09, set1_10_10, set1_10_11, set1_10_12, set1_10_13, set1_10_14, set1_10_15, set1_10_16, set1_10_17, set1_10_18, set1_10_19, set1_10_20, set1_10_21, set1_10_22, set1_10_23, fast_matrixRows1_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows1 matrix1_well
  rw [matrix1_rows] at table0
  simp only [quickCheck, group1_10, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 104 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 104 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 105 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 105 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 106 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.one_imp [288] 1 (fromRows matrixRows1) (by decide) table0 106 0 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 107 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 107 0 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 106 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 106 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 107 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 107 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 108 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 108 0 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 109 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 109 0 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 108 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 108 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 109 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 109 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 110 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 110 0 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 111 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 111 0 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 110 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 110 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 111 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 111 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 112 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 112 0 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 113 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 113 0 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 112 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 112 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 113 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 113 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 114 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 114 0 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 115 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 115 0 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 114 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 114 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 115 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 115 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 116 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 116 0 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 117 1 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 117 1 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 116 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 116 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 117 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 117 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 117 112 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 118 112 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 124 105 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 124 112 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 119 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 118 1 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 119 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 119 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 118 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 118 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 119 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 119 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 120 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 120 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 122 1 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.one_imp [336] 1 (fromRows matrixRows1) (by decide) table0 122 1 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 121 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 121 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [333] 1 (fromRows matrixRows1) (by decide) table0 121 0 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [330,333,336,339] 1 (fromRows matrixRows1) (by decide) table0 121 0 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 118 1 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.one_imp [321,324,327,329,330,332,333,334,335,336,338,339] 1 (fromRows matrixRows1) (by decide) table0 121 2 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 121 105 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 121 112 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 120 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.one_imp [327,330,333] 1 (fromRows matrixRows1) (by decide) table0 120 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 122 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.one_imp [330,333,336,339] 1 (fromRows matrixRows1) (by decide) table0 122 2 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 122 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.one_imp [333,336,339,342] 1 (fromRows matrixRows1) (by decide) table0 123 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 122 112 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [336,339] 1 (fromRows matrixRows1) (by decide) table0 122 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 123 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 123 0 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.one_imp [333,336,339] 1 (fromRows matrixRows1) (by decide) table0 123 0 26 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 123 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 123 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 125 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 125 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [339,342,345] 1 (fromRows matrixRows1) (by decide) table0 125 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 124 2 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.one_imp [339] 1 (fromRows matrixRows1) (by decide) table0 124 2 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 127 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 127 0 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified1_10
