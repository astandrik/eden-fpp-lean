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

private def set2_12_00 : Bool :=
  ((NextSparse.one [180,183,186,188,189,190,191,192] 2 fast_matrixRows2 75 86 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186,189,190,192,193,195,197,198,199,201,202,203,204,207] 2 fast_matrixRows2 77 10 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [195,198,201,204,207,209] 2 fast_matrixRows2 78 2 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,192,195,197,198,201,202,204] 2 fast_matrixRows2 77 10 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_12_00_ok : set2_12_00 = true := by decide +kernel

private def set2_12_01 : Bool :=
  ((NextSparse.one [204] 2 fast_matrixRows2 79 11 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207] 2 fast_matrixRows2 79 18 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207] 2 fast_matrixRows2 79 11 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,210] 2 fast_matrixRows2 79 18 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_12_01_ok : set2_12_01 = true := by decide +kernel

private def set2_12_02 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 78 105 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207] 2 fast_matrixRows2 78 112 120 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210] 2 fast_matrixRows2 79 3 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216] 2 fast_matrixRows2 81 112 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_12_02_ok : set2_12_02 = true := by decide +kernel

private def set2_12_03 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 81 105 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,216,219] 2 fast_matrixRows2 85 18 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210] 2 fast_matrixRows2 82 3 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,209,210,211,212,213,214,215,216,217,219,220,221,222,224,225,228] 2 fast_matrixRows2 85 18 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_12_03_ok : set2_12_03 = true := by decide +kernel

private def set2_12_04 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 74 12 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 74 15 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [189,195] 2 fast_matrixRows2 74 12 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189,190,192,195,198] 2 fast_matrixRows2 74 15 121 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_12_04_ok : set2_12_04 = true := by decide +kernel

private def set2_12_05 : Bool :=
  ((NextSparse.one [201] 2 fast_matrixRows2 76 113 114 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,201] 2 fast_matrixRows2 76 113 117 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [186,189,192] 2 fast_matrixRows2 73 15 129 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189,192] 2 fast_matrixRows2 73 15 136 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_12_05_ok : set2_12_05 = true := by decide +kernel

private def set2_12_06 : Bool :=
  ((NextSparse.one [186,189,192] 2 fast_matrixRows2 74 26 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195,198,201] 2 fast_matrixRows2 76 18 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [183,186,188,189,192,195] 2 fast_matrixRows2 74 26 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195,197,198,201] 2 fast_matrixRows2 76 18 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_12_06_ok : set2_12_06 = true := by decide +kernel

private def set2_12_07 : Bool :=
  ((NextSparse.one [192] 2 fast_matrixRows2 75 20 129 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195] 2 fast_matrixRows2 75 23 129 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [192,195,198] 2 fast_matrixRows2 75 20 136 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192,195,198] 2 fast_matrixRows2 75 23 136 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_12_07_ok : set2_12_07 = true := by decide +kernel

private def set2_12_08 : Bool :=
  ((NextSparse.one [198,201,204,207,209,210,212,213,215] 2 fast_matrixRows2 80 2 87 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,209,210,212,213,214] 2 fast_matrixRows2 81 2 87 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [192,195,198,200,201,202,203,204,207,208,209,210,211,212,213,214,215] 2 fast_matrixRows2 80 2 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207,209,210,211,212,213,214,215,216] 2 fast_matrixRows2 81 2 121 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_12_08_ok : set2_12_08 = true := by decide +kernel

private def set2_12_09 : Bool :=
  ((NextSparse.one [198,201,204,207,210,211,212,213,214] 2 fast_matrixRows2 82 10 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,212,213,214,216,217] 2 fast_matrixRows2 83 10 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [327,330,333,336,339] 2 fast_matrixRows2 122 1 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,212,213] 2 fast_matrixRows2 82 10 87 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_12_09_ok : set2_12_09 = true := by decide +kernel

private def set2_12_10 : Bool :=
  ((NextSparse.one [201,204,207,210,212,213,214,216,217,219,221,222,224,225,226,228,229] 2 fast_matrixRows2 87 2 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,216,219,222,225,228,231,234] 2 fast_matrixRows2 88 0 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,213,214,216,217,219,222,225,228] 2 fast_matrixRows2 87 2 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,216,219,222,225,228,231] 2 fast_matrixRows2 88 0 121 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_12_10_ok : set2_12_10 = true := by decide +kernel

private def set2_12_11 : Bool :=
  ((NextSparse.one [330,333,336,339] 2 fast_matrixRows2 122 0 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [336,339,342] 2 fast_matrixRows2 123 0 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [333,336,339,342,345] 2 fast_matrixRows2 123 0 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [321,324,327,330,333,335,336,338,339,341,342,344,345] 2 fast_matrixRows2 122 0 129 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_12_11_ok : set2_12_11 = true := by decide +kernel

private def set2_12_12 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 76 121 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 76 113 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 76 113 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 76 121 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_12_12_ok : set2_12_12 = true := by decide +kernel

private def set2_12_13 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 80 11 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189] 2 fast_matrixRows2 72 105 128 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [186,189,192,195,198] 2 fast_matrixRows2 75 28 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210] 2 fast_matrixRows2 80 11 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_12_13_ok : set2_12_13 = true := by decide +kernel

private def set2_12_14 : Bool :=
  ((NextSparse.one [204] 2 fast_matrixRows2 79 105 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,211] 2 fast_matrixRows2 79 112 128 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210] 2 fast_matrixRows2 80 3 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 2 fast_matrixRows2 80 105 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_12_14_ok : set2_12_14 = true := by decide +kernel

private def set2_12_15 : Bool :=
  ((NextSparse.one [198,201,204,207,209,210,211,212,213,214] 2 fast_matrixRows2 82 10 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,212,213,214,216,217] 2 fast_matrixRows2 83 10 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [195,198,201,204,207,209,210,211,212,213,214,215,216,219] 2 fast_matrixRows2 82 10 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,209,210,211,212,213,214,216,217,219] 2 fast_matrixRows2 83 10 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_12_15_ok : set2_12_15 = true := by decide +kernel

private def set2_12_16 : Bool :=
  ((NextSparse.one [201,204,207,210,212,213,214,216,217,219,221,222] 2 fast_matrixRows2 84 10 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,209,210,211,212,213,214,216,217,219,220,222,223,225,226,228,229,230,231,233] 2 fast_matrixRows2 86 2 128 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,213,214,216,217,219,222,225,226,228,229,231] 2 fast_matrixRows2 87 2 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213,216,219,222,225,228,229,231,234] 2 fast_matrixRows2 88 0 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_12_16_ok : set2_12_16 = true := by decide +kernel

private def set2_12_17 : Bool :=
  ((NextSparse.one [327,330,333,336] 2 fast_matrixRows2 121 0 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [333,336,339] 2 fast_matrixRows2 123 1 128 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [339,342] 2 fast_matrixRows2 123 112 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186,189,190,192,194,195] 2 fast_matrixRows2 73 3 136 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_12_17_ok : set2_12_17 = true := by decide +kernel

private def set2_12_18 : Bool :=
  ((NextSparse.one [186,189,192,195] 2 fast_matrixRows2 74 12 137 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189,190,192,195] 2 fast_matrixRows2 74 12 144 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [186,189,192,195] 2 fast_matrixRows2 74 23 137 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189,191,192,195] 2 fast_matrixRows2 74 23 144 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_12_18_ok : set2_12_18 = true := by decide +kernel

private def set2_12_19 : Bool :=
  ((NextSparse.one [189,195] 2 fast_matrixRows2 74 20 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,195] 2 fast_matrixRows2 74 23 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [186,189,195] 2 fast_matrixRows2 74 20 129 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189,192,195] 2 fast_matrixRows2 74 23 129 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_12_19_ok : set2_12_19 = true := by decide +kernel

private def set2_12_20 : Bool :=
  ((NextSparse.one [183,186,189,190,192] 2 fast_matrixRows2 73 3 129 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204] 2 fast_matrixRows2 79 113 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210] 2 fast_matrixRows2 79 120 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213] 2 fast_matrixRows2 82 11 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_12_20_ok : set2_12_20 = true := by decide +kernel

private def set2_12_21 : Bool :=
  ((NextSparse.one [186,191,192,195,198] 2 fast_matrixRows2 75 66 129 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189,191,192,198] 2 fast_matrixRows2 75 66 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [186,189,191,192,195] 2 fast_matrixRows2 74 20 136 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189,191,192,195,198,201] 2 fast_matrixRows2 75 66 136 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_12_21_ok : set2_12_21 = true := by decide +kernel

private theorem join2_12 : ((((set2_12_00 &&
    set2_12_01) &&
    (set2_12_02 &&
    (set2_12_03 &&
    set2_12_04))) &&
    ((set2_12_05 &&
    (set2_12_06 &&
    set2_12_07)) &&
    (set2_12_08 &&
    (set2_12_09 &&
    set2_12_10)))) &&
    (((set2_12_11 &&
    set2_12_12) &&
    (set2_12_13 &&
    (set2_12_14 &&
    set2_12_15))) &&
    ((set2_12_16 &&
    (set2_12_17 &&
    set2_12_18)) &&
    (set2_12_19 &&
    (set2_12_20 &&
    set2_12_21))))) = true := by
  simp only [set2_12_00_ok, set2_12_01_ok, set2_12_02_ok, set2_12_03_ok, set2_12_04_ok, set2_12_05_ok, set2_12_06_ok, set2_12_07_ok, set2_12_08_ok, set2_12_09_ok, set2_12_10_ok, set2_12_11_ok, set2_12_12_ok, set2_12_13_ok, set2_12_14_ok, set2_12_15_ok, set2_12_16_ok, set2_12_17_ok, set2_12_18_ok, set2_12_19_ok, set2_12_20_ok, set2_12_21_ok, Bool.and_true]

theorem verified2_12 : sliceCheck 2 matrixRows2 group2_12 = true := by
  rw [← quickCheck_eq]
  have h := join2_12
  simp only [set2_12_00, set2_12_01, set2_12_02, set2_12_03, set2_12_04, set2_12_05, set2_12_06, set2_12_07, set2_12_08, set2_12_09, set2_12_10, set2_12_11, set2_12_12, set2_12_13, set2_12_14, set2_12_15, set2_12_16, set2_12_17, set2_12_18, set2_12_19, set2_12_20, set2_12_21, fast_matrixRows2_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows2 matrix2_well
  rw [matrix2_rows] at table0
  simp only [quickCheck, group2_12, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.one_imp [180,183,186,188,189,190,191,192] 2 (fromRows matrixRows2) (by decide) table0 75 86 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextSparse.one_imp [183,186,189,190,192,193,195,197,198,199,201,202,203,204,207] 2 (fromRows matrixRows2) (by decide) table0 77 10 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextSparse.one_imp [195,198,201,204,207,209] 2 (fromRows matrixRows2) (by decide) table0 78 2 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.one_imp [186,192,195,197,198,201,202,204] 2 (fromRows matrixRows2) (by decide) table0 77 10 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextSparse.one_imp [204] 2 (fromRows matrixRows2) (by decide) table0 79 11 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1,
    NextSparse.one_imp [198,201,204,207] 2 (fromRows matrixRows2) (by decide) table0 79 18 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2,
    NextSparse.one_imp [201,204,207] 2 (fromRows matrixRows2) (by decide) table0 79 11 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1,
    NextSparse.one_imp [198,201,204,207,210] 2 (fromRows matrixRows2) (by decide) table0 79 18 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 78 105 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextSparse.one_imp [204,207] 2 (fromRows matrixRows2) (by decide) table0 78 112 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextSparse.one_imp [201,204,207,210] 2 (fromRows matrixRows2) (by decide) table0 79 3 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextSparse.one_imp [210,213,216] 2 (fromRows matrixRows2) (by decide) table0 81 112 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 81 105 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextSparse.one_imp [204,207,210,213,216,219] 2 (fromRows matrixRows2) (by decide) table0 85 18 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextSparse.one_imp [210] 2 (fromRows matrixRows2) (by decide) table0 82 3 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextSparse.one_imp [198,201,204,207,209,210,211,212,213,214,215,216,217,219,220,221,222,224,225,228] 2 (fromRows matrixRows2) (by decide) table0 85 18 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 74 12 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 74 15 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextSparse.one_imp [189,195] 2 (fromRows matrixRows2) (by decide) table0 74 12 121 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextSparse.one_imp [186,189,190,192,195,198] 2 (fromRows matrixRows2) (by decide) table0 74 15 121 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextSparse.one_imp [201] 2 (fromRows matrixRows2) (by decide) table0 76 113 114 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextSparse.one_imp [195,201] 2 (fromRows matrixRows2) (by decide) table0 76 113 117 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextSparse.one_imp [186,189,192] 2 (fromRows matrixRows2) (by decide) table0 73 15 129 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.one_imp [186,189,192] 2 (fromRows matrixRows2) (by decide) table0 73 15 136 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextSparse.one_imp [186,189,192] 2 (fromRows matrixRows2) (by decide) table0 74 26 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextSparse.one_imp [192,195,198,201] 2 (fromRows matrixRows2) (by decide) table0 76 18 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextSparse.one_imp [183,186,188,189,192,195] 2 (fromRows matrixRows2) (by decide) table0 74 26 128 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.one_imp [192,195,197,198,201] 2 (fromRows matrixRows2) (by decide) table0 76 18 128 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.one_imp [192] 2 (fromRows matrixRows2) (by decide) table0 75 20 129 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.one_imp [192,195] 2 (fromRows matrixRows2) (by decide) table0 75 23 129 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.one_imp [192,195,198] 2 (fromRows matrixRows2) (by decide) table0 75 20 136 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.one_imp [189,192,195,198] 2 (fromRows matrixRows2) (by decide) table0 75 23 136 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextSparse.one_imp [198,201,204,207,209,210,212,213,215] 2 (fromRows matrixRows2) (by decide) table0 80 2 87 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.one_imp [201,204,207,209,210,212,213,214] 2 (fromRows matrixRows2) (by decide) table0 81 2 87 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.one_imp [192,195,198,200,201,202,203,204,207,208,209,210,211,212,213,214,215] 2 (fromRows matrixRows2) (by decide) table0 80 2 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.one_imp [195,198,201,204,207,209,210,211,212,213,214,215,216] 2 (fromRows matrixRows2) (by decide) table0 81 2 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.one_imp [198,201,204,207,210,211,212,213,214] 2 (fromRows matrixRows2) (by decide) table0 82 10 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.one_imp [201,204,207,210,212,213,214,216,217] 2 (fromRows matrixRows2) (by decide) table0 83 10 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.one_imp [327,330,333,336,339] 2 (fromRows matrixRows2) (by decide) table0 122 1 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [204,207,210,212,213] 2 (fromRows matrixRows2) (by decide) table0 82 10 87 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.one_imp [201,204,207,210,212,213,214,216,217,219,221,222,224,225,226,228,229] 2 (fromRows matrixRows2) (by decide) table0 87 2 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextSparse.one_imp [204,207,210,213,216,219,222,225,228,231,234] 2 (fromRows matrixRows2) (by decide) table0 88 0 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.one_imp [201,204,207,210,213,214,216,217,219,222,225,228] 2 (fromRows matrixRows2) (by decide) table0 87 2 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.one_imp [204,207,210,213,216,219,222,225,228,231] 2 (fromRows matrixRows2) (by decide) table0 88 0 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.one_imp [330,333,336,339] 2 (fromRows matrixRows2) (by decide) table0 122 0 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.one_imp [336,339,342] 2 (fromRows matrixRows2) (by decide) table0 123 0 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.one_imp [333,336,339,342,345] 2 (fromRows matrixRows2) (by decide) table0 123 0 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.one_imp [321,324,327,330,333,335,336,338,339,341,342,344,345] 2 (fromRows matrixRows2) (by decide) table0 122 0 129 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 121 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 113 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 113 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 121 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 11 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.one_imp [189] 2 (fromRows matrixRows2) (by decide) table0 72 105 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.one_imp [186,189,192,195,198] 2 (fromRows matrixRows2) (by decide) table0 75 28 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.one_imp [207,210] 2 (fromRows matrixRows2) (by decide) table0 80 11 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.one_imp [204] 2 (fromRows matrixRows2) (by decide) table0 79 105 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.one_imp [204,207,210,211] 2 (fromRows matrixRows2) (by decide) table0 79 112 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.one_imp [204,207,210] 2 (fromRows matrixRows2) (by decide) table0 80 3 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.one_imp [207] 2 (fromRows matrixRows2) (by decide) table0 80 105 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.one_imp [198,201,204,207,209,210,211,212,213,214] 2 (fromRows matrixRows2) (by decide) table0 82 10 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.one_imp [201,204,207,210,212,213,214,216,217] 2 (fromRows matrixRows2) (by decide) table0 83 10 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [195,198,201,204,207,209,210,211,212,213,214,215,216,219] 2 (fromRows matrixRows2) (by decide) table0 82 10 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [201,204,207,209,210,211,212,213,214,216,217,219] 2 (fromRows matrixRows2) (by decide) table0 83 10 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.one_imp [201,204,207,210,212,213,214,216,217,219,221,222] 2 (fromRows matrixRows2) (by decide) table0 84 10 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.one_imp [198,201,204,207,209,210,211,212,213,214,216,217,219,220,222,223,225,226,228,229,230,231,233] 2 (fromRows matrixRows2) (by decide) table0 86 2 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextSparse.one_imp [201,204,207,210,213,214,216,217,219,222,225,226,228,229,231] 2 (fromRows matrixRows2) (by decide) table0 87 2 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [204,207,210,213,216,219,222,225,228,229,231,234] 2 (fromRows matrixRows2) (by decide) table0 88 0 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.one_imp [327,330,333,336] 2 (fromRows matrixRows2) (by decide) table0 121 0 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.one_imp [333,336,339] 2 (fromRows matrixRows2) (by decide) table0 123 1 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.one_imp [339,342] 2 (fromRows matrixRows2) (by decide) table0 123 112 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.one_imp [183,186,189,190,192,194,195] 2 (fromRows matrixRows2) (by decide) table0 73 3 136 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextSparse.one_imp [186,189,192,195] 2 (fromRows matrixRows2) (by decide) table0 74 12 137 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.one_imp [186,189,190,192,195] 2 (fromRows matrixRows2) (by decide) table0 74 12 144 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.one_imp [186,189,192,195] 2 (fromRows matrixRows2) (by decide) table0 74 23 137 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [186,189,191,192,195] 2 (fromRows matrixRows2) (by decide) table0 74 23 144 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.one_imp [189,195] 2 (fromRows matrixRows2) (by decide) table0 74 20 121 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextSparse.one_imp [189,195] 2 (fromRows matrixRows2) (by decide) table0 74 23 121 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.one_imp [186,189,195] 2 (fromRows matrixRows2) (by decide) table0 74 20 129 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.one_imp [186,189,192,195] 2 (fromRows matrixRows2) (by decide) table0 74 23 129 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextSparse.one_imp [183,186,189,190,192] 2 (fromRows matrixRows2) (by decide) table0 73 3 129 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextSparse.one_imp [204] 2 (fromRows matrixRows2) (by decide) table0 79 113 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.one_imp [204,207,210] 2 (fromRows matrixRows2) (by decide) table0 79 120 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [207,210,213] 2 (fromRows matrixRows2) (by decide) table0 82 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.one_imp [186,191,192,195,198] 2 (fromRows matrixRows2) (by decide) table0 75 66 129 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.one_imp [186,189,191,192,198] 2 (fromRows matrixRows2) (by decide) table0 75 66 121 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.one_imp [186,189,191,192,195] 2 (fromRows matrixRows2) (by decide) table0 74 20 136 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.one_imp [186,189,191,192,195,198,201] 2 (fromRows matrixRows2) (by decide) table0 75 66 136 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified2_12
