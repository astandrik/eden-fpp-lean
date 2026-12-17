import NextSparse
import NextRough
import HourRows0
import PriceWindow
import PriceData0
import PricePlan0

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set0_07_00 : Bool :=
  ((NextSparse.one [201,204,207] 0 fast_matrixRows0 81 26 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 81 11 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [195,198,201,204,207,210] 0 fast_matrixRows0 81 26 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,206,207,208,210,213] 0 fast_matrixRows0 81 26 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_07_00_ok : set0_07_00 = true := by decide +kernel

private def set0_07_01 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 83 11 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 83 11 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 81 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 81 105 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_07_01_ok : set0_07_01 = true := by decide +kernel

private def set0_07_02 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 81 112 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 82 11 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 82 3 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 82 105 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_07_02_ok : set0_07_02 = true := by decide +kernel

private def set0_07_03 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 72 3 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,189] 0 fast_matrixRows0 73 11 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [186,189,191] 0 fast_matrixRows0 73 11 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 72 3 18 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_07_03_ok : set0_07_03 = true := by decide +kernel

private def set0_07_04 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 84 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 84 112 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 84 3 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 84 112 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_07_04_ok : set0_07_04 = true := by decide +kernel

private def set0_07_05 : Bool :=
  ((NextSparse.one [204,207] 0 fast_matrixRows0 84 18 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,207,210,213,216] 0 fast_matrixRows0 83 26 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [195,198,201,204,207,208,210,213,216,219] 0 fast_matrixRows0 84 18 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204,205,206,207,208,210,211,213,216,219,222,223,225] 0 fast_matrixRows0 85 2 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_07_05_ok : set0_07_05 = true := by decide +kernel

private def set0_07_06 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 88 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 89 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 88 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 89 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_07_06_ok : set0_07_06 = true := by decide +kernel

private def set0_07_07 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 92 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 93 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 92 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 93 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_07_07_ok : set0_07_07 = true := by decide +kernel

private def set0_07_08 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 96 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 97 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 96 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 97 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_07_08_ok : set0_07_08 = true := by decide +kernel

private def set0_07_09 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 98 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 99 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 98 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 99 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_07_09_ok : set0_07_09 = true := by decide +kernel

private def set0_07_10 : Bool :=
  ((NextSparse.one [349] 0 fast_matrixRows0 127 0 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 127 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 123 10 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [345] 0 fast_matrixRows0 127 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_07_10_ok : set0_07_10 = true := by decide +kernel

private def set0_07_11 : Bool :=
  ((NextSparse.one [186,187,188,191] 0 fast_matrixRows0 71 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 72 3 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [186,187,188] 0 fast_matrixRows0 71 112 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 72 3 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_07_11_ok : set0_07_11 = true := by decide +kernel

private def set0_07_12 : Bool :=
  ((NextRough.one 0 fast_matrixRows0 73 3 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [188,189,190,191,192,194,195,196,197,198,200,203] 0 fast_matrixRows0 75 1 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 73 3 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186,188,189,190,191,192,194,195,196,197,198,200,201,203] 0 fast_matrixRows0 75 1 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_07_12_ok : set0_07_12 = true := by decide +kernel

private def set0_07_13 : Bool :=
  ((NextSparse.one [195,201,204] 0 fast_matrixRows0 79 26 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192,195,198,200,201,204,206,207] 0 fast_matrixRows0 80 26 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 0 fast_matrixRows0 79 26 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,204] 0 fast_matrixRows0 80 26 113 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_07_13_ok : set0_07_13 = true := by decide +kernel

private def set0_07_14 : Bool :=
  ((NextSparse.one [187,188] 0 fast_matrixRows0 71 120 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [186] 0 fast_matrixRows0 71 3 120 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [186,187,188,189] 0 fast_matrixRows0 71 120 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 0 fast_matrixRows0 72 3 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_07_14_ok : set0_07_14 = true := by decide +kernel

private def set0_07_15 : Bool :=
  ((NextSparse.one [183,184,185,186,187,188,189,190,191,192] 0 fast_matrixRows0 73 10 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186,188,189,190,191,192,194,195] 0 fast_matrixRows0 74 10 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [183,185,186,187,188,189,190,191] 0 fast_matrixRows0 73 10 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [183,186,187,188,189,190,191,192,194,195] 0 fast_matrixRows0 74 10 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_07_15_ok : set0_07_15 = true := by decide +kernel

private def set0_07_16 : Bool :=
  ((NextSparse.one [201,204,207,210] 0 fast_matrixRows0 82 18 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [195,198,201,204] 0 fast_matrixRows0 79 26 120 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.one [195,198,201,204,206,207] 0 fast_matrixRows0 80 26 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [189,192,195,198,200,201,202,204,206,207,208,209,210,213,219] 0 fast_matrixRows0 82 18 120 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_07_16_ok : set0_07_16 = true := by decide +kernel

private def set0_07_17 : Bool :=
  NextSparse.one [183,186,187,188] 0 fast_matrixRows0 71 112 3 0xfffffffffffffffffffffffffffffffffffffff
private theorem set0_07_17_ok : set0_07_17 = true := by decide +kernel

private theorem join0_07 : ((((set0_07_00 &&
    set0_07_01) &&
    (set0_07_02 &&
    set0_07_03)) &&
    ((set0_07_04 &&
    set0_07_05) &&
    (set0_07_06 &&
    (set0_07_07 &&
    set0_07_08)))) &&
    (((set0_07_09 &&
    set0_07_10) &&
    (set0_07_11 &&
    set0_07_12)) &&
    ((set0_07_13 &&
    set0_07_14) &&
    (set0_07_15 &&
    (set0_07_16 &&
    set0_07_17))))) = true := by
  simp only [set0_07_00_ok, set0_07_01_ok, set0_07_02_ok, set0_07_03_ok, set0_07_04_ok, set0_07_05_ok, set0_07_06_ok, set0_07_07_ok, set0_07_08_ok, set0_07_09_ok, set0_07_10_ok, set0_07_11_ok, set0_07_12_ok, set0_07_13_ok, set0_07_14_ok, set0_07_15_ok, set0_07_16_ok, set0_07_17_ok, Bool.and_true]

theorem verified0_07 : sliceCheck 0 matrixRows0 group0_07 = true := by
  rw [← quickCheck_eq]
  have h := join0_07
  simp only [set0_07_00, set0_07_01, set0_07_02, set0_07_03, set0_07_04, set0_07_05, set0_07_06, set0_07_07, set0_07_08, set0_07_09, set0_07_10, set0_07_11, set0_07_12, set0_07_13, set0_07_14, set0_07_15, set0_07_16, set0_07_17, fast_matrixRows0_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows0 matrix0_well
  rw [matrix0_rows] at table0
  simp only [quickCheck, group0_07, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.one_imp [201,204,207] 0 (fromRows matrixRows0) (by decide) table0 81 26 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 11 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextSparse.one_imp [195,198,201,204,207,210] 0 (fromRows matrixRows0) (by decide) table0 81 26 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.one_imp [195,198,201,204,206,207,208,210,213] 0 (fromRows matrixRows0) (by decide) table0 81 26 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 83 11 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 83 11 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 105 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 81 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 82 11 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 82 3 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 82 105 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 72 3 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1,
    NextSparse.one_imp [186,189] 0 (fromRows matrixRows0) (by decide) table0 73 11 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2,
    NextSparse.one_imp [186,189,191] 0 (fromRows matrixRows0) (by decide) table0 73 11 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 72 3 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 84 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 84 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 84 3 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 84 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextSparse.one_imp [204,207] 0 (fromRows matrixRows0) (by decide) table0 84 18 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1,
    NextSparse.one_imp [195,198,201,204,207,210,213,216] 0 (fromRows matrixRows0) (by decide) table0 83 26 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2,
    NextSparse.one_imp [195,198,201,204,207,208,210,213,216,219] 0 (fromRows matrixRows0) (by decide) table0 84 18 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1,
    NextSparse.one_imp [195,198,201,204,205,206,207,208,210,211,213,216,219,222,223,225] 0 (fromRows matrixRows0) (by decide) table0 85 2 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 88 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 89 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 88 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 89 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 92 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 93 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 92 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 93 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 96 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 97 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 96 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 97 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 98 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 99 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 98 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 99 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.one_imp [349] 0 (fromRows matrixRows0) (by decide) table0 127 0 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 127 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 123 10 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1,
    NextSparse.one_imp [345] 0 (fromRows matrixRows0) (by decide) table0 127 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2,
    NextSparse.one_imp [186,187,188,191] 0 (fromRows matrixRows0) (by decide) table0 71 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 72 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.one_imp [186,187,188] 0 (fromRows matrixRows0) (by decide) table0 71 112 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 72 3 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 73 3 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1,
    NextSparse.one_imp [188,189,190,191,192,194,195,196,197,198,200,203] 0 (fromRows matrixRows0) (by decide) table0 75 1 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 73 3 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1,
    NextSparse.one_imp [186,188,189,190,191,192,194,195,196,197,198,200,201,203] 0 (fromRows matrixRows0) (by decide) table0 75 1 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2,
    NextSparse.one_imp [195,201,204] 0 (fromRows matrixRows0) (by decide) table0 79 26 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.one_imp [192,195,198,200,201,204,206,207] 0 (fromRows matrixRows0) (by decide) table0 80 26 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 79 26 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.one_imp [201,204] 0 (fromRows matrixRows0) (by decide) table0 80 26 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.one_imp [187,188] 0 (fromRows matrixRows0) (by decide) table0 71 120 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1,
    NextSparse.one_imp [186] 0 (fromRows matrixRows0) (by decide) table0 71 3 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2,
    NextSparse.one_imp [186,187,188,189] 0 (fromRows matrixRows0) (by decide) table0 71 120 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1,
    NextRough.one_imp 0 (fromRows matrixRows0) (by decide) table0 72 3 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2,
    NextSparse.one_imp [183,184,185,186,187,188,189,190,191,192] 0 (fromRows matrixRows0) (by decide) table0 73 10 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextSparse.one_imp [183,186,188,189,190,191,192,194,195] 0 (fromRows matrixRows0) (by decide) table0 74 10 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.one_imp [183,185,186,187,188,189,190,191] 0 (fromRows matrixRows0) (by decide) table0 73 10 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.one_imp [183,186,187,188,189,190,191,192,194,195] 0 (fromRows matrixRows0) (by decide) table0 74 10 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextSparse.one_imp [201,204,207,210] 0 (fromRows matrixRows0) (by decide) table0 82 18 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextSparse.one_imp [195,198,201,204] 0 (fromRows matrixRows0) (by decide) table0 79 26 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.one_imp [195,198,201,204,206,207] 0 (fromRows matrixRows0) (by decide) table0 80 26 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.one_imp [189,192,195,198,200,201,202,204,206,207,208,209,210,213,219] 0 (fromRows matrixRows0) (by decide) table0 82 18 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.one_imp [183,186,187,188] 0 (fromRows matrixRows0) (by decide) table0 71 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified0_07
