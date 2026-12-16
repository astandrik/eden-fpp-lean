import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_31_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 26 19 0x220000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 26 20 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 26 23 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 26 26 0x1000000000000000000000))
private theorem setSpread_31_00_ok : setSpread_31_00 = true := by decide +kernel

private def setSpread_31_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 26 28 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 26 33 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 26 34 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 26 50 0x300000000000000000000))
private theorem setSpread_31_01_ok : setSpread_31_01 = true := by decide +kernel

private def setSpread_31_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 26 51 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 26 67 0x840000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 26 69 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 26 86 0x800000000000000000000))
private theorem setSpread_31_02_ok : setSpread_31_02 = true := by decide +kernel

private def setSpread_31_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 26 88 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 26 112 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 26 113 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 26 120 0x200000000000000000000))
private theorem setSpread_31_03_ok : setSpread_31_03 = true := by decide +kernel

private def setSpread_31_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 27 31 0x400000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 27 67 0x400000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 27 112 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 66 31 0x400000000000000000000))
private theorem setSpread_31_04_ok : setSpread_31_04 = true := by decide +kernel

private def setSpread_31_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 66 67 0x400000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 66 112 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 105 0 0x2000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 105 3 0x7f8000000000000000000))
private theorem setSpread_31_05_ok : setSpread_31_05 = true := by decide +kernel

private def setSpread_31_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 105 10 0x1006000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 105 11 0xff8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 105 18 0x818000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 105 19 0x7e0000000000000000000))
private theorem setSpread_31_06_ok : setSpread_31_06 = true := by decide +kernel

private def setSpread_31_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 105 26 0x460000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 105 27 0x180000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 105 28 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 105 31 0x200000000000000000000))
private theorem setSpread_31_07_ok : setSpread_31_07 = true := by decide +kernel

private def setSpread_31_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 105 67 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 105 86 0x380000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 105 105 0x3f8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 105 112 0xffe000000000000000000))
private theorem setSpread_31_08_ok : setSpread_31_08 = true := by decide +kernel

private def setSpread_31_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 112 0 0x2000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 112 3 0x7f8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 112 10 0x100e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 112 11 0xff0000000000000000000))
private theorem setSpread_31_09_ok : setSpread_31_09 = true := by decide +kernel

private def setSpread_31_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 112 18 0x810000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 112 19 0x7e0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 112 26 0x460000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 112 27 0x180000000000000000000))
private theorem setSpread_31_10_ok : setSpread_31_10 = true := by decide +kernel

private def setSpread_31_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 112 28 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 112 31 0x200000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 112 66 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 112 67 0x300000000000000000000))
private theorem setSpread_31_11_ok : setSpread_31_11 = true := by decide +kernel

private def setSpread_31_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 112 86 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 112 105 0x3f8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 112 112 0xffe000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 0 0 0xfffffffffffffffffe0007fffffffffffffffff))
private theorem setSpread_31_12_ok : setSpread_31_12 = true := by decide +kernel

private def setSpread_31_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 0 2 0x1800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 0 3 0x1c0e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 0 10 0x1002000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 0 11 0x80c000000000000000000))
private theorem setSpread_31_13_ok : setSpread_31_13 = true := by decide +kernel

private def setSpread_31_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 0 18 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 0 105 0x1ff7800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 0 112 0x1803800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 1 19 0x10000000000000000000))
private theorem setSpread_31_14_ok : setSpread_31_14 = true := by decide +kernel

private def setSpread_31_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 1 105 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 2 3 0x3b0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 2 11 0x550000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 2 18 0x8000000000000000000))
private theorem setSpread_31_15_ok : setSpread_31_15 = true := by decide +kernel

private def setSpread_31_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 2 19 0x800000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 2 26 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 2 27 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 2 28 0x1c0000000000000000000))
private theorem setSpread_31_16_ok : setSpread_31_16 = true := by decide +kernel

private def setSpread_31_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 2 31 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 2 67 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 2 68 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 2 69 0x80000000000000000000))
private theorem setSpread_31_17_ok : setSpread_31_17 = true := by decide +kernel

private def setSpread_31_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 2 86 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 2 112 0x4000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 3 3 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 3 11 0x2a0000000000000000000))
private theorem setSpread_31_18_ok : setSpread_31_18 = true := by decide +kernel

private def setSpread_31_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 3 19 0x7e0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 3 26 0x800000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 3 27 0x400000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 3 28 0x200000000000000000000))
private theorem setSpread_31_19_ok : setSpread_31_19 = true := by decide +kernel

private def setSpread_31_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 3 31 0x280000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 3 32 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 3 49 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 3 66 0x400000000000000000000))
private theorem setSpread_31_20_ok : setSpread_31_20 = true := by decide +kernel

private def setSpread_31_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 3 67 0x240000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 3 69 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 3 86 0x3c0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 3 112 0x7f8000000000000000000))
private theorem setSpread_31_21_ok : setSpread_31_21 = true := by decide +kernel

private def setSpread_31_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 10 3 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 10 11 0x2a0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 10 19 0x6e0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 10 28 0x200000000000000000000))
private theorem setSpread_31_22_ok : setSpread_31_22 = true := by decide +kernel

private def setSpread_31_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 10 31 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 10 32 0x300000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 10 67 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 10 68 0x200000000000000000000))
private theorem setSpread_31_23_ok : setSpread_31_23 = true := by decide +kernel

private theorem joinSpread_31 : ((((setSpread_31_00 &&
    (setSpread_31_01 &&
    setSpread_31_02)) &&
    (setSpread_31_03 &&
    (setSpread_31_04 &&
    setSpread_31_05))) &&
    ((setSpread_31_06 &&
    (setSpread_31_07 &&
    setSpread_31_08)) &&
    (setSpread_31_09 &&
    (setSpread_31_10 &&
    setSpread_31_11)))) &&
    (((setSpread_31_12 &&
    (setSpread_31_13 &&
    setSpread_31_14)) &&
    (setSpread_31_15 &&
    (setSpread_31_16 &&
    setSpread_31_17))) &&
    ((setSpread_31_18 &&
    (setSpread_31_19 &&
    setSpread_31_20)) &&
    (setSpread_31_21 &&
    (setSpread_31_22 &&
    setSpread_31_23))))) = true := by
  simp only [setSpread_31_00_ok, setSpread_31_01_ok, setSpread_31_02_ok, setSpread_31_03_ok, setSpread_31_04_ok, setSpread_31_05_ok, setSpread_31_06_ok, setSpread_31_07_ok, setSpread_31_08_ok, setSpread_31_09_ok, setSpread_31_10_ok, setSpread_31_11_ok, setSpread_31_12_ok, setSpread_31_13_ok, setSpread_31_14_ok, setSpread_31_15_ok, setSpread_31_16_ok, setSpread_31_17_ok, setSpread_31_18_ok, setSpread_31_19_ok, setSpread_31_20_ok, setSpread_31_21_ok, setSpread_31_22_ok, setSpread_31_23_ok, Bool.and_true]

theorem verifiedSpread_31 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup31 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_31
  simp only [setSpread_31_00, setSpread_31_01, setSpread_31_02, setSpread_31_03, setSpread_31_04, setSpread_31_05, setSpread_31_06, setSpread_31_07, setSpread_31_08, setSpread_31_09, setSpread_31_10, setSpread_31_11, setSpread_31_12, setSpread_31_13, setSpread_31_14, setSpread_31_15, setSpread_31_16, setSpread_31_17, setSpread_31_18, setSpread_31_19, setSpread_31_20, setSpread_31_21, setSpread_31_22, setSpread_31_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup31, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_31
