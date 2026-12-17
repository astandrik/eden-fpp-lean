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

private def set3_16_00 : Bool :=
  ((NextSparse.one [201,204,207,210,212,213,214,215,216] 3 fast_matrixRows3 82 10 129 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [198,201,204,207,210,212,213,214,215,216] 3 fast_matrixRows3 82 10 136 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 123 105 129 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [342] 3 fast_matrixRows3 123 105 136 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_16_00_ok : set3_16_00 = true := by decide +kernel

private def set3_16_01 : Bool :=
  ((NextSparse.one [342] 3 fast_matrixRows3 123 113 137 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [336,339,342] 3 fast_matrixRows3 123 113 144 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 3 fast_matrixRows3 89 3 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [339,342] 3 fast_matrixRows3 123 120 137 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_16_01_ok : set3_16_01 = true := by decide +kernel

private def set3_16_02 : Bool :=
  (NextSparse.one [336,339,342,345] 3 fast_matrixRows3 123 121 144 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [336,339,342,345] 3 fast_matrixRows3 123 128 144 0xfffffffffffffffffffffffffffffffffffffff)
private theorem set3_16_02_ok : set3_16_02 = true := by decide +kernel

private theorem join3_16 : (set3_16_00 &&
    (set3_16_01 &&
    set3_16_02)) = true := by
  simp only [set3_16_00_ok, set3_16_01_ok, set3_16_02_ok, Bool.and_true]

theorem verified3_16 : sliceCheck 3 matrixRows3 group3_16 = true := by
  rw [← quickCheck_eq]
  have h := join3_16
  simp only [set3_16_00, set3_16_01, set3_16_02, fast_matrixRows3_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows3 matrix3_well
  rw [matrix3_rows] at table0
  simp only [quickCheck, group3_16, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.one_imp [201,204,207,210,212,213,214,215,216] 3 (fromRows matrixRows3) (by decide) table0 82 10 129 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1,
    NextSparse.one_imp [198,201,204,207,210,212,213,214,215,216] 3 (fromRows matrixRows3) (by decide) table0 82 10 136 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 123 105 129 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1,
    NextSparse.one_imp [342] 3 (fromRows matrixRows3) (by decide) table0 123 105 136 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2,
    NextSparse.one_imp [342] 3 (fromRows matrixRows3) (by decide) table0 123 113 137 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1,
    NextSparse.one_imp [336,339,342] 3 (fromRows matrixRows3) (by decide) table0 123 113 144 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2,
    NextRough.one_imp 3 (fromRows matrixRows3) (by decide) table0 89 3 27 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1,
    NextSparse.one_imp [339,342] 3 (fromRows matrixRows3) (by decide) table0 123 120 137 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2,
    NextSparse.one_imp [336,339,342,345] 3 (fromRows matrixRows3) (by decide) table0 123 121 144 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1,
    NextSparse.one_imp [336,339,342,345] 3 (fromRows matrixRows3) (by decide) table0 123 128 144 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified3_16
