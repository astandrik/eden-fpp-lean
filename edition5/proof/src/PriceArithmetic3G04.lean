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

private def set3_04_00 : Bool :=
  ((NextSparse.one [186,189,192,195,197,198,200,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,216,217,218,219,222] 3 fast_matrixRows3 81 2 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,216] 3 fast_matrixRows3 82 18 12 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,210,213,215,216] 3 fast_matrixRows3 82 18 15 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,212,213,214,215,216,218] 3 fast_matrixRows3 81 2 87 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_04_00_ok : set3_04_00 = true := by decide +kernel

private def set3_04_01 : Bool :=
  ((NextSparse.one [207,210,213,216,219,220,222] 3 fast_matrixRows3 85 18 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,219,222,225,228,231,234,237] 3 fast_matrixRows3 89 0 12 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,213,215,216,218,219,220,222,225] 3 fast_matrixRows3 85 18 15 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,217,219,220,222,225,228,231,232,234,237] 3 fast_matrixRows3 89 0 15 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_04_01_ok : set3_04_01 = true := by decide +kernel

private def set3_04_02 : Bool :=
  ((NextSparse.one [198,201,204,205,207,208,209,210,211,212,213,214,215,216,217,218,219] 3 fast_matrixRows3 81 0 16 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,214,216,217,218,219,220,221,222,223,224,225,228,231] 3 fast_matrixRows3 86 0 16 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,209,210,212,213,214,215,216,217] 3 fast_matrixRows3 81 0 17 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,214,216,217,219,220,222,223,224,225,226,228,231] 3 fast_matrixRows3 86 0 17 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_04_02_ok : set3_04_02 = true := by decide +kernel

private def set3_04_03 : Bool :=
  ((NextSparse.one [204,207,210,213,216,217,219,220,222,223,224,225,226,228,229,231,234] 3 fast_matrixRows3 87 0 16 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,217,219,220,222,225,228,231,234] 3 fast_matrixRows3 88 0 16 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,213,216,217,219,222,224,225,226,228,229,231,234] 3 fast_matrixRows3 87 0 17 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216,219,220,222,225,228,231,234] 3 fast_matrixRows3 88 0 17 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_04_03_ok : set3_04_03 = true := by decide +kernel

private def set3_04_04 : Bool :=
  ((NextSparse.one [183] 3 fast_matrixRows3 71 4 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 71 8 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [183,185,189,192] 3 fast_matrixRows3 71 4 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 71 8 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_04_04_ok : set3_04_04 = true := by decide +kernel

private def set3_04_05 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 71 27 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 71 66 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 71 27 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 71 66 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_04_05_ok : set3_04_05 = true := by decide +kernel

private def set3_04_06 : Bool :=
  ((NextSparse.one [195,198] 3 fast_matrixRows3 76 19 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,195,201] 3 fast_matrixRows3 76 28 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [195,198] 3 fast_matrixRows3 76 19 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,195,201] 3 fast_matrixRows3 76 28 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_04_06_ok : set3_04_06 = true := by decide +kernel

private def set3_04_07 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 77 67 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 77 88 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 77 31 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 77 67 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_04_07_ok : set3_04_07 = true := by decide +kernel

private def set3_04_08 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 77 105 106 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204] 3 fast_matrixRows3 77 105 109 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 82 68 109 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,213,215,216,219] 3 fast_matrixRows3 83 26 109 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_04_08_ok : set3_04_08 = true := by decide +kernel

private def set3_04_09 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 78 19 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 78 105 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 78 113 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 78 120 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_04_09_ok : set3_04_09 = true := by decide +kernel

private def set3_04_10 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 98 105 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [267] 3 fast_matrixRows3 98 112 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 99 3 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 99 105 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_04_10_ok : set3_04_10 = true := by decide +kernel

private def set3_04_11 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 99 10 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 99 112 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 100 2 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 101 2 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_04_11_ok : set3_04_11 = true := by decide +kernel

private def set3_04_12 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 100 105 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 100 112 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 101 105 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 101 112 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_04_12_ok : set3_04_12 = true := by decide +kernel

private def set3_04_13 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 102 2 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 103 2 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [291,294,297] 3 fast_matrixRows3 109 1 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 109 112 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_04_13_ok : set3_04_13 = true := by decide +kernel

private def set3_04_14 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 102 105 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 102 112 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 103 105 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 103 112 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_04_14_ok : set3_04_14 = true := by decide +kernel

private def set3_04_15 : Bool :=
  ((NextSparse.one [297,300] 3 fast_matrixRows3 110 1 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [303] 3 fast_matrixRows3 111 1 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [306] 3 fast_matrixRows3 112 1 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 113 1 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_04_15_ok : set3_04_15 = true := by decide +kernel

private def set3_04_16 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 110 112 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 111 112 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 112 112 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 113 112 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_04_16_ok : set3_04_16 = true := by decide +kernel

private def set3_04_17 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 114 1 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 114 112 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 115 1 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [315,318,321] 3 fast_matrixRows3 116 0 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_04_17_ok : set3_04_17 = true := by decide +kernel

private def set3_04_18 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 121 0 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 118 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 118 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 121 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_04_18_ok : set3_04_18 = true := by decide +kernel

private def set3_04_19 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 124 1 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 123 1 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 123 1 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 124 1 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_04_19_ok : set3_04_19 = true := by decide +kernel

private def set3_04_20 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 125 1 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 127 0 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [342,345] 3 fast_matrixRows3 125 1 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [348] 3 fast_matrixRows3 127 0 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_04_20_ok : set3_04_20 = true := by decide +kernel

private def set3_04_21 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 71 20 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 71 23 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,212,213,215] 3 fast_matrixRows3 81 10 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210] 3 fast_matrixRows3 81 105 68 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_04_21_ok : set3_04_21 = true := by decide +kernel

private def set3_04_22 : Bool :=
  ((NextSparse.one [207,210,213,215] 3 fast_matrixRows3 80 120 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,216] 3 fast_matrixRows3 82 11 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 80 3 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213] 3 fast_matrixRows3 80 120 19 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_04_22_ok : set3_04_22 = true := by decide +kernel

private def set3_04_23 : Bool :=
  ((NextSparse.one [213] 3 fast_matrixRows3 81 112 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,214,216,217,218] 3 fast_matrixRows3 81 112 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,209,210,211,212,213,214,215,216,217,218] 3 fast_matrixRows3 81 1 30 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 81 112 30 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_04_23_ok : set3_04_23 = true := by decide +kernel

private theorem join3_04 : ((((set3_04_00 &&
    (set3_04_01 &&
    set3_04_02)) &&
    (set3_04_03 &&
    (set3_04_04 &&
    set3_04_05))) &&
    ((set3_04_06 &&
    (set3_04_07 &&
    set3_04_08)) &&
    (set3_04_09 &&
    (set3_04_10 &&
    set3_04_11)))) &&
    (((set3_04_12 &&
    (set3_04_13 &&
    set3_04_14)) &&
    (set3_04_15 &&
    (set3_04_16 &&
    set3_04_17))) &&
    ((set3_04_18 &&
    (set3_04_19 &&
    set3_04_20)) &&
    (set3_04_21 &&
    (set3_04_22 &&
    set3_04_23))))) = true := by
  simp only [set3_04_00_ok, set3_04_01_ok, set3_04_02_ok, set3_04_03_ok, set3_04_04_ok, set3_04_05_ok, set3_04_06_ok, set3_04_07_ok, set3_04_08_ok, set3_04_09_ok, set3_04_10_ok, set3_04_11_ok, set3_04_12_ok, set3_04_13_ok, set3_04_14_ok, set3_04_15_ok, set3_04_16_ok, set3_04_17_ok, set3_04_18_ok, set3_04_19_ok, set3_04_20_ok, set3_04_21_ok, set3_04_22_ok, set3_04_23_ok, Bool.and_true]

theorem verified3_04 : sliceCheck 3 matrixRows3 group3_04 = true := by
  rw [← quickCheck_eq]
  have h := join3_04
  simp only [set3_04_00, set3_04_01, set3_04_02, set3_04_03, set3_04_04, set3_04_05, set3_04_06, set3_04_07, set3_04_08, set3_04_09, set3_04_10, set3_04_11, set3_04_12, set3_04_13, set3_04_14, set3_04_15, set3_04_16, set3_04_17, set3_04_18, set3_04_19, set3_04_20, set3_04_21, set3_04_22, set3_04_23, fast_matrixRows3_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows3 matrix3_well
  rw [matrix3_rows] at table0
  simp only [quickCheck, group3_04, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.one_imp [186,189,192,195,197,198,200,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,216,217,218,219,222] 3 (fromRows matrixRows3) (by decide) table0 81 2 12 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextSparse.one_imp [204,207,210,213,216] 3 (fromRows matrixRows3) (by decide) table0 82 18 12 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextSparse.one_imp [198,201,204,207,210,213,215,216] 3 (fromRows matrixRows3) (by decide) table0 82 18 15 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.one_imp [201,204,207,210,212,213,214,215,216,218] 3 (fromRows matrixRows3) (by decide) table0 81 2 87 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextSparse.one_imp [207,210,213,216,219,220,222] 3 (fromRows matrixRows3) (by decide) table0 85 18 12 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.one_imp [207,210,213,216,219,222,225,228,231,234,237] 3 (fromRows matrixRows3) (by decide) table0 89 0 12 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextSparse.one_imp [204,207,210,213,215,216,218,219,220,222,225] 3 (fromRows matrixRows3) (by decide) table0 85 18 15 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextSparse.one_imp [207,210,213,216,217,219,220,222,225,228,231,232,234,237] 3 (fromRows matrixRows3) (by decide) table0 89 0 15 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextSparse.one_imp [198,201,204,205,207,208,209,210,211,212,213,214,215,216,217,218,219] 3 (fromRows matrixRows3) (by decide) table0 81 0 16 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextSparse.one_imp [204,207,210,213,214,216,217,218,219,220,221,222,223,224,225,228,231] 3 (fromRows matrixRows3) (by decide) table0 86 0 16 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextSparse.one_imp [198,201,204,207,209,210,212,213,214,215,216,217] 3 (fromRows matrixRows3) (by decide) table0 81 0 17 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextSparse.one_imp [204,207,210,213,214,216,217,219,220,222,223,224,225,226,228,231] 3 (fromRows matrixRows3) (by decide) table0 86 0 17 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextSparse.one_imp [204,207,210,213,216,217,219,220,222,223,224,225,226,228,229,231,234] 3 (fromRows matrixRows3) (by decide) table0 87 0 16 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextSparse.one_imp [207,210,213,216,217,219,220,222,225,228,231,234] 3 (fromRows matrixRows3) (by decide) table0 88 0 16 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextSparse.one_imp [204,207,210,213,216,217,219,222,224,225,226,228,229,231,234] 3 (fromRows matrixRows3) (by decide) table0 87 0 17 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextSparse.one_imp [207,210,213,216,219,220,222,225,228,231,234] 3 (fromRows matrixRows3) (by decide) table0 88 0 17 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextSparse.one_imp [183] 3 (fromRows matrixRows3) (by decide) table0 71 4 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 71 8 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextSparse.one_imp [183,185,189,192] 3 (fromRows matrixRows3) (by decide) table0 71 4 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 71 8 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 71 27 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 71 66 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 71 27 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 71 66 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextSparse.one_imp [195,198] 3 (fromRows matrixRows3) (by decide) table0 76 19 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextSparse.one_imp [189,195,201] 3 (fromRows matrixRows3) (by decide) table0 76 28 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextSparse.one_imp [195,198] 3 (fromRows matrixRows3) (by decide) table0 76 19 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.one_imp [189,195,201] 3 (fromRows matrixRows3) (by decide) table0 76 28 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 67 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 88 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 31 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 67 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 105 106 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.one_imp [204] 3 (fromRows matrixRows3) (by decide) table0 77 105 109 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 82 68 109 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.one_imp [201,204,207,210,213,215,216,219] 3 (fromRows matrixRows3) (by decide) table0 83 26 109 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 78 19 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 78 105 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 78 113 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 78 120 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 98 105 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.one_imp [267] 3 (fromRows matrixRows3) (by decide) table0 98 112 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 99 3 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 99 105 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 99 10 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 99 112 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 100 2 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 101 2 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 100 105 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 100 112 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 101 105 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 101 112 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 102 2 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 103 2 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.one_imp [291,294,297] 3 (fromRows matrixRows3) (by decide) table0 109 1 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 109 112 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 102 105 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 102 112 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 103 105 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 103 112 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.one_imp [297,300] 3 (fromRows matrixRows3) (by decide) table0 110 1 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.one_imp [303] 3 (fromRows matrixRows3) (by decide) table0 111 1 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.one_imp [306] 3 (fromRows matrixRows3) (by decide) table0 112 1 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 113 1 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 110 112 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 111 112 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 112 112 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 113 112 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 114 1 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 114 112 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 115 1 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [315,318,321] 3 (fromRows matrixRows3) (by decide) table0 116 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 121 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 118 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 118 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 121 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 124 1 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 123 1 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 123 1 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 124 1 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 125 1 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 127 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.one_imp [342,345] 3 (fromRows matrixRows3) (by decide) table0 125 1 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [348] 3 (fromRows matrixRows3) (by decide) table0 127 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 71 20 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 71 23 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.one_imp [201,204,207,210,212,213,215] 3 (fromRows matrixRows3) (by decide) table0 81 10 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.one_imp [210] 3 (fromRows matrixRows3) (by decide) table0 81 105 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextSparse.one_imp [207,210,213,215] 3 (fromRows matrixRows3) (by decide) table0 80 120 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextSparse.one_imp [207,210,213,216] 3 (fromRows matrixRows3) (by decide) table0 82 11 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 80 3 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [207,210,213] 3 (fromRows matrixRows3) (by decide) table0 80 120 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.one_imp [213] 3 (fromRows matrixRows3) (by decide) table0 81 112 12 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.one_imp [210,213,214,216,217,218] 3 (fromRows matrixRows3) (by decide) table0 81 112 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.one_imp [201,204,207,209,210,211,212,213,214,215,216,217,218] 3 (fromRows matrixRows3) (by decide) table0 81 1 30 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 81 112 30 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified3_04
