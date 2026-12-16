import PriceWindow
import PriceData1
import PricePlan1

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set1_23_00 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 134 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 135 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 136 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 137 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_23_00_ok : set1_23_00 = true := by decide +kernel

private def set1_23_01 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 138 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 139 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 140 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 141 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_23_01_ok : set1_23_01 = true := by decide +kernel

private def set1_23_02 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 142 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 143 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 144 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 145 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_23_02_ok : set1_23_02 = true := by decide +kernel

private def set1_23_03 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 146 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 147 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 148 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 149 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_23_03_ok : set1_23_03 = true := by decide +kernel

private def set1_23_04 : Bool :=
  ((quickJob 1 (fromRows matrixRows1) 150 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 151 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 1 (fromRows matrixRows1) 152 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 153 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_23_04_ok : set1_23_04 = true := by decide +kernel

private def set1_23_05 : Bool :=
  (quickJob 1 (fromRows matrixRows1) 154 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    (quickJob 1 (fromRows matrixRows1) 155 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 1 (fromRows matrixRows1) 156 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set1_23_05_ok : set1_23_05 = true := by decide +kernel

private theorem join1_23 : ((set1_23_00 &&
    (set1_23_01 &&
    set1_23_02)) &&
    (set1_23_03 &&
    (set1_23_04 &&
    set1_23_05))) = true := by
  simp only [set1_23_00_ok, set1_23_01_ok, set1_23_02_ok, set1_23_03_ok, set1_23_04_ok, set1_23_05_ok, Bool.and_true]

theorem verified1_23 : sliceCheck 1 matrixRows1 group1_23 = true := by
  rw [← quickCheck_eq]
  have h := join1_23
  simp only [set1_23_00, set1_23_01, set1_23_02, set1_23_03, set1_23_04, set1_23_05, Bool.and_assoc] at h
  simp only [quickCheck, group1_23, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified1_23
