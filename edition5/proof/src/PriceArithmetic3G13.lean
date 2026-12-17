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

private def set3_13_00 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 44 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 45 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 48 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 49 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_13_00_ok : set3_13_00 = true := by decide +kernel

private def set3_13_01 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 54 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 55 0 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 54 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 55 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_13_01_ok : set3_13_01 = true := by decide +kernel

private def set3_13_02 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 52 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 53 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 56 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 57 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_13_02_ok : set3_13_02 = true := by decide +kernel

private def set3_13_03 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 62 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 63 0 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 62 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 63 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_13_03_ok : set3_13_03 = true := by decide +kernel

private def set3_13_04 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 60 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 61 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 64 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 65 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_13_04_ok : set3_13_04 = true := by decide +kernel

private def set3_13_05 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 68 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 69 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 68 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 69 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_13_05_ok : set3_13_05 = true := by decide +kernel

private def set3_13_06 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 70 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186] 3 fast_matrixRows3 71 7 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 70 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 70 112 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_13_06_ok : set3_13_06 = true := by decide +kernel

private def set3_13_07 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 71 11 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 71 11 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 73 11 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 73 18 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_13_07_ok : set3_13_07 = true := by decide +kernel

private def set3_13_08 : Bool :=
  ((NextSparse.one [186] 3 fast_matrixRows3 71 112 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 72 8 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 72 9 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 72 105 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_13_08_ok : set3_13_08 = true := by decide +kernel

private def set3_13_09 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 72 112 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 73 3 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 73 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 73 112 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_13_09_ok : set3_13_09 = true := by decide +kernel

private def set3_13_10 : Bool :=
  ((NextSparse.one [189,192,195] 3 fast_matrixRows3 74 26 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192,195,198] 3 fast_matrixRows3 75 26 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 75 113 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192] 3 fast_matrixRows3 74 26 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_13_10_ok : set3_13_10 = true := by decide +kernel

private def set3_13_11 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 75 3 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 75 105 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 75 112 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 11 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_13_11_ok : set3_13_11 = true := by decide +kernel

private def set3_13_12 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 76 3 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 76 105 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201] 3 fast_matrixRows3 76 112 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 77 3 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_13_12_ok : set3_13_12 = true := by decide +kernel

private def set3_13_13 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 78 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 78 112 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 78 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,212] 3 fast_matrixRows3 78 112 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_13_13_ok : set3_13_13 = true := by decide +kernel

private def set3_13_14 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 84 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 85 3 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 85 11 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213] 3 fast_matrixRows3 84 11 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_13_14_ok : set3_13_14 = true := by decide +kernel

private def set3_13_15 : Bool :=
  ((NextSparse.one [222,225] 3 fast_matrixRows3 84 120 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [222] 3 fast_matrixRows3 84 120 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [219] 3 fast_matrixRows3 85 3 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 85 105 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_13_15_ok : set3_13_15 = true := by decide +kernel

private def set3_13_16 : Bool :=
  ((NextSparse.one [225] 3 fast_matrixRows3 85 112 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 85 112 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [225] 3 fast_matrixRows3 85 112 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [222] 3 fast_matrixRows3 86 3 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_13_16_ok : set3_13_16 = true := by decide +kernel

private def set3_13_17 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 87 3 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [222,231] 3 fast_matrixRows3 87 11 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 88 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [234,237,240,243,246] 3 fast_matrixRows3 91 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_13_17_ok : set3_13_17 = true := by decide +kernel

private def set3_13_18 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 95 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [255,258] 3 fast_matrixRows3 95 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 99 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [267,270] 3 fast_matrixRows3 99 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_13_18_ok : set3_13_18 = true := by decide +kernel

private def set3_13_19 : Bool :=
  ((NextSparse.one [270,273] 3 fast_matrixRows3 100 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [273,276] 3 fast_matrixRows3 101 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 100 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 101 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_13_19_ok : set3_13_19 = true := by decide +kernel

private def set3_13_20 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 103 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [279,282] 3 fast_matrixRows3 103 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 104 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 105 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_13_20_ok : set3_13_20 = true := by decide +kernel

private def set3_13_21 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 107 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [291,294] 3 fast_matrixRows3 107 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [294,297] 3 fast_matrixRows3 108 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 108 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_13_21_ok : set3_13_21 = true := by decide +kernel

private def set3_13_22 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 111 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 3 fast_matrixRows3 112 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [303,306] 3 fast_matrixRows3 111 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [306,309] 3 fast_matrixRows3 112 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_13_22_ok : set3_13_22 = true := by decide +kernel

private def set3_13_23 : Bool :=
  ((NextRough.one 3 fast_matrixRows3 113 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [309,312] 3 fast_matrixRows3 113 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 116 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [315,318,321] 3 fast_matrixRows3 116 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_13_23_ok : set3_13_23 = true := by decide +kernel

private theorem join3_13 : ((((set3_13_00 &&
    (set3_13_01 &&
    set3_13_02)) &&
    (set3_13_03 &&
    (set3_13_04 &&
    set3_13_05))) &&
    ((set3_13_06 &&
    (set3_13_07 &&
    set3_13_08)) &&
    (set3_13_09 &&
    (set3_13_10 &&
    set3_13_11)))) &&
    (((set3_13_12 &&
    (set3_13_13 &&
    set3_13_14)) &&
    (set3_13_15 &&
    (set3_13_16 &&
    set3_13_17))) &&
    ((set3_13_18 &&
    (set3_13_19 &&
    set3_13_20)) &&
    (set3_13_21 &&
    (set3_13_22 &&
    set3_13_23))))) = true := by
  simp only [set3_13_00_ok, set3_13_01_ok, set3_13_02_ok, set3_13_03_ok, set3_13_04_ok, set3_13_05_ok, set3_13_06_ok, set3_13_07_ok, set3_13_08_ok, set3_13_09_ok, set3_13_10_ok, set3_13_11_ok, set3_13_12_ok, set3_13_13_ok, set3_13_14_ok, set3_13_15_ok, set3_13_16_ok, set3_13_17_ok, set3_13_18_ok, set3_13_19_ok, set3_13_20_ok, set3_13_21_ok, set3_13_22_ok, set3_13_23_ok, Bool.and_true]

theorem verified3_13 : sliceCheck 3 matrixRows3 group3_13 = true := by
  rw [← quickCheck_eq]
  have h := join3_13
  simp only [set3_13_00, set3_13_01, set3_13_02, set3_13_03, set3_13_04, set3_13_05, set3_13_06, set3_13_07, set3_13_08, set3_13_09, set3_13_10, set3_13_11, set3_13_12, set3_13_13, set3_13_14, set3_13_15, set3_13_16, set3_13_17, set3_13_18, set3_13_19, set3_13_20, set3_13_21, set3_13_22, set3_13_23, fast_matrixRows3_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows3 matrix3_well
  rw [matrix3_rows] at table0
  simp only [quickCheck, group3_13, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 44 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 45 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 48 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 49 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 54 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 55 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 54 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 55 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 52 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 53 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 56 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 57 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 62 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 63 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 62 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 63 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 60 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 61 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 64 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 65 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 68 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 69 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 68 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 69 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 70 112 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextSparse.one_imp [183,186] 3 (fromRows matrixRows3) (by decide) table0 71 7 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 70 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 70 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 71 11 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 71 11 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 73 11 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 73 18 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.one_imp [186] 3 (fromRows matrixRows3) (by decide) table0 71 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 72 8 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 72 9 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 72 105 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 72 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 73 3 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 73 105 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 73 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.one_imp [189,192,195] 3 (fromRows matrixRows3) (by decide) table0 74 26 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.one_imp [189,192,195,198] 3 (fromRows matrixRows3) (by decide) table0 75 26 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 75 113 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [189,192] 3 (fromRows matrixRows3) (by decide) table0 74 26 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 75 3 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 75 105 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 75 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 11 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 76 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.one_imp [201] 3 (fromRows matrixRows3) (by decide) table0 76 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 77 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 78 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 78 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 78 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.one_imp [201,204,207,210,212] 3 (fromRows matrixRows3) (by decide) table0 78 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 84 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 85 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 85 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextSparse.one_imp [213] 3 (fromRows matrixRows3) (by decide) table0 84 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.one_imp [222,225] 3 (fromRows matrixRows3) (by decide) table0 84 120 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.one_imp [222] 3 (fromRows matrixRows3) (by decide) table0 84 120 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.one_imp [219] 3 (fromRows matrixRows3) (by decide) table0 85 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 85 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.one_imp [225] 3 (fromRows matrixRows3) (by decide) table0 85 112 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 85 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.one_imp [225] 3 (fromRows matrixRows3) (by decide) table0 85 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.one_imp [222] 3 (fromRows matrixRows3) (by decide) table0 86 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 87 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.one_imp [222,231] 3 (fromRows matrixRows3) (by decide) table0 87 11 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 88 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [234,237,240,243,246] 3 (fromRows matrixRows3) (by decide) table0 91 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 95 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.one_imp [255,258] 3 (fromRows matrixRows3) (by decide) table0 95 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 99 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [267,270] 3 (fromRows matrixRows3) (by decide) table0 99 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.one_imp [270,273] 3 (fromRows matrixRows3) (by decide) table0 100 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.one_imp [273,276] 3 (fromRows matrixRows3) (by decide) table0 101 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 100 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 101 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 103 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.one_imp [279,282] 3 (fromRows matrixRows3) (by decide) table0 103 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 104 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 105 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 107 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextSparse.one_imp [291,294] 3 (fromRows matrixRows3) (by decide) table0 107 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.one_imp [294,297] 3 (fromRows matrixRows3) (by decide) table0 108 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 108 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 111 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 112 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.one_imp [303,306] 3 (fromRows matrixRows3) (by decide) table0 111 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [306,309] 3 (fromRows matrixRows3) (by decide) table0 112 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 113 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.one_imp [309,312] 3 (fromRows matrixRows3) (by decide) table0 113 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 116 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.one_imp [315,318,321] 3 (fromRows matrixRows3) (by decide) table0 116 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified3_13
