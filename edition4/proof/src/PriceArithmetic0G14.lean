import PriceWindow
import PriceData0
import PricePlan0

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set0_14_00 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 122 105 0 0x1800000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 122 112 0 0x1c00000000000000000) &&
    (quickJob 0 (fromRows matrixRows0) 123 0 0 0xfffffffffffffffffffff3fffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 123 1 0 0xc00000000000000000))
private theorem set0_14_00_ok : set0_14_00 = true := by decide +kernel

private def set0_14_01 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 123 112 0 0xc00000000000000000 &&
    quickJob 0 (fromRows matrixRows0) 124 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 0 (fromRows matrixRows0) 125 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 126 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_14_01_ok : set0_14_01 = true := by decide +kernel

private def set0_14_02 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 127 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 128 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 0 (fromRows matrixRows0) 129 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 130 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_14_02_ok : set0_14_02 = true := by decide +kernel

private def set0_14_03 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 131 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 132 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 0 (fromRows matrixRows0) 133 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 134 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_14_03_ok : set0_14_03 = true := by decide +kernel

private def set0_14_04 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 135 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 136 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 0 (fromRows matrixRows0) 137 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 138 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_14_04_ok : set0_14_04 = true := by decide +kernel

private def set0_14_05 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 139 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 140 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 0 (fromRows matrixRows0) 141 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 142 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_14_05_ok : set0_14_05 = true := by decide +kernel

private def set0_14_06 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 143 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 144 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 0 (fromRows matrixRows0) 145 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 146 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_14_06_ok : set0_14_06 = true := by decide +kernel

private def set0_14_07 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 147 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 148 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 0 (fromRows matrixRows0) 149 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 150 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_14_07_ok : set0_14_07 = true := by decide +kernel

private def set0_14_08 : Bool :=
  ((quickJob 0 (fromRows matrixRows0) 151 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 152 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 0 (fromRows matrixRows0) 153 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 0 (fromRows matrixRows0) 154 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set0_14_08_ok : set0_14_08 = true := by decide +kernel

private def set0_14_09 : Bool :=
  quickJob 0 (fromRows matrixRows0) 155 0 0 0xfffffffffffffffffffffffffffffffffffffff
private theorem set0_14_09_ok : set0_14_09 = true := by decide +kernel

private theorem join0_14 : (((set0_14_00 &&
    set0_14_01) &&
    (set0_14_02 &&
    (set0_14_03 &&
    set0_14_04))) &&
    ((set0_14_05 &&
    set0_14_06) &&
    (set0_14_07 &&
    (set0_14_08 &&
    set0_14_09)))) = true := by
  simp only [set0_14_00_ok, set0_14_01_ok, set0_14_02_ok, set0_14_03_ok, set0_14_04_ok, set0_14_05_ok, set0_14_06_ok, set0_14_07_ok, set0_14_08_ok, set0_14_09_ok, Bool.and_true]

theorem verified0_14 : sliceCheck 0 matrixRows0 group0_14 = true := by
  rw [← quickCheck_eq]
  have h := join0_14
  simp only [set0_14_00, set0_14_01, set0_14_02, set0_14_03, set0_14_04, set0_14_05, set0_14_06, set0_14_07, set0_14_08, set0_14_09, Bool.and_assoc] at h
  simp only [quickCheck, group0_14, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified0_14
