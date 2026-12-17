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

private def set2_02_00 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 100 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 101 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 100 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 101 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_02_00_ok : set2_02_00 = true := by decide +kernel

private def set2_02_01 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 104 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 103 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 104 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 103 0 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_02_01_ok : set2_02_01 = true := by decide +kernel

private def set2_02_02 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 108 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 109 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 108 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 109 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_02_02_ok : set2_02_02 = true := by decide +kernel

private def set2_02_03 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 112 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 113 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 112 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 113 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_02_03_ok : set2_02_03 = true := by decide +kernel

private def set2_02_04 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 116 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 117 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 116 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 117 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_02_04_ok : set2_02_04 = true := by decide +kernel

private def set2_02_05 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 120 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 121 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 120 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 121 0 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_02_05_ok : set2_02_05 = true := by decide +kernel

private def set2_02_06 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 124 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 124 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 125 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [333,336,339,342,345,348] 2 fast_matrixRows2 124 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_02_06_ok : set2_02_06 = true := by decide +kernel

private def set2_02_07 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 125 2 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 128 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 125 2 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 128 0 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_02_07_ok : set2_02_07 = true := by decide +kernel

private def set2_02_08 : Bool :=
  ((NextSparse.one [201,204,207,210,212,213,214,215,216,219] 2 fast_matrixRows2 83 18 4 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,212,213,215,216,217,219] 2 fast_matrixRows2 84 18 4 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,212,213,215,216] 2 fast_matrixRows2 83 18 7 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,216,219] 2 fast_matrixRows2 84 18 7 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_02_08_ok : set2_02_08 = true := by decide +kernel

private def set2_02_09 : Bool :=
  ((NextSparse.one [201,204,207,210,211,213,214,215,216,217,218,219,220,221,222,223,225,228] 2 fast_matrixRows2 85 0 5 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,211,212,213,214,215,216,217,218,219,220,221,222,223,225,228,229] 2 fast_matrixRows2 85 0 6 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,212,213,214,216,217,218,219,220,221,222,223,225,226,228,229,231] 2 fast_matrixRows2 86 0 6 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,211,213,214,216,217,218,219,220,221,222,223,225,228] 2 fast_matrixRows2 85 0 8 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_02_09_ok : set2_02_09 = true := by decide +kernel

private def set2_02_10 : Bool :=
  ((NextSparse.one [192,195,198,201,204,205,207,208,209,210,212,213,216] 2 fast_matrixRows2 81 18 4 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,210,211,212,213,215,216] 2 fast_matrixRows2 82 18 4 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,210,212,213] 2 fast_matrixRows2 81 18 7 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,210,212,213] 2 fast_matrixRows2 82 18 7 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_02_10_ok : set2_02_10 = true := by decide +kernel

private def set2_02_11 : Bool :=
  ((NextSparse.one [204,207,210,213,214,216,217,219,222,225,228,229,231,234] 2 fast_matrixRows2 88 0 4 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,216,219,222,225,228,231,234] 2 fast_matrixRows2 88 0 7 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,211,213,215,216,217,219,220,221,222,223,225,228] 2 fast_matrixRows2 85 0 14 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,213,214,216,217,219,221,222,223,225,226,228] 2 fast_matrixRows2 86 0 14 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_02_11_ok : set2_02_11 = true := by decide +kernel

private def set2_02_12 : Bool :=
  ((NextSparse.one [201,204,207,210,212,213,214,216,217,218,219,221,222,223,225,226,228,231] 2 fast_matrixRows2 86 0 5 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,213,214,216,217,218,219,221,222,223,225,226,228,231] 2 fast_matrixRows2 86 0 8 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,213,214,216,217,219,222,225,226,228,231] 2 fast_matrixRows2 87 0 5 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,216,217,219,222,225,226,228,231] 2 fast_matrixRows2 87 0 8 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_02_12_ok : set2_02_12 = true := by decide +kernel

private def set2_02_13 : Bool :=
  ((NextSparse.one [204,207,210,213,214,216,217,219,222,225,226,228,231] 2 fast_matrixRows2 87 0 9 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,211,212,213,214,215,216,217,219,220,221,222,223,224,225,226,227,228,229,230,231,232,233,234] 2 fast_matrixRows2 87 0 20 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [213,216,219,222,225,228] 2 fast_matrixRows2 88 0 20 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,213,214,216,217,219,222,225,226,228,231] 2 fast_matrixRows2 87 0 6 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_02_13_ok : set2_02_13 = true := by decide +kernel

private def set2_02_14 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 70 11 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192,195,198] 2 fast_matrixRows2 75 19 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [189] 2 fast_matrixRows2 74 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192] 2 fast_matrixRows2 74 11 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_02_14_ok : set2_02_14 = true := by decide +kernel

private def set2_02_15 : Bool :=
  ((NextSparse.one [186,189,191,192,195,198] 2 fast_matrixRows2 75 26 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,183,186] 2 fast_matrixRows2 71 18 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [180,186] 2 fast_matrixRows2 71 18 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192,195,198,201] 2 fast_matrixRows2 76 18 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_02_15_ok : set2_02_15 = true := by decide +kernel

private def set2_02_16 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 76 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,202] 2 fast_matrixRows2 76 112 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,206,207] 2 fast_matrixRows2 78 10 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195,198,201,202,203,204] 2 fast_matrixRows2 77 10 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_02_16_ok : set2_02_16 = true := by decide +kernel

private def set2_02_17 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 76 3 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 75 105 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,199] 2 fast_matrixRows2 75 112 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 76 3 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_02_17_ok : set2_02_17 = true := by decide +kernel

private def set2_02_18 : Bool :=
  ((NextSparse.one [201,204,207,209,210,211,212,213,214,216,217,218,219,220,221,222,223,225,226,228,229] 2 fast_matrixRows2 86 2 20 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 105 112 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 106 112 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 107 112 10 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_02_18_ok : set2_02_18 = true := by decide +kernel

private def set2_02_19 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 122 112 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [336,339] 2 fast_matrixRows2 122 112 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [327,330,333,336,339] 2 fast_matrixRows2 122 1 136 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [336,339,342] 2 fast_matrixRows2 122 112 136 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_02_19_ok : set2_02_19 = true := by decide +kernel

private def set2_02_20 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 126 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 127 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [345] 2 fast_matrixRows2 126 0 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 127 0 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_02_20_ok : set2_02_20 = true := by decide +kernel

private def set2_02_21 : Bool :=
  ((NextSparse.one [189,192,194,195,198,201] 2 fast_matrixRows2 75 19 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186] 2 fast_matrixRows2 70 105 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [189,192] 2 fast_matrixRows2 75 19 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 76 105 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_02_21_ok : set2_02_21 = true := by decide +kernel

private def set2_02_22 : Bool :=
  ((NextSparse.one [186,188,189,191,192,195,198,201] 2 fast_matrixRows2 75 26 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189,191,192,195] 2 fast_matrixRows2 75 26 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 76 67 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [194] 2 fast_matrixRows2 76 86 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_02_22_ok : set2_02_22 = true := by decide +kernel

private def set2_02_23 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 77 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 77 112 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 77 105 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 77 112 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_02_23_ok : set2_02_23 = true := by decide +kernel

private theorem join2_02 : ((((set2_02_00 &&
    (set2_02_01 &&
    set2_02_02)) &&
    (set2_02_03 &&
    (set2_02_04 &&
    set2_02_05))) &&
    ((set2_02_06 &&
    (set2_02_07 &&
    set2_02_08)) &&
    (set2_02_09 &&
    (set2_02_10 &&
    set2_02_11)))) &&
    (((set2_02_12 &&
    (set2_02_13 &&
    set2_02_14)) &&
    (set2_02_15 &&
    (set2_02_16 &&
    set2_02_17))) &&
    ((set2_02_18 &&
    (set2_02_19 &&
    set2_02_20)) &&
    (set2_02_21 &&
    (set2_02_22 &&
    set2_02_23))))) = true := by
  simp only [set2_02_00_ok, set2_02_01_ok, set2_02_02_ok, set2_02_03_ok, set2_02_04_ok, set2_02_05_ok, set2_02_06_ok, set2_02_07_ok, set2_02_08_ok, set2_02_09_ok, set2_02_10_ok, set2_02_11_ok, set2_02_12_ok, set2_02_13_ok, set2_02_14_ok, set2_02_15_ok, set2_02_16_ok, set2_02_17_ok, set2_02_18_ok, set2_02_19_ok, set2_02_20_ok, set2_02_21_ok, set2_02_22_ok, set2_02_23_ok, Bool.and_true]

theorem verified2_02 : sliceCheck 2 matrixRows2 group2_02 = true := by
  rw [← quickCheck_eq]
  have h := join2_02
  simp only [set2_02_00, set2_02_01, set2_02_02, set2_02_03, set2_02_04, set2_02_05, set2_02_06, set2_02_07, set2_02_08, set2_02_09, set2_02_10, set2_02_11, set2_02_12, set2_02_13, set2_02_14, set2_02_15, set2_02_16, set2_02_17, set2_02_18, set2_02_19, set2_02_20, set2_02_21, set2_02_22, set2_02_23, fast_matrixRows2_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows2 matrix2_well
  rw [matrix2_rows] at table0
  simp only [quickCheck, group2_02, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 100 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 101 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 100 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 101 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 104 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 103 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 104 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 103 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 108 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 109 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 108 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 109 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 112 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 113 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 112 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 113 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 116 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 117 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 116 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 117 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 120 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 121 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 120 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 121 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 124 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 124 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 125 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.one_imp [333,336,339,342,345,348] 2 (fromRows matrixRows2) (by decide) table0 124 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 125 2 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 128 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 125 2 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 128 0 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.one_imp [201,204,207,210,212,213,214,215,216,219] 2 (fromRows matrixRows2) (by decide) table0 83 18 4 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.one_imp [204,207,210,212,213,215,216,217,219] 2 (fromRows matrixRows2) (by decide) table0 84 18 4 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.one_imp [201,204,207,210,212,213,215,216] 2 (fromRows matrixRows2) (by decide) table0 83 18 7 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.one_imp [204,207,210,213,216,219] 2 (fromRows matrixRows2) (by decide) table0 84 18 7 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextSparse.one_imp [201,204,207,210,211,213,214,215,216,217,218,219,220,221,222,223,225,228] 2 (fromRows matrixRows2) (by decide) table0 85 0 5 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.one_imp [201,204,207,210,211,212,213,214,215,216,217,218,219,220,221,222,223,225,228,229] 2 (fromRows matrixRows2) (by decide) table0 85 0 6 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.one_imp [201,204,207,210,212,213,214,216,217,218,219,220,221,222,223,225,226,228,229,231] 2 (fromRows matrixRows2) (by decide) table0 86 0 6 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.one_imp [201,204,207,210,211,213,214,216,217,218,219,220,221,222,223,225,228] 2 (fromRows matrixRows2) (by decide) table0 85 0 8 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.one_imp [192,195,198,201,204,205,207,208,209,210,212,213,216] 2 (fromRows matrixRows2) (by decide) table0 81 18 4 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.one_imp [198,201,204,207,210,211,212,213,215,216] 2 (fromRows matrixRows2) (by decide) table0 82 18 4 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.one_imp [198,201,204,207,210,212,213] 2 (fromRows matrixRows2) (by decide) table0 81 18 7 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [198,201,204,207,210,212,213] 2 (fromRows matrixRows2) (by decide) table0 82 18 7 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.one_imp [204,207,210,213,214,216,217,219,222,225,228,229,231,234] 2 (fromRows matrixRows2) (by decide) table0 88 0 4 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextSparse.one_imp [204,207,210,213,216,219,222,225,228,231,234] 2 (fromRows matrixRows2) (by decide) table0 88 0 7 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.one_imp [201,204,207,210,211,213,215,216,217,219,220,221,222,223,225,228] 2 (fromRows matrixRows2) (by decide) table0 85 0 14 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.one_imp [201,204,207,210,213,214,216,217,219,221,222,223,225,226,228] 2 (fromRows matrixRows2) (by decide) table0 86 0 14 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.one_imp [201,204,207,210,212,213,214,216,217,218,219,221,222,223,225,226,228,231] 2 (fromRows matrixRows2) (by decide) table0 86 0 5 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.one_imp [201,204,207,210,213,214,216,217,218,219,221,222,223,225,226,228,231] 2 (fromRows matrixRows2) (by decide) table0 86 0 8 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.one_imp [204,207,210,213,214,216,217,219,222,225,226,228,231] 2 (fromRows matrixRows2) (by decide) table0 87 0 5 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.one_imp [204,207,210,213,216,217,219,222,225,226,228,231] 2 (fromRows matrixRows2) (by decide) table0 87 0 8 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.one_imp [204,207,210,213,214,216,217,219,222,225,226,228,231] 2 (fromRows matrixRows2) (by decide) table0 87 0 9 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.one_imp [201,204,207,210,211,212,213,214,215,216,217,219,220,221,222,223,224,225,226,227,228,229,230,231,232,233,234] 2 (fromRows matrixRows2) (by decide) table0 87 0 20 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.one_imp [213,216,219,222,225,228] 2 (fromRows matrixRows2) (by decide) table0 88 0 20 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.one_imp [201,204,207,210,213,214,216,217,219,222,225,226,228,231] 2 (fromRows matrixRows2) (by decide) table0 87 0 6 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 70 11 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextSparse.one_imp [189,192,195,198] 2 (fromRows matrixRows2) (by decide) table0 75 19 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextSparse.one_imp [189] 2 (fromRows matrixRows2) (by decide) table0 74 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextSparse.one_imp [189,192] 2 (fromRows matrixRows2) (by decide) table0 74 11 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.one_imp [186,189,191,192,195,198] 2 (fromRows matrixRows2) (by decide) table0 75 26 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.one_imp [180,183,186] 2 (fromRows matrixRows2) (by decide) table0 71 18 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.one_imp [180,186] 2 (fromRows matrixRows2) (by decide) table0 71 18 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.one_imp [189,192,195,198,201] 2 (fromRows matrixRows2) (by decide) table0 76 18 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.one_imp [201,202] 2 (fromRows matrixRows2) (by decide) table0 76 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.one_imp [198,201,204,206,207] 2 (fromRows matrixRows2) (by decide) table0 78 10 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.one_imp [192,195,198,201,202,203,204] 2 (fromRows matrixRows2) (by decide) table0 77 10 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 3 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 75 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [198,199] 2 (fromRows matrixRows2) (by decide) table0 75 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.one_imp [201,204,207,209,210,211,212,213,214,216,217,218,219,220,221,222,223,225,226,228,229] 2 (fromRows matrixRows2) (by decide) table0 86 2 20 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 105 112 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 106 112 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 107 112 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 122 112 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.one_imp [336,339] 2 (fromRows matrixRows2) (by decide) table0 122 112 121 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.one_imp [327,330,333,336,339] 2 (fromRows matrixRows2) (by decide) table0 122 1 136 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.one_imp [336,339,342] 2 (fromRows matrixRows2) (by decide) table0 122 112 136 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 126 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 127 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.one_imp [345] 2 (fromRows matrixRows2) (by decide) table0 126 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 127 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.one_imp [189,192,194,195,198,201] 2 (fromRows matrixRows2) (by decide) table0 75 19 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextSparse.one_imp [183,186] 2 (fromRows matrixRows2) (by decide) table0 70 105 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.one_imp [189,192] 2 (fromRows matrixRows2) (by decide) table0 75 19 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 105 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextSparse.one_imp [186,188,189,191,192,195,198,201] 2 (fromRows matrixRows2) (by decide) table0 75 26 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextSparse.one_imp [186,189,191,192,195] 2 (fromRows matrixRows2) (by decide) table0 75 26 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 67 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [194] 2 (fromRows matrixRows2) (by decide) table0 76 86 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 77 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 77 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 77 105 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 77 112 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified2_02
