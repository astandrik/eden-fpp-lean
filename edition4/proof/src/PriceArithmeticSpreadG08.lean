import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_08_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 2 1 0x400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 2 2 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 2 3 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 2 10 0x2000000000000000000))
private theorem setSpread_08_00_ok : setSpread_08_00 = true := by decide +kernel

private def setSpread_08_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 2 18 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 2 26 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 2 112 0x6400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 3 0 0x80000000000000000))
private theorem setSpread_08_01_ok : setSpread_08_01 = true := by decide +kernel

private def setSpread_08_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 10 0 0x80000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 105 0 0x83ffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 105 1 0x640000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 105 2 0x1000000000000000000))
private theorem setSpread_08_02_ok : setSpread_08_02 = true := by decide +kernel

private def setSpread_08_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 105 3 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 105 10 0x2000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 105 18 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 105 26 0x18000000000000000000))
private theorem setSpread_08_03_ok : setSpread_08_03 = true := by decide +kernel

private def setSpread_08_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 105 112 0x67c0000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 106 3 0x80000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 106 10 0x80000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 106 105 0x80000000000000000))
private theorem setSpread_08_04_ok : setSpread_08_04 = true := by decide +kernel

private def setSpread_08_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 107 3 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 107 10 0x100000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 107 105 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 108 3 0x100000000000000000))
private theorem setSpread_08_05_ok : setSpread_08_05 = true := by decide +kernel

private def setSpread_08_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 108 10 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 108 105 0x100000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 109 3 0x80000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 109 10 0x80000000000000000))
private theorem setSpread_08_06_ok : setSpread_08_06 = true := by decide +kernel

private def setSpread_08_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 109 105 0x80000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 110 2 0x100000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 110 105 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 111 2 0x100000000000000000))
private theorem setSpread_08_07_ok : setSpread_08_07 = true := by decide +kernel

private def setSpread_08_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 111 105 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 112 0 0xa7ffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 112 1 0x400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 112 2 0x21000000000000000000))
private theorem setSpread_08_08_ok : setSpread_08_08 = true := by decide +kernel

private def setSpread_08_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 112 3 0xc000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 112 10 0x2000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 112 11 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 112 18 0xc000000000000000000))
private theorem setSpread_08_09_ok : setSpread_08_09 = true := by decide +kernel

private def setSpread_08_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 112 26 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 112 105 0xe000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 112 112 0xe400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 113 0 0x100000000000000000))
private theorem setSpread_08_10_ok : setSpread_08_10 = true := by decide +kernel

private def setSpread_08_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 113 2 0x80000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 113 105 0x80000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 113 112 0x80000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 120 0 0x100000000000000000))
private theorem setSpread_08_11_ok : setSpread_08_11 = true := by decide +kernel

private def setSpread_08_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 120 1 0x80000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 120 112 0x80000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 0 0 0xffffffffffffffffffe00000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 0 1 0x100000000000000000000))
private theorem setSpread_08_12_ok : setSpread_08_12 = true := by decide +kernel

private def setSpread_08_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 0 2 0xc0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 0 3 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 0 105 0xf0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 0 112 0x1e1000000000000000000))
private theorem setSpread_08_13_ok : setSpread_08_13 = true := by decide +kernel

private def setSpread_08_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 1 0 0x3fffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 1 3 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 1 10 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 1 11 0x10000000000000000000))
private theorem setSpread_08_14_ok : setSpread_08_14 = true := by decide +kernel

private def setSpread_08_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 1 105 0xc000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 1 112 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 2 0 0x1c000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 2 3 0xe000000000000000000))
private theorem setSpread_08_15_ok : setSpread_08_15 = true := by decide +kernel

private def setSpread_08_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 2 11 0xc000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 2 18 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 2 19 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 2 26 0x8000000000000000000))
private theorem setSpread_08_16_ok : setSpread_08_16 = true := by decide +kernel

private def setSpread_08_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 2 105 0x3000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 2 112 0x4000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 3 0 0x60000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 3 10 0x2000000000000000000))
private theorem setSpread_08_17_ok : setSpread_08_17 = true := by decide +kernel

private def setSpread_08_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 3 18 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 3 112 0x2800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 4 2 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 5 1 0x800000000000000000))
private theorem setSpread_08_18_ok : setSpread_08_18 = true := by decide +kernel

private def setSpread_08_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 5 2 0x80000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 5 3 0x700000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 5 10 0x500000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 5 13 0x200000000000000000))
private theorem setSpread_08_19_ok : setSpread_08_19 = true := by decide +kernel

private def setSpread_08_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 5 14 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 5 15 0x200000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 5 20 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 5 23 0x200000000000000000))
private theorem setSpread_08_20_ok : setSpread_08_20 = true := by decide +kernel

private def setSpread_08_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 5 26 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 5 105 0x780000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 5 112 0x580000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 5 113 0x200000000000000000))
private theorem setSpread_08_21_ok : setSpread_08_21 = true := by decide +kernel

private def setSpread_08_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 5 120 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 6 1 0x800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 6 2 0x480000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 6 3 0x300000000000000000))
private theorem setSpread_08_22_ok : setSpread_08_22 = true := by decide +kernel

private def setSpread_08_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 6 10 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 6 11 0x200000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 6 18 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 6 105 0x780000000000000000))
private theorem setSpread_08_23_ok : setSpread_08_23 = true := by decide +kernel

private theorem joinSpread_08 : ((((setSpread_08_00 &&
    (setSpread_08_01 &&
    setSpread_08_02)) &&
    (setSpread_08_03 &&
    (setSpread_08_04 &&
    setSpread_08_05))) &&
    ((setSpread_08_06 &&
    (setSpread_08_07 &&
    setSpread_08_08)) &&
    (setSpread_08_09 &&
    (setSpread_08_10 &&
    setSpread_08_11)))) &&
    (((setSpread_08_12 &&
    (setSpread_08_13 &&
    setSpread_08_14)) &&
    (setSpread_08_15 &&
    (setSpread_08_16 &&
    setSpread_08_17))) &&
    ((setSpread_08_18 &&
    (setSpread_08_19 &&
    setSpread_08_20)) &&
    (setSpread_08_21 &&
    (setSpread_08_22 &&
    setSpread_08_23))))) = true := by
  simp only [setSpread_08_00_ok, setSpread_08_01_ok, setSpread_08_02_ok, setSpread_08_03_ok, setSpread_08_04_ok, setSpread_08_05_ok, setSpread_08_06_ok, setSpread_08_07_ok, setSpread_08_08_ok, setSpread_08_09_ok, setSpread_08_10_ok, setSpread_08_11_ok, setSpread_08_12_ok, setSpread_08_13_ok, setSpread_08_14_ok, setSpread_08_15_ok, setSpread_08_16_ok, setSpread_08_17_ok, setSpread_08_18_ok, setSpread_08_19_ok, setSpread_08_20_ok, setSpread_08_21_ok, setSpread_08_22_ok, setSpread_08_23_ok, Bool.and_true]

theorem verifiedSpread_08 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup08 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_08
  simp only [setSpread_08_00, setSpread_08_01, setSpread_08_02, setSpread_08_03, setSpread_08_04, setSpread_08_05, setSpread_08_06, setSpread_08_07, setSpread_08_08, setSpread_08_09, setSpread_08_10, setSpread_08_11, setSpread_08_12, setSpread_08_13, setSpread_08_14, setSpread_08_15, setSpread_08_16, setSpread_08_17, setSpread_08_18, setSpread_08_19, setSpread_08_20, setSpread_08_21, setSpread_08_22, setSpread_08_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup08, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_08
