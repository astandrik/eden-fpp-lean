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

private def set1_11_00 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 124 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 124 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 125 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 125 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_11_00_ok : set1_11_00 = true := by decide +kernel

private def set1_11_01 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 120 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 122 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 126 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.one [342,345,348] 1 fast_matrixRows1 126 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_11_01_ok : set1_11_01 = true := by decide +kernel

private def set1_11_02 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 126 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 126 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 126 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 127 0 105 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_11_02_ok : set1_11_02 = true := by decide +kernel

private def set1_11_03 : Bool :=
  ((NextSparse.one [339,342,345,348,351,354] 1 fast_matrixRows1 127 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 128 0 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 128 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 128 0 112 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_11_03_ok : set1_11_03 = true := by decide +kernel

private def set1_11_04 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 129 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 130 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 131 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 132 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_11_04_ok : set1_11_04 = true := by decide +kernel

private def set1_11_05 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 133 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 134 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 135 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 136 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_11_05_ok : set1_11_05 = true := by decide +kernel

private def set1_11_06 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 137 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 138 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 139 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 140 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_11_06_ok : set1_11_06 = true := by decide +kernel

private def set1_11_07 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 141 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 142 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 143 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 144 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_11_07_ok : set1_11_07 = true := by decide +kernel

private def set1_11_08 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 145 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 146 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 147 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 148 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_11_08_ok : set1_11_08 = true := by decide +kernel

private def set1_11_09 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 149 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 150 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 151 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 152 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_11_09_ok : set1_11_09 = true := by decide +kernel

private def set1_11_10 : Bool :=
  ((NextRough.one 1 fast_matrixRows1 153 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 154 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.one 1 fast_matrixRows1 155 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.one 1 fast_matrixRows1 156 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_11_10_ok : set1_11_10 = true := by decide +kernel

private theorem join1_11 : (((set1_11_00 &&
    set1_11_01) &&
    (set1_11_02 &&
    (set1_11_03 &&
    set1_11_04))) &&
    ((set1_11_05 &&
    (set1_11_06 &&
    set1_11_07)) &&
    (set1_11_08 &&
    (set1_11_09 &&
    set1_11_10)))) = true := by
  simp only [set1_11_00_ok, set1_11_01_ok, set1_11_02_ok, set1_11_03_ok, set1_11_04_ok, set1_11_05_ok, set1_11_06_ok, set1_11_07_ok, set1_11_08_ok, set1_11_09_ok, set1_11_10_ok, Bool.and_true]

theorem verified1_11 : sliceCheck 1 matrixRows1 group1_11 = true := by
  rw [← quickCheck_eq]
  have h := join1_11
  simp only [set1_11_00, set1_11_01, set1_11_02, set1_11_03, set1_11_04, set1_11_05, set1_11_06, set1_11_07, set1_11_08, set1_11_09, set1_11_10, fast_matrixRows1_eq, Bool.and_eq_true] at h
  have table0 := valid_rows matrixRows1 matrix1_well
  rw [matrix1_rows] at table0
  simp only [quickCheck, group1_11, List.all_cons, List.all_nil, Bool.and_true, quick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 124 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 124 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 125 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 125 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 120 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 122 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 126 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1,
    NextSparse.one_imp [342,345,348] 1 (fromRows matrixRows1) (by decide) table0 126 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 126 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 126 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 126 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 127 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2,
    NextSparse.one_imp [339,342,345,348,351,354] 1 (fromRows matrixRows1) (by decide) table0 127 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 128 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 128 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 128 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 129 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 130 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 131 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 132 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 133 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 134 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 135 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 136 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 137 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 138 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 139 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 140 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 141 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 142 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 143 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 144 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 145 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 146 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 147 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 148 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 149 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 150 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 151 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 152 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 153 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 154 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 155 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1,
    NextRough.one_imp 1 (fromRows matrixRows1) (by decide) table0 156 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verified1_11
