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

private def set1_04_00 : Bool :=
  ((NextSparse.one [188] 1 fast_matrixRows1 75 88 20 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [188] 1 fast_matrixRows1 75 88 30 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 75 88 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [188] 1 fast_matrixRows1 75 88 49 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_04_00_ok : set1_04_00 = true := by decide +kernel

private def set1_04_01 : Bool :=
  ((NextSparse.one [191] 1 fast_matrixRows1 75 67 66 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,191] 1 fast_matrixRows1 75 67 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 75 88 66 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 75 88 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_04_01_ok : set1_04_01 = true := by decide +kernel

private def set1_04_02 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 75 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 75 105 120 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 75 113 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195,198,199,203] 1 fast_matrixRows1 75 113 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_04_02_ok : set1_04_02 = true := by decide +kernel

private def set1_04_03 : Bool :=
  ((NextSparse.one [198] 1 fast_matrixRows1 75 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198] 1 fast_matrixRows1 75 112 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 76 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 76 3 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_04_03_ok : set1_04_03 = true := by decide +kernel

private def set1_04_04 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 75 113 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 76 3 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 76 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195,198,199,201] 1 fast_matrixRows1 76 3 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_04_04_ok : set1_04_04 = true := by decide +kernel

private def set1_04_05 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 75 120 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195,198,199,200,201,203] 1 fast_matrixRows1 75 120 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,199] 1 fast_matrixRows1 75 120 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,199] 1 fast_matrixRows1 75 120 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_04_05_ok : set1_04_05 = true := by decide +kernel

private def set1_04_06 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 75 113 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 75 105 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 75 128 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 75 121 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_04_06_ok : set1_04_06 = true := by decide +kernel

private def set1_04_07 : Bool :=
  ((NextSparse.one [189,192,195,197,198,200,201] 1 fast_matrixRows1 76 10 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,203] 1 fast_matrixRows1 77 10 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [189,192,195,197,198,199,201,203,204] 1 fast_matrixRows1 77 10 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201] 1 fast_matrixRows1 77 10 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_04_07_ok : set1_04_07 = true := by decide +kernel

private def set1_04_08 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 76 19 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 76 11 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201] 1 fast_matrixRows1 76 19 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 76 11 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_04_08_ok : set1_04_08 = true := by decide +kernel

private def set1_04_09 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 75 87 66 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 75 87 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 78 11 66 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204] 1 fast_matrixRows1 78 11 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_04_09_ok : set1_04_09 = true := by decide +kernel

private def set1_04_10 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 76 11 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201] 1 fast_matrixRows1 76 112 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201] 1 fast_matrixRows1 76 112 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,202,204] 1 fast_matrixRows1 76 112 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_04_10_ok : set1_04_10 = true := by decide +kernel

private def set1_04_11 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 77 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 77 105 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 76 105 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 76 105 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_04_11_ok : set1_04_11 = true := by decide +kernel

private def set1_04_12 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 76 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 76 105 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204] 1 fast_matrixRows1 77 112 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 77 112 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_04_12_ok : set1_04_12 = true := by decide +kernel

private def set1_04_13 : Bool :=
  ((NextSparse.one [189,192,194,195,197,198,201] 1 fast_matrixRows1 76 10 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192,195,197,198,201] 1 fast_matrixRows1 76 10 120 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [189,192,195,198,200,201,203,204,206] 1 fast_matrixRows1 77 2 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,203,206] 1 fast_matrixRows1 77 2 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_04_13_ok : set1_04_13 = true := by decide +kernel

private def set1_04_14 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 76 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 77 3 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 77 3 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 77 3 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_04_14_ok : set1_04_14 = true := by decide +kernel

private def set1_04_15 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 77 3 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 77 3 26 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,208,210,211] 1 fast_matrixRows1 79 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 1 fast_matrixRows1 79 112 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_04_15_ok : set1_04_15 = true := by decide +kernel

private def set1_04_16 : Bool :=
  ((NextSparse.one [198] 1 fast_matrixRows1 77 26 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198] 1 fast_matrixRows1 77 26 28 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [186,189,192,195,197,198,201,204,207] 1 fast_matrixRows1 77 26 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 77 26 68 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_04_16_ok : set1_04_16 = true := by decide +kernel

private def set1_04_17 : Bool :=
  ((NextSparse.one [189,191,192,195,198,201] 1 fast_matrixRows1 76 26 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192,194,195,198,201] 1 fast_matrixRows1 76 26 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [189,192,198,201] 1 fast_matrixRows1 76 26 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198] 1 fast_matrixRows1 76 26 67 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_04_17_ok : set1_04_17 = true := by decide +kernel

private def set1_04_18 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 77 105 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 77 112 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 77 112 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 77 112 19 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_04_18_ok : set1_04_18 = true := by decide +kernel

private def set1_04_19 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 77 105 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 77 105 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 78 3 66 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 78 3 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_04_19_ok : set1_04_19 = true := by decide +kernel

private def set1_04_20 : Bool :=
  ((NextSparse.one [201] 1 fast_matrixRows1 76 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201] 1 fast_matrixRows1 76 112 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,209] 1 fast_matrixRows1 77 113 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204] 1 fast_matrixRows1 77 120 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_04_20_ok : set1_04_20 = true := by decide +kernel

private def set1_04_21 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 78 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 78 3 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 78 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 78 11 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_04_21_ok : set1_04_21 = true := by decide +kernel

private def set1_04_22 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 77 105 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 77 105 120 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 78 3 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204] 1 fast_matrixRows1 78 3 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_04_22_ok : set1_04_22 = true := by decide +kernel

private def set1_04_23 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 78 3 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192,194,195,198,199,200,201,202,203,204,206,207] 1 fast_matrixRows1 78 10 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [189,192,195,198,200,201,204,207] 1 fast_matrixRows1 78 10 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201] 1 fast_matrixRows1 78 10 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_04_23_ok : set1_04_23 = true := by decide +kernel

private theorem join1_04 : ((((set1_04_00 &&
    (set1_04_01 &&
    set1_04_02)) &&
    (set1_04_03 &&
    (set1_04_04 &&
    set1_04_05))) &&
    ((set1_04_06 &&
    (set1_04_07 &&
    set1_04_08)) &&
    (set1_04_09 &&
    (set1_04_10 &&
    set1_04_11)))) &&
    (((set1_04_12 &&
    (set1_04_13 &&
    set1_04_14)) &&
    (set1_04_15 &&
    (set1_04_16 &&
    set1_04_17))) &&
    ((set1_04_18 &&
    (set1_04_19 &&
    set1_04_20)) &&
    (set1_04_21 &&
    (set1_04_22 &&
    set1_04_23))))) = true := by
  simp only [set1_04_00_ok, set1_04_01_ok, set1_04_02_ok, set1_04_03_ok, set1_04_04_ok, set1_04_05_ok, set1_04_06_ok, set1_04_07_ok, set1_04_08_ok, set1_04_09_ok, set1_04_10_ok, set1_04_11_ok, set1_04_12_ok, set1_04_13_ok, set1_04_14_ok, set1_04_15_ok, set1_04_16_ok, set1_04_17_ok, set1_04_18_ok, set1_04_19_ok, set1_04_20_ok, set1_04_21_ok, set1_04_22_ok, set1_04_23_ok, Bool.and_true]

theorem verified1_04 : sliceCheck 1 matrixRows1 group1_04 = true := by
  rw [← quickCheck_eq]
  have h := join1_04
  simp only [set1_04_00, set1_04_01, set1_04_02, set1_04_03, set1_04_04, set1_04_05, set1_04_06, set1_04_07, set1_04_08, set1_04_09, set1_04_10, set1_04_11, set1_04_12, set1_04_13, set1_04_14, set1_04_15, set1_04_16, set1_04_17, set1_04_18, set1_04_19, set1_04_20, set1_04_21, set1_04_22, set1_04_23, fast_matrixRows1_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows1 matrix1_well
  rw [matrix1_rows] at table0
  simp only [quickCheck, group1_04, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.one_imp [188] 1 (fromRows matrixRows1) (by decide) table0 75 88 20 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextSparse.one_imp [188] 1 (fromRows matrixRows1) (by decide) table0 75 88 30 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 88 32 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.one_imp [188] 1 (fromRows matrixRows1) (by decide) table0 75 88 49 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextSparse.one_imp [191] 1 (fromRows matrixRows1) (by decide) table0 75 67 66 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.one_imp [183,191] 1 (fromRows matrixRows1) (by decide) table0 75 67 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 88 66 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 88 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 105 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 113 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextSparse.one_imp [192,195,198,199,203] 1 (fromRows matrixRows1) (by decide) table0 75 113 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextSparse.one_imp [198] 1 (fromRows matrixRows1) (by decide) table0 75 112 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextSparse.one_imp [198] 1 (fromRows matrixRows1) (by decide) table0 75 112 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 76 3 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 76 3 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 113 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 76 3 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 76 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextSparse.one_imp [192,195,198,199,201] 1 (fromRows matrixRows1) (by decide) table0 76 3 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 120 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextSparse.one_imp [192,195,198,199,200,201,203] 1 (fromRows matrixRows1) (by decide) table0 75 120 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextSparse.one_imp [198,199] 1 (fromRows matrixRows1) (by decide) table0 75 120 121 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextSparse.one_imp [195,198,199] 1 (fromRows matrixRows1) (by decide) table0 75 120 128 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 113 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 105 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 128 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 121 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextSparse.one_imp [189,192,195,197,198,200,201] 1 (fromRows matrixRows1) (by decide) table0 76 10 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextSparse.one_imp [195,198,201,203] 1 (fromRows matrixRows1) (by decide) table0 77 10 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextSparse.one_imp [189,192,195,197,198,199,201,203,204] 1 (fromRows matrixRows1) (by decide) table0 77 10 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.one_imp [195,198,201] 1 (fromRows matrixRows1) (by decide) table0 77 10 120 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 76 19 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 76 11 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.one_imp [198,201] 1 (fromRows matrixRows1) (by decide) table0 76 19 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 76 11 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 87 66 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 75 87 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 78 11 66 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.one_imp [201,204] 1 (fromRows matrixRows1) (by decide) table0 78 11 120 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 76 11 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.one_imp [201] 1 (fromRows matrixRows1) (by decide) table0 76 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.one_imp [201] 1 (fromRows matrixRows1) (by decide) table0 76 112 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [195,198,201,202,204] 1 (fromRows matrixRows1) (by decide) table0 76 112 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 77 105 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 77 105 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 76 105 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 76 105 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 76 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 76 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.one_imp [204] 1 (fromRows matrixRows1) (by decide) table0 77 112 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 77 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.one_imp [189,192,194,195,197,198,201] 1 (fromRows matrixRows1) (by decide) table0 76 10 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.one_imp [189,192,195,197,198,201] 1 (fromRows matrixRows1) (by decide) table0 76 10 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.one_imp [189,192,195,198,200,201,203,204,206] 1 (fromRows matrixRows1) (by decide) table0 77 2 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.one_imp [195,198,201,203,206] 1 (fromRows matrixRows1) (by decide) table0 77 2 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 76 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 77 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 77 3 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 77 3 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 77 3 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 77 3 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.one_imp [204,207,208,210,211] 1 (fromRows matrixRows1) (by decide) table0 79 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.one_imp [207] 1 (fromRows matrixRows1) (by decide) table0 79 112 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.one_imp [198] 1 (fromRows matrixRows1) (by decide) table0 77 26 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.one_imp [198] 1 (fromRows matrixRows1) (by decide) table0 77 26 28 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.one_imp [186,189,192,195,197,198,201,204,207] 1 (fromRows matrixRows1) (by decide) table0 77 26 31 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 77 26 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.one_imp [189,191,192,195,198,201] 1 (fromRows matrixRows1) (by decide) table0 76 26 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.one_imp [189,192,194,195,198,201] 1 (fromRows matrixRows1) (by decide) table0 76 26 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [189,192,198,201] 1 (fromRows matrixRows1) (by decide) table0 76 26 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [198] 1 (fromRows matrixRows1) (by decide) table0 76 26 67 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 77 105 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 77 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 77 112 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 77 112 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 77 105 26 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 77 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 78 3 66 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 78 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextSparse.one_imp [201] 1 (fromRows matrixRows1) (by decide) table0 76 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.one_imp [198,201] 1 (fromRows matrixRows1) (by decide) table0 76 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.one_imp [198,201,204,209] 1 (fromRows matrixRows1) (by decide) table0 77 113 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [204] 1 (fromRows matrixRows1) (by decide) table0 77 120 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 78 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 78 3 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 78 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 78 11 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 77 105 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 77 105 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 78 3 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [198,201,204] 1 (fromRows matrixRows1) (by decide) table0 78 3 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 78 3 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.one_imp [189,192,194,195,198,199,200,201,202,203,204,206,207] 1 (fromRows matrixRows1) (by decide) table0 78 10 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.one_imp [189,192,195,198,200,201,204,207] 1 (fromRows matrixRows1) (by decide) table0 78 10 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.one_imp [195,198,201] 1 (fromRows matrixRows1) (by decide) table0 78 10 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified1_04
