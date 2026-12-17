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

private def set3_02_00 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 92 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 93 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 92 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 93 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_02_00_ok : set3_02_00 = true := by decide +kernel

private def set3_02_01 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 96 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 97 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 96 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 97 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_02_01_ok : set3_02_01 = true := by decide +kernel

private def set3_02_02 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 100 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 101 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 100 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 101 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_02_02_ok : set3_02_02 = true := by decide +kernel

private def set3_02_03 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 104 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 105 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 104 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 105 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_02_03_ok : set3_02_03 = true := by decide +kernel

private def set3_02_04 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 108 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 109 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 108 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 109 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_02_04_ok : set3_02_04 = true := by decide +kernel

private def set3_02_05 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 112 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 113 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 112 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 113 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_02_05_ok : set3_02_05 = true := by decide +kernel

private def set3_02_06 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 116 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 117 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 116 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 117 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_02_06_ok : set3_02_06 = true := by decide +kernel

private def set3_02_07 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 120 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 121 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 120 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 121 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_02_07_ok : set3_02_07 = true := by decide +kernel

private def set3_02_08 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 124 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [339] 3 fast_matrixRows3 123 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 124 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 123 0 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_02_08_ok : set3_02_08 = true := by decide +kernel

private def set3_02_09 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 128 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 128 0 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 122 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 128 0 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_02_09_ok : set3_02_09 = true := by decide +kernel

private def set3_02_10 : Bool :=
  ((NextSparse.one [198,201,204,207,210,212,213] 3 fast_matrixRows3 81 18 4 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207,208,210,211,212,213,215,216,219] 3 fast_matrixRows3 82 18 4 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,213] 3 fast_matrixRows3 81 18 7 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,210,213,215,216] 3 fast_matrixRows3 82 18 7 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_02_10_ok : set3_02_10 = true := by decide +kernel

private def set3_02_11 : Bool :=
  ((NextSparse.one [204,207,210,213,215,216,218,219,220,222] 3 fast_matrixRows3 85 18 4 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,215,216,217,218,219,220,221,222,223,224,225,226,227,228,229,230,231,232,233,234,235,236,237,238,239] 3 fast_matrixRows3 89 0 4 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,210,213,216,219,220,222] 3 fast_matrixRows3 85 18 7 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,217,218,219,220,222,223,225,228,229,230,231,232,233,234,235,236,237] 3 fast_matrixRows3 89 0 7 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_02_11_ok : set3_02_11 = true := by decide +kernel

private def set3_02_12 : Bool :=
  ((NextSparse.one [204,207,210,213,215,216,217,219,220,221,222,223,224,225,226,228,229,231,234] 3 fast_matrixRows3 87 0 5 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,216,217,219,220,222,225,228,229,231,232,234] 3 fast_matrixRows3 88 0 5 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,213,215,216,217,219,220,221,222,223,224,225,226,228,229,231,232,234] 3 fast_matrixRows3 87 0 6 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,215,216,217,219,220,222,225,228,229,231,232,234] 3 fast_matrixRows3 88 0 6 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_02_12_ok : set3_02_12 = true := by decide +kernel

private def set3_02_13 : Bool :=
  ((NextSparse.one [201,204,207,210,213,214,215,216,218,219] 3 fast_matrixRows3 83 18 4 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,213,215,216,217,218,219,222] 3 fast_matrixRows3 84 18 4 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [192,195,198,201,204] 3 fast_matrixRows3 77 18 4 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192,195,196,198,201,204,207] 3 fast_matrixRows3 77 18 7 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_02_13_ok : set3_02_13 = true := by decide +kernel

private def set3_02_14 : Bool :=
  ((NextSparse.one [201,204,207,210,213,215,216] 3 fast_matrixRows3 83 18 7 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,215,216,218,219] 3 fast_matrixRows3 84 18 7 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,213,214,215,216,218,219] 3 fast_matrixRows3 83 18 15 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,213,214,215,216,217,218,219,222] 3 fast_matrixRows3 84 18 15 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_02_14_ok : set3_02_14 = true := by decide +kernel

private def set3_02_15 : Bool :=
  ((NextSparse.one [204,207,210,213,214,216,217,218,219,220,221,222,223,224,225,226,228,231] 3 fast_matrixRows3 86 0 8 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,214,216,217,218,219,220,221,222,223,224,225,226,228,231,232] 3 fast_matrixRows3 86 0 9 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 71 12 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 71 15 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_02_15_ok : set3_02_15 = true := by decide +kernel

private def set3_02_16 : Bool :=
  ((NextSparse.one [204,207,210,213,215,216,217,219,220,221,222,224,225,226,228,229,231,234] 3 fast_matrixRows3 87 0 8 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,216,217,219,220,222,225,228,229,231,234] 3 fast_matrixRows3 88 0 8 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,213,215,216,217,219,220,221,222,223,224,225,226,228,229,231,234] 3 fast_matrixRows3 87 0 9 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,216,217,219,220,222,225,228,229,231,232,234] 3 fast_matrixRows3 88 0 9 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_02_16_ok : set3_02_16 = true := by decide +kernel

private def set3_02_17 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 69 1 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 69 112 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 70 113 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 70 120 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_02_17_ok : set3_02_17 = true := by decide +kernel

private def set3_02_18 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 71 9 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 71 113 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 71 120 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192] 3 fast_matrixRows3 75 20 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_02_18_ok : set3_02_18 = true := by decide +kernel

private def set3_02_19 : Bool :=
  ((NextSparse.one [192,195] 3 fast_matrixRows3 75 11 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192,195,198] 3 fast_matrixRows3 75 23 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [192,195] 3 fast_matrixRows3 75 11 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192,195,198] 3 fast_matrixRows3 75 23 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_02_19_ok : set3_02_19 = true := by decide +kernel

private def set3_02_20 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 76 31 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,189,192] 3 fast_matrixRows3 76 67 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 76 31 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192] 3 fast_matrixRows3 76 67 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_02_20_ok : set3_02_20 = true := by decide +kernel

private def set3_02_21 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 115 112 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 105 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 76 113 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 120 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_02_21_ok : set3_02_21 = true := by decide +kernel

private def set3_02_22 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 77 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 31 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 76 87 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 77 11 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_02_22_ok : set3_02_22 = true := by decide +kernel

private def set3_02_23 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 123 112 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [327,330,333,336,338,339,341,342,344,345,347] 3 fast_matrixRows3 123 1 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [339,342,345] 3 fast_matrixRows3 123 112 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [336,339,342,344,345,347,348] 3 fast_matrixRows3 123 112 129 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_02_23_ok : set3_02_23 = true := by decide +kernel

private theorem join3_02 : ((((set3_02_00 &&
    (set3_02_01 &&
    set3_02_02)) &&
    (set3_02_03 &&
    (set3_02_04 &&
    set3_02_05))) &&
    ((set3_02_06 &&
    (set3_02_07 &&
    set3_02_08)) &&
    (set3_02_09 &&
    (set3_02_10 &&
    set3_02_11)))) &&
    (((set3_02_12 &&
    (set3_02_13 &&
    set3_02_14)) &&
    (set3_02_15 &&
    (set3_02_16 &&
    set3_02_17))) &&
    ((set3_02_18 &&
    (set3_02_19 &&
    set3_02_20)) &&
    (set3_02_21 &&
    (set3_02_22 &&
    set3_02_23))))) = true := by
  simp only [set3_02_00_ok, set3_02_01_ok, set3_02_02_ok, set3_02_03_ok, set3_02_04_ok, set3_02_05_ok, set3_02_06_ok, set3_02_07_ok, set3_02_08_ok, set3_02_09_ok, set3_02_10_ok, set3_02_11_ok, set3_02_12_ok, set3_02_13_ok, set3_02_14_ok, set3_02_15_ok, set3_02_16_ok, set3_02_17_ok, set3_02_18_ok, set3_02_19_ok, set3_02_20_ok, set3_02_21_ok, set3_02_22_ok, set3_02_23_ok, Bool.and_true]

theorem verified3_02 : sliceCheck 3 matrixRows3 group3_02 = true := by
  rw [← quickCheck_eq]
  have h := join3_02
  simp only [set3_02_00, set3_02_01, set3_02_02, set3_02_03, set3_02_04, set3_02_05, set3_02_06, set3_02_07, set3_02_08, set3_02_09, set3_02_10, set3_02_11, set3_02_12, set3_02_13, set3_02_14, set3_02_15, set3_02_16, set3_02_17, set3_02_18, set3_02_19, set3_02_20, set3_02_21, set3_02_22, set3_02_23, fast_matrixRows3_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows3 matrix3_well
  rw [matrix3_rows] at table0
  simp only [quickCheck, group3_02, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 92 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 93 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 92 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 93 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 96 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 97 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 96 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 97 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 100 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 101 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 100 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 101 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 104 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 105 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 104 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 105 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 108 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 109 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 108 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 109 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 112 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 113 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 112 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 113 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 116 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 117 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 116 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 117 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 120 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 121 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 120 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 121 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 124 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.one_imp [339] 3 (fromRows matrixRows3) (by decide) table0 123 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 124 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 123 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 128 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 128 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 122 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 128 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.one_imp [198,201,204,207,210,212,213] 3 (fromRows matrixRows3) (by decide) table0 81 18 4 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.one_imp [195,198,201,204,207,208,210,211,212,213,215,216,219] 3 (fromRows matrixRows3) (by decide) table0 82 18 4 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.one_imp [201,204,207,210,213] 3 (fromRows matrixRows3) (by decide) table0 81 18 7 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [198,201,204,207,210,213,215,216] 3 (fromRows matrixRows3) (by decide) table0 82 18 7 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.one_imp [204,207,210,213,215,216,218,219,220,222] 3 (fromRows matrixRows3) (by decide) table0 85 18 4 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextSparse.one_imp [207,210,213,215,216,217,218,219,220,221,222,223,224,225,226,227,228,229,230,231,232,233,234,235,236,237,238,239] 3 (fromRows matrixRows3) (by decide) table0 89 0 4 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.one_imp [207,210,213,216,219,220,222] 3 (fromRows matrixRows3) (by decide) table0 85 18 7 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.one_imp [207,210,213,216,217,218,219,220,222,223,225,228,229,230,231,232,233,234,235,236,237] 3 (fromRows matrixRows3) (by decide) table0 89 0 7 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.one_imp [204,207,210,213,215,216,217,219,220,221,222,223,224,225,226,228,229,231,234] 3 (fromRows matrixRows3) (by decide) table0 87 0 5 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.one_imp [204,207,210,213,216,217,219,220,222,225,228,229,231,232,234] 3 (fromRows matrixRows3) (by decide) table0 88 0 5 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.one_imp [204,207,210,213,215,216,217,219,220,221,222,223,224,225,226,228,229,231,232,234] 3 (fromRows matrixRows3) (by decide) table0 87 0 6 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.one_imp [204,207,210,213,215,216,217,219,220,222,225,228,229,231,232,234] 3 (fromRows matrixRows3) (by decide) table0 88 0 6 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.one_imp [201,204,207,210,213,214,215,216,218,219] 3 (fromRows matrixRows3) (by decide) table0 83 18 4 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.one_imp [201,204,207,210,213,215,216,217,218,219,222] 3 (fromRows matrixRows3) (by decide) table0 84 18 4 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.one_imp [192,195,198,201,204] 3 (fromRows matrixRows3) (by decide) table0 77 18 4 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.one_imp [189,192,195,196,198,201,204,207] 3 (fromRows matrixRows3) (by decide) table0 77 18 7 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextSparse.one_imp [201,204,207,210,213,215,216] 3 (fromRows matrixRows3) (by decide) table0 83 18 7 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextSparse.one_imp [204,207,210,213,215,216,218,219] 3 (fromRows matrixRows3) (by decide) table0 84 18 7 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextSparse.one_imp [201,204,207,210,213,214,215,216,218,219] 3 (fromRows matrixRows3) (by decide) table0 83 18 15 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextSparse.one_imp [201,204,207,210,213,214,215,216,217,218,219,222] 3 (fromRows matrixRows3) (by decide) table0 84 18 15 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.one_imp [204,207,210,213,214,216,217,218,219,220,221,222,223,224,225,226,228,231] 3 (fromRows matrixRows3) (by decide) table0 86 0 8 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.one_imp [204,207,210,213,214,216,217,218,219,220,221,222,223,224,225,226,228,231,232] 3 (fromRows matrixRows3) (by decide) table0 86 0 9 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 71 12 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 71 15 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.one_imp [204,207,210,213,215,216,217,219,220,221,222,224,225,226,228,229,231,234] 3 (fromRows matrixRows3) (by decide) table0 87 0 8 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.one_imp [204,207,210,213,216,217,219,220,222,225,228,229,231,234] 3 (fromRows matrixRows3) (by decide) table0 88 0 8 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.one_imp [204,207,210,213,215,216,217,219,220,221,222,223,224,225,226,228,229,231,234] 3 (fromRows matrixRows3) (by decide) table0 87 0 9 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.one_imp [204,207,210,213,216,217,219,220,222,225,228,229,231,232,234] 3 (fromRows matrixRows3) (by decide) table0 88 0 9 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 69 1 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 69 112 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 70 113 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 70 120 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 71 9 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 71 113 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 71 120 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [189,192] 3 (fromRows matrixRows3) (by decide) table0 75 20 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.one_imp [192,195] 3 (fromRows matrixRows3) (by decide) table0 75 11 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.one_imp [189,192,195,198] 3 (fromRows matrixRows3) (by decide) table0 75 23 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.one_imp [192,195] 3 (fromRows matrixRows3) (by decide) table0 75 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.one_imp [189,192,195,198] 3 (fromRows matrixRows3) (by decide) table0 75 23 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 31 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.one_imp [183,189,192] 3 (fromRows matrixRows3) (by decide) table0 76 67 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 31 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [189,192] 3 (fromRows matrixRows3) (by decide) table0 76 67 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 115 112 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 105 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 113 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 120 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 31 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 87 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 123 112 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.one_imp [327,330,333,336,338,339,341,342,344,345,347] 3 (fromRows matrixRows3) (by decide) table0 123 1 121 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.one_imp [339,342,345] 3 (fromRows matrixRows3) (by decide) table0 123 112 121 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.one_imp [336,339,342,344,345,347,348] 3 (fromRows matrixRows3) (by decide) table0 123 112 129 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified3_02
