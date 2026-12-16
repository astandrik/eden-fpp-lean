import PriceWindow
import PriceData2
import PricePlan2

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set2_00_00 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 0 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 1 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 2 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 3 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_00_ok : set2_00_00 = true := by decide +kernel

private def set2_00_01 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 4 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 5 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 6 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 7 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_01_ok : set2_00_01 = true := by decide +kernel

private def set2_00_02 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 8 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 9 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 10 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 11 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_02_ok : set2_00_02 = true := by decide +kernel

private def set2_00_03 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 12 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 13 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 14 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 15 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_03_ok : set2_00_03 = true := by decide +kernel

private def set2_00_04 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 16 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 17 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 18 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 19 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_04_ok : set2_00_04 = true := by decide +kernel

private def set2_00_05 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 20 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 21 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 22 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 23 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_05_ok : set2_00_05 = true := by decide +kernel

private def set2_00_06 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 24 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 25 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 26 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 27 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_06_ok : set2_00_06 = true := by decide +kernel

private def set2_00_07 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 28 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 29 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 30 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 31 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_07_ok : set2_00_07 = true := by decide +kernel

private def set2_00_08 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 32 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 33 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 34 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 35 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_08_ok : set2_00_08 = true := by decide +kernel

private def set2_00_09 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 36 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 37 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 38 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 39 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_09_ok : set2_00_09 = true := by decide +kernel

private def set2_00_10 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 40 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 41 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 42 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 43 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_10_ok : set2_00_10 = true := by decide +kernel

private def set2_00_11 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 44 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 45 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 46 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 47 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_11_ok : set2_00_11 = true := by decide +kernel

private def set2_00_12 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 48 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 49 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 50 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 51 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_12_ok : set2_00_12 = true := by decide +kernel

private def set2_00_13 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 52 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 53 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 54 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 55 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_13_ok : set2_00_13 = true := by decide +kernel

private def set2_00_14 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 56 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 57 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 58 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 59 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_14_ok : set2_00_14 = true := by decide +kernel

private def set2_00_15 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 60 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 61 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 62 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 63 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set2_00_15_ok : set2_00_15 = true := by decide +kernel

private def set2_00_16 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 64 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 65 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 66 0 0 0xfffffffffffffffffffbfffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 66 0 1 0x40000000000000000000))
private theorem set2_00_16_ok : set2_00_16 = true := by decide +kernel

private def set2_00_17 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 66 0 112 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 67 0 0 0xfffffffffffffffffffa7ffffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 67 0 1 0x40000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 67 0 2 0x18000000000000000000))
private theorem set2_00_17_ok : set2_00_17 = true := by decide +kernel

private def set2_00_18 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 67 0 105 0x18000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 67 0 112 0x58000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 68 0 0 0xfffffffffffffffffffa1ffffffffffffffffff &&
    quickJob 2 (fromRows matrixRows2) 68 0 1 0x40000000000000000000))
private theorem set2_00_18_ok : set2_00_18 = true := by decide +kernel

private def set2_00_19 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 68 0 2 0x6000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 68 0 3 0x18000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 68 0 10 0x18000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 68 0 105 0x1e000000000000000000))
private theorem set2_00_19_ok : set2_00_19 = true := by decide +kernel

private def set2_00_20 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 68 0 112 0x5e000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 69 0 0 0xfffffffffffffffffff8041ffffffffffffffff) &&
    (quickJob 2 (fromRows matrixRows2) 69 0 2 0x61000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 69 0 3 0x1e000000000000000000))
private theorem set2_00_20_ok : set2_00_20 = true := by decide +kernel

private def set2_00_21 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 69 0 10 0x2000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 69 0 11 0x18000000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 69 0 105 0x7f000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 69 0 112 0x7f000000000000000000))
private theorem set2_00_21_ok : set2_00_21 = true := by decide +kernel

private def set2_00_22 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 69 1 0 0x860000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 69 1 1 0x200000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 69 1 11 0x4000000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 69 1 18 0x1c000000000000000000))
private theorem set2_00_22_ok : set2_00_22 = true := by decide +kernel

private def set2_00_23 : Bool :=
  ((quickJob 2 (fromRows matrixRows2) 69 1 112 0x280000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 69 2 1 0x180000000000000000) &&
    (quickJob 2 (fromRows matrixRows2) 69 2 112 0x100000000000000000 &&
    quickJob 2 (fromRows matrixRows2) 69 105 1 0x100000000000000000))
private theorem set2_00_23_ok : set2_00_23 = true := by decide +kernel

private theorem join2_00 : ((((set2_00_00 &&
    (set2_00_01 &&
    set2_00_02)) &&
    (set2_00_03 &&
    (set2_00_04 &&
    set2_00_05))) &&
    ((set2_00_06 &&
    (set2_00_07 &&
    set2_00_08)) &&
    (set2_00_09 &&
    (set2_00_10 &&
    set2_00_11)))) &&
    (((set2_00_12 &&
    (set2_00_13 &&
    set2_00_14)) &&
    (set2_00_15 &&
    (set2_00_16 &&
    set2_00_17))) &&
    ((set2_00_18 &&
    (set2_00_19 &&
    set2_00_20)) &&
    (set2_00_21 &&
    (set2_00_22 &&
    set2_00_23))))) = true := by
  simp only [set2_00_00_ok, set2_00_01_ok, set2_00_02_ok, set2_00_03_ok, set2_00_04_ok, set2_00_05_ok, set2_00_06_ok, set2_00_07_ok, set2_00_08_ok, set2_00_09_ok, set2_00_10_ok, set2_00_11_ok, set2_00_12_ok, set2_00_13_ok, set2_00_14_ok, set2_00_15_ok, set2_00_16_ok, set2_00_17_ok, set2_00_18_ok, set2_00_19_ok, set2_00_20_ok, set2_00_21_ok, set2_00_22_ok, set2_00_23_ok, Bool.and_true]

theorem verified2_00 : sliceCheck 2 matrixRows2 group2_00 = true := by
  rw [← quickCheck_eq]
  have h := join2_00
  simp only [set2_00_00, set2_00_01, set2_00_02, set2_00_03, set2_00_04, set2_00_05, set2_00_06, set2_00_07, set2_00_08, set2_00_09, set2_00_10, set2_00_11, set2_00_12, set2_00_13, set2_00_14, set2_00_15, set2_00_16, set2_00_17, set2_00_18, set2_00_19, set2_00_20, set2_00_21, set2_00_22, set2_00_23, Bool.and_assoc] at h
  simp only [quickCheck, group2_00, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified2_00
