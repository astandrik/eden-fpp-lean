import NextSparse
import NextRough
import HourRows1
import PriceWindow
import PriceData1
import PricePlan1

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set1_06_00 : Bool :=
  ((NextSparse.one [207,210] 1 fast_matrixRows1 79 112 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,211] 1 fast_matrixRows1 79 112 128 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,206,207,209,210,211,213,214,216] 1 fast_matrixRows1 82 10 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 82 3 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_06_00_ok : set1_06_00 = true := by decide +kernel

private def set1_06_01 : Bool :=
  ((NextSparse.one [189,192,195,198,200,201,202,204,205,206,207,208,209,210,211,212,213,214,215] 1 fast_matrixRows1 80 2 29 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207,208,209,210] 1 fast_matrixRows1 80 2 30 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [192,195,198,200,201,204,206,207,208,209,210,211,213,215] 1 fast_matrixRows1 80 2 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195,198,200,201,204,206,207,208,209,210,211,215] 1 fast_matrixRows1 80 2 129 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_06_01_ok : set1_06_01 = true := by decide +kernel

private def set1_06_02 : Bool :=
  ((NextSparse.one [195,198,201,204,206,207,209,210,213] 1 fast_matrixRows1 81 26 106 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207,210] 1 fast_matrixRows1 81 26 109 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 79 112 87 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,208,210] 1 fast_matrixRows1 79 112 88 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_06_02_ok : set1_06_02 = true := by decide +kernel

private def set1_06_03 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 79 105 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 79 105 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204] 1 fast_matrixRows1 80 3 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 80 3 69 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_06_03_ok : set1_06_03 = true := by decide +kernel

private def set1_06_04 : Bool :=
  ((NextSparse.one [186,188,189,190,191,192,195,198,201] 1 fast_matrixRows1 75 18 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189,191,192,195,198] 1 fast_matrixRows1 75 18 15 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [195,198,201,204,207,208,209,210] 1 fast_matrixRows1 80 10 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192,195,196,198,200,201,202,204,205,206,207,208,209,210,211,212,213,216] 1 fast_matrixRows1 80 10 15 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_06_04_ok : set1_06_04 = true := by decide +kernel

private def set1_06_05 : Bool :=
  ((NextSparse.one [195,198,201,204,206,207,209,210] 1 fast_matrixRows1 80 10 20 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207] 1 fast_matrixRows1 80 10 23 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [195,198,201,204,205,206,207,208,209,210,212] 1 fast_matrixRows1 80 10 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195,198,201,204,207,208,210] 1 fast_matrixRows1 80 10 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_06_05_ok : set1_06_05 = true := by decide +kernel

private def set1_06_06 : Bool :=
  ((NextSparse.one [207] 1 fast_matrixRows1 80 11 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210] 1 fast_matrixRows1 80 11 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207] 1 fast_matrixRows1 80 11 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [216] 1 fast_matrixRows1 81 112 3 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_06_06_ok : set1_06_06 = true := by decide +kernel

private def set1_06_07 : Bool :=
  ((NextSparse.one [186,189,191,192,195,198] 1 fast_matrixRows1 75 18 4 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,213] 1 fast_matrixRows1 81 11 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207] 1 fast_matrixRows1 81 3 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 81 3 68 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_06_07_ok : set1_06_07 = true := by decide +kernel

private def set1_06_08 : Bool :=
  ((NextSparse.one [195,201,204,207,209] 1 fast_matrixRows1 80 18 71 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204] 1 fast_matrixRows1 80 18 87 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [195,201,204,207,209,210] 1 fast_matrixRows1 81 18 71 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210] 1 fast_matrixRows1 81 18 87 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_06_08_ok : set1_06_08 = true := by decide +kernel

private def set1_06_09 : Bool :=
  ((NextSparse.one [192,195,198,201,204,207,210] 1 fast_matrixRows1 80 26 108 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195,198,201,204,207,210] 1 fast_matrixRows1 80 26 109 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [189,192,195,198,200,201,204,206,207,210,213] 1 fast_matrixRows1 80 26 107 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213] 1 fast_matrixRows1 80 112 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_06_09_ok : set1_06_09 = true := by decide +kernel

private def set1_06_10 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 81 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 1 fast_matrixRows1 81 3 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 80 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 80 105 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_06_10_ok : set1_06_10 = true := by decide +kernel

private def set1_06_11 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 80 105 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 80 105 28 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,213] 1 fast_matrixRows1 80 112 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210] 1 fast_matrixRows1 80 112 28 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_06_11_ok : set1_06_11 = true := by decide +kernel

private def set1_06_12 : Bool :=
  ((NextSparse.one [207] 1 fast_matrixRows1 80 11 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,207] 1 fast_matrixRows1 80 11 86 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 80 105 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 81 105 86 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_06_12_ok : set1_06_12 = true := by decide +kernel

private def set1_06_13 : Bool :=
  ((NextSparse.one [213] 1 fast_matrixRows1 83 19 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213,214] 1 fast_matrixRows1 80 112 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [186,192] 1 fast_matrixRows1 73 27 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204] 1 fast_matrixRows1 80 3 19 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_06_13_ok : set1_06_13 = true := by decide +kernel

private def set1_06_14 : Bool :=
  ((NextSparse.one [210] 1 fast_matrixRows1 80 112 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 79 105 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,210] 1 fast_matrixRows1 79 105 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213] 1 fast_matrixRows1 80 112 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_06_14_ok : set1_06_14 = true := by decide +kernel

private def set1_06_15 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 80 112 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 81 3 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 81 3 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 80 112 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_06_15_ok : set1_06_15 = true := by decide +kernel

private def set1_06_16 : Bool :=
  ((NextSparse.one [207] 1 fast_matrixRows1 81 3 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 1 fast_matrixRows1 81 3 28 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 81 105 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 81 105 28 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_06_16_ok : set1_06_16 = true := by decide +kernel

private def set1_06_17 : Bool :=
  ((NextSparse.one [207,210,213,214] 1 fast_matrixRows1 80 112 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 80 112 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [195,198,201,204,207,210,213] 1 fast_matrixRows1 81 18 7 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207] 1 fast_matrixRows1 81 18 33 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_06_17_ok : set1_06_17 = true := by decide +kernel

private def set1_06_18 : Bool :=
  ((NextSparse.one [204] 1 fast_matrixRows1 79 19 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,206,207,210] 1 fast_matrixRows1 79 19 66 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 83 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 83 112 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_06_18_ok : set1_06_18 = true := by decide +kernel

private def set1_06_19 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 79 113 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210] 1 fast_matrixRows1 81 11 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,211,213] 1 fast_matrixRows1 81 11 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210] 1 fast_matrixRows1 81 11 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_06_19_ok : set1_06_19 = true := by decide +kernel

private def set1_06_20 : Bool :=
  ((NextSparse.one [201,204,207,210] 1 fast_matrixRows1 81 10 30 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207,208,209,210,211] 1 fast_matrixRows1 81 10 29 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,210,211,213,214] 1 fast_matrixRows1 82 10 29 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,213] 1 fast_matrixRows1 82 10 30 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_06_20_ok : set1_06_20 = true := by decide +kernel

private def set1_06_21 : Bool :=
  ((NextSparse.one [192,195,198,201,204,205,206,207,209,210] 1 fast_matrixRows1 80 18 4 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207,208,209,210,212,213] 1 fast_matrixRows1 81 18 4 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [195,198,201,204,206,207,209,210,213] 1 fast_matrixRows1 80 18 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207,208,209,210,213] 1 fast_matrixRows1 81 18 88 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_06_21_ok : set1_06_21 = true := by decide +kernel

private def set1_06_22 : Bool :=
  ((NextSparse.one [207] 1 fast_matrixRows1 81 3 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 81 3 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,210,213] 1 fast_matrixRows1 82 11 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 82 11 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_06_22_ok : set1_06_22 = true := by decide +kernel

private def set1_06_23 : Bool :=
  ((NextSparse.one [201,204,207,209,210] 1 fast_matrixRows1 81 18 34 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207] 1 fast_matrixRows1 81 18 50 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,213] 1 fast_matrixRows1 82 18 34 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210] 1 fast_matrixRows1 82 18 50 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_06_23_ok : set1_06_23 = true := by decide +kernel

private theorem join1_06 : ((((set1_06_00 &&
    (set1_06_01 &&
    set1_06_02)) &&
    (set1_06_03 &&
    (set1_06_04 &&
    set1_06_05))) &&
    ((set1_06_06 &&
    (set1_06_07 &&
    set1_06_08)) &&
    (set1_06_09 &&
    (set1_06_10 &&
    set1_06_11)))) &&
    (((set1_06_12 &&
    (set1_06_13 &&
    set1_06_14)) &&
    (set1_06_15 &&
    (set1_06_16 &&
    set1_06_17))) &&
    ((set1_06_18 &&
    (set1_06_19 &&
    set1_06_20)) &&
    (set1_06_21 &&
    (set1_06_22 &&
    set1_06_23))))) = true := by
  simp only [set1_06_00_ok, set1_06_01_ok, set1_06_02_ok, set1_06_03_ok, set1_06_04_ok, set1_06_05_ok, set1_06_06_ok, set1_06_07_ok, set1_06_08_ok, set1_06_09_ok, set1_06_10_ok, set1_06_11_ok, set1_06_12_ok, set1_06_13_ok, set1_06_14_ok, set1_06_15_ok, set1_06_16_ok, set1_06_17_ok, set1_06_18_ok, set1_06_19_ok, set1_06_20_ok, set1_06_21_ok, set1_06_22_ok, set1_06_23_ok, Bool.and_true]

theorem verified1_06 : sliceCheck 1 matrixRows1 group1_06 = true := by
  rw [← quickCheck_eq]
  have h := join1_06
  simp only [set1_06_00, set1_06_01, set1_06_02, set1_06_03, set1_06_04, set1_06_05, set1_06_06, set1_06_07, set1_06_08, set1_06_09, set1_06_10, set1_06_11, set1_06_12, set1_06_13, set1_06_14, set1_06_15, set1_06_16, set1_06_17, set1_06_18, set1_06_19, set1_06_20, set1_06_21, set1_06_22, set1_06_23, fast_matrixRows1_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows1 matrix1_well
  rw [matrix1_rows] at table0
  simp only [quickCheck, group1_06, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.one_imp [207,210] 1 (fromRows matrixRows1) (by decide) table0 79 112 121 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextSparse.one_imp [204,207,210,211] 1 (fromRows matrixRows1) (by decide) table0 79 112 128 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextSparse.one_imp [198,201,204,206,207,209,210,211,213,214,216] 1 (fromRows matrixRows1) (by decide) table0 82 10 128 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 82 3 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextSparse.one_imp [189,192,195,198,200,201,202,204,205,206,207,208,209,210,211,212,213,214,215] 1 (fromRows matrixRows1) (by decide) table0 80 2 29 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.one_imp [195,198,201,204,207,208,209,210] 1 (fromRows matrixRows1) (by decide) table0 80 2 30 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextSparse.one_imp [192,195,198,200,201,204,206,207,208,209,210,211,213,215] 1 (fromRows matrixRows1) (by decide) table0 80 2 121 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextSparse.one_imp [192,195,198,200,201,204,206,207,208,209,210,211,215] 1 (fromRows matrixRows1) (by decide) table0 80 2 129 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextSparse.one_imp [195,198,201,204,206,207,209,210,213] 1 (fromRows matrixRows1) (by decide) table0 81 26 106 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextSparse.one_imp [195,198,201,204,207,210] 1 (fromRows matrixRows1) (by decide) table0 81 26 109 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 79 112 87 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextSparse.one_imp [204,207,208,210] 1 (fromRows matrixRows1) (by decide) table0 79 112 88 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 79 105 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 79 105 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextSparse.one_imp [204] 1 (fromRows matrixRows1) (by decide) table0 80 3 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 80 3 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextSparse.one_imp [186,188,189,190,191,192,195,198,201] 1 (fromRows matrixRows1) (by decide) table0 75 18 12 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextSparse.one_imp [186,189,191,192,195,198] 1 (fromRows matrixRows1) (by decide) table0 75 18 15 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextSparse.one_imp [195,198,201,204,207,208,209,210] 1 (fromRows matrixRows1) (by decide) table0 80 10 12 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextSparse.one_imp [189,192,195,196,198,200,201,202,204,205,206,207,208,209,210,211,212,213,216] 1 (fromRows matrixRows1) (by decide) table0 80 10 15 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextSparse.one_imp [195,198,201,204,206,207,209,210] 1 (fromRows matrixRows1) (by decide) table0 80 10 20 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextSparse.one_imp [198,201,204,207] 1 (fromRows matrixRows1) (by decide) table0 80 10 23 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextSparse.one_imp [195,198,201,204,205,206,207,208,209,210,212] 1 (fromRows matrixRows1) (by decide) table0 80 10 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextSparse.one_imp [192,195,198,201,204,207,208,210] 1 (fromRows matrixRows1) (by decide) table0 80 10 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextSparse.one_imp [207] 1 (fromRows matrixRows1) (by decide) table0 80 11 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextSparse.one_imp [207,210] 1 (fromRows matrixRows1) (by decide) table0 80 11 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextSparse.one_imp [201,204,207] 1 (fromRows matrixRows1) (by decide) table0 80 11 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.one_imp [216] 1 (fromRows matrixRows1) (by decide) table0 81 112 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextSparse.one_imp [186,189,191,192,195,198] 1 (fromRows matrixRows1) (by decide) table0 75 18 4 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextSparse.one_imp [204,207,210,213] 1 (fromRows matrixRows1) (by decide) table0 81 11 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextSparse.one_imp [207] 1 (fromRows matrixRows1) (by decide) table0 81 3 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 81 3 68 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.one_imp [195,201,204,207,209] 1 (fromRows matrixRows1) (by decide) table0 80 18 71 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.one_imp [201,204] 1 (fromRows matrixRows1) (by decide) table0 80 18 87 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.one_imp [195,201,204,207,209,210] 1 (fromRows matrixRows1) (by decide) table0 81 18 71 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.one_imp [204,207,210] 1 (fromRows matrixRows1) (by decide) table0 81 18 87 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextSparse.one_imp [192,195,198,201,204,207,210] 1 (fromRows matrixRows1) (by decide) table0 80 26 108 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.one_imp [192,195,198,201,204,207,210] 1 (fromRows matrixRows1) (by decide) table0 80 26 109 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.one_imp [189,192,195,198,200,201,204,206,207,210,213] 1 (fromRows matrixRows1) (by decide) table0 80 26 107 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.one_imp [210,213] 1 (fromRows matrixRows1) (by decide) table0 80 112 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 81 3 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.one_imp [207] 1 (fromRows matrixRows1) (by decide) table0 81 3 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 80 105 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 80 105 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 80 105 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 80 105 28 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.one_imp [210,213] 1 (fromRows matrixRows1) (by decide) table0 80 112 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.one_imp [207,210] 1 (fromRows matrixRows1) (by decide) table0 80 112 28 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.one_imp [207] 1 (fromRows matrixRows1) (by decide) table0 80 11 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.one_imp [201,207] 1 (fromRows matrixRows1) (by decide) table0 80 11 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 80 105 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 81 105 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.one_imp [213] 1 (fromRows matrixRows1) (by decide) table0 83 19 31 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.one_imp [207,210,213,214] 1 (fromRows matrixRows1) (by decide) table0 80 112 31 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.one_imp [186,192] 1 (fromRows matrixRows1) (by decide) table0 73 27 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.one_imp [204] 1 (fromRows matrixRows1) (by decide) table0 80 3 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextSparse.one_imp [210] 1 (fromRows matrixRows1) (by decide) table0 80 112 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 79 105 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextSparse.one_imp [204,210] 1 (fromRows matrixRows1) (by decide) table0 79 105 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextSparse.one_imp [207,210,213] 1 (fromRows matrixRows1) (by decide) table0 80 112 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 80 112 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 81 3 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 81 3 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 80 112 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.one_imp [207] 1 (fromRows matrixRows1) (by decide) table0 81 3 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.one_imp [207] 1 (fromRows matrixRows1) (by decide) table0 81 3 28 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 81 105 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 81 105 28 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.one_imp [207,210,213,214] 1 (fromRows matrixRows1) (by decide) table0 80 112 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 80 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [195,198,201,204,207,210,213] 1 (fromRows matrixRows1) (by decide) table0 81 18 7 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [204,207] 1 (fromRows matrixRows1) (by decide) table0 81 18 33 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.one_imp [204] 1 (fromRows matrixRows1) (by decide) table0 79 19 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.one_imp [195,198,201,204,206,207,210] 1 (fromRows matrixRows1) (by decide) table0 79 19 66 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 83 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 83 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 79 113 69 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.one_imp [210] 1 (fromRows matrixRows1) (by decide) table0 81 11 69 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.one_imp [204,207,210,211,213] 1 (fromRows matrixRows1) (by decide) table0 81 11 86 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.one_imp [210] 1 (fromRows matrixRows1) (by decide) table0 81 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextSparse.one_imp [201,204,207,210] 1 (fromRows matrixRows1) (by decide) table0 81 10 30 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.one_imp [195,198,201,204,207,208,209,210,211] 1 (fromRows matrixRows1) (by decide) table0 81 10 29 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.one_imp [198,201,204,207,210,211,213,214] 1 (fromRows matrixRows1) (by decide) table0 82 10 29 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [201,204,207,210,213] 1 (fromRows matrixRows1) (by decide) table0 82 10 30 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.one_imp [192,195,198,201,204,205,206,207,209,210] 1 (fromRows matrixRows1) (by decide) table0 80 18 4 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextSparse.one_imp [195,198,201,204,207,208,209,210,212,213] 1 (fromRows matrixRows1) (by decide) table0 81 18 4 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.one_imp [195,198,201,204,206,207,209,210,213] 1 (fromRows matrixRows1) (by decide) table0 80 18 88 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.one_imp [195,198,201,204,207,208,209,210,213] 1 (fromRows matrixRows1) (by decide) table0 81 18 88 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextSparse.one_imp [207] 1 (fromRows matrixRows1) (by decide) table0 81 3 86 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 81 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.one_imp [207,210,213] 1 (fromRows matrixRows1) (by decide) table0 82 11 86 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 82 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.one_imp [201,204,207,209,210] 1 (fromRows matrixRows1) (by decide) table0 81 18 34 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.one_imp [204,207] 1 (fromRows matrixRows1) (by decide) table0 81 18 50 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.one_imp [201,204,207,210,213] 1 (fromRows matrixRows1) (by decide) table0 82 18 34 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.one_imp [207,210] 1 (fromRows matrixRows1) (by decide) table0 82 18 50 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified1_06
