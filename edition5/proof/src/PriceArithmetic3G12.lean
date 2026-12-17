import NextSparse
import NextRough
import HourRows3
import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_12_00 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 94 112 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 94 112 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 80 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213] 3 fast_matrixRows3 80 3 27 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_12_00_ok : set3_12_00 = true := by decide +kernel

private def set3_12_01 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 110 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [297,300] 3 fast_matrixRows3 109 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [300,303] 3 fast_matrixRows3 110 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 109 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_12_01_ok : set3_12_01 = true := by decide +kernel

private def set3_12_02 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 115 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 115 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [312,315] 3 fast_matrixRows3 114 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [315,318] 3 fast_matrixRows3 115 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_12_02_ok : set3_12_02 = true := by decide +kernel

private def set3_12_03 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 119 0 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 120 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 119 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 120 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_12_03_ok : set3_12_03 = true := by decide +kernel

private def set3_12_04 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 125 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 126 2 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 125 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [336,339,342,345,348,351] 3 fast_matrixRows3 125 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_12_04_ok : set3_12_04 = true := by decide +kernel

private def set3_12_05 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 127 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 127 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 127 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 130 0 2 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_12_05_ok : set3_12_05 = true := by decide +kernel

private def set3_12_06 : Bool :=
  ((NextSparse.one [189] 3 fast_matrixRows3 72 11 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189] 3 fast_matrixRows3 72 11 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 72 11 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189] 3 fast_matrixRows3 72 11 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_12_06_ok : set3_12_06 = true := by decide +kernel

private def set3_12_07 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 77 129 106 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,205] 3 fast_matrixRows3 77 136 106 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 77 129 115 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,205] 3 fast_matrixRows3 77 136 115 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_12_07_ok : set3_12_07 = true := by decide +kernel

private def set3_12_08 : Bool :=
  ((NextSparse.one [201,204,207,210,213,216] 3 fast_matrixRows3 81 26 89 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207,210,213] 3 fast_matrixRows3 81 26 106 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [192,195,198,200,201,204,207] 3 fast_matrixRows3 78 66 109 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213] 3 fast_matrixRows3 81 26 109 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_12_08_ok : set3_12_08 = true := by decide +kernel

private def set3_12_09 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 82 68 108 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,212,213,215,216,219] 3 fast_matrixRows3 83 26 108 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 82 68 107 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,210,211,212,213,214,215,216,219,222] 3 fast_matrixRows3 83 26 107 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_12_09_ok : set3_12_09 = true := by decide +kernel

private def set3_12_10 : Bool :=
  ((NextSparse.one [201,204] 3 fast_matrixRows3 77 113 106 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 77 121 106 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 77 113 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,205,209] 3 fast_matrixRows3 77 113 109 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_12_10_ok : set3_12_10 = true := by decide +kernel

private def set3_12_11 : Bool :=
  ((NextSparse.one [210,213] 3 fast_matrixRows3 81 120 109 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,214,215,216,217,218,219] 3 fast_matrixRows3 81 120 106 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226,227,228,229,230,231,232,233,234,235,236,237] 3 fast_matrixRows3 88 0 106 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226,227,228,229,230,231,232,233,234,235,236,237,238] 3 fast_matrixRows3 88 0 109 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_12_11_ok : set3_12_11 = true := by decide +kernel

private def set3_12_12 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 77 121 111 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 0 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,205,207,209] 3 fast_matrixRows3 77 121 114 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 77 121 121 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_12_12_ok : set3_12_12 = true := by decide +kernel

private def set3_12_13 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 2 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 3 0 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 2 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 3 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_12_13_ok : set3_12_13 = true := by decide +kernel

private def set3_12_14 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 6 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 7 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 8 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 9 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_12_14_ok : set3_12_14 = true := by decide +kernel

private def set3_12_15 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 10 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 11 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 12 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 13 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_12_15_ok : set3_12_15 = true := by decide +kernel

private def set3_12_16 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 14 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 15 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 16 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 17 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_12_16_ok : set3_12_16 = true := by decide +kernel

private def set3_12_17 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 18 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 19 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 20 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 21 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_12_17_ok : set3_12_17 = true := by decide +kernel

private def set3_12_18 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 22 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 23 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 24 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 25 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_12_18_ok : set3_12_18 = true := by decide +kernel

private def set3_12_19 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 30 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 31 0 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 30 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 31 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_12_19_ok : set3_12_19 = true := by decide +kernel

private def set3_12_20 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 28 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 29 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 32 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 33 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_12_20_ok : set3_12_20 = true := by decide +kernel

private def set3_12_21 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 38 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 39 0 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 38 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 39 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_12_21_ok : set3_12_21 = true := by decide +kernel

private def set3_12_22 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 36 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 37 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 40 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 41 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_12_22_ok : set3_12_22 = true := by decide +kernel

private def set3_12_23 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 46 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 47 0 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 46 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 47 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_12_23_ok : set3_12_23 = true := by decide +kernel

private theorem join3_12 : ((((set3_12_00 &&
    (set3_12_01 &&
    set3_12_02)) &&
    (set3_12_03 &&
    (set3_12_04 &&
    set3_12_05))) &&
    ((set3_12_06 &&
    (set3_12_07 &&
    set3_12_08)) &&
    (set3_12_09 &&
    (set3_12_10 &&
    set3_12_11)))) &&
    (((set3_12_12 &&
    (set3_12_13 &&
    set3_12_14)) &&
    (set3_12_15 &&
    (set3_12_16 &&
    set3_12_17))) &&
    ((set3_12_18 &&
    (set3_12_19 &&
    set3_12_20)) &&
    (set3_12_21 &&
    (set3_12_22 &&
    set3_12_23))))) = true := by
  simp only [set3_12_00_ok, set3_12_01_ok, set3_12_02_ok, set3_12_03_ok, set3_12_04_ok, set3_12_05_ok, set3_12_06_ok, set3_12_07_ok, set3_12_08_ok, set3_12_09_ok, set3_12_10_ok, set3_12_11_ok, set3_12_12_ok, set3_12_13_ok, set3_12_14_ok, set3_12_15_ok, set3_12_16_ok, set3_12_17_ok, set3_12_18_ok, set3_12_19_ok, set3_12_20_ok, set3_12_21_ok, set3_12_22_ok, set3_12_23_ok, Bool.and_true]

theorem verified3_12 : sliceCheck 3 matrixRows3 group3_12 = true := by
  rw [← quickCheck_eq]
  have h := join3_12
  simp only [set3_12_00, set3_12_01, set3_12_02, set3_12_03, set3_12_04, set3_12_05, set3_12_06, set3_12_07, set3_12_08, set3_12_09, set3_12_10, set3_12_11, set3_12_12, set3_12_13, set3_12_14, set3_12_15, set3_12_16, set3_12_17, set3_12_18, set3_12_19, set3_12_20, set3_12_21, set3_12_22, set3_12_23, fast_matrixRows3_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows3 matrix3_well
  rw [matrix3_rows] at table0
  simp only [quickCheck, group3_12, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 94 112 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 94 112 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.one_imp [204,207,210,213] 3 (fromRows matrixRows3) (by decide) table0 80 3 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 110 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.one_imp [297,300] 3 (fromRows matrixRows3) (by decide) table0 109 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextSparse.one_imp [300,303] 3 (fromRows matrixRows3) (by decide) table0 110 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 109 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 115 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 115 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextSparse.one_imp [312,315] 3 (fromRows matrixRows3) (by decide) table0 114 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextSparse.one_imp [315,318] 3 (fromRows matrixRows3) (by decide) table0 115 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 119 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 120 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 119 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 120 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 125 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 126 2 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 125 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextSparse.one_imp [336,339,342,345,348,351] 3 (fromRows matrixRows3) (by decide) table0 125 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 127 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 127 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 127 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 130 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextSparse.one_imp [189] 3 (fromRows matrixRows3) (by decide) table0 72 11 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextSparse.one_imp [189] 3 (fromRows matrixRows3) (by decide) table0 72 11 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 72 11 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.one_imp [189] 3 (fromRows matrixRows3) (by decide) table0 72 11 120 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 129 106 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextSparse.one_imp [204,205] 3 (fromRows matrixRows3) (by decide) table0 77 136 106 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 129 115 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.one_imp [201,205] 3 (fromRows matrixRows3) (by decide) table0 77 136 115 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.one_imp [201,204,207,210,213,216] 3 (fromRows matrixRows3) (by decide) table0 81 26 89 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.one_imp [195,198,201,204,207,210,213] 3 (fromRows matrixRows3) (by decide) table0 81 26 106 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.one_imp [192,195,198,200,201,204,207] 3 (fromRows matrixRows3) (by decide) table0 78 66 109 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.one_imp [204,207,210,213] 3 (fromRows matrixRows3) (by decide) table0 81 26 109 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 82 68 108 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.one_imp [201,204,207,210,212,213,215,216,219] 3 (fromRows matrixRows3) (by decide) table0 83 26 108 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 82 68 107 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.one_imp [198,201,204,207,210,211,212,213,214,215,216,219,222] 3 (fromRows matrixRows3) (by decide) table0 83 26 107 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.one_imp [201,204] 3 (fromRows matrixRows3) (by decide) table0 77 113 106 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 121 106 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 113 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [198,201,204,205,209] 3 (fromRows matrixRows3) (by decide) table0 77 113 109 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.one_imp [210,213] 3 (fromRows matrixRows3) (by decide) table0 81 120 109 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextSparse.one_imp [210,213,214,215,216,217,218,219] 3 (fromRows matrixRows3) (by decide) table0 81 120 106 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.one_imp [204,207,210,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226,227,228,229,230,231,232,233,234,235,236,237] 3 (fromRows matrixRows3) (by decide) table0 88 0 106 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.one_imp [204,207,210,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226,227,228,229,230,231,232,233,234,235,236,237,238] 3 (fromRows matrixRows3) (by decide) table0 88 0 109 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 121 111 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 0 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.one_imp [198,201,204,205,207,209] 3 (fromRows matrixRows3) (by decide) table0 77 121 114 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 121 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 2 0 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 3 0 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 2 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 3 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 6 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 7 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 8 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 9 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 10 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 11 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 12 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 13 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 14 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 15 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 16 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 17 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 18 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 19 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 20 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 21 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 22 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 23 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 24 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 25 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 30 0 2 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 31 0 2 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 30 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 31 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 28 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 29 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 32 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 33 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 38 0 2 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 39 0 2 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 38 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 39 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 36 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 37 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 40 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 41 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 46 0 2 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 47 0 2 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 46 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 47 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified3_12
