import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_29_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 125 0 1 0x1000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 125 0 112 0x1800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 125 1 0 0x400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 125 1 1 0x800000000000000000))
private theorem set3_29_00_ok : set3_29_00 = true := by decide +kernel

private def set3_29_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 125 112 0 0x400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 125 112 1 0x800000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 126 0 0 0xfffffffffffffffffffffbfffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 126 1 0 0x400000000000000000))
private theorem set3_29_01_ok : set3_29_01 = true := by decide +kernel

private def set3_29_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 126 112 0 0x400000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 127 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 128 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 129 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_29_02_ok : set3_29_02 = true := by decide +kernel

private def set3_29_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 130 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 131 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 132 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 133 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_29_03_ok : set3_29_03 = true := by decide +kernel

private def set3_29_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 134 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 135 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 136 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 137 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_29_04_ok : set3_29_04 = true := by decide +kernel

private def set3_29_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 138 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 139 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 140 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 141 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_29_05_ok : set3_29_05 = true := by decide +kernel

private def set3_29_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 142 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 143 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 144 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 145 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_29_06_ok : set3_29_06 = true := by decide +kernel

private def set3_29_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 146 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 147 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 148 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 149 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_29_07_ok : set3_29_07 = true := by decide +kernel

private def set3_29_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 150 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 151 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 152 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 153 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_29_08_ok : set3_29_08 = true := by decide +kernel

private def set3_29_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 154 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 155 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 156 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 157 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_29_09_ok : set3_29_09 = true := by decide +kernel

private def set3_29_10 : Bool :=
  quickJob 3 (fromRows matrixRows3) 158 0 0 0xfffffffffffffffffffffffffffffffffffffff
private theorem set3_29_10_ok : set3_29_10 = true := by decide +kernel

private theorem join3_29 : (((set3_29_00 &&
    set3_29_01) &&
    (set3_29_02 &&
    (set3_29_03 &&
    set3_29_04))) &&
    ((set3_29_05 &&
    (set3_29_06 &&
    set3_29_07)) &&
    (set3_29_08 &&
    (set3_29_09 &&
    set3_29_10)))) = true := by
  simp only [set3_29_00_ok, set3_29_01_ok, set3_29_02_ok, set3_29_03_ok, set3_29_04_ok, set3_29_05_ok, set3_29_06_ok, set3_29_07_ok, set3_29_08_ok, set3_29_09_ok, set3_29_10_ok, Bool.and_true]

theorem verified3_29 : sliceCheck 3 matrixRows3 group3_29 = true := by
  rw [← quickCheck_eq]
  have h := join3_29
  simp only [set3_29_00, set3_29_01, set3_29_02, set3_29_03, set3_29_04, set3_29_05, set3_29_06, set3_29_07, set3_29_08, set3_29_09, set3_29_10, Bool.and_assoc] at h
  simp only [quickCheck, group3_29, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_29
