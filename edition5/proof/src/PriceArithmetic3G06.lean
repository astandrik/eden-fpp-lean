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

private def set3_06_00 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 90 112 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 92 2 27 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [249] 3 fast_matrixRows3 93 1 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 94 1 27 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_06_00_ok : set3_06_00 = true := by decide +kernel

private def set3_06_01 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 92 105 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 92 112 27 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,213,216,219] 3 fast_matrixRows3 83 11 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [222,225] 3 fast_matrixRows3 84 112 32 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_06_01_ok : set3_06_01 = true := by decide +kernel

private def set3_06_02 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 95 0 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 96 0 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 95 0 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 95 0 68 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_06_02_ok : set3_06_02 = true := by decide +kernel

private def set3_06_03 : Bool :=
  ((NextSparse.one [216] 3 fast_matrixRows3 84 3 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216] 3 fast_matrixRows3 84 3 28 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 82 105 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216] 3 fast_matrixRows3 82 112 69 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_06_03_ok : set3_06_03 = true := by decide +kernel

private def set3_06_04 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 84 105 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [219,222,225,226] 3 fast_matrixRows3 84 112 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 84 105 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [219,222,225] 3 fast_matrixRows3 84 112 28 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_06_04_ok : set3_06_04 = true := by decide +kernel

private def set3_06_05 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 85 105 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [219,228] 3 fast_matrixRows3 89 10 28 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,210,213,216,217,219,220,222,225,228,231,233,234] 3 fast_matrixRows3 89 10 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,217,219,220,222,223,225,228,229,231,232,233,234,237] 3 fast_matrixRows3 89 10 49 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_06_05_ok : set3_06_05 = true := by decide +kernel

private def set3_06_06 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 92 0 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 93 0 68 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 92 0 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 93 0 19 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_06_06_ok : set3_06_06 = true := by decide +kernel

private def set3_06_07 : Bool :=
  ((NextSparse.one [207,210,213] 3 fast_matrixRows3 81 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 3 fast_matrixRows3 81 3 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 81 3 29 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 81 105 29 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_06_07_ok : set3_06_07 = true := by decide +kernel

private def set3_06_08 : Bool :=
  ((NextSparse.one [201,204,207,210,212,213,214,215,216,218] 3 fast_matrixRows3 82 10 29 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,213,215] 3 fast_matrixRows3 81 10 29 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 80 3 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195,198,201,204,207,208,210,211,212,213,215,216] 3 fast_matrixRows3 81 10 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_06_08_ok : set3_06_08 = true := by decide +kernel

private def set3_06_09 : Bool :=
  ((NextSparse.one [201,204,207,210,212,213,214,215,216,217,218,219,220] 3 fast_matrixRows3 83 2 29 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,215,216,217,219,220] 3 fast_matrixRows3 84 10 29 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,212,213,215,216,217,218,219] 3 fast_matrixRows3 83 2 30 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,215,216,219] 3 fast_matrixRows3 84 10 30 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_06_09_ok : set3_06_09 = true := by decide +kernel

private def set3_06_10 : Bool :=
  ((NextSparse.one [207,210,213,215,216,218,219,220,222,223,225,226] 3 fast_matrixRows3 85 2 29 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,219,222,225] 3 fast_matrixRows3 86 2 29 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,210,213,215,216,218,219,220,222,225,226] 3 fast_matrixRows3 85 2 30 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216,219,222,225] 3 fast_matrixRows3 86 2 30 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_06_10_ok : set3_06_10 = true := by decide +kernel

private def set3_06_11 : Bool :=
  ((NextSparse.one [201,204,207,210,212,213,215,216] 3 fast_matrixRows3 82 2 30 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 79 28 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 79 68 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 79 87 31 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_06_11_ok : set3_06_11 = true := by decide +kernel

private def set3_06_12 : Bool :=
  ((NextSparse.one [198,201,204,207,210] 3 fast_matrixRows3 79 31 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 79 69 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 79 88 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,215] 3 fast_matrixRows3 80 120 86 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_06_12_ok : set3_06_12 = true := by decide +kernel

private def set3_06_13 : Bool :=
  ((NextSparse.one [210,213] 3 fast_matrixRows3 81 11 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213] 3 fast_matrixRows3 82 19 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 81 11 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210] 3 fast_matrixRows3 82 19 69 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_06_13_ok : set3_06_13 = true := by decide +kernel

private def set3_06_14 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 82 105 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 82 113 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 82 105 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 82 113 86 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_06_14_ok : set3_06_14 = true := by decide +kernel

private def set3_06_15 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 83 105 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216] 3 fast_matrixRows3 84 3 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 83 105 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 84 3 68 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_06_15_ok : set3_06_15 = true := by decide +kernel

private def set3_06_16 : Bool :=
  ((NextSparse.one [219] 3 fast_matrixRows3 85 3 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [219] 3 fast_matrixRows3 85 3 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [219] 3 fast_matrixRows3 83 112 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 84 112 68 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_06_16_ok : set3_06_16 = true := by decide +kernel

private def set3_06_17 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 85 105 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 85 105 67 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 85 113 67 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 85 120 67 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_06_17_ok : set3_06_17 = true := by decide +kernel

private def set3_06_18 : Bool :=
  ((NextSparse.one [207,210,213] 3 fast_matrixRows3 80 113 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216] 3 fast_matrixRows3 82 11 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,213,216,219] 3 fast_matrixRows3 83 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213] 3 fast_matrixRows3 82 11 32 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_06_18_ok : set3_06_18 = true := by decide +kernel

private def set3_06_19 : Bool :=
  ((NextSparse.one [213] 3 fast_matrixRows3 80 120 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213] 3 fast_matrixRows3 80 120 49 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,210,213,216] 3 fast_matrixRows3 81 3 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213] 3 fast_matrixRows3 81 3 32 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_06_19_ok : set3_06_19 = true := by decide +kernel

private def set3_06_20 : Bool :=
  ((NextSparse.one [210] 3 fast_matrixRows3 81 113 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210] 3 fast_matrixRows3 81 121 32 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210] 3 fast_matrixRows3 81 129 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216] 3 fast_matrixRows3 81 136 32 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_06_20_ok : set3_06_20 = true := by decide +kernel

private def set3_06_21 : Bool :=
  ((NextSparse.one [207,210,213,216,217,219,222,225,226,228] 3 fast_matrixRows3 87 18 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216,219,222,225] 3 fast_matrixRows3 88 18 28 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,213,216,219,222,225] 3 fast_matrixRows3 87 18 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216,219,222,225,228] 3 fast_matrixRows3 88 18 32 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_06_21_ok : set3_06_21 = true := by decide +kernel

private def set3_06_22 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 80 73 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210] 3 fast_matrixRows3 81 19 32 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201] 3 fast_matrixRows3 81 86 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210] 3 fast_matrixRows3 81 19 49 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_06_22_ok : set3_06_22 = true := by decide +kernel

private def set3_06_23 : Bool :=
  ((NextSparse.one [196,198,201,204,205,207,210,213,216] 3 fast_matrixRows3 80 26 33 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,210] 3 fast_matrixRows3 81 31 33 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 81 69 33 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216] 3 fast_matrixRows3 81 128 52 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_06_23_ok : set3_06_23 = true := by decide +kernel

private theorem join3_06 : ((((set3_06_00 &&
    (set3_06_01 &&
    set3_06_02)) &&
    (set3_06_03 &&
    (set3_06_04 &&
    set3_06_05))) &&
    ((set3_06_06 &&
    (set3_06_07 &&
    set3_06_08)) &&
    (set3_06_09 &&
    (set3_06_10 &&
    set3_06_11)))) &&
    (((set3_06_12 &&
    (set3_06_13 &&
    set3_06_14)) &&
    (set3_06_15 &&
    (set3_06_16 &&
    set3_06_17))) &&
    ((set3_06_18 &&
    (set3_06_19 &&
    set3_06_20)) &&
    (set3_06_21 &&
    (set3_06_22 &&
    set3_06_23))))) = true := by
  simp only [set3_06_00_ok, set3_06_01_ok, set3_06_02_ok, set3_06_03_ok, set3_06_04_ok, set3_06_05_ok, set3_06_06_ok, set3_06_07_ok, set3_06_08_ok, set3_06_09_ok, set3_06_10_ok, set3_06_11_ok, set3_06_12_ok, set3_06_13_ok, set3_06_14_ok, set3_06_15_ok, set3_06_16_ok, set3_06_17_ok, set3_06_18_ok, set3_06_19_ok, set3_06_20_ok, set3_06_21_ok, set3_06_22_ok, set3_06_23_ok, Bool.and_true]

theorem verified3_06 : sliceCheck 3 matrixRows3 group3_06 = true := by
  rw [← quickCheck_eq]
  have h := join3_06
  simp only [set3_06_00, set3_06_01, set3_06_02, set3_06_03, set3_06_04, set3_06_05, set3_06_06, set3_06_07, set3_06_08, set3_06_09, set3_06_10, set3_06_11, set3_06_12, set3_06_13, set3_06_14, set3_06_15, set3_06_16, set3_06_17, set3_06_18, set3_06_19, set3_06_20, set3_06_21, set3_06_22, set3_06_23, fast_matrixRows3_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows3 matrix3_well
  rw [matrix3_rows] at table0
  simp only [quickCheck, group3_06, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 90 112 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 92 2 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextSparse.one_imp [249] 3 (fromRows matrixRows3) (by decide) table0 93 1 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 94 1 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 92 105 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 92 112 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextSparse.one_imp [210,213,216,219] 3 (fromRows matrixRows3) (by decide) table0 83 11 32 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextSparse.one_imp [222,225] 3 (fromRows matrixRows3) (by decide) table0 84 112 32 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 95 0 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 96 0 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 95 0 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 95 0 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextSparse.one_imp [216] 3 (fromRows matrixRows3) (by decide) table0 84 3 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextSparse.one_imp [216] 3 (fromRows matrixRows3) (by decide) table0 84 3 28 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 82 105 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextSparse.one_imp [216] 3 (fromRows matrixRows3) (by decide) table0 82 112 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 84 105 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextSparse.one_imp [219,222,225,226] 3 (fromRows matrixRows3) (by decide) table0 84 112 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 84 105 28 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextSparse.one_imp [219,222,225] 3 (fromRows matrixRows3) (by decide) table0 84 112 28 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 85 105 28 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextSparse.one_imp [219,228] 3 (fromRows matrixRows3) (by decide) table0 89 10 28 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextSparse.one_imp [207,210,213,216,217,219,220,222,225,228,231,233,234] 3 (fromRows matrixRows3) (by decide) table0 89 10 32 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextSparse.one_imp [207,210,213,216,217,219,220,222,223,225,228,229,231,232,233,234,237] 3 (fromRows matrixRows3) (by decide) table0 89 10 49 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 92 0 68 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 93 0 68 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 92 0 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 93 0 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextSparse.one_imp [207,210,213] 3 (fromRows matrixRows3) (by decide) table0 81 3 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextSparse.one_imp [207] 3 (fromRows matrixRows3) (by decide) table0 81 3 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 3 29 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 105 29 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.one_imp [201,204,207,210,212,213,214,215,216,218] 3 (fromRows matrixRows3) (by decide) table0 82 10 29 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.one_imp [201,204,207,210,213,215] 3 (fromRows matrixRows3) (by decide) table0 81 10 29 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 3 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.one_imp [192,195,198,201,204,207,208,210,211,212,213,215,216] 3 (fromRows matrixRows3) (by decide) table0 81 10 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextSparse.one_imp [201,204,207,210,212,213,214,215,216,217,218,219,220] 3 (fromRows matrixRows3) (by decide) table0 83 2 29 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.one_imp [204,207,210,213,215,216,217,219,220] 3 (fromRows matrixRows3) (by decide) table0 84 10 29 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.one_imp [204,207,210,212,213,215,216,217,218,219] 3 (fromRows matrixRows3) (by decide) table0 83 2 30 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.one_imp [207,210,213,215,216,219] 3 (fromRows matrixRows3) (by decide) table0 84 10 30 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.one_imp [207,210,213,215,216,218,219,220,222,223,225,226] 3 (fromRows matrixRows3) (by decide) table0 85 2 29 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.one_imp [207,210,213,216,219,222,225] 3 (fromRows matrixRows3) (by decide) table0 86 2 29 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.one_imp [207,210,213,215,216,218,219,220,222,225,226] 3 (fromRows matrixRows3) (by decide) table0 85 2 30 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [210,213,216,219,222,225] 3 (fromRows matrixRows3) (by decide) table0 86 2 30 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.one_imp [201,204,207,210,212,213,215,216] 3 (fromRows matrixRows3) (by decide) table0 82 2 30 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 79 28 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 79 68 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 79 87 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.one_imp [198,201,204,207,210] 3 (fromRows matrixRows3) (by decide) table0 79 31 31 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 79 69 31 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 79 88 31 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.one_imp [207,210,213,215] 3 (fromRows matrixRows3) (by decide) table0 80 120 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.one_imp [210,213] 3 (fromRows matrixRows3) (by decide) table0 81 11 31 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.one_imp [210,213] 3 (fromRows matrixRows3) (by decide) table0 82 19 31 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 11 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.one_imp [210] 3 (fromRows matrixRows3) (by decide) table0 82 19 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 82 105 31 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 82 113 31 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 82 105 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 82 113 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 83 105 31 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.one_imp [216] 3 (fromRows matrixRows3) (by decide) table0 84 3 31 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 83 105 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 84 3 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.one_imp [219] 3 (fromRows matrixRows3) (by decide) table0 85 3 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.one_imp [219] 3 (fromRows matrixRows3) (by decide) table0 85 3 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.one_imp [219] 3 (fromRows matrixRows3) (by decide) table0 83 112 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 84 112 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 85 105 31 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 85 105 67 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 85 113 67 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 85 120 67 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.one_imp [207,210,213] 3 (fromRows matrixRows3) (by decide) table0 80 113 32 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.one_imp [207,210,213,216] 3 (fromRows matrixRows3) (by decide) table0 82 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextSparse.one_imp [210,213,216,219] 3 (fromRows matrixRows3) (by decide) table0 83 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [213] 3 (fromRows matrixRows3) (by decide) table0 82 11 32 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.one_imp [213] 3 (fromRows matrixRows3) (by decide) table0 80 120 32 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.one_imp [210,213] 3 (fromRows matrixRows3) (by decide) table0 80 120 49 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.one_imp [207,210,213,216] 3 (fromRows matrixRows3) (by decide) table0 81 3 49 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.one_imp [207,210,213] 3 (fromRows matrixRows3) (by decide) table0 81 3 32 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextSparse.one_imp [210] 3 (fromRows matrixRows3) (by decide) table0 81 113 32 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.one_imp [210] 3 (fromRows matrixRows3) (by decide) table0 81 121 32 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.one_imp [210] 3 (fromRows matrixRows3) (by decide) table0 81 129 32 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [210,213,216] 3 (fromRows matrixRows3) (by decide) table0 81 136 32 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.one_imp [207,210,213,216,217,219,222,225,226,228] 3 (fromRows matrixRows3) (by decide) table0 87 18 28 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextSparse.one_imp [216,219,222,225] 3 (fromRows matrixRows3) (by decide) table0 88 18 28 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.one_imp [210,213,216,219,222,225] 3 (fromRows matrixRows3) (by decide) table0 87 18 32 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.one_imp [213,216,219,222,225,228] 3 (fromRows matrixRows3) (by decide) table0 88 18 32 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 73 70 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextSparse.one_imp [210] 3 (fromRows matrixRows3) (by decide) table0 81 19 32 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.one_imp [201] 3 (fromRows matrixRows3) (by decide) table0 81 86 32 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [210] 3 (fromRows matrixRows3) (by decide) table0 81 19 49 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.one_imp [196,198,201,204,205,207,210,213,216] 3 (fromRows matrixRows3) (by decide) table0 80 26 33 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.one_imp [201,204,210] 3 (fromRows matrixRows3) (by decide) table0 81 31 33 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 69 33 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.one_imp [213,216] 3 (fromRows matrixRows3) (by decide) table0 81 128 52 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified3_06
