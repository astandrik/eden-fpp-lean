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

private def set2_11_00 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 101 112 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [291,294,297] 2 fast_matrixRows2 108 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 103 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 104 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_11_00_ok : set2_11_00 = true := by decide +kernel

private def set2_11_01 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 117 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 107 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 108 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 108 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_11_01_ok : set2_11_01 = true := by decide +kernel

private def set2_11_02 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 110 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 111 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 112 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 109 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_11_02_ok : set2_11_02 = true := by decide +kernel

private def set2_11_03 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 113 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 114 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 115 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 116 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_11_03_ok : set2_11_03 = true := by decide +kernel

private def set2_11_04 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 123 112 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 117 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [324] 2 fast_matrixRows2 118 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [321,324,327,330] 2 fast_matrixRows2 119 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_11_04_ok : set2_11_04 = true := by decide +kernel

private def set2_11_05 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 125 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 126 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [345,348,351] 2 fast_matrixRows2 127 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [345,348,351,354,357] 2 fast_matrixRows2 128 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_11_05_ok : set2_11_05 = true := by decide +kernel

private def set2_11_06 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 125 105 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 129 0 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 129 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 129 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_11_06_ok : set2_11_06 = true := by decide +kernel

private def set2_11_07 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 72 105 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189] 2 fast_matrixRows2 73 3 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 72 105 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189,192] 2 fast_matrixRows2 73 3 121 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_11_07_ok : set2_11_07 = true := by decide +kernel

private def set2_11_08 : Bool :=
  ((NextSparse.one [186,189,192] 2 fast_matrixRows2 73 11 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189,192,195] 2 fast_matrixRows2 74 19 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [189,191,192,194,195,198,201] 2 fast_matrixRows2 75 19 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 76 19 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_11_08_ok : set2_11_08 = true := by decide +kernel

private def set2_11_09 : Bool :=
  ((NextSparse.one [180,186,188,189,192] 2 fast_matrixRows2 73 18 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189] 2 fast_matrixRows2 72 18 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [186,189,192] 2 fast_matrixRows2 73 18 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186,189] 2 fast_matrixRows2 72 18 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_11_09_ok : set2_11_09 = true := by decide +kernel

private def set2_11_10 : Bool :=
  ((NextSparse.one [201] 2 fast_matrixRows2 76 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 77 11 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 76 11 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 82 105 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_11_10_ok : set2_11_10 = true := by decide +kernel

private def set2_11_11 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 76 105 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 77 3 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [195,201] 2 fast_matrixRows2 76 105 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 77 3 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_11_11_ok : set2_11_11 = true := by decide +kernel

private def set2_11_12 : Bool :=
  ((NextSparse.one [204] 2 fast_matrixRows2 79 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 79 105 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 82 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 82 3 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_11_12_ok : set2_11_12 = true := by decide +kernel

private def set2_11_13 : Bool :=
  ((NextSparse.one [198,201,204,207,209,210,212] 2 fast_matrixRows2 80 10 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207,208,209,210,211,212,213,215,216] 2 fast_matrixRows2 81 10 68 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [192,195,198,201,204,205,207,208,209,210,212,213] 2 fast_matrixRows2 80 10 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207,210,211,212,213] 2 fast_matrixRows2 81 10 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_11_13_ok : set2_11_13 = true := by decide +kernel

private def set2_11_14 : Bool :=
  ((NextSparse.one [198,201,204,207,209,210,211,212,213] 2 fast_matrixRows2 81 10 29 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,209,210,211,212,213] 2 fast_matrixRows2 81 10 129 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 74 16 136 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,209,210,211,212,213] 2 fast_matrixRows2 81 10 136 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_11_14_ok : set2_11_14 = true := by decide +kernel

private def set2_11_15 : Bool :=
  ((NextSparse.one [207] 2 fast_matrixRows2 81 3 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210,213] 2 fast_matrixRows2 80 112 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [207,210,211,213,214] 2 fast_matrixRows2 80 112 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [207,210] 2 fast_matrixRows2 81 3 128 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_11_15_ok : set2_11_15 = true := by decide +kernel

private def set2_11_16 : Bool :=
  ((NextSparse.one [201,204,207,209,210,211,212,213,214,216,217,218,219,220,221,222,223,224,225,226,228,229] 2 fast_matrixRows2 86 2 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,212,213,214,216,217,219] 2 fast_matrixRows2 84 10 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,213,214,216,217,218,219,221,222,223,225,226,228] 2 fast_matrixRows2 86 2 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,212,213,216,217,219] 2 fast_matrixRows2 84 10 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_11_16_ok : set2_11_16 = true := by decide +kernel

private def set2_11_17 : Bool :=
  ((NextSparse.one [327,330,333] 2 fast_matrixRows2 120 0 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 120 0 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [333,336] 2 fast_matrixRows2 121 0 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [330,333,336] 2 fast_matrixRows2 121 0 121 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_11_17_ok : set2_11_17 = true := by decide +kernel

private def set2_11_18 : Bool :=
  ((NextSparse.one [186,189,191,192,198] 2 fast_matrixRows2 75 28 114 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,183,186,188,189,191,192,195,198,201] 2 fast_matrixRows2 75 28 117 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [186,192] 2 fast_matrixRows2 73 15 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,192,198] 2 fast_matrixRows2 75 28 121 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_11_18_ok : set2_11_18 = true := by decide +kernel

private def set2_11_19 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 76 129 115 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 76 129 116 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201] 2 fast_matrixRows2 76 129 118 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 76 129 119 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_11_19_ok : set2_11_19 = true := by decide +kernel

private def set2_11_20 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 76 137 115 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,202] 2 fast_matrixRows2 76 144 115 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,202] 2 fast_matrixRows2 76 137 118 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 76 145 118 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_11_20_ok : set2_11_20 = true := by decide +kernel

private def set2_11_21 : Bool :=
  ((NextSparse.one [195,198,201,202,204,206] 2 fast_matrixRows2 76 121 114 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 76 121 118 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 76 151 118 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 76 152 118 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_11_21_ok : set2_11_21 = true := by decide +kernel

private def set2_11_22 : Bool :=
  ((NextSparse.one [202] 2 fast_matrixRows2 76 136 116 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 76 121 119 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [202] 2 fast_matrixRows2 76 136 119 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186,189] 2 fast_matrixRows2 72 11 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_11_22_ok : set2_11_22 = true := by decide +kernel

private def set2_11_23 : Bool :=
  ((NextSparse.one [186,189,192,198] 2 fast_matrixRows2 75 31 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,191] 2 fast_matrixRows2 75 67 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [183,185,186,189] 2 fast_matrixRows2 72 18 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189,192,195,198] 2 fast_matrixRows2 75 31 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_11_23_ok : set2_11_23 = true := by decide +kernel

private theorem join2_11 : ((((set2_11_00 &&
    (set2_11_01 &&
    set2_11_02)) &&
    (set2_11_03 &&
    (set2_11_04 &&
    set2_11_05))) &&
    ((set2_11_06 &&
    (set2_11_07 &&
    set2_11_08)) &&
    (set2_11_09 &&
    (set2_11_10 &&
    set2_11_11)))) &&
    (((set2_11_12 &&
    (set2_11_13 &&
    set2_11_14)) &&
    (set2_11_15 &&
    (set2_11_16 &&
    set2_11_17))) &&
    ((set2_11_18 &&
    (set2_11_19 &&
    set2_11_20)) &&
    (set2_11_21 &&
    (set2_11_22 &&
    set2_11_23))))) = true := by
  simp only [set2_11_00_ok, set2_11_01_ok, set2_11_02_ok, set2_11_03_ok, set2_11_04_ok, set2_11_05_ok, set2_11_06_ok, set2_11_07_ok, set2_11_08_ok, set2_11_09_ok, set2_11_10_ok, set2_11_11_ok, set2_11_12_ok, set2_11_13_ok, set2_11_14_ok, set2_11_15_ok, set2_11_16_ok, set2_11_17_ok, set2_11_18_ok, set2_11_19_ok, set2_11_20_ok, set2_11_21_ok, set2_11_22_ok, set2_11_23_ok, Bool.and_true]

theorem verified2_11 : sliceCheck 2 matrixRows2 group2_11 = true := by
  rw [← quickCheck_eq]
  have h := join2_11
  simp only [set2_11_00, set2_11_01, set2_11_02, set2_11_03, set2_11_04, set2_11_05, set2_11_06, set2_11_07, set2_11_08, set2_11_09, set2_11_10, set2_11_11, set2_11_12, set2_11_13, set2_11_14, set2_11_15, set2_11_16, set2_11_17, set2_11_18, set2_11_19, set2_11_20, set2_11_21, set2_11_22, set2_11_23, fast_matrixRows2_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows2 matrix2_well
  rw [matrix2_rows] at table0
  simp only [quickCheck, group2_11, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 101 112 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextSparse.one_imp [291,294,297] 2 (fromRows matrixRows2) (by decide) table0 108 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 103 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 104 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 117 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 107 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 108 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 108 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 110 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 111 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 112 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 109 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 113 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 114 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 115 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 116 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 123 112 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 117 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextSparse.one_imp [324] 2 (fromRows matrixRows2) (by decide) table0 118 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextSparse.one_imp [321,324,327,330] 2 (fromRows matrixRows2) (by decide) table0 119 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 125 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 126 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextSparse.one_imp [345,348,351] 2 (fromRows matrixRows2) (by decide) table0 127 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextSparse.one_imp [345,348,351,354,357] 2 (fromRows matrixRows2) (by decide) table0 128 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 125 105 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 129 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 129 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 129 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 72 105 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextSparse.one_imp [189] 2 (fromRows matrixRows2) (by decide) table0 73 3 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 72 105 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.one_imp [186,189,192] 2 (fromRows matrixRows2) (by decide) table0 73 3 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.one_imp [186,189,192] 2 (fromRows matrixRows2) (by decide) table0 73 11 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.one_imp [186,189,192,195] 2 (fromRows matrixRows2) (by decide) table0 74 19 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.one_imp [189,191,192,194,195,198,201] 2 (fromRows matrixRows2) (by decide) table0 75 19 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 19 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextSparse.one_imp [180,186,188,189,192] 2 (fromRows matrixRows2) (by decide) table0 73 18 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.one_imp [186,189] 2 (fromRows matrixRows2) (by decide) table0 72 18 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.one_imp [186,189,192] 2 (fromRows matrixRows2) (by decide) table0 73 18 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.one_imp [183,186,189] 2 (fromRows matrixRows2) (by decide) table0 72 18 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.one_imp [201] 2 (fromRows matrixRows2) (by decide) table0 76 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 77 11 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 11 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 82 105 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 105 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 77 3 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.one_imp [195,201] 2 (fromRows matrixRows2) (by decide) table0 76 105 120 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 77 3 120 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.one_imp [204] 2 (fromRows matrixRows2) (by decide) table0 79 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 79 105 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 82 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 82 3 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.one_imp [198,201,204,207,209,210,212] 2 (fromRows matrixRows2) (by decide) table0 80 10 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.one_imp [195,198,201,204,207,208,209,210,211,212,213,215,216] 2 (fromRows matrixRows2) (by decide) table0 81 10 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.one_imp [192,195,198,201,204,205,207,208,209,210,212,213] 2 (fromRows matrixRows2) (by decide) table0 80 10 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.one_imp [195,198,201,204,207,210,211,212,213] 2 (fromRows matrixRows2) (by decide) table0 81 10 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextSparse.one_imp [198,201,204,207,209,210,211,212,213] 2 (fromRows matrixRows2) (by decide) table0 81 10 29 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextSparse.one_imp [198,201,204,207,209,210,211,212,213] 2 (fromRows matrixRows2) (by decide) table0 81 10 129 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 74 16 136 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextSparse.one_imp [198,201,204,207,209,210,211,212,213] 2 (fromRows matrixRows2) (by decide) table0 81 10 136 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.one_imp [207] 2 (fromRows matrixRows2) (by decide) table0 81 3 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.one_imp [207,210,213] 2 (fromRows matrixRows2) (by decide) table0 80 112 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.one_imp [207,210,211,213,214] 2 (fromRows matrixRows2) (by decide) table0 80 112 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.one_imp [207,210] 2 (fromRows matrixRows2) (by decide) table0 81 3 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.one_imp [201,204,207,209,210,211,212,213,214,216,217,218,219,220,221,222,223,224,225,226,228,229] 2 (fromRows matrixRows2) (by decide) table0 86 2 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.one_imp [201,204,207,210,212,213,214,216,217,219] 2 (fromRows matrixRows2) (by decide) table0 84 10 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.one_imp [201,204,207,210,213,214,216,217,218,219,221,222,223,225,226,228] 2 (fromRows matrixRows2) (by decide) table0 86 2 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.one_imp [201,204,207,210,212,213,216,217,219] 2 (fromRows matrixRows2) (by decide) table0 84 10 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.one_imp [327,330,333] 2 (fromRows matrixRows2) (by decide) table0 120 0 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 120 0 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [333,336] 2 (fromRows matrixRows2) (by decide) table0 121 0 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [330,333,336] 2 (fromRows matrixRows2) (by decide) table0 121 0 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.one_imp [186,189,191,192,198] 2 (fromRows matrixRows2) (by decide) table0 75 28 114 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.one_imp [180,183,186,188,189,191,192,195,198,201] 2 (fromRows matrixRows2) (by decide) table0 75 28 117 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextSparse.one_imp [186,192] 2 (fromRows matrixRows2) (by decide) table0 73 15 121 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [186,192,198] 2 (fromRows matrixRows2) (by decide) table0 75 28 121 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 129 115 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 129 116 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.one_imp [201] 2 (fromRows matrixRows2) (by decide) table0 76 129 118 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 129 119 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 137 115 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.one_imp [195,202] 2 (fromRows matrixRows2) (by decide) table0 76 144 115 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.one_imp [198,201,202] 2 (fromRows matrixRows2) (by decide) table0 76 137 118 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 145 118 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.one_imp [195,198,201,202,204,206] 2 (fromRows matrixRows2) (by decide) table0 76 121 114 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 121 118 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 151 118 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 152 118 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextSparse.one_imp [202] 2 (fromRows matrixRows2) (by decide) table0 76 136 116 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 121 119 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.one_imp [202] 2 (fromRows matrixRows2) (by decide) table0 76 136 119 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [183,186,189] 2 (fromRows matrixRows2) (by decide) table0 72 11 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.one_imp [186,189,192,198] 2 (fromRows matrixRows2) (by decide) table0 75 31 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.one_imp [186,191] 2 (fromRows matrixRows2) (by decide) table0 75 67 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.one_imp [183,185,186,189] 2 (fromRows matrixRows2) (by decide) table0 72 18 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.one_imp [186,189,192,195,198] 2 (fromRows matrixRows2) (by decide) table0 75 31 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified2_11
