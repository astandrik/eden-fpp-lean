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

private def set3_14_00 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 117 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [318,321,324] 3 fast_matrixRows3 117 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [321,324,327] 3 fast_matrixRows3 118 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [312,315,318,321,323,324,326,327,329,330,332,333,335,336,339] 3 fast_matrixRows3 119 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_14_00_ok : set3_14_00 = true := by decide +kernel

private def set3_14_01 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 128 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 126 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 126 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [348,351,354] 3 fast_matrixRows3 128 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_14_01_ok : set3_14_01 = true := by decide +kernel

private def set3_14_02 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 129 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 130 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [348,351,354,357,360] 3 fast_matrixRows3 129 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 130 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_14_02_ok : set3_14_02 = true := by decide +kernel

private def set3_14_03 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 126 105 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 126 112 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [186] 3 fast_matrixRows3 71 105 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 74 3 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_14_03_ok : set3_14_03 = true := by decide +kernel

private def set3_14_04 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 74 11 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192,198] 3 fast_matrixRows3 75 20 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [189,192] 3 fast_matrixRows3 74 11 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192,195,198,201] 3 fast_matrixRows3 75 20 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_14_04_ok : set3_14_04 = true := by decide +kernel

private def set3_14_05 : Bool :=
  ((NextSparse.one [189,192,195,198,201] 3 fast_matrixRows3 75 23 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 29 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [189,192,195,198] 3 fast_matrixRows3 75 23 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 29 121 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_14_05_ok : set3_14_05 = true := by decide +kernel

private def set3_14_06 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 76 69 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 88 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 76 69 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 88 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_14_06_ok : set3_14_06 = true := by decide +kernel

private def set3_14_07 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 77 105 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204] 3 fast_matrixRows3 77 105 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,209,210,212] 3 fast_matrixRows3 79 2 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,212] 3 fast_matrixRows3 80 10 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_14_07_ok : set3_14_07 = true := by decide +kernel

private def set3_14_08 : Bool :=
  ((NextSparse.one [204] 3 fast_matrixRows3 78 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 78 3 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 77 3 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 77 3 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_14_08_ok : set3_14_08 = true := by decide +kernel

private def set3_14_09 : Bool :=
  ((NextSparse.one [204,207] 3 fast_matrixRows3 80 26 29 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207] 3 fast_matrixRows3 80 26 30 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [195,198,201,203,204,205,206,207,209,210,211,212,213,214,215,216,217,218] 3 fast_matrixRows3 81 2 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 81 105 121 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_14_09_ok : set3_14_09 = true := by decide +kernel

private def set3_14_10 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 81 3 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210] 3 fast_matrixRows3 82 3 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,213] 3 fast_matrixRows3 82 3 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213] 3 fast_matrixRows3 81 3 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_14_10_ok : set3_14_10 = true := by decide +kernel

private def set3_14_11 : Bool :=
  ((NextSparse.one [201,204,207,210,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226,227,228,231] 3 fast_matrixRows3 87 18 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216,219,222,225,228] 3 fast_matrixRows3 88 18 49 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,213,216,217,219,220,222,224,225,226,228,231] 3 fast_matrixRows3 87 18 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216,219,222,225] 3 fast_matrixRows3 87 18 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_14_11_ok : set3_14_11 = true := by decide +kernel

private def set3_14_12 : Bool :=
  ((NextSparse.one [210,213,216,219,222,225] 3 fast_matrixRows3 86 10 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,219,222] 3 fast_matrixRows3 85 18 70 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,213,216,219,222] 3 fast_matrixRows3 86 10 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,219,220,222,224,225] 3 fast_matrixRows3 86 10 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_14_12_ok : set3_14_12 = true := by decide +kernel

private def set3_14_13 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 87 105 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 88 3 27 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 88 3 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216,219,222,225,228,231,234,237,240] 3 fast_matrixRows3 90 0 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_14_13_ok : set3_14_13 = true := by decide +kernel

private def set3_14_14 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 88 112 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,217,219,220,221,222,223,225,227,228,229,231,232,233,234,235,236,237] 3 fast_matrixRows3 89 0 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [219,222,225,228,231,234] 3 fast_matrixRows3 90 0 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [237] 3 fast_matrixRows3 88 112 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_14_14_ok : set3_14_14 = true := by decide +kernel

private def set3_14_15 : Bool :=
  ((NextSparse.one [333] 3 fast_matrixRows3 121 0 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 120 0 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [327,330,333] 3 fast_matrixRows3 120 0 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [327,330,333,336,339] 3 fast_matrixRows3 121 0 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_14_15_ok : set3_14_15 = true := by decide +kernel

private def set3_14_16 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 76 68 114 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 87 114 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 76 68 118 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 87 118 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_14_16_ok : set3_14_16 = true := by decide +kernel

private def set3_14_17 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 4 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 5 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,207,210,213,216] 3 fast_matrixRows3 82 26 89 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,209,210,212,213,216,219] 3 fast_matrixRows3 82 26 91 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_14_17_ok : set3_14_17 = true := by decide +kernel

private def set3_14_18 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 77 129 118 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,205] 3 fast_matrixRows3 77 136 118 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 77 129 116 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 77 136 116 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_14_18_ok : set3_14_18 = true := by decide +kernel

private def set3_14_19 : Bool :=
  ((NextSparse.one [198,201,204] 3 fast_matrixRows3 77 113 114 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204] 3 fast_matrixRows3 77 113 117 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [189,192,195,198,201,204] 3 fast_matrixRows3 77 66 114 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192,195,198,201,204,207] 3 fast_matrixRows3 77 66 117 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_14_19_ok : set3_14_19 = true := by decide +kernel

private def set3_14_20 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 76 68 119 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 87 119 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 76 68 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 87 121 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_14_20_ok : set3_14_20 = true := by decide +kernel

private def set3_14_21 : Bool :=
  ((NextSparse.one [183,185,186,189] 3 fast_matrixRows3 72 18 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 74 18 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [189] 3 fast_matrixRows3 72 18 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189,192] 3 fast_matrixRows3 72 18 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_14_21_ok : set3_14_21 = true := by decide +kernel

private def set3_14_22 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 76 30 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 31 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [195] 3 fast_matrixRows3 76 31 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 69 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_14_22_ok : set3_14_22 = true := by decide +kernel

private def set3_14_23 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 76 88 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 77 19 120 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 78 3 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207] 3 fast_matrixRows3 78 18 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_14_23_ok : set3_14_23 = true := by decide +kernel

private theorem join3_14 : ((((set3_14_00 &&
    (set3_14_01 &&
    set3_14_02)) &&
    (set3_14_03 &&
    (set3_14_04 &&
    set3_14_05))) &&
    ((set3_14_06 &&
    (set3_14_07 &&
    set3_14_08)) &&
    (set3_14_09 &&
    (set3_14_10 &&
    set3_14_11)))) &&
    (((set3_14_12 &&
    (set3_14_13 &&
    set3_14_14)) &&
    (set3_14_15 &&
    (set3_14_16 &&
    set3_14_17))) &&
    ((set3_14_18 &&
    (set3_14_19 &&
    set3_14_20)) &&
    (set3_14_21 &&
    (set3_14_22 &&
    set3_14_23))))) = true := by
  simp only [set3_14_00_ok, set3_14_01_ok, set3_14_02_ok, set3_14_03_ok, set3_14_04_ok, set3_14_05_ok, set3_14_06_ok, set3_14_07_ok, set3_14_08_ok, set3_14_09_ok, set3_14_10_ok, set3_14_11_ok, set3_14_12_ok, set3_14_13_ok, set3_14_14_ok, set3_14_15_ok, set3_14_16_ok, set3_14_17_ok, set3_14_18_ok, set3_14_19_ok, set3_14_20_ok, set3_14_21_ok, set3_14_22_ok, set3_14_23_ok, Bool.and_true]

theorem verified3_14 : sliceCheck 3 matrixRows3 group3_14 = true := by
  rw [← quickCheck_eq]
  have h := join3_14
  simp only [set3_14_00, set3_14_01, set3_14_02, set3_14_03, set3_14_04, set3_14_05, set3_14_06, set3_14_07, set3_14_08, set3_14_09, set3_14_10, set3_14_11, set3_14_12, set3_14_13, set3_14_14, set3_14_15, set3_14_16, set3_14_17, set3_14_18, set3_14_19, set3_14_20, set3_14_21, set3_14_22, set3_14_23, fast_matrixRows3_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows3 matrix3_well
  rw [matrix3_rows] at table0
  simp only [quickCheck, group3_14, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 117 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextSparse.one_imp [318,321,324] 3 (fromRows matrixRows3) (by decide) table0 117 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextSparse.one_imp [321,324,327] 3 (fromRows matrixRows3) (by decide) table0 118 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.one_imp [312,315,318,321,323,324,326,327,329,330,332,333,335,336,339] 3 (fromRows matrixRows3) (by decide) table0 119 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 128 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 126 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 126 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextSparse.one_imp [348,351,354] 3 (fromRows matrixRows3) (by decide) table0 128 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 129 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 130 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextSparse.one_imp [348,351,354,357,360] 3 (fromRows matrixRows3) (by decide) table0 129 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 130 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 126 105 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 126 112 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextSparse.one_imp [186] 3 (fromRows matrixRows3) (by decide) table0 71 105 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 74 3 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 74 11 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextSparse.one_imp [189,192,198] 3 (fromRows matrixRows3) (by decide) table0 75 20 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextSparse.one_imp [189,192] 3 (fromRows matrixRows3) (by decide) table0 74 11 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextSparse.one_imp [189,192,195,198,201] 3 (fromRows matrixRows3) (by decide) table0 75 20 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextSparse.one_imp [189,192,195,198,201] 3 (fromRows matrixRows3) (by decide) table0 75 23 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 29 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextSparse.one_imp [189,192,195,198] 3 (fromRows matrixRows3) (by decide) table0 75 23 121 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 29 121 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 69 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 88 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 69 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 88 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 105 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextSparse.one_imp [204] 3 (fromRows matrixRows3) (by decide) table0 77 105 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextSparse.one_imp [198,201,204,207,209,210,212] 3 (fromRows matrixRows3) (by decide) table0 79 2 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.one_imp [201,204,207,210,212] 3 (fromRows matrixRows3) (by decide) table0 80 10 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.one_imp [204] 3 (fromRows matrixRows3) (by decide) table0 78 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 78 3 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 3 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextSparse.one_imp [204,207] 3 (fromRows matrixRows3) (by decide) table0 80 26 29 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.one_imp [204,207] 3 (fromRows matrixRows3) (by decide) table0 80 26 30 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.one_imp [195,198,201,203,204,205,206,207,209,210,211,212,213,214,215,216,217,218] 3 (fromRows matrixRows3) (by decide) table0 81 2 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 105 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 3 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.one_imp [210] 3 (fromRows matrixRows3) (by decide) table0 82 3 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.one_imp [210,213] 3 (fromRows matrixRows3) (by decide) table0 82 3 128 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [207,210,213] 3 (fromRows matrixRows3) (by decide) table0 81 3 128 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.one_imp [201,204,207,210,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226,227,228,231] 3 (fromRows matrixRows3) (by decide) table0 87 18 49 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextSparse.one_imp [213,216,219,222,225,228] 3 (fromRows matrixRows3) (by decide) table0 88 18 49 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.one_imp [204,207,210,213,216,217,219,220,222,224,225,226,228,231] 3 (fromRows matrixRows3) (by decide) table0 87 18 120 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.one_imp [210,213,216,219,222,225] 3 (fromRows matrixRows3) (by decide) table0 87 18 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.one_imp [210,213,216,219,222,225] 3 (fromRows matrixRows3) (by decide) table0 86 10 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.one_imp [207,210,213,216,219,222] 3 (fromRows matrixRows3) (by decide) table0 85 18 70 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.one_imp [210,213,216,219,222] 3 (fromRows matrixRows3) (by decide) table0 86 10 70 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.one_imp [207,210,213,216,219,220,222,224,225] 3 (fromRows matrixRows3) (by decide) table0 86 10 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 87 105 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 88 3 27 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 88 3 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.one_imp [213,216,219,222,225,228,231,234,237,240] 3 (fromRows matrixRows3) (by decide) table0 90 0 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 88 112 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextSparse.one_imp [207,210,213,216,217,219,220,221,222,223,225,227,228,229,231,232,233,234,235,236,237] 3 (fromRows matrixRows3) (by decide) table0 89 0 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextSparse.one_imp [219,222,225,228,231,234] 3 (fromRows matrixRows3) (by decide) table0 90 0 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextSparse.one_imp [237] 3 (fromRows matrixRows3) (by decide) table0 88 112 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.one_imp [333] 3 (fromRows matrixRows3) (by decide) table0 121 0 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 120 0 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.one_imp [327,330,333] 3 (fromRows matrixRows3) (by decide) table0 120 0 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.one_imp [327,330,333,336,339] 3 (fromRows matrixRows3) (by decide) table0 121 0 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 68 114 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 87 114 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 68 118 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 87 118 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 4 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 5 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [201,207,210,213,216] 3 (fromRows matrixRows3) (by decide) table0 82 26 89 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [198,201,204,207,209,210,212,213,216,219] 3 (fromRows matrixRows3) (by decide) table0 82 26 91 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 129 118 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.one_imp [201,205] 3 (fromRows matrixRows3) (by decide) table0 77 136 118 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 129 116 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 136 116 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.one_imp [198,201,204] 3 (fromRows matrixRows3) (by decide) table0 77 113 114 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.one_imp [198,201,204] 3 (fromRows matrixRows3) (by decide) table0 77 113 117 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.one_imp [189,192,195,198,201,204] 3 (fromRows matrixRows3) (by decide) table0 77 66 114 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.one_imp [189,192,195,198,201,204,207] 3 (fromRows matrixRows3) (by decide) table0 77 66 117 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 68 119 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 87 119 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 68 121 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 87 121 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.one_imp [183,185,186,189] 3 (fromRows matrixRows3) (by decide) table0 72 18 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 74 18 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.one_imp [189] 3 (fromRows matrixRows3) (by decide) table0 72 18 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.one_imp [186,189,192] 3 (fromRows matrixRows3) (by decide) table0 72 18 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 30 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 31 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.one_imp [195] 3 (fromRows matrixRows3) (by decide) table0 76 31 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 69 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 88 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 19 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 78 3 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.one_imp [195,198,201,204,207] 3 (fromRows matrixRows3) (by decide) table0 78 18 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified3_14
