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

private def set3_15_00 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 79 105 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 79 112 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 79 105 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210] 3 fast_matrixRows3 79 112 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_15_00_ok : set3_15_00 = true := by decide +kernel

private def set3_15_01 : Bool :=
  ((NextSparse.one [204,207,210,213] 3 fast_matrixRows3 80 3 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210] 3 fast_matrixRows3 80 11 120 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,213] 3 fast_matrixRows3 80 18 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 82 105 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_15_01_ok : set3_15_01 = true := by decide +kernel

private def set3_15_02 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 82 112 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 83 3 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [213,216,219] 3 fast_matrixRows3 82 112 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213] 3 fast_matrixRows3 83 3 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_15_02_ok : set3_15_02 = true := by decide +kernel

private def set3_15_03 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 87 105 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 87 112 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,213,214,215,216,217,219,220,221,222,224,225,226,227,228,229,231,232,233,234] 3 fast_matrixRows3 88 2 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [231,234] 3 fast_matrixRows3 87 112 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_15_03_ok : set3_15_03 = true := by decide +kernel

private def set3_15_04 : Bool :=
  ((NextSparse.one [333,336,339,342,345,348] 3 fast_matrixRows3 124 0 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [333,336,339] 3 fast_matrixRows3 122 0 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [333,336,339,342] 3 fast_matrixRows3 123 0 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [339,342,345] 3 fast_matrixRows3 124 0 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_15_04_ok : set3_15_04 = true := by decide +kernel

private def set3_15_05 : Bool :=
  ((NextSparse.one [186] 3 fast_matrixRows3 72 4 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186] 3 fast_matrixRows3 72 4 128 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [189,192,195,198] 3 fast_matrixRows3 75 26 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [339,342,345] 3 fast_matrixRows3 124 112 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_15_05_ok : set3_15_05 = true := by decide +kernel

private def set3_15_06 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 75 12 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 75 15 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [192,198] 3 fast_matrixRows3 75 12 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195,198] 3 fast_matrixRows3 75 15 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_15_06_ok : set3_15_06 = true := by decide +kernel

private def set3_15_07 : Bool :=
  ((NextSparse.one [189,192] 3 fast_matrixRows3 75 26 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 124 112 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [189,192,195,198] 3 fast_matrixRows3 75 20 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 30 121 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_15_07_ok : set3_15_07 = true := by decide +kernel

private def set3_15_08 : Bool :=
  ((NextSparse.one [201,204,205] 3 fast_matrixRows3 77 128 111 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 77 105 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 77 113 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,205] 3 fast_matrixRows3 77 128 121 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_15_08_ok : set3_15_08 = true := by decide +kernel

private def set3_15_09 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 80 105 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,215] 3 fast_matrixRows3 80 112 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 80 105 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213] 3 fast_matrixRows3 80 112 121 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_15_09_ok : set3_15_09 = true := by decide +kernel

private def set3_15_10 : Bool :=
  ((NextSparse.one [204,207,210,212,213,215,216,217] 3 fast_matrixRows3 82 2 87 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,215,216] 3 fast_matrixRows3 83 10 87 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,210,212,213,214,215,216,217,218,219] 3 fast_matrixRows3 82 2 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,212,213,214,215,216,217] 3 fast_matrixRows3 83 10 121 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_15_10_ok : set3_15_10 = true := by decide +kernel

private def set3_15_11 : Bool :=
  ((NextSparse.one [204,207,210,213,215,216,217,219,220,222] 3 fast_matrixRows3 85 10 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,219,220,222,224,225] 3 fast_matrixRows3 86 10 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,213,215,216,217,219,220,222,223,224,225] 3 fast_matrixRows3 85 10 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,214,216,219,220,222,224,225,228] 3 fast_matrixRows3 86 10 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_15_11_ok : set3_15_11 = true := by decide +kernel

private def set3_15_12 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 74 12 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189] 3 fast_matrixRows3 74 15 120 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 125 112 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 126 2 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_15_12_ok : set3_15_12 = true := by decide +kernel

private def set3_15_13 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 77 129 119 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 77 136 119 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 77 105 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 77 113 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_15_13_ok : set3_15_13 = true := by decide +kernel

private def set3_15_14 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 75 21 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201] 3 fast_matrixRows3 76 20 128 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 75 24 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 75 25 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_15_14_ok : set3_15_14 = true := by decide +kernel

private def set3_15_15 : Bool :=
  ((NextSparse.one [192,195,198,201] 3 fast_matrixRows3 76 23 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189,192,193,194,195,197,198,201,204,207] 3 fast_matrixRows3 76 19 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [189,195,198,201,204] 3 fast_matrixRows3 77 26 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192,195,198,201,204,207] 3 fast_matrixRows3 77 26 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_15_15_ok : set3_15_15 = true := by decide +kernel

private def set3_15_16 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 76 29 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 30 128 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 76 68 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 87 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_15_16_ok : set3_15_16 = true := by decide +kernel

private def set3_15_17 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 77 121 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 77 129 128 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [205] 3 fast_matrixRows3 77 136 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,214] 3 fast_matrixRows3 80 112 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_15_17_ok : set3_15_17 = true := by decide +kernel

private def set3_15_18 : Bool :=
  ((NextSparse.one [198,201,204,207,210,212,213,216] 3 fast_matrixRows3 81 18 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,210,212,213,214,215,216,217,218,219,222] 3 fast_matrixRows3 83 10 128 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207] 3 fast_matrixRows3 80 105 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213] 3 fast_matrixRows3 81 11 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_15_18_ok : set3_15_18 = true := by decide +kernel

private def set3_15_19 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 81 105 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216] 3 fast_matrixRows3 81 112 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210] 3 fast_matrixRows3 81 105 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,214,216,217] 3 fast_matrixRows3 81 112 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_15_19_ok : set3_15_19 = true := by decide +kernel

private def set3_15_20 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 75 22 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,217,219,220,222,225,228,231,232,234,237] 3 fast_matrixRows3 89 0 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,212,213,214,215,216,217,219,220,222] 3 fast_matrixRows3 84 10 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,217,219,220,222,223,225,228,231,232,234,237,240] 3 fast_matrixRows3 89 0 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_15_20_ok : set3_15_20 = true := by decide +kernel

private def set3_15_21 : Bool :=
  ((NextSparse.one [330,333,336,339] 3 fast_matrixRows3 122 0 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [330,333,336,339,342] 3 fast_matrixRows3 122 0 128 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [333,336,339,342] 3 fast_matrixRows3 123 2 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [333,336,339,342] 3 fast_matrixRows3 124 1 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_15_21_ok : set3_15_21 = true := by decide +kernel

private theorem join3_15 : ((((set3_15_00 &&
    set3_15_01) &&
    (set3_15_02 &&
    (set3_15_03 &&
    set3_15_04))) &&
    ((set3_15_05 &&
    (set3_15_06 &&
    set3_15_07)) &&
    (set3_15_08 &&
    (set3_15_09 &&
    set3_15_10)))) &&
    (((set3_15_11 &&
    set3_15_12) &&
    (set3_15_13 &&
    (set3_15_14 &&
    set3_15_15))) &&
    ((set3_15_16 &&
    (set3_15_17 &&
    set3_15_18)) &&
    (set3_15_19 &&
    (set3_15_20 &&
    set3_15_21))))) = true := by
  simp only [set3_15_00_ok, set3_15_01_ok, set3_15_02_ok, set3_15_03_ok, set3_15_04_ok, set3_15_05_ok, set3_15_06_ok, set3_15_07_ok, set3_15_08_ok, set3_15_09_ok, set3_15_10_ok, set3_15_11_ok, set3_15_12_ok, set3_15_13_ok, set3_15_14_ok, set3_15_15_ok, set3_15_16_ok, set3_15_17_ok, set3_15_18_ok, set3_15_19_ok, set3_15_20_ok, set3_15_21_ok, Bool.and_true]

theorem verified3_15 : sliceCheck 3 matrixRows3 group3_15 = true := by
  rw [← quickCheck_eq]
  have h := join3_15
  simp only [set3_15_00, set3_15_01, set3_15_02, set3_15_03, set3_15_04, set3_15_05, set3_15_06, set3_15_07, set3_15_08, set3_15_09, set3_15_10, set3_15_11, set3_15_12, set3_15_13, set3_15_14, set3_15_15, set3_15_16, set3_15_17, set3_15_18, set3_15_19, set3_15_20, set3_15_21, fast_matrixRows3_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows3 matrix3_well
  rw [matrix3_rows] at table0
  simp only [quickCheck, group3_15, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 79 105 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 79 112 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 79 105 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.one_imp [207,210] 3 (fromRows matrixRows3) (by decide) table0 79 112 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextSparse.one_imp [204,207,210,213] 3 (fromRows matrixRows3) (by decide) table0 80 3 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1,
    NextSparse.one_imp [204,207,210] 3 (fromRows matrixRows3) (by decide) table0 80 11 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2,
    NextSparse.one_imp [201,204,207,210,213] 3 (fromRows matrixRows3) (by decide) table0 80 18 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 82 105 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 82 112 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 83 3 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextSparse.one_imp [213,216,219] 3 (fromRows matrixRows3) (by decide) table0 82 112 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextSparse.one_imp [213] 3 (fromRows matrixRows3) (by decide) table0 83 3 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 87 105 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 87 112 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextSparse.one_imp [204,207,210,213,214,215,216,217,219,220,221,222,224,225,226,227,228,229,231,232,233,234] 3 (fromRows matrixRows3) (by decide) table0 88 2 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextSparse.one_imp [231,234] 3 (fromRows matrixRows3) (by decide) table0 87 112 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextSparse.one_imp [333,336,339,342,345,348] 3 (fromRows matrixRows3) (by decide) table0 124 0 121 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextSparse.one_imp [333,336,339] 3 (fromRows matrixRows3) (by decide) table0 122 0 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextSparse.one_imp [333,336,339,342] 3 (fromRows matrixRows3) (by decide) table0 123 0 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextSparse.one_imp [339,342,345] 3 (fromRows matrixRows3) (by decide) table0 124 0 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextSparse.one_imp [186] 3 (fromRows matrixRows3) (by decide) table0 72 4 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextSparse.one_imp [186] 3 (fromRows matrixRows3) (by decide) table0 72 4 128 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextSparse.one_imp [189,192,195,198] 3 (fromRows matrixRows3) (by decide) table0 75 26 128 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.one_imp [339,342,345] 3 (fromRows matrixRows3) (by decide) table0 124 112 128 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 75 12 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 75 15 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextSparse.one_imp [192,198] 3 (fromRows matrixRows3) (by decide) table0 75 12 128 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.one_imp [192,195,198] 3 (fromRows matrixRows3) (by decide) table0 75 15 128 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.one_imp [189,192] 3 (fromRows matrixRows3) (by decide) table0 75 26 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 124 112 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.one_imp [189,192,195,198] 3 (fromRows matrixRows3) (by decide) table0 75 20 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 30 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextSparse.one_imp [201,204,205] 3 (fromRows matrixRows3) (by decide) table0 77 128 111 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 105 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 113 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.one_imp [204,205] 3 (fromRows matrixRows3) (by decide) table0 77 128 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 105 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.one_imp [207,210,213,215] 3 (fromRows matrixRows3) (by decide) table0 80 112 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 105 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [210,213] 3 (fromRows matrixRows3) (by decide) table0 80 112 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.one_imp [204,207,210,212,213,215,216,217] 3 (fromRows matrixRows3) (by decide) table0 82 2 87 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextSparse.one_imp [207,210,213,215,216] 3 (fromRows matrixRows3) (by decide) table0 83 10 87 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.one_imp [198,201,204,207,210,212,213,214,215,216,217,218,219] 3 (fromRows matrixRows3) (by decide) table0 82 2 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.one_imp [201,204,207,210,212,213,214,215,216,217] 3 (fromRows matrixRows3) (by decide) table0 83 10 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.one_imp [204,207,210,213,215,216,217,219,220,222] 3 (fromRows matrixRows3) (by decide) table0 85 10 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.one_imp [207,210,213,216,219,220,222,224,225] 3 (fromRows matrixRows3) (by decide) table0 86 10 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.one_imp [204,207,210,213,215,216,217,219,220,222,223,224,225] 3 (fromRows matrixRows3) (by decide) table0 85 10 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.one_imp [204,207,210,213,214,216,219,220,222,224,225,228] 3 (fromRows matrixRows3) (by decide) table0 86 10 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 74 12 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1,
    NextSparse.one_imp [189] 3 (fromRows matrixRows3) (by decide) table0 74 15 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 125 112 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 126 2 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 129 119 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 136 119 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 105 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 113 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 75 21 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.one_imp [195,198,201] 3 (fromRows matrixRows3) (by decide) table0 76 20 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 75 24 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 75 25 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.one_imp [192,195,198,201] 3 (fromRows matrixRows3) (by decide) table0 76 23 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.one_imp [186,189,192,193,194,195,197,198,201,204,207] 3 (fromRows matrixRows3) (by decide) table0 76 19 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [189,195,198,201,204] 3 (fromRows matrixRows3) (by decide) table0 77 26 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [189,192,195,198,201,204,207] 3 (fromRows matrixRows3) (by decide) table0 77 26 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 29 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 30 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 68 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 87 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 121 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 129 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.one_imp [205] 3 (fromRows matrixRows3) (by decide) table0 77 136 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.one_imp [207,210,213,214] 3 (fromRows matrixRows3) (by decide) table0 80 112 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextSparse.one_imp [198,201,204,207,210,212,213,216] 3 (fromRows matrixRows3) (by decide) table0 81 18 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.one_imp [198,201,204,207,210,212,213,214,215,216,217,218,219,222] 3 (fromRows matrixRows3) (by decide) table0 83 10 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.one_imp [207] 3 (fromRows matrixRows3) (by decide) table0 80 105 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [210,213] 3 (fromRows matrixRows3) (by decide) table0 81 11 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 105 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextSparse.one_imp [213,216] 3 (fromRows matrixRows3) (by decide) table0 81 112 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.one_imp [210] 3 (fromRows matrixRows3) (by decide) table0 81 105 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.one_imp [210,213,214,216,217] 3 (fromRows matrixRows3) (by decide) table0 81 112 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 75 22 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextSparse.one_imp [207,210,213,216,217,219,220,222,225,228,231,232,234,237] 3 (fromRows matrixRows3) (by decide) table0 89 0 121 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.one_imp [204,207,210,212,213,214,215,216,217,219,220,222] 3 (fromRows matrixRows3) (by decide) table0 84 10 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [207,210,213,216,217,219,220,222,223,225,228,231,232,234,237,240] 3 (fromRows matrixRows3) (by decide) table0 89 0 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.one_imp [330,333,336,339] 3 (fromRows matrixRows3) (by decide) table0 122 0 121 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.one_imp [330,333,336,339,342] 3 (fromRows matrixRows3) (by decide) table0 122 0 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.one_imp [333,336,339,342] 3 (fromRows matrixRows3) (by decide) table0 123 2 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.one_imp [333,336,339,342] 3 (fromRows matrixRows3) (by decide) table0 124 1 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified3_15
