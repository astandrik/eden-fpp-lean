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

private def set3_11_00 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 74 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 74 112 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 74 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 74 112 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_11_00_ok : set3_11_00 = true := by decide +kernel

private def set3_11_01 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 75 105 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 3 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 75 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 3 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_11_01_ok : set3_11_01 = true := by decide +kernel

private def set3_11_02 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 76 11 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195,198] 3 fast_matrixRows3 76 19 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [189,192,195,198,201,204] 3 fast_matrixRows3 76 28 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 68 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_11_02_ok : set3_11_02 = true := by decide +kernel

private def set3_11_03 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 77 11 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201] 3 fast_matrixRows3 77 19 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 77 19 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 77 19 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_11_03_ok : set3_11_03 = true := by decide +kernel

private def set3_11_04 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 78 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 77 3 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 77 11 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204] 3 fast_matrixRows3 78 11 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_11_04_ok : set3_11_04 = true := by decide +kernel

private def set3_11_05 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 77 87 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 78 11 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 78 11 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 78 11 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_11_05_ok : set3_11_05 = true := by decide +kernel

private def set3_11_06 : Bool :=
  ((NextSparse.one [198] 3 fast_matrixRows3 77 28 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198] 3 fast_matrixRows3 77 28 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 77 86 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207] 3 fast_matrixRows3 78 27 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_11_06_ok : set3_11_06 = true := by decide +kernel

private def set3_11_07 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 79 3 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 79 3 120 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 79 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 3 fast_matrixRows3 80 11 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_11_07_ok : set3_11_07 = true := by decide +kernel

private def set3_11_08 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 79 105 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,211,212,213] 3 fast_matrixRows3 79 112 26 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 79 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 79 112 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_11_08_ok : set3_11_08 = true := by decide +kernel

private def set3_11_09 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 78 19 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [282,285] 3 fast_matrixRows3 104 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [285,288] 3 fast_matrixRows3 105 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [288,291] 3 fast_matrixRows3 106 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_11_09_ok : set3_11_09 = true := by decide +kernel

private def set3_11_10 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 81 11 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210] 3 fast_matrixRows3 81 19 88 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210] 3 fast_matrixRows3 81 11 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210] 3 fast_matrixRows3 81 19 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_11_10_ok : set3_11_10 = true := by decide +kernel

private def set3_11_11 : Bool :=
  ((NextSparse.one [207,213] 3 fast_matrixRows3 80 113 53 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,214,216,217,218] 3 fast_matrixRows3 81 128 53 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210] 3 fast_matrixRows3 81 121 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,214,216,217,218] 3 fast_matrixRows3 81 128 88 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_11_11_ok : set3_11_11 = true := by decide +kernel

private def set3_11_12 : Bool :=
  ((NextSparse.one [210,213] 3 fast_matrixRows3 82 19 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 82 105 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [216] 3 fast_matrixRows3 82 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 83 3 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_11_12_ok : set3_11_12 = true := by decide +kernel

private def set3_11_13 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 82 86 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213] 3 fast_matrixRows3 82 28 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [195,198,201,204,207,210,213,216,219] 3 fast_matrixRows3 82 31 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,212] 3 fast_matrixRows3 82 86 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_11_13_ok : set3_11_13 = true := by decide +kernel

private def set3_11_14 : Bool :=
  ((NextSparse.one [216,219] 3 fast_matrixRows3 84 19 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216] 3 fast_matrixRows3 83 11 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,213,216] 3 fast_matrixRows3 83 19 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216,219] 3 fast_matrixRows3 84 19 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_11_14_ok : set3_11_14 = true := by decide +kernel

private def set3_11_15 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 83 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 83 112 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 83 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216,219,220,222] 3 fast_matrixRows3 83 112 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_11_15_ok : set3_11_15 = true := by decide +kernel

private def set3_11_16 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 84 105 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 84 113 86 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 84 113 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 84 105 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_11_16_ok : set3_11_16 = true := by decide +kernel

private def set3_11_17 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 85 105 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 86 3 86 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 85 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 86 3 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_11_17_ok : set3_11_17 = true := by decide +kernel

private def set3_11_18 : Bool :=
  ((NextSparse.one [207] 3 fast_matrixRows3 80 105 91 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 93 112 86 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,213] 3 fast_matrixRows3 80 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,213] 3 fast_matrixRows3 80 113 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_11_18_ok : set3_11_18 = true := by decide +kernel

private def set3_11_19 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 87 105 67 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [231,234] 3 fast_matrixRows3 87 112 67 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 87 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 87 112 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_11_19_ok : set3_11_19 = true := by decide +kernel

private def set3_11_20 : Bool :=
  ((NextSparse.one [216,219,222,225,228,231,234] 3 fast_matrixRows3 90 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 91 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 92 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [243,246,249] 3 fast_matrixRows3 92 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_11_20_ok : set3_11_20 = true := by decide +kernel

private def set3_11_21 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 94 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 93 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [249,252] 3 fast_matrixRows3 93 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [252,255] 3 fast_matrixRows3 94 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_11_21_ok : set3_11_21 = true := by decide +kernel

private def set3_11_22 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 98 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [264,267] 3 fast_matrixRows3 98 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 102 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [276,279] 3 fast_matrixRows3 102 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_11_22_ok : set3_11_22 = true := by decide +kernel

private def set3_11_23 : Bool :=
  ((NextSparse.one [258,261] 3 fast_matrixRows3 96 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [261,264] 3 fast_matrixRows3 97 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 96 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 97 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_11_23_ok : set3_11_23 = true := by decide +kernel

private theorem join3_11 : ((((set3_11_00 &&
    (set3_11_01 &&
    set3_11_02)) &&
    (set3_11_03 &&
    (set3_11_04 &&
    set3_11_05))) &&
    ((set3_11_06 &&
    (set3_11_07 &&
    set3_11_08)) &&
    (set3_11_09 &&
    (set3_11_10 &&
    set3_11_11)))) &&
    (((set3_11_12 &&
    (set3_11_13 &&
    set3_11_14)) &&
    (set3_11_15 &&
    (set3_11_16 &&
    set3_11_17))) &&
    ((set3_11_18 &&
    (set3_11_19 &&
    set3_11_20)) &&
    (set3_11_21 &&
    (set3_11_22 &&
    set3_11_23))))) = true := by
  simp only [set3_11_00_ok, set3_11_01_ok, set3_11_02_ok, set3_11_03_ok, set3_11_04_ok, set3_11_05_ok, set3_11_06_ok, set3_11_07_ok, set3_11_08_ok, set3_11_09_ok, set3_11_10_ok, set3_11_11_ok, set3_11_12_ok, set3_11_13_ok, set3_11_14_ok, set3_11_15_ok, set3_11_16_ok, set3_11_17_ok, set3_11_18_ok, set3_11_19_ok, set3_11_20_ok, set3_11_21_ok, set3_11_22_ok, set3_11_23_ok, Bool.and_true]

theorem verified3_11 : sliceCheck 3 matrixRows3 group3_11 = true := by
  rw [← quickCheck_eq]
  have h := join3_11
  simp only [set3_11_00, set3_11_01, set3_11_02, set3_11_03, set3_11_04, set3_11_05, set3_11_06, set3_11_07, set3_11_08, set3_11_09, set3_11_10, set3_11_11, set3_11_12, set3_11_13, set3_11_14, set3_11_15, set3_11_16, set3_11_17, set3_11_18, set3_11_19, set3_11_20, set3_11_21, set3_11_22, set3_11_23, fast_matrixRows3_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows3 matrix3_well
  rw [matrix3_rows] at table0
  simp only [quickCheck, group3_11, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 74 105 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 74 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 74 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 74 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 75 105 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 3 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 75 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 11 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextSparse.one_imp [192,195,198] 3 (fromRows matrixRows3) (by decide) table0 76 19 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextSparse.one_imp [189,192,195,198,201,204] 3 (fromRows matrixRows3) (by decide) table0 76 28 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 68 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 11 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextSparse.one_imp [198,201] 3 (fromRows matrixRows3) (by decide) table0 77 19 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 19 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 19 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 78 11 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 3 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 11 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextSparse.one_imp [201,204] 3 (fromRows matrixRows3) (by decide) table0 78 11 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 87 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 78 11 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 78 11 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 78 11 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextSparse.one_imp [198] 3 (fromRows matrixRows3) (by decide) table0 77 28 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextSparse.one_imp [198] 3 (fromRows matrixRows3) (by decide) table0 77 28 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 86 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.one_imp [195,198,201,204,207] 3 (fromRows matrixRows3) (by decide) table0 78 27 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 79 3 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 79 3 120 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 79 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.one_imp [207] 3 (fromRows matrixRows3) (by decide) table0 80 11 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 79 105 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.one_imp [204,207,210,211,212,213] 3 (fromRows matrixRows3) (by decide) table0 79 112 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 79 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 79 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 78 19 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.one_imp [282,285] 3 (fromRows matrixRows3) (by decide) table0 104 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.one_imp [285,288] 3 (fromRows matrixRows3) (by decide) table0 105 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.one_imp [288,291] 3 (fromRows matrixRows3) (by decide) table0 106 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 11 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.one_imp [210] 3 (fromRows matrixRows3) (by decide) table0 81 19 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.one_imp [210] 3 (fromRows matrixRows3) (by decide) table0 81 11 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [207,210] 3 (fromRows matrixRows3) (by decide) table0 81 19 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.one_imp [207,213] 3 (fromRows matrixRows3) (by decide) table0 80 113 53 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextSparse.one_imp [210,213,214,216,217,218] 3 (fromRows matrixRows3) (by decide) table0 81 128 53 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.one_imp [210] 3 (fromRows matrixRows3) (by decide) table0 81 121 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.one_imp [210,213,214,216,217,218] 3 (fromRows matrixRows3) (by decide) table0 81 128 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.one_imp [210,213] 3 (fromRows matrixRows3) (by decide) table0 82 19 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 82 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.one_imp [216] 3 (fromRows matrixRows3) (by decide) table0 82 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 83 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 82 86 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.one_imp [207,210,213] 3 (fromRows matrixRows3) (by decide) table0 82 28 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.one_imp [195,198,201,204,207,210,213,216,219] 3 (fromRows matrixRows3) (by decide) table0 82 31 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.one_imp [201,204,207,212] 3 (fromRows matrixRows3) (by decide) table0 82 86 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextSparse.one_imp [216,219] 3 (fromRows matrixRows3) (by decide) table0 84 19 88 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextSparse.one_imp [210,213,216] 3 (fromRows matrixRows3) (by decide) table0 83 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextSparse.one_imp [210,213,216] 3 (fromRows matrixRows3) (by decide) table0 83 19 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextSparse.one_imp [213,216,219] 3 (fromRows matrixRows3) (by decide) table0 84 19 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 83 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 83 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 83 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.one_imp [216,219,220,222] 3 (fromRows matrixRows3) (by decide) table0 83 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 84 105 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 84 113 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 84 113 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 84 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 85 105 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 86 3 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 85 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 86 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.one_imp [207] 3 (fromRows matrixRows3) (by decide) table0 80 105 91 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 93 112 86 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextSparse.one_imp [207,213] 3 (fromRows matrixRows3) (by decide) table0 80 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [207,213] 3 (fromRows matrixRows3) (by decide) table0 80 113 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 87 105 67 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.one_imp [231,234] 3 (fromRows matrixRows3) (by decide) table0 87 112 67 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 87 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 87 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextSparse.one_imp [216,219,222,225,228,231,234] 3 (fromRows matrixRows3) (by decide) table0 90 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 91 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 92 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [243,246,249] 3 (fromRows matrixRows3) (by decide) table0 92 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 94 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 93 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.one_imp [249,252] 3 (fromRows matrixRows3) (by decide) table0 93 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.one_imp [252,255] 3 (fromRows matrixRows3) (by decide) table0 94 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 98 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextSparse.one_imp [264,267] 3 (fromRows matrixRows3) (by decide) table0 98 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 102 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [276,279] 3 (fromRows matrixRows3) (by decide) table0 102 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.one_imp [258,261] 3 (fromRows matrixRows3) (by decide) table0 96 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.one_imp [261,264] 3 (fromRows matrixRows3) (by decide) table0 97 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 96 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 97 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified3_11
