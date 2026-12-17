import NextSparse
import NextRough
import HourRows2
import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_08_00 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 82 105 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 82 105 86 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [213] 2 fast_matrixRows2 83 3 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,219] 2 fast_matrixRows2 83 3 86 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_08_00_ok : set2_08_00 = true := by decide +kernel

private def set2_08_01 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 82 120 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 82 120 86 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 85 11 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 85 19 31 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_08_01_ok : set2_08_01 = true := by decide +kernel

private def set2_08_02 : Bool :=
  ((NextSparse.one [219] 2 fast_matrixRows2 83 120 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 83 120 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [216] 2 fast_matrixRows2 84 3 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216] 2 fast_matrixRows2 84 3 86 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_08_02_ok : set2_08_02 = true := by decide +kernel

private def set2_08_03 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 84 105 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216,219,222,225] 2 fast_matrixRows2 87 0 89 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,210,211,213,214] 2 fast_matrixRows2 80 120 106 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,211,212,213,214,216,217,219,221,222,223,224,225,226,228,229,231,234] 2 fast_matrixRows2 87 0 106 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_08_03_ok : set2_08_03 = true := by decide +kernel

private def set2_08_04 : Bool :=
  ((NextSparse.one [219,222,228,231] 2 fast_matrixRows2 89 10 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [222,225,231,234,237,240] 2 fast_matrixRows2 90 1 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [219,222,228] 2 fast_matrixRows2 89 10 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 90 1 86 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_08_04_ok : set2_08_04 = true := by decide +kernel

private def set2_08_05 : Bool :=
  ((NextSparse.one [198,201,204,207,208,209,210,211,212,213,214,215,216,219] 2 fast_matrixRows2 82 10 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 79 105 68 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 79 105 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,212,213] 2 fast_matrixRows2 79 105 90 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_08_05_ok : set2_08_05 = true := by decide +kernel

private def set2_08_06 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 80 105 87 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 80 105 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210] 2 fast_matrixRows2 80 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,213] 2 fast_matrixRows2 80 105 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_08_06_ok : set2_08_06 = true := by decide +kernel

private def set2_08_07 : Bool :=
  ((NextSparse.one [204,207,210,213,215,216] 2 fast_matrixRows2 83 10 87 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 94 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 95 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 96 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_08_07_ok : set2_08_07 = true := by decide +kernel

private def set2_08_08 : Bool :=
  ((NextSparse.one [207,210,213,216] 2 fast_matrixRows2 84 18 87 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,212,213,215,216,217,219] 2 fast_matrixRows2 84 18 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204] 2 fast_matrixRows2 79 26 87 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,210] 2 fast_matrixRows2 79 26 88 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_08_08_ok : set2_08_08 = true := by decide +kernel

private def set2_08_09 : Bool :=
  ((NextSparse.one [207,210,213,216] 2 fast_matrixRows2 81 3 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210] 2 fast_matrixRows2 80 3 88 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,213] 2 fast_matrixRows2 81 3 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213] 2 fast_matrixRows2 81 3 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_08_09_ok : set2_08_09 = true := by decide +kernel

private def set2_08_10 : Bool :=
  ((NextSparse.one [207] 2 fast_matrixRows2 80 105 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 2 fast_matrixRows2 80 113 88 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 80 121 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213] 2 fast_matrixRows2 80 128 88 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_08_10_ok : set2_08_10 = true := by decide +kernel

private def set2_08_11 : Bool :=
  ((NextSparse.one [207,213] 2 fast_matrixRows2 82 11 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,210,212,213,216] 2 fast_matrixRows2 82 26 88 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,212,213,214,215,216,219,222] 2 fast_matrixRows2 84 26 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,212,213,214,216,219,221,222,223,225] 2 fast_matrixRows2 86 18 88 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_08_11_ok : set2_08_11 = true := by decide +kernel

private def set2_08_12 : Bool :=
  ((NextSparse.one [210,213] 2 fast_matrixRows2 82 19 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 83 11 88 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 84 19 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210] 2 fast_matrixRows2 83 11 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_08_12_ok : set2_08_12 = true := by decide +kernel

private def set2_08_13 : Bool :=
  ((NextSparse.one [213,216] 2 fast_matrixRows2 83 19 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216] 2 fast_matrixRows2 83 19 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,212,213,215,216] 2 fast_matrixRows2 83 26 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,212,213,216] 2 fast_matrixRows2 83 26 88 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_08_13_ok : set2_08_13 = true := by decide +kernel

private def set2_08_14 : Bool :=
  ((NextSparse.one [213,219] 2 fast_matrixRows2 86 18 87 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216,222,225] 2 fast_matrixRows2 87 0 87 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [213,216,222,225] 2 fast_matrixRows2 87 0 91 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,212,213,214,216,217,219,221,222,223,224,225,226,228,229,230,231,234,235] 2 fast_matrixRows2 87 0 92 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_08_14_ok : set2_08_14 = true := by decide +kernel

private def set2_08_15 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 80 28 90 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 80 68 90 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201] 2 fast_matrixRows2 76 128 107 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201] 2 fast_matrixRows2 76 128 108 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_08_15_ok : set2_08_15 = true := by decide +kernel

private def set2_08_16 : Bool :=
  ((NextSparse.one [213,216,219,222,225,228] 2 fast_matrixRows2 87 1 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,211,212,213,215] 2 fast_matrixRows2 82 18 70 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,212,213,214,215,216] 2 fast_matrixRows2 83 18 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,204,207,209,210] 2 fast_matrixRows2 81 27 70 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_08_16_ok : set2_08_16 = true := by decide +kernel

private def set2_08_17 : Bool :=
  ((NextSparse.one [207,210,213,216,219] 2 fast_matrixRows2 85 10 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 84 3 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,211,213,214,216,217,218,219,220,221,222,225] 2 fast_matrixRows2 85 10 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216,219] 2 fast_matrixRows2 85 10 89 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_08_17_ok : set2_08_17 = true := by decide +kernel

private def set2_08_18 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 67 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [177] 2 fast_matrixRows2 68 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 67 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [177] 2 fast_matrixRows2 68 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_08_18_ok : set2_08_18 = true := by decide +kernel

private def set2_08_19 : Bool :=
  ((NextSparse.one [180] 2 fast_matrixRows2 69 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 70 105 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 71 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 71 112 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_08_19_ok : set2_08_19 = true := by decide +kernel

private def set2_08_20 : Bool :=
  ((NextSparse.one [198,201,204] 2 fast_matrixRows2 78 19 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [222,225] 2 fast_matrixRows2 85 120 26 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [183,186] 2 fast_matrixRows2 71 4 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183] 2 fast_matrixRows2 71 7 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_08_20_ok : set2_08_20 = true := by decide +kernel

private def set2_08_21 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 72 3 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 73 11 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 72 113 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 72 120 2 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_08_21_ok : set2_08_21 = true := by decide +kernel

private def set2_08_22 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 72 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 72 112 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [186] 2 fast_matrixRows2 72 3 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189] 2 fast_matrixRows2 72 112 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_08_22_ok : set2_08_22 = true := by decide +kernel

private def set2_08_23 : Bool :=
  ((NextSparse.one [186] 2 fast_matrixRows2 72 11 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189] 2 fast_matrixRows2 72 11 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [186,189,192] 2 fast_matrixRows2 74 26 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189,192,195] 2 fast_matrixRows2 74 26 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_08_23_ok : set2_08_23 = true := by decide +kernel

private theorem join2_08 : ((((set2_08_00 &&
    (set2_08_01 &&
    set2_08_02)) &&
    (set2_08_03 &&
    (set2_08_04 &&
    set2_08_05))) &&
    ((set2_08_06 &&
    (set2_08_07 &&
    set2_08_08)) &&
    (set2_08_09 &&
    (set2_08_10 &&
    set2_08_11)))) &&
    (((set2_08_12 &&
    (set2_08_13 &&
    set2_08_14)) &&
    (set2_08_15 &&
    (set2_08_16 &&
    set2_08_17))) &&
    ((set2_08_18 &&
    (set2_08_19 &&
    set2_08_20)) &&
    (set2_08_21 &&
    (set2_08_22 &&
    set2_08_23))))) = true := by
  simp only [set2_08_00_ok, set2_08_01_ok, set2_08_02_ok, set2_08_03_ok, set2_08_04_ok, set2_08_05_ok, set2_08_06_ok, set2_08_07_ok, set2_08_08_ok, set2_08_09_ok, set2_08_10_ok, set2_08_11_ok, set2_08_12_ok, set2_08_13_ok, set2_08_14_ok, set2_08_15_ok, set2_08_16_ok, set2_08_17_ok, set2_08_18_ok, set2_08_19_ok, set2_08_20_ok, set2_08_21_ok, set2_08_22_ok, set2_08_23_ok, Bool.and_true]

theorem verified2_08 : sliceCheck 2 matrixRows2 group2_08 = true := by
  rw [← quickCheck_eq]
  have h := join2_08
  simp only [set2_08_00, set2_08_01, set2_08_02, set2_08_03, set2_08_04, set2_08_05, set2_08_06, set2_08_07, set2_08_08, set2_08_09, set2_08_10, set2_08_11, set2_08_12, set2_08_13, set2_08_14, set2_08_15, set2_08_16, set2_08_17, set2_08_18, set2_08_19, set2_08_20, set2_08_21, set2_08_22, set2_08_23, fast_matrixRows2_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows2 matrix2_well
  rw [matrix2_rows] at table0
  simp only [quickCheck, group2_08, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 82 105 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 82 105 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextSparse.one_imp [213] 2 (fromRows matrixRows2) (by decide) table0 83 3 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.one_imp [213,219] 2 (fromRows matrixRows2) (by decide) table0 83 3 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 82 120 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 82 120 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 85 11 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 85 19 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextSparse.one_imp [219] 2 (fromRows matrixRows2) (by decide) table0 83 120 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 83 120 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextSparse.one_imp [216] 2 (fromRows matrixRows2) (by decide) table0 84 3 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextSparse.one_imp [216] 2 (fromRows matrixRows2) (by decide) table0 84 3 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 84 105 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextSparse.one_imp [213,216,219,222,225] 2 (fromRows matrixRows2) (by decide) table0 87 0 89 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextSparse.one_imp [207,210,211,213,214] 2 (fromRows matrixRows2) (by decide) table0 80 120 106 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextSparse.one_imp [201,204,207,210,211,212,213,214,216,217,219,221,222,223,224,225,226,228,229,231,234] 2 (fromRows matrixRows2) (by decide) table0 87 0 106 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextSparse.one_imp [219,222,228,231] 2 (fromRows matrixRows2) (by decide) table0 89 10 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextSparse.one_imp [222,225,231,234,237,240] 2 (fromRows matrixRows2) (by decide) table0 90 1 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextSparse.one_imp [219,222,228] 2 (fromRows matrixRows2) (by decide) table0 89 10 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 90 1 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextSparse.one_imp [198,201,204,207,208,209,210,211,212,213,214,215,216,219] 2 (fromRows matrixRows2) (by decide) table0 82 10 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 79 105 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 79 105 121 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextSparse.one_imp [204,207,210,212,213] 2 (fromRows matrixRows2) (by decide) table0 79 105 90 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 105 87 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 105 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextSparse.one_imp [204,207,210] 2 (fromRows matrixRows2) (by decide) table0 80 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.one_imp [207,213] 2 (fromRows matrixRows2) (by decide) table0 80 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextSparse.one_imp [204,207,210,213,215,216] 2 (fromRows matrixRows2) (by decide) table0 83 10 87 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 94 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 95 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 96 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.one_imp [207,210,213,216] 2 (fromRows matrixRows2) (by decide) table0 84 18 87 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.one_imp [204,207,210,212,213,215,216,217,219] 2 (fromRows matrixRows2) (by decide) table0 84 18 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.one_imp [201,204] 2 (fromRows matrixRows2) (by decide) table0 79 26 87 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.one_imp [198,201,204,207,210] 2 (fromRows matrixRows2) (by decide) table0 79 26 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextSparse.one_imp [207,210,213,216] 2 (fromRows matrixRows2) (by decide) table0 81 3 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.one_imp [204,207,210] 2 (fromRows matrixRows2) (by decide) table0 80 3 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.one_imp [207,213] 2 (fromRows matrixRows2) (by decide) table0 81 3 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.one_imp [207,210,213] 2 (fromRows matrixRows2) (by decide) table0 81 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.one_imp [207] 2 (fromRows matrixRows2) (by decide) table0 80 105 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.one_imp [207] 2 (fromRows matrixRows2) (by decide) table0 80 113 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 121 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [210,213] 2 (fromRows matrixRows2) (by decide) table0 80 128 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.one_imp [207,213] 2 (fromRows matrixRows2) (by decide) table0 82 11 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextSparse.one_imp [198,201,204,207,210,212,213,216] 2 (fromRows matrixRows2) (by decide) table0 82 26 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.one_imp [204,207,210,212,213,214,215,216,219,222] 2 (fromRows matrixRows2) (by decide) table0 84 26 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.one_imp [204,207,210,212,213,214,216,219,221,222,223,225] 2 (fromRows matrixRows2) (by decide) table0 86 18 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.one_imp [210,213] 2 (fromRows matrixRows2) (by decide) table0 82 19 88 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 83 11 88 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 84 19 88 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.one_imp [210] 2 (fromRows matrixRows2) (by decide) table0 83 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.one_imp [213,216] 2 (fromRows matrixRows2) (by decide) table0 83 19 88 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.one_imp [210,213,216] 2 (fromRows matrixRows2) (by decide) table0 83 19 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.one_imp [201,204,207,210,212,213,215,216] 2 (fromRows matrixRows2) (by decide) table0 83 26 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.one_imp [204,207,210,212,213,216] 2 (fromRows matrixRows2) (by decide) table0 83 26 88 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextSparse.one_imp [213,219] 2 (fromRows matrixRows2) (by decide) table0 86 18 87 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextSparse.one_imp [210,213,216,222,225] 2 (fromRows matrixRows2) (by decide) table0 87 0 87 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextSparse.one_imp [213,216,222,225] 2 (fromRows matrixRows2) (by decide) table0 87 0 91 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextSparse.one_imp [201,204,207,210,212,213,214,216,217,219,221,222,223,224,225,226,228,229,230,231,234,235] 2 (fromRows matrixRows2) (by decide) table0 87 0 92 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 28 90 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 68 90 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.one_imp [201] 2 (fromRows matrixRows2) (by decide) table0 76 128 107 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.one_imp [201] 2 (fromRows matrixRows2) (by decide) table0 76 128 108 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.one_imp [213,216,219,222,225,228] 2 (fromRows matrixRows2) (by decide) table0 87 1 70 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.one_imp [204,207,210,211,212,213,215] 2 (fromRows matrixRows2) (by decide) table0 82 18 70 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.one_imp [204,207,210,212,213,214,215,216] 2 (fromRows matrixRows2) (by decide) table0 83 18 70 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.one_imp [198,204,207,209,210] 2 (fromRows matrixRows2) (by decide) table0 81 27 70 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.one_imp [207,210,213,216,219] 2 (fromRows matrixRows2) (by decide) table0 85 10 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 84 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [201,204,207,210,211,213,214,216,217,218,219,220,221,222,225] 2 (fromRows matrixRows2) (by decide) table0 85 10 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [210,213,216,219] 2 (fromRows matrixRows2) (by decide) table0 85 10 89 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 67 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.one_imp [177] 2 (fromRows matrixRows2) (by decide) table0 68 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 67 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [177] 2 (fromRows matrixRows2) (by decide) table0 68 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.one_imp [180] 2 (fromRows matrixRows2) (by decide) table0 69 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 70 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 71 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 71 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextSparse.one_imp [198,201,204] 2 (fromRows matrixRows2) (by decide) table0 78 19 26 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.one_imp [222,225] 2 (fromRows matrixRows2) (by decide) table0 85 120 26 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.one_imp [183,186] 2 (fromRows matrixRows2) (by decide) table0 71 4 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [183] 2 (fromRows matrixRows2) (by decide) table0 71 7 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 72 3 2 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 73 11 2 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 72 113 2 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 72 120 2 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 72 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 72 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.one_imp [186] 2 (fromRows matrixRows2) (by decide) table0 72 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [189] 2 (fromRows matrixRows2) (by decide) table0 72 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.one_imp [186] 2 (fromRows matrixRows2) (by decide) table0 72 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.one_imp [186,189] 2 (fromRows matrixRows2) (by decide) table0 72 11 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.one_imp [186,189,192] 2 (fromRows matrixRows2) (by decide) table0 74 26 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.one_imp [186,189,192,195] 2 (fromRows matrixRows2) (by decide) table0 74 26 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified2_08
