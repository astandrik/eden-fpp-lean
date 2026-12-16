import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_26_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 117 0 112 0xe000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 118 0 0 0xffffffffffffffffffff1ffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 118 0 2 0xe000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 118 0 105 0xe000000000000000000))
private theorem set2_26_00_ok : set2_26_00 = true := by decide +kernel

private def set2_26_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 118 0 112 0xe000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 119 0 0 0xffffffffffffffffffff8ffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 119 0 1 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 119 0 2 0x6000000000000000000))
private theorem set2_26_01_ok : set2_26_01 = true := by decide +kernel

private def set2_26_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 119 0 105 0x6000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 119 0 112 0x7000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 120 0 0 0xffffffffffffffffffff8ffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 120 0 2 0x7000000000000000000))
private theorem set2_26_02_ok : set2_26_02 = true := by decide +kernel

private def set2_26_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 120 0 105 0x7000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 120 0 112 0x7000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 121 0 0 0xffffffffffffffffffff8ffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 121 0 2 0x7000000000000000000))
private theorem set2_26_03_ok : set2_26_03 = true := by decide +kernel

private def set2_26_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 121 0 105 0x7000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 121 0 112 0x7000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 122 0 0 0xffffffffffffffffffffc7fffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 122 0 1 0x800000000000000000))
private theorem set2_26_04_ok : set2_26_04 = true := by decide +kernel

private def set2_26_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 122 0 2 0x3000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 122 0 105 0x3000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 122 0 112 0x3800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 123 0 0 0xffffffffffffffffffffe7fffffffffffffffff))
private theorem set2_26_05_ok : set2_26_05 = true := by decide +kernel

private def set2_26_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 123 0 2 0x1800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 123 0 105 0x1800000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 123 0 112 0x1800000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 124 0 0 0xffffffffffffffffffffe3fffffffffffffffff))
private theorem set2_26_06_ok : set2_26_06 = true := by decide +kernel

private def set2_26_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 124 0 1 0x1000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 124 0 112 0x1800000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 124 1 0 0x400000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 124 1 1 0x800000000000000000))
private theorem set2_26_07_ok : set2_26_07 = true := by decide +kernel

private def set2_26_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 124 112 0 0x400000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 124 112 1 0x800000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 125 0 0 0xfffffffffffffffffffffbfffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 125 1 0 0x400000000000000000))
private theorem set2_26_08_ok : set2_26_08 = true := by decide +kernel

private def set2_26_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 125 112 0 0x400000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 126 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 127 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 128 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_26_09_ok : set2_26_09 = true := by decide +kernel

private def set2_26_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 129 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 130 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 131 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 132 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_26_10_ok : set2_26_10 = true := by decide +kernel

private def set2_26_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 133 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 134 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 135 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 136 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_26_11_ok : set2_26_11 = true := by decide +kernel

private def set2_26_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 137 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 138 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 139 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 140 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_26_12_ok : set2_26_12 = true := by decide +kernel

private def set2_26_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 141 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 142 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 143 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 144 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_26_13_ok : set2_26_13 = true := by decide +kernel

private def set2_26_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 145 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 146 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 147 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 148 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_26_14_ok : set2_26_14 = true := by decide +kernel

private def set2_26_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 149 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 150 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 151 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 152 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_26_15_ok : set2_26_15 = true := by decide +kernel

private def set2_26_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 153 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 154 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 155 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 156 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_26_16_ok : set2_26_16 = true := by decide +kernel

private def set2_26_17 : Bool :=
  quickJob 2 (fromRows matrixRows2) 157 0 0 0xfffffffffffffffffffffffffffffffffffffff
private theorem set2_26_17_ok : set2_26_17 = true := by decide +kernel

private theorem join2_26 : ((((set2_26_00 &&
    set2_26_01) &&
    (set2_26_02 &&
    set2_26_03)) &&
    ((set2_26_04 &&
    set2_26_05) &&
    (set2_26_06 &&
    (set2_26_07 &&
    set2_26_08)))) &&
    (((set2_26_09 &&
    set2_26_10) &&
    (set2_26_11 &&
    set2_26_12)) &&
    ((set2_26_13 &&
    set2_26_14) &&
    (set2_26_15 &&
    (set2_26_16 &&
    set2_26_17))))) = true := by
  simp only [set2_26_00_ok, set2_26_01_ok, set2_26_02_ok, set2_26_03_ok, set2_26_04_ok, set2_26_05_ok, set2_26_06_ok, set2_26_07_ok, set2_26_08_ok, set2_26_09_ok, set2_26_10_ok, set2_26_11_ok, set2_26_12_ok, set2_26_13_ok, set2_26_14_ok, set2_26_15_ok, set2_26_16_ok, set2_26_17_ok, Bool.and_true]

theorem verified2_26 : sliceCheck 2 matrixRows2 group2_26 = true := by
  rw [← quickCheck_eq]
  have h := join2_26
  simp only [set2_26_00, set2_26_01, set2_26_02, set2_26_03, set2_26_04, set2_26_05, set2_26_06, set2_26_07, set2_26_08, set2_26_09, set2_26_10, set2_26_11, set2_26_12, set2_26_13, set2_26_14, set2_26_15, set2_26_16, set2_26_17, Bool.and_assoc] at h
  simp only [quickCheck, group2_26, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_26
