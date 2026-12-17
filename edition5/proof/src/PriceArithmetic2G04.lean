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

private def set2_04_00 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 76 113 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 76 112 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 77 3 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 77 3 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_04_00_ok : set2_04_00 = true := by decide +kernel

private def set2_04_01 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 76 120 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 77 11 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 77 19 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 77 11 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_04_01_ok : set2_04_01 = true := by decide +kernel

private def set2_04_02 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 92 3 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 92 105 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 92 112 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 93 3 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_04_02_ok : set2_04_02 = true := by decide +kernel

private def set2_04_03 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 92 11 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [228,237,240,243,246,249] 2 fast_matrixRows2 92 18 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 93 10 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 94 2 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_04_03_ok : set2_04_03 = true := by decide +kernel

private def set2_04_04 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 93 105 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 93 112 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 94 105 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 94 112 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_04_04_ok : set2_04_04 = true := by decide +kernel

private def set2_04_05 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 95 2 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 96 2 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 97 2 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 97 105 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_04_05_ok : set2_04_05 = true := by decide +kernel

private def set2_04_06 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 95 105 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 95 112 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 96 105 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 96 112 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_04_06_ok : set2_04_06 = true := by decide +kernel

private def set2_04_07 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 97 112 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 98 112 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 99 112 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 100 112 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_04_07_ok : set2_04_07 = true := by decide +kernel

private def set2_04_08 : Bool :=
  ((NextSparse.one [255,258,261,264,266,267,269] 2 fast_matrixRows2 98 1 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 99 1 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 100 1 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 101 1 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_04_08_ok : set2_04_08 = true := by decide +kernel

private def set2_04_09 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 102 1 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 103 1 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 102 1 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 103 1 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_04_09_ok : set2_04_09 = true := by decide +kernel

private def set2_04_10 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 106 1 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 107 1 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 106 1 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 107 1 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_04_10_ok : set2_04_10 = true := by decide +kernel

private def set2_04_11 : Bool :=
  ((NextSparse.one [297] 2 fast_matrixRows2 109 0 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [300] 2 fast_matrixRows2 110 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 110 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 109 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_04_11_ok : set2_04_11 = true := by decide +kernel

private def set2_04_12 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 113 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 113 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 114 0 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 114 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_04_12_ok : set2_04_12 = true := by decide +kernel

private def set2_04_13 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 121 0 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 118 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 118 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 121 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_04_13_ok : set2_04_13 = true := by decide +kernel

private def set2_04_14 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 122 1 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 123 1 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 122 1 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 123 1 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_04_14_ok : set2_04_14 = true := by decide +kernel

private def set2_04_15 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 70 113 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 70 120 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 70 113 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 70 120 19 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_04_15_ok : set2_04_15 = true := by decide +kernel

private def set2_04_16 : Bool :=
  ((NextSparse.one [198,201,204] 2 fast_matrixRows2 77 26 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195,198,201,203,204,207] 2 fast_matrixRows2 78 18 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210,213,216,219,222,225,228] 2 fast_matrixRows2 87 0 25 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201] 2 fast_matrixRows2 77 26 27 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_04_16_ok : set2_04_16 = true := by decide +kernel

private def set2_04_17 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 78 105 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 78 112 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 78 105 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,208,210] 2 fast_matrixRows2 78 112 26 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_04_17_ok : set2_04_17 = true := by decide +kernel

private def set2_04_18 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 79 105 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,208,209,210,211,212,213,215] 2 fast_matrixRows2 79 112 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 79 105 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [204,207,210,211,212,213,215] 2 fast_matrixRows2 79 112 19 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_04_18_ok : set2_04_18 = true := by decide +kernel

private def set2_04_19 : Bool :=
  ((NextSparse.one [207,210,211,213,214,215] 2 fast_matrixRows2 80 112 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213] 2 fast_matrixRows2 81 3 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,210,213] 2 fast_matrixRows2 80 112 29 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207] 2 fast_matrixRows2 81 3 29 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_04_19_ok : set2_04_19 = true := by decide +kernel

private def set2_04_20 : Bool :=
  ((NextSparse.one [210] 2 fast_matrixRows2 82 3 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216] 2 fast_matrixRows2 83 11 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [210] 2 fast_matrixRows2 82 3 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,216] 2 fast_matrixRows2 83 11 19 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_04_20_ok : set2_04_20 = true := by decide +kernel

private def set2_04_21 : Bool :=
  ((NextSparse.one [216,219,222,225,228] 2 fast_matrixRows2 89 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 87 112 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [219,222,228] 2 fast_matrixRows2 89 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213] 2 fast_matrixRows2 83 3 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_04_21_ok : set2_04_21 = true := by decide +kernel

private def set2_04_22 : Bool :=
  ((NextSparse.one [216,219,222] 2 fast_matrixRows2 83 112 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [219,222] 2 fast_matrixRows2 83 112 28 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [219,222] 2 fast_matrixRows2 83 112 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [219] 2 fast_matrixRows2 83 112 49 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_04_22_ok : set2_04_22 = true := by decide +kernel

private def set2_04_23 : Bool :=
  ((NextSparse.one [195,198,200,201,203,204,205,206,207,208,209,210,212] 2 fast_matrixRows2 79 2 20 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 89 3 26 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 78 11 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 78 11 27 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_04_23_ok : set2_04_23 = true := by decide +kernel

private theorem join2_04 : ((((set2_04_00 &&
    (set2_04_01 &&
    set2_04_02)) &&
    (set2_04_03 &&
    (set2_04_04 &&
    set2_04_05))) &&
    ((set2_04_06 &&
    (set2_04_07 &&
    set2_04_08)) &&
    (set2_04_09 &&
    (set2_04_10 &&
    set2_04_11)))) &&
    (((set2_04_12 &&
    (set2_04_13 &&
    set2_04_14)) &&
    (set2_04_15 &&
    (set2_04_16 &&
    set2_04_17))) &&
    ((set2_04_18 &&
    (set2_04_19 &&
    set2_04_20)) &&
    (set2_04_21 &&
    (set2_04_22 &&
    set2_04_23))))) = true := by
  simp only [set2_04_00_ok, set2_04_01_ok, set2_04_02_ok, set2_04_03_ok, set2_04_04_ok, set2_04_05_ok, set2_04_06_ok, set2_04_07_ok, set2_04_08_ok, set2_04_09_ok, set2_04_10_ok, set2_04_11_ok, set2_04_12_ok, set2_04_13_ok, set2_04_14_ok, set2_04_15_ok, set2_04_16_ok, set2_04_17_ok, set2_04_18_ok, set2_04_19_ok, set2_04_20_ok, set2_04_21_ok, set2_04_22_ok, set2_04_23_ok, Bool.and_true]

theorem verified2_04 : sliceCheck 2 matrixRows2 group2_04 = true := by
  rw [← quickCheck_eq]
  have h := join2_04
  simp only [set2_04_00, set2_04_01, set2_04_02, set2_04_03, set2_04_04, set2_04_05, set2_04_06, set2_04_07, set2_04_08, set2_04_09, set2_04_10, set2_04_11, set2_04_12, set2_04_13, set2_04_14, set2_04_15, set2_04_16, set2_04_17, set2_04_18, set2_04_19, set2_04_20, set2_04_21, set2_04_22, set2_04_23, fast_matrixRows2_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows2 matrix2_well
  rw [matrix2_rows] at table0
  simp only [quickCheck, group2_04, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 113 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 112 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 77 3 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 77 3 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 120 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 77 11 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 77 19 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 77 11 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 92 3 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 92 105 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 92 112 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 93 3 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 92 11 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextSparse.one_imp [228,237,240,243,246,249] 2 (fromRows matrixRows2) (by decide) table0 92 18 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 93 10 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 94 2 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 93 105 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 93 112 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 94 105 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 94 112 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 95 2 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 96 2 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 97 2 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 97 105 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 95 105 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 95 112 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 96 105 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 96 112 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 97 112 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 98 112 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 99 112 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 100 112 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.one_imp [255,258,261,264,266,267,269] 2 (fromRows matrixRows2) (by decide) table0 98 1 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 99 1 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 100 1 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 101 1 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 102 1 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 103 1 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 102 1 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 103 1 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 106 1 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 107 1 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 106 1 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 107 1 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.one_imp [297] 2 (fromRows matrixRows2) (by decide) table0 109 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextSparse.one_imp [300] 2 (fromRows matrixRows2) (by decide) table0 110 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 110 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 109 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 113 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 113 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 114 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 114 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 121 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 118 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 118 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 121 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 122 1 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 123 1 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 122 1 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 123 1 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 70 113 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 70 120 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 70 113 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 70 120 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.one_imp [198,201,204] 2 (fromRows matrixRows2) (by decide) table0 77 26 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.one_imp [192,195,198,201,203,204,207] 2 (fromRows matrixRows2) (by decide) table0 78 18 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.one_imp [210,213,216,219,222,225,228] 2 (fromRows matrixRows2) (by decide) table0 87 0 25 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.one_imp [198,201] 2 (fromRows matrixRows2) (by decide) table0 77 26 27 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 78 105 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 78 112 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 78 105 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [201,204,207,208,210] 2 (fromRows matrixRows2) (by decide) table0 78 112 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 79 105 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.one_imp [204,207,208,209,210,211,212,213,215] 2 (fromRows matrixRows2) (by decide) table0 79 112 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 79 105 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [204,207,210,211,212,213,215] 2 (fromRows matrixRows2) (by decide) table0 79 112 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.one_imp [207,210,211,213,214,215] 2 (fromRows matrixRows2) (by decide) table0 80 112 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.one_imp [207,210,213] 2 (fromRows matrixRows2) (by decide) table0 81 3 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.one_imp [207,210,213] 2 (fromRows matrixRows2) (by decide) table0 80 112 29 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.one_imp [207] 2 (fromRows matrixRows2) (by decide) table0 81 3 29 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextSparse.one_imp [210] 2 (fromRows matrixRows2) (by decide) table0 82 3 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.one_imp [210,213,216] 2 (fromRows matrixRows2) (by decide) table0 83 11 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.one_imp [210] 2 (fromRows matrixRows2) (by decide) table0 82 3 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [210,216] 2 (fromRows matrixRows2) (by decide) table0 83 11 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.one_imp [216,219,222,225,228] 2 (fromRows matrixRows2) (by decide) table0 89 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 87 112 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.one_imp [219,222,228] 2 (fromRows matrixRows2) (by decide) table0 89 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.one_imp [213] 2 (fromRows matrixRows2) (by decide) table0 83 3 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextSparse.one_imp [216,219,222] 2 (fromRows matrixRows2) (by decide) table0 83 112 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextSparse.one_imp [219,222] 2 (fromRows matrixRows2) (by decide) table0 83 112 28 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.one_imp [219,222] 2 (fromRows matrixRows2) (by decide) table0 83 112 32 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [219] 2 (fromRows matrixRows2) (by decide) table0 83 112 49 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.one_imp [195,198,200,201,203,204,205,206,207,208,209,210,212] 2 (fromRows matrixRows2) (by decide) table0 79 2 20 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 89 3 26 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 78 11 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 78 11 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified2_04
