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

private def set3_08_00 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 84 105 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 85 3 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 84 105 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 85 3 68 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_08_00_ok : set3_08_00 = true := by decide +kernel

private def set3_08_01 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 82 105 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,216] 3 fast_matrixRows3 83 11 15 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 81 105 87 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216] 3 fast_matrixRows3 81 112 121 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_08_01_ok : set3_08_01 = true := by decide +kernel

private def set3_08_02 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 91 0 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 91 0 28 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 91 0 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 97 0 19 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_08_02_ok : set3_08_02 = true := by decide +kernel

private def set3_08_03 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 90 10 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,213] 3 fast_matrixRows3 80 105 28 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,210,213,214,215,216] 3 fast_matrixRows3 80 112 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207] 3 fast_matrixRows3 80 26 89 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_08_03_ok : set3_08_03 = true := by decide +kernel

private def set3_08_04 : Bool :=
  ((NextSparse.one [201] 3 fast_matrixRows3 79 67 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 79 86 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 80 28 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 80 68 69 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_08_04_ok : set3_08_04 = true := by decide +kernel

private def set3_08_05 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 80 32 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 80 49 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 80 74 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 80 88 69 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_08_05_ok : set3_08_05 = true := by decide +kernel

private def set3_08_06 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 80 70 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 80 85 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 80 87 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210] 3 fast_matrixRows3 81 19 69 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_08_06_ok : set3_08_06 = true := by decide +kernel

private def set3_08_07 : Bool :=
  ((NextSparse.one [207,210,213] 3 fast_matrixRows3 80 113 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213] 3 fast_matrixRows3 80 120 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,210,213,214,215,216] 3 fast_matrixRows3 80 120 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,214,215,216,217] 3 fast_matrixRows3 81 113 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_08_07_ok : set3_08_07 = true := by decide +kernel

private def set3_08_08 : Bool :=
  ((NextSparse.one [210,216] 3 fast_matrixRows3 83 11 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,216] 3 fast_matrixRows3 83 11 88 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,210] 3 fast_matrixRows3 81 28 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 81 68 31 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_08_08_ok : set3_08_08 = true := by decide +kernel

private def set3_08_09 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 81 68 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201] 3 fast_matrixRows3 81 86 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 82 69 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201] 3 fast_matrixRows3 82 69 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_08_09_ok : set3_08_09 = true := by decide +kernel

private def set3_08_10 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 82 68 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 83 105 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [216,219,222] 3 fast_matrixRows3 83 112 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216] 3 fast_matrixRows3 84 3 69 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_08_10_ok : set3_08_10 = true := by decide +kernel

private def set3_08_11 : Bool :=
  ((NextSparse.one [213] 3 fast_matrixRows3 83 3 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,219] 3 fast_matrixRows3 84 11 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [213] 3 fast_matrixRows3 83 3 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,219] 3 fast_matrixRows3 84 11 69 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_08_11_ok : set3_08_11 = true := by decide +kernel

private def set3_08_12 : Bool :=
  ((NextSparse.one [216,222] 3 fast_matrixRows3 85 11 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216,222] 3 fast_matrixRows3 85 11 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [222] 3 fast_matrixRows3 85 11 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216,219,222] 3 fast_matrixRows3 85 11 86 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_08_12_ok : set3_08_12 = true := by decide +kernel

private def set3_08_13 : Bool :=
  ((NextSparse.one [249,252] 3 fast_matrixRows3 94 1 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [252,255,258] 3 fast_matrixRows3 95 0 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 94 0 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 95 0 86 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_08_13_ok : set3_08_13 = true := by decide +kernel

private def set3_08_14 : Bool :=
  ((NextSparse.one [210,213,214,215,216,218,219] 3 fast_matrixRows3 81 105 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216,217,218,219] 3 fast_matrixRows3 82 3 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,213,214,216,218] 3 fast_matrixRows3 81 112 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 81 70 70 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_08_14_ok : set3_08_14 = true := by decide +kernel

private def set3_08_15 : Bool :=
  ((NextSparse.one [210,216] 3 fast_matrixRows3 83 11 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,215,216,217,218,219] 3 fast_matrixRows3 84 18 70 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,216] 3 fast_matrixRows3 83 11 71 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,215,216,217,218,219,222] 3 fast_matrixRows3 84 18 71 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_08_15_ok : set3_08_15 = true := by decide +kernel

private def set3_08_16 : Bool :=
  ((NextSparse.one [213,216,219,222,225] 3 fast_matrixRows3 87 10 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216,222,225] 3 fast_matrixRows3 87 10 70 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,213,216,219,222,225,228] 3 fast_matrixRows3 87 10 71 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 3 fast_matrixRows3 81 3 68 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_08_16_ok : set3_08_16 = true := by decide +kernel

private def set3_08_17 : Bool :=
  ((NextSparse.one [222,225] 3 fast_matrixRows3 84 112 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216,219,222,225,228,231] 3 fast_matrixRows3 88 0 70 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,213,216,219,222,225,228,231] 3 fast_matrixRows3 87 0 87 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216,219,222,225,228] 3 fast_matrixRows3 88 0 87 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_08_17_ok : set3_08_17 = true := by decide +kernel

private def set3_08_18 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 92 0 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 91 0 70 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 91 0 71 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 92 0 71 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_08_18_ok : set3_08_18 = true := by decide +kernel

private def set3_08_19 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 80 73 71 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,213] 3 fast_matrixRows3 80 105 71 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210] 3 fast_matrixRows3 81 27 71 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [196,198,201] 3 fast_matrixRows3 81 69 71 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_08_19_ok : set3_08_19 = true := by decide +kernel

private def set3_08_20 : Bool :=
  ((NextSparse.one [201,207,210,212,213] 3 fast_matrixRows3 82 27 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,214,215,216,218] 3 fast_matrixRows3 83 18 70 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,212,213,216] 3 fast_matrixRows3 82 27 71 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,212,213,214,215,216,218,219] 3 fast_matrixRows3 83 18 71 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_08_20_ok : set3_08_20 = true := by decide +kernel

private def set3_08_21 : Bool :=
  ((NextSparse.one [216,219,222,225,228,231] 3 fast_matrixRows3 88 0 73 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,219,220,222,225,228,229,231,234,237] 3 fast_matrixRows3 88 0 74 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [213,216,219,222,225,228,231] 3 fast_matrixRows3 88 0 85 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216,219,222,225,228,231,234] 3 fast_matrixRows3 88 0 68 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_08_21_ok : set3_08_21 = true := by decide +kernel

private def set3_08_22 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 93 0 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 81 113 71 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,213,216] 3 fast_matrixRows3 81 120 71 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 93 0 71 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_08_22_ok : set3_08_22 = true := by decide +kernel

private def set3_08_23 : Bool :=
  ((NextSparse.one [204,207,210,213,215,216,217,219,220,221,222,223,224,225,226,228,229,231] 3 fast_matrixRows3 87 10 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,215,216,217,218,219,220,221,222,223,224,225,226,227,228,229,230,231,232,233,234,235,236,237] 3 fast_matrixRows3 89 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [219,222,228,231] 3 fast_matrixRows3 89 0 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216,219,222,225,228,231,234,237,240] 3 fast_matrixRows3 89 0 72 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_08_23_ok : set3_08_23 = true := by decide +kernel

private theorem join3_08 : ((((set3_08_00 &&
    (set3_08_01 &&
    set3_08_02)) &&
    (set3_08_03 &&
    (set3_08_04 &&
    set3_08_05))) &&
    ((set3_08_06 &&
    (set3_08_07 &&
    set3_08_08)) &&
    (set3_08_09 &&
    (set3_08_10 &&
    set3_08_11)))) &&
    (((set3_08_12 &&
    (set3_08_13 &&
    set3_08_14)) &&
    (set3_08_15 &&
    (set3_08_16 &&
    set3_08_17))) &&
    ((set3_08_18 &&
    (set3_08_19 &&
    set3_08_20)) &&
    (set3_08_21 &&
    (set3_08_22 &&
    set3_08_23))))) = true := by
  simp only [set3_08_00_ok, set3_08_01_ok, set3_08_02_ok, set3_08_03_ok, set3_08_04_ok, set3_08_05_ok, set3_08_06_ok, set3_08_07_ok, set3_08_08_ok, set3_08_09_ok, set3_08_10_ok, set3_08_11_ok, set3_08_12_ok, set3_08_13_ok, set3_08_14_ok, set3_08_15_ok, set3_08_16_ok, set3_08_17_ok, set3_08_18_ok, set3_08_19_ok, set3_08_20_ok, set3_08_21_ok, set3_08_22_ok, set3_08_23_ok, Bool.and_true]

theorem verified3_08 : sliceCheck 3 matrixRows3 group3_08 = true := by
  rw [← quickCheck_eq]
  have h := join3_08
  simp only [set3_08_00, set3_08_01, set3_08_02, set3_08_03, set3_08_04, set3_08_05, set3_08_06, set3_08_07, set3_08_08, set3_08_09, set3_08_10, set3_08_11, set3_08_12, set3_08_13, set3_08_14, set3_08_15, set3_08_16, set3_08_17, set3_08_18, set3_08_19, set3_08_20, set3_08_21, set3_08_22, set3_08_23, fast_matrixRows3_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows3 matrix3_well
  rw [matrix3_rows] at table0
  simp only [quickCheck, group3_08, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 84 105 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 85 3 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 84 105 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 85 3 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 82 105 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.one_imp [210,216] 3 (fromRows matrixRows3) (by decide) table0 83 11 15 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 105 87 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextSparse.one_imp [210,213,216] 3 (fromRows matrixRows3) (by decide) table0 81 112 121 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 91 0 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 91 0 28 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 91 0 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 97 0 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 90 10 28 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextSparse.one_imp [207,213] 3 (fromRows matrixRows3) (by decide) table0 80 105 28 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextSparse.one_imp [207,210,213,214,215,216] 3 (fromRows matrixRows3) (by decide) table0 80 112 28 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextSparse.one_imp [204,207] 3 (fromRows matrixRows3) (by decide) table0 80 26 89 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextSparse.one_imp [201] 3 (fromRows matrixRows3) (by decide) table0 79 67 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 79 86 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 28 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 68 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 32 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 49 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 74 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 88 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 70 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 85 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 87 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.one_imp [207,210] 3 (fromRows matrixRows3) (by decide) table0 81 19 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextSparse.one_imp [207,210,213] 3 (fromRows matrixRows3) (by decide) table0 80 113 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextSparse.one_imp [213] 3 (fromRows matrixRows3) (by decide) table0 80 120 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextSparse.one_imp [207,210,213,214,215,216] 3 (fromRows matrixRows3) (by decide) table0 80 120 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.one_imp [210,213,214,215,216,217] 3 (fromRows matrixRows3) (by decide) table0 81 113 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.one_imp [210,216] 3 (fromRows matrixRows3) (by decide) table0 83 11 49 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.one_imp [210,216] 3 (fromRows matrixRows3) (by decide) table0 83 11 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.one_imp [204,210] 3 (fromRows matrixRows3) (by decide) table0 81 28 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 68 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 68 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.one_imp [201] 3 (fromRows matrixRows3) (by decide) table0 81 86 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 82 69 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.one_imp [201] 3 (fromRows matrixRows3) (by decide) table0 82 69 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 82 68 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 83 105 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.one_imp [216,219,222] 3 (fromRows matrixRows3) (by decide) table0 83 112 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [216] 3 (fromRows matrixRows3) (by decide) table0 84 3 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.one_imp [213] 3 (fromRows matrixRows3) (by decide) table0 83 3 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextSparse.one_imp [213,219] 3 (fromRows matrixRows3) (by decide) table0 84 11 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.one_imp [213] 3 (fromRows matrixRows3) (by decide) table0 83 3 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.one_imp [213,219] 3 (fromRows matrixRows3) (by decide) table0 84 11 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.one_imp [216,222] 3 (fromRows matrixRows3) (by decide) table0 85 11 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.one_imp [216,222] 3 (fromRows matrixRows3) (by decide) table0 85 11 31 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.one_imp [222] 3 (fromRows matrixRows3) (by decide) table0 85 11 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.one_imp [216,219,222] 3 (fromRows matrixRows3) (by decide) table0 85 11 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.one_imp [249,252] 3 (fromRows matrixRows3) (by decide) table0 94 1 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.one_imp [252,255,258] 3 (fromRows matrixRows3) (by decide) table0 95 0 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 94 0 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 95 0 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextSparse.one_imp [210,213,214,215,216,218,219] 3 (fromRows matrixRows3) (by decide) table0 81 105 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextSparse.one_imp [210,213,216,217,218,219] 3 (fromRows matrixRows3) (by decide) table0 82 3 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextSparse.one_imp [210,213,214,216,218] 3 (fromRows matrixRows3) (by decide) table0 81 112 70 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 70 70 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.one_imp [210,216] 3 (fromRows matrixRows3) (by decide) table0 83 11 70 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.one_imp [207,210,213,215,216,217,218,219] 3 (fromRows matrixRows3) (by decide) table0 84 18 70 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.one_imp [210,216] 3 (fromRows matrixRows3) (by decide) table0 83 11 71 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.one_imp [204,207,210,213,215,216,217,218,219,222] 3 (fromRows matrixRows3) (by decide) table0 84 18 71 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.one_imp [213,216,219,222,225] 3 (fromRows matrixRows3) (by decide) table0 87 10 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.one_imp [213,216,222,225] 3 (fromRows matrixRows3) (by decide) table0 87 10 70 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.one_imp [210,213,216,219,222,225,228] 3 (fromRows matrixRows3) (by decide) table0 87 10 71 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.one_imp [207] 3 (fromRows matrixRows3) (by decide) table0 81 3 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.one_imp [222,225] 3 (fromRows matrixRows3) (by decide) table0 84 112 70 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.one_imp [213,216,219,222,225,228,231] 3 (fromRows matrixRows3) (by decide) table0 88 0 70 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [210,213,216,219,222,225,228,231] 3 (fromRows matrixRows3) (by decide) table0 87 0 87 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [213,216,219,222,225,228] 3 (fromRows matrixRows3) (by decide) table0 88 0 87 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 92 0 70 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 91 0 70 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 91 0 71 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 92 0 71 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 73 71 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.one_imp [207,213] 3 (fromRows matrixRows3) (by decide) table0 80 105 71 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.one_imp [201,204,207,210] 3 (fromRows matrixRows3) (by decide) table0 81 27 71 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.one_imp [196,198,201] 3 (fromRows matrixRows3) (by decide) table0 81 69 71 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextSparse.one_imp [201,207,210,212,213] 3 (fromRows matrixRows3) (by decide) table0 82 27 70 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.one_imp [207,210,213,214,215,216,218] 3 (fromRows matrixRows3) (by decide) table0 83 18 70 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.one_imp [201,204,207,210,212,213,216] 3 (fromRows matrixRows3) (by decide) table0 82 27 71 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [201,204,207,210,212,213,214,215,216,218,219] 3 (fromRows matrixRows3) (by decide) table0 83 18 71 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.one_imp [216,219,222,225,228,231] 3 (fromRows matrixRows3) (by decide) table0 88 0 73 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextSparse.one_imp [207,210,213,216,219,220,222,225,228,229,231,234,237] 3 (fromRows matrixRows3) (by decide) table0 88 0 74 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.one_imp [213,216,219,222,225,228,231] 3 (fromRows matrixRows3) (by decide) table0 88 0 85 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.one_imp [213,216,219,222,225,228,231,234] 3 (fromRows matrixRows3) (by decide) table0 88 0 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 93 0 70 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 113 71 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.one_imp [210,213,216] 3 (fromRows matrixRows3) (by decide) table0 81 120 71 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 93 0 71 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.one_imp [204,207,210,213,215,216,217,219,220,221,222,223,224,225,226,228,229,231] 3 (fromRows matrixRows3) (by decide) table0 87 10 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.one_imp [204,207,210,213,215,216,217,218,219,220,221,222,223,224,225,226,227,228,229,230,231,232,233,234,235,236,237] 3 (fromRows matrixRows3) (by decide) table0 89 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.one_imp [219,222,228,231] 3 (fromRows matrixRows3) (by decide) table0 89 0 70 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.one_imp [210,213,216,219,222,225,228,231,234,237,240] 3 (fromRows matrixRows3) (by decide) table0 89 0 72 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified3_08
