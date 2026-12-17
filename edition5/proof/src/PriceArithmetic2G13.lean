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

private def set2_13_00 : Bool :=
  ((NextSparse.one [192] 2 fast_matrixRows2 75 23 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [192] 2 fast_matrixRows2 75 20 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 78 3 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 78 3 26 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_13_00_ok : set2_13_00 = true := by decide +kernel

private def set2_13_01 : Bool :=
  ((NextSparse.one [202] 2 fast_matrixRows2 76 128 129 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,202] 2 fast_matrixRows2 76 128 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 124 112 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [201,202] 2 fast_matrixRows2 76 128 136 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_13_01_ok : set2_13_01 = true := by decide +kernel

private def set2_13_02 : Bool :=
  ((NextSparse.one [189,192,195] 2 fast_matrixRows2 74 12 129 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 74 16 129 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 2 fast_matrixRows2 74 17 129 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 74 17 137 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_13_02_ok : set2_13_02 = true := by decide +kernel

private def set2_13_03 : Bool :=
  (NextRough.one 2 fast_matrixRows2 74 17 145 0xfffffffffffffffffffffffffffffffffffffff &&
    (NextRough.one 2 fast_matrixRows2 74 17 151 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 2 fast_matrixRows2 74 17 152 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_13_03_ok : set2_13_03 = true := by decide +kernel

private theorem join2_13 : ((set2_13_00 &&
    set2_13_01) &&
    (set2_13_02 &&
    set2_13_03)) = true := by
  simp only [set2_13_00_ok, set2_13_01_ok, set2_13_02_ok, set2_13_03_ok, Bool.and_true]

theorem verified2_13 : sliceCheck 2 matrixRows2 group2_13 = true := by
  rw [← quickCheck_eq]
  have h := join2_13
  simp only [set2_13_00, set2_13_01, set2_13_02, set2_13_03, fast_matrixRows2_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows2 matrix2_well
  rw [matrix2_rows] at table0
  simp only [quickCheck, group2_13, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.one_imp [192] 2 (fromRows matrixRows2) (by decide) table0 75 23 121 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1,
    NextSparse.one_imp [192] 2 (fromRows matrixRows2) (by decide) table0 75 20 121 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 78 3 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 78 3 26 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2,
    NextSparse.one_imp [202] 2 (fromRows matrixRows2) (by decide) table0 76 128 129 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1,
    NextSparse.one_imp [198,201,202] 2 (fromRows matrixRows2) (by decide) table0 76 128 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 124 112 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1,
    NextSparse.one_imp [201,202] 2 (fromRows matrixRows2) (by decide) table0 76 128 136 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2,
    NextSparse.one_imp [189,192,195] 2 (fromRows matrixRows2) (by decide) table0 74 12 129 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 74 16 129 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 74 17 129 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 74 17 137 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 74 17 145 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 74 17 151 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1,
    NextRough.one_imp 2 (fromRows matrixRows2) (by decide) table0 74 17 152 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified2_13
