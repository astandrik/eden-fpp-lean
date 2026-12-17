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

private def set2_10_00 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 115 0 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 116 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 115 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 116 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_10_00_ok : set2_10_00 = true := by decide +kernel

private def set2_10_01 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 119 0 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 120 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 119 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 120 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_10_01_ok : set2_10_01 = true := by decide +kernel

private def set2_10_02 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 80 128 50 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [339,342] 2 fast_matrixRows2 124 1 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 117 0 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 124 1 11 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_10_02_ok : set2_10_02 = true := by decide +kernel

private def set2_10_03 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 125 112 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,183,185,186,189,192] 2 fast_matrixRows2 73 26 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [180,183,186,188,189,192,195] 2 fast_matrixRows2 74 26 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,185,186,189,192,195] 2 fast_matrixRows2 73 26 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_10_03_ok : set2_10_03 = true := by decide +kernel

private def set2_10_04 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 76 113 106 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 76 121 106 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201] 2 fast_matrixRows2 76 113 109 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201] 2 fast_matrixRows2 76 121 109 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_10_04_ok : set2_10_04 = true := by decide +kernel

private def set2_10_05 : Bool :=
  ((NextSparse.one [198,201,204,207] 2 fast_matrixRows2 80 31 90 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 80 70 90 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [204,207,210,213,214,215,216,217,219,220,222,223] 2 fast_matrixRows2 85 10 90 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [210,213,216,219,222,225,228,231,234] 2 fast_matrixRows2 88 0 90 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_10_05_ok : set2_10_05 = true := by decide +kernel

private def set2_10_06 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 81 68 107 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207,209,210,212,213,216] 2 fast_matrixRows2 82 26 107 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 81 68 108 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,210,212,213,216] 2 fast_matrixRows2 82 26 108 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_10_06_ok : set2_10_06 = true := by decide +kernel

private def set2_10_07 : Bool :=
  ((NextSparse.one [186,192,195,197,198,201,204] 2 fast_matrixRows2 77 18 106 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207,210] 2 fast_matrixRows2 80 26 106 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [186,189,192,195,197,198,201,204,207] 2 fast_matrixRows2 77 18 109 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210] 2 fast_matrixRows2 80 26 109 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_10_07_ok : set2_10_07 = true := by decide +kernel

private def set2_10_08 : Bool :=
  ((NextSparse.one [207,210] 2 fast_matrixRows2 80 120 109 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 81 68 109 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [198,201,204,207,210,212,213,216] 2 fast_matrixRows2 82 26 109 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204,207,210,211,212,213,214,216,217,219,220,221,222,223,224,225,226,228,229,231,234] 2 fast_matrixRows2 87 0 109 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_10_08_ok : set2_10_08 = true := by decide +kernel

private def set2_10_09 : Bool :=
  ((NextSparse.one [171,174,177,180,181,183,185,186] 2 fast_matrixRows2 69 1 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [174,177,180,181,183,185] 2 fast_matrixRows2 70 2 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [180] 2 fast_matrixRows2 69 2 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [174,177,180,181,183,185,186,189] 2 fast_matrixRows2 70 2 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_10_09_ok : set2_10_09 = true := by decide +kernel

private def set2_10_10 : Bool :=
  ((NextSparse.one [198,201,202] 2 fast_matrixRows2 76 128 110 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,202] 2 fast_matrixRows2 76 128 111 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 69 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,181] 2 fast_matrixRows2 69 112 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_10_10_ok : set2_10_10 = true := by decide +kernel

private def set2_10_11 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 70 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 70 113 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 70 120 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186,189] 2 fast_matrixRows2 71 3 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_10_11_ok : set2_10_11 = true := by decide +kernel

private def set2_10_12 : Bool :=
  ((NextSparse.one [183,185,186,189] 2 fast_matrixRows2 71 11 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,183,186] 2 fast_matrixRows2 71 18 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [183,186] 2 fast_matrixRows2 71 11 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [180,186] 2 fast_matrixRows2 71 18 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_10_12_ok : set2_10_12 = true := by decide +kernel

private def set2_10_13 : Bool :=
  ((NextSparse.one [186,189] 2 fast_matrixRows2 73 11 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189] 2 fast_matrixRows2 74 19 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 75 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 75 112 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_10_13_ok : set2_10_13 = true := by decide +kernel

private def set2_10_14 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 73 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 73 112 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 74 3 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 75 11 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_10_14_ok : set2_10_14 = true := by decide +kernel

private def set2_10_15 : Bool :=
  ((NextSparse.one [276,279,282] 2 fast_matrixRows2 102 112 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [282] 2 fast_matrixRows2 103 112 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 104 112 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 75 3 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_10_15_ok : set2_10_15 = true := by decide +kernel

private def set2_10_16 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 77 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 77 112 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 77 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207] 2 fast_matrixRows2 77 112 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_10_16_ok : set2_10_16 = true := by decide +kernel

private def set2_10_17 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 86 11 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 91 0 86 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [213,216,217,219] 2 fast_matrixRows2 82 112 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [213,216] 2 fast_matrixRows2 83 3 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_10_17_ok : set2_10_17 = true := by decide +kernel

private def set2_10_18 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 84 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 84 105 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [219] 2 fast_matrixRows2 85 3 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [222] 2 fast_matrixRows2 85 11 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_10_18_ok : set2_10_18 = true := by decide +kernel

private def set2_10_19 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 84 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 86 3 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [201,204,207,210,212,213,214,216,217,218,219,221,222,223,225,226,228] 2 fast_matrixRows2 86 10 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [219,222,223,225,226] 2 fast_matrixRows2 84 112 67 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_10_19_ok : set2_10_19 = true := by decide +kernel

private def set2_10_20 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 86 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 86 112 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 86 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [228,231,234] 2 fast_matrixRows2 86 112 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_10_20_ok : set2_10_20 = true := by decide +kernel

private def set2_10_21 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 90 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 91 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [240] 2 fast_matrixRows2 90 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 91 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_10_21_ok : set2_10_21 = true := by decide +kernel

private def set2_10_22 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 92 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 93 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 92 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 93 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_10_22_ok : set2_10_22 = true := by decide +kernel

private def set2_10_23 : Bool :=
  ((NextRough.one 2 fast_matrixRows2 100 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 101 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 100 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 101 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_10_23_ok : set2_10_23 = true := by decide +kernel

private theorem join2_10 : ((((set2_10_00 &&
    (set2_10_01 &&
    set2_10_02)) &&
    (set2_10_03 &&
    (set2_10_04 &&
    set2_10_05))) &&
    ((set2_10_06 &&
    (set2_10_07 &&
    set2_10_08)) &&
    (set2_10_09 &&
    (set2_10_10 &&
    set2_10_11)))) &&
    (((set2_10_12 &&
    (set2_10_13 &&
    set2_10_14)) &&
    (set2_10_15 &&
    (set2_10_16 &&
    set2_10_17))) &&
    ((set2_10_18 &&
    (set2_10_19 &&
    set2_10_20)) &&
    (set2_10_21 &&
    (set2_10_22 &&
    set2_10_23))))) = true := by
  simp only [set2_10_00_ok, set2_10_01_ok, set2_10_02_ok, set2_10_03_ok, set2_10_04_ok, set2_10_05_ok, set2_10_06_ok, set2_10_07_ok, set2_10_08_ok, set2_10_09_ok, set2_10_10_ok, set2_10_11_ok, set2_10_12_ok, set2_10_13_ok, set2_10_14_ok, set2_10_15_ok, set2_10_16_ok, set2_10_17_ok, set2_10_18_ok, set2_10_19_ok, set2_10_20_ok, set2_10_21_ok, set2_10_22_ok, set2_10_23_ok, Bool.and_true]

theorem verified2_10 : sliceCheck 2 matrixRows2 group2_10 = true := by
  rw [← quickCheck_eq]
  have h := join2_10
  simp only [set2_10_00, set2_10_01, set2_10_02, set2_10_03, set2_10_04, set2_10_05, set2_10_06, set2_10_07, set2_10_08, set2_10_09, set2_10_10, set2_10_11, set2_10_12, set2_10_13, set2_10_14, set2_10_15, set2_10_16, set2_10_17, set2_10_18, set2_10_19, set2_10_20, set2_10_21, set2_10_22, set2_10_23, fast_matrixRows2_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows2 matrix2_well
  rw [matrix2_rows] at table0
  simp only [quickCheck, group2_10, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 115 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 116 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 115 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 116 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 119 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 120 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 119 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 120 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 128 50 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextSparse.one_imp [339,342] 2 (fromRows matrixRows2) (by decide) table0 124 1 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 117 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 124 1 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 125 112 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextSparse.one_imp [180,183,185,186,189,192] 2 (fromRows matrixRows2) (by decide) table0 73 26 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextSparse.one_imp [180,183,186,188,189,192,195] 2 (fromRows matrixRows2) (by decide) table0 74 26 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextSparse.one_imp [183,185,186,189,192,195] 2 (fromRows matrixRows2) (by decide) table0 73 26 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 113 106 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 76 121 106 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextSparse.one_imp [198,201] 2 (fromRows matrixRows2) (by decide) table0 76 113 109 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextSparse.one_imp [195,198,201] 2 (fromRows matrixRows2) (by decide) table0 76 121 109 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextSparse.one_imp [198,201,204,207] 2 (fromRows matrixRows2) (by decide) table0 80 31 90 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 80 70 90 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextSparse.one_imp [204,207,210,213,214,215,216,217,219,220,222,223] 2 (fromRows matrixRows2) (by decide) table0 85 10 90 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextSparse.one_imp [210,213,216,219,222,225,228,231,234] 2 (fromRows matrixRows2) (by decide) table0 88 0 90 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 81 68 107 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextSparse.one_imp [195,198,201,204,207,209,210,212,213,216] 2 (fromRows matrixRows2) (by decide) table0 82 26 107 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 81 68 108 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.one_imp [198,201,204,207,210,212,213,216] 2 (fromRows matrixRows2) (by decide) table0 82 26 108 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextSparse.one_imp [186,192,195,197,198,201,204] 2 (fromRows matrixRows2) (by decide) table0 77 18 106 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextSparse.one_imp [195,198,201,204,207,210] 2 (fromRows matrixRows2) (by decide) table0 80 26 106 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextSparse.one_imp [186,189,192,195,197,198,201,204,207] 2 (fromRows matrixRows2) (by decide) table0 77 18 109 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.one_imp [201,204,207,210] 2 (fromRows matrixRows2) (by decide) table0 80 26 109 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.one_imp [207,210] 2 (fromRows matrixRows2) (by decide) table0 80 120 109 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 81 68 109 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.one_imp [198,201,204,207,210,212,213,216] 2 (fromRows matrixRows2) (by decide) table0 82 26 109 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.one_imp [201,204,207,210,211,212,213,214,216,217,219,220,221,222,223,224,225,226,228,229,231,234] 2 (fromRows matrixRows2) (by decide) table0 87 0 109 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextSparse.one_imp [171,174,177,180,181,183,185,186] 2 (fromRows matrixRows2) (by decide) table0 69 1 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.one_imp [174,177,180,181,183,185] 2 (fromRows matrixRows2) (by decide) table0 70 2 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.one_imp [180] 2 (fromRows matrixRows2) (by decide) table0 69 2 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.one_imp [174,177,180,181,183,185,186,189] 2 (fromRows matrixRows2) (by decide) table0 70 2 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.one_imp [198,201,202] 2 (fromRows matrixRows2) (by decide) table0 76 128 110 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.one_imp [198,201,202] 2 (fromRows matrixRows2) (by decide) table0 76 128 111 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 69 105 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.one_imp [180,181] 2 (fromRows matrixRows2) (by decide) table0 69 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 70 105 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 70 113 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 70 120 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.one_imp [183,186,189] 2 (fromRows matrixRows2) (by decide) table0 71 3 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.one_imp [183,185,186,189] 2 (fromRows matrixRows2) (by decide) table0 71 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.one_imp [180,183,186] 2 (fromRows matrixRows2) (by decide) table0 71 18 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.one_imp [183,186] 2 (fromRows matrixRows2) (by decide) table0 71 11 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.one_imp [180,186] 2 (fromRows matrixRows2) (by decide) table0 71 18 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.one_imp [186,189] 2 (fromRows matrixRows2) (by decide) table0 73 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.one_imp [186,189] 2 (fromRows matrixRows2) (by decide) table0 74 19 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 75 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 75 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 73 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 73 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 74 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 75 11 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.one_imp [276,279,282] 2 (fromRows matrixRows2) (by decide) table0 102 112 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.one_imp [282] 2 (fromRows matrixRows2) (by decide) table0 103 112 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 104 112 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 75 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 77 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 77 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 77 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.one_imp [198,201,204,207] 2 (fromRows matrixRows2) (by decide) table0 77 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 86 11 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 91 0 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.one_imp [213,216,217,219] 2 (fromRows matrixRows2) (by decide) table0 82 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.one_imp [213,216] 2 (fromRows matrixRows2) (by decide) table0 83 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 84 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 84 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextSparse.one_imp [219] 2 (fromRows matrixRows2) (by decide) table0 85 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [222] 2 (fromRows matrixRows2) (by decide) table0 85 11 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 84 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 86 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.one_imp [201,204,207,210,212,213,214,216,217,218,219,221,222,223,225,226,228] 2 (fromRows matrixRows2) (by decide) table0 86 10 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.one_imp [219,222,223,225,226] 2 (fromRows matrixRows2) (by decide) table0 84 112 67 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 86 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 86 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 86 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.one_imp [228,231,234] 2 (fromRows matrixRows2) (by decide) table0 86 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 90 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 91 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.one_imp [240] 2 (fromRows matrixRows2) (by decide) table0 90 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 91 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 92 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 93 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 92 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 93 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 100 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 101 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 100 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 101 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified2_10
