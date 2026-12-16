import PriceWindow
import PriceData3
import PricePlan3

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def set3_00_00 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 0 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 1 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 2 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 3 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_00_00_ok : set3_00_00 = true := by decide +kernel

private def set3_00_01 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 4 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 5 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 6 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 7 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_00_01_ok : set3_00_01 = true := by decide +kernel

private def set3_00_02 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 8 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 9 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 10 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 11 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_00_02_ok : set3_00_02 = true := by decide +kernel

private def set3_00_03 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 12 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 13 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 14 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 15 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_00_03_ok : set3_00_03 = true := by decide +kernel

private def set3_00_04 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 16 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 17 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 18 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 19 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_00_04_ok : set3_00_04 = true := by decide +kernel

private def set3_00_05 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 20 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 21 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 22 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 23 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_00_05_ok : set3_00_05 = true := by decide +kernel

private def set3_00_06 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 24 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 25 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 26 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 27 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_00_06_ok : set3_00_06 = true := by decide +kernel

private def set3_00_07 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 28 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 29 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 30 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 31 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_00_07_ok : set3_00_07 = true := by decide +kernel

private def set3_00_08 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 32 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 33 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 34 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 35 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_00_08_ok : set3_00_08 = true := by decide +kernel

private def set3_00_09 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 36 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 37 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 38 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 39 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_00_09_ok : set3_00_09 = true := by decide +kernel

private def set3_00_10 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 40 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 41 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 42 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 43 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_00_10_ok : set3_00_10 = true := by decide +kernel

private def set3_00_11 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 44 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 45 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 46 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 47 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_00_11_ok : set3_00_11 = true := by decide +kernel

private def set3_00_12 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 48 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 49 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 50 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 51 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_00_12_ok : set3_00_12 = true := by decide +kernel

private def set3_00_13 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 52 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 53 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 54 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 55 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_00_13_ok : set3_00_13 = true := by decide +kernel

private def set3_00_14 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 56 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 57 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 58 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 59 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_00_14_ok : set3_00_14 = true := by decide +kernel

private def set3_00_15 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 60 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 61 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 62 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 63 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem set3_00_15_ok : set3_00_15 = true := by decide +kernel

private def set3_00_16 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 64 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 65 0 0 0xfffffffffffffffffffbfffffffffffffffffff) &&
    (quickJob 3 (fromRows matrixRows3) 65 0 1 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 65 0 112 0x40000000000000000000))
private theorem set3_00_16_ok : set3_00_16 = true := by decide +kernel

private def set3_00_17 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 66 0 0 0xfffffffffffffffffffbfffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 66 0 1 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 66 0 112 0x40000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 67 0 0 0xfffffffffffffffffffa3ffffffffffffffffff))
private theorem set3_00_17_ok : set3_00_17 = true := by decide +kernel

private def set3_00_18 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 67 0 1 0x54000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 67 0 2 0x8000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 67 0 105 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 67 0 112 0x5c000000000000000000))
private theorem set3_00_18_ok : set3_00_18 = true := by decide +kernel

private def set3_00_19 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 68 0 0 0xfffffffffffffffffffa3ffffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 68 0 1 0x40000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 68 0 2 0x14000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 68 0 3 0x8000000000000000000))
private theorem set3_00_19_ok : set3_00_19 = true := by decide +kernel

private def set3_00_20 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 68 0 10 0x8000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 68 0 105 0x1c000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 68 0 112 0x5c000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 69 0 0 0xfffffffffffffffffffa0ffffffffffffffffff))
private theorem set3_00_20_ok : set3_00_20 = true := by decide +kernel

private def set3_00_21 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 69 0 1 0x41000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 69 0 2 0x2000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 69 0 3 0x1c000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 69 0 10 0xc000000000000000000))
private theorem set3_00_21_ok : set3_00_21 = true := by decide +kernel

private def set3_00_22 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 69 0 11 0x10000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 69 0 18 0x10000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 69 0 105 0x1e000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 69 0 112 0x5f000000000000000000))
private theorem set3_00_22_ok : set3_00_22 = true := by decide +kernel

private def set3_00_23 : Bool :=
  ((quickJob 3 (fromRows matrixRows3) 70 0 0 0xfffffffffffffffffff8001ffffffffffffffff &&
    quickJob 3 (fromRows matrixRows3) 70 0 2 0x60000000000000000000) &&
    (quickJob 3 (fromRows matrixRows3) 70 0 3 0x16000000000000000000 &&
    quickJob 3 (fromRows matrixRows3) 70 0 11 0x1c000000000000000000))
private theorem set3_00_23_ok : set3_00_23 = true := by decide +kernel

private theorem join3_00 : ((((set3_00_00 &&
    (set3_00_01 &&
    set3_00_02)) &&
    (set3_00_03 &&
    (set3_00_04 &&
    set3_00_05))) &&
    ((set3_00_06 &&
    (set3_00_07 &&
    set3_00_08)) &&
    (set3_00_09 &&
    (set3_00_10 &&
    set3_00_11)))) &&
    (((set3_00_12 &&
    (set3_00_13 &&
    set3_00_14)) &&
    (set3_00_15 &&
    (set3_00_16 &&
    set3_00_17))) &&
    ((set3_00_18 &&
    (set3_00_19 &&
    set3_00_20)) &&
    (set3_00_21 &&
    (set3_00_22 &&
    set3_00_23))))) = true := by
  simp only [set3_00_00_ok, set3_00_01_ok, set3_00_02_ok, set3_00_03_ok, set3_00_04_ok, set3_00_05_ok, set3_00_06_ok, set3_00_07_ok, set3_00_08_ok, set3_00_09_ok, set3_00_10_ok, set3_00_11_ok, set3_00_12_ok, set3_00_13_ok, set3_00_14_ok, set3_00_15_ok, set3_00_16_ok, set3_00_17_ok, set3_00_18_ok, set3_00_19_ok, set3_00_20_ok, set3_00_21_ok, set3_00_22_ok, set3_00_23_ok, Bool.and_true]

theorem verified3_00 : sliceCheck 3 matrixRows3 group3_00 = true := by
  rw [← quickCheck_eq]
  have h := join3_00
  simp only [set3_00_00, set3_00_01, set3_00_02, set3_00_03, set3_00_04, set3_00_05, set3_00_06, set3_00_07, set3_00_08, set3_00_09, set3_00_10, set3_00_11, set3_00_12, set3_00_13, set3_00_14, set3_00_15, set3_00_16, set3_00_17, set3_00_18, set3_00_19, set3_00_20, set3_00_21, set3_00_22, set3_00_23, Bool.and_assoc] at h
  simp only [quickCheck, group3_00, List.all_cons, List.all_nil, Bool.and_true, quick]
  exact h

end EdenPrice
#print axioms EdenPrice.verified3_00
