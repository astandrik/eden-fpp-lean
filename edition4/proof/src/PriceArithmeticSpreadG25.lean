import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_25_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 3 0xc0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 10 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 11 0x740000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 12 0x80000000000000000000))
private theorem setSpread_25_00_ok : setSpread_25_00 = true := by decide +kernel

private def setSpread_25_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 15 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 18 0x2000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 19 0x3b4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 26 0x100c000000000000000000))
private theorem setSpread_25_01_ok : setSpread_25_01 = true := by decide +kernel

private def setSpread_25_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 27 0x810000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 28 0x220000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 29 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 30 0x100000000000000000000))
private theorem setSpread_25_02_ok : setSpread_25_02 = true := by decide +kernel

private def setSpread_25_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 31 0x440000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 32 0x3a0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 49 0x3a0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 66 0x810000000000000000000))
private theorem setSpread_25_03_ok : setSpread_25_03 = true := by decide +kernel

private def setSpread_25_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 67 0x440000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 68 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 69 0x320000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 70 0x80000000000000000000))
private theorem setSpread_25_04_ok : setSpread_25_04 = true := by decide +kernel

private def setSpread_25_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 71 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 86 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 87 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 88 0x7c0000000000000000000))
private theorem setSpread_25_05_ok : setSpread_25_05 = true := by decide +kernel

private def setSpread_25_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 105 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 112 0x232000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 120 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 0 0x4000000000000000000000))
private theorem setSpread_25_06_ok : setSpread_25_06 = true := by decide +kernel

private def setSpread_25_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 2 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 3 0x80000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 4 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 7 0x40000000000000000000))
private theorem setSpread_25_07_ok : setSpread_25_07 = true := by decide +kernel

private def setSpread_25_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 10 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 11 0x740000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 12 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 15 0x80000000000000000000))
private theorem setSpread_25_08_ok : setSpread_25_08 = true := by decide +kernel

private def setSpread_25_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 18 0x2000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 19 0x34000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 20 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 23 0x180000000000000000000))
private theorem setSpread_25_09_ok : setSpread_25_09 = true := by decide +kernel

private def setSpread_25_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 27 0x100c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 28 0x830000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 31 0xc00000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 32 0x240000000000000000000))
private theorem setSpread_25_10_ok : setSpread_25_10 = true := by decide +kernel

private def setSpread_25_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 49 0xc0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 50 0x300000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 51 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 66 0x1004000000000000000000))
private theorem setSpread_25_11_ok : setSpread_25_11 = true := by decide +kernel

private def setSpread_25_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 67 0xc10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 68 0x60000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 69 0x240000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 86 0x810000000000000000000))
private theorem setSpread_25_12_ok : setSpread_25_12 = true := by decide +kernel

private def setSpread_25_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 87 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 88 0x780000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 105 0x2000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 112 0x2032000000000000000000))
private theorem setSpread_25_13_ok : setSpread_25_13 = true := by decide +kernel

private def setSpread_25_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 113 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 18 120 0x200000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 19 2 0x2000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 19 19 0x200000000000000000000))
private theorem setSpread_25_14_ok : setSpread_25_14 = true := by decide +kernel

private def setSpread_25_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 19 28 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 19 29 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 19 30 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 19 31 0x10000000000000000000))
private theorem setSpread_25_15_ok : setSpread_25_15 = true := by decide +kernel

private def setSpread_25_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 19 32 0x1a0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 19 49 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 19 66 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 19 69 0x1a0000000000000000000))
private theorem setSpread_25_16_ok : setSpread_25_16 = true := by decide +kernel

private def setSpread_25_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 19 86 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 19 88 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 19 105 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 19 120 0x80000000000000000000))
private theorem setSpread_25_17_ok : setSpread_25_17 = true := by decide +kernel

private def setSpread_25_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 26 2 0x2000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 26 20 0x200000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 26 23 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 26 28 0x200000000000000000000))
private theorem setSpread_25_18_ok : setSpread_25_18 = true := by decide +kernel

private def setSpread_25_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 26 31 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 26 32 0xa0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 26 33 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 26 34 0x100000000000000000000))
private theorem setSpread_25_19_ok : setSpread_25_19 = true := by decide +kernel

private def setSpread_25_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 26 49 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 26 66 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 26 69 0x120000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 26 87 0x20000000000000000000))
private theorem setSpread_25_20_ok : setSpread_25_20 = true := by decide +kernel

private def setSpread_25_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 26 88 0x60000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 26 121 0x80000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 26 128 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 27 29 0x100000000000000000000))
private theorem setSpread_25_21_ok : setSpread_25_21 = true := by decide +kernel

private def setSpread_25_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 27 30 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 28 69 0x80000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 28 105 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 31 69 0x80000000000000000000))
private theorem setSpread_25_22_ok : setSpread_25_22 = true := by decide +kernel

private def setSpread_25_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 32 105 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 49 105 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 66 29 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 66 30 0x100000000000000000000))
private theorem setSpread_25_23_ok : setSpread_25_23 = true := by decide +kernel

private theorem joinSpread_25 : ((((setSpread_25_00 &&
    (setSpread_25_01 &&
    setSpread_25_02)) &&
    (setSpread_25_03 &&
    (setSpread_25_04 &&
    setSpread_25_05))) &&
    ((setSpread_25_06 &&
    (setSpread_25_07 &&
    setSpread_25_08)) &&
    (setSpread_25_09 &&
    (setSpread_25_10 &&
    setSpread_25_11)))) &&
    (((setSpread_25_12 &&
    (setSpread_25_13 &&
    setSpread_25_14)) &&
    (setSpread_25_15 &&
    (setSpread_25_16 &&
    setSpread_25_17))) &&
    ((setSpread_25_18 &&
    (setSpread_25_19 &&
    setSpread_25_20)) &&
    (setSpread_25_21 &&
    (setSpread_25_22 &&
    setSpread_25_23))))) = true := by
  simp only [setSpread_25_00_ok, setSpread_25_01_ok, setSpread_25_02_ok, setSpread_25_03_ok, setSpread_25_04_ok, setSpread_25_05_ok, setSpread_25_06_ok, setSpread_25_07_ok, setSpread_25_08_ok, setSpread_25_09_ok, setSpread_25_10_ok, setSpread_25_11_ok, setSpread_25_12_ok, setSpread_25_13_ok, setSpread_25_14_ok, setSpread_25_15_ok, setSpread_25_16_ok, setSpread_25_17_ok, setSpread_25_18_ok, setSpread_25_19_ok, setSpread_25_20_ok, setSpread_25_21_ok, setSpread_25_22_ok, setSpread_25_23_ok, Bool.and_true]

theorem verifiedSpread_25 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup25 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_25
  simp only [setSpread_25_00, setSpread_25_01, setSpread_25_02, setSpread_25_03, setSpread_25_04, setSpread_25_05, setSpread_25_06, setSpread_25_07, setSpread_25_08, setSpread_25_09, setSpread_25_10, setSpread_25_11, setSpread_25_12, setSpread_25_13, setSpread_25_14, setSpread_25_15, setSpread_25_16, setSpread_25_17, setSpread_25_18, setSpread_25_19, setSpread_25_20, setSpread_25_21, setSpread_25_22, setSpread_25_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup25, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_25
