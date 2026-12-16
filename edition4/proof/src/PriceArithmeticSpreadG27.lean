import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_27_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 11 27 0x840000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 11 28 0x320000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 11 31 0x4a0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 11 32 0x300000000000000000000))
private theorem setSpread_27_00_ok : setSpread_27_00 = true := by decide +kernel

private def setSpread_27_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 11 49 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 11 66 0x800000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 11 67 0x460000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 11 69 0x380000000000000000000))
private theorem setSpread_27_01_ok : setSpread_27_01 = true := by decide +kernel

private def setSpread_27_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 11 86 0x4e0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 11 88 0x300000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 11 105 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 11 112 0x237800000000000000000))
private theorem setSpread_27_02_ok : setSpread_27_02 = true := by decide +kernel

private def setSpread_27_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 11 120 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 0 0x4000000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 3 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 4 0x40000000000000000000))
private theorem setSpread_27_03_ok : setSpread_27_03 = true := by decide +kernel

private def setSpread_27_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 7 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 10 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 11 0x712000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 12 0x80000000000000000000))
private theorem setSpread_27_04_ok : setSpread_27_04 = true := by decide +kernel

private def setSpread_27_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 15 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 18 0x2000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 19 0xc38000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 20 0x100000000000000000000))
private theorem setSpread_27_05_ok : setSpread_27_05 = true := by decide +kernel

private def setSpread_27_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 23 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 27 0x1000000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 28 0x860000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 31 0xc00000000000000000000))
private theorem setSpread_27_06_ok : setSpread_27_06 = true := by decide +kernel

private def setSpread_27_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 32 0x2c0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 49 0xc0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 50 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 51 0x300000000000000000000))
private theorem setSpread_27_07_ok : setSpread_27_07 = true := by decide +kernel

private def setSpread_27_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 66 0x1000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 67 0x800000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 68 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 69 0x220000000000000000000))
private theorem setSpread_27_08_ok : setSpread_27_08 = true := by decide +kernel

private def setSpread_27_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 86 0x800000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 87 0x4c0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 88 0x480000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 105 0x2000000000000000000000))
private theorem setSpread_27_09_ok : setSpread_27_09 = true := by decide +kernel

private def setSpread_27_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 112 0x2037800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 113 0x200000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 120 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 121 0x100000000000000000000))
private theorem setSpread_27_10_ok : setSpread_27_10 = true := by decide +kernel

private def setSpread_27_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 18 128 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 19 2 0x2000000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 19 11 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 19 19 0x284000000000000000000))
private theorem setSpread_27_11_ok : setSpread_27_11 = true := by decide +kernel

private def setSpread_27_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 19 26 0xc000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 19 27 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 19 28 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 19 29 0x100000000000000000000))
private theorem setSpread_27_12_ok : setSpread_27_12 = true := by decide +kernel

private def setSpread_27_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 19 30 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 19 32 0x120000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 19 49 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 19 66 0x10000000000000000000))
private theorem setSpread_27_13_ok : setSpread_27_13 = true := by decide +kernel

private def setSpread_27_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 19 67 0x440000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 19 69 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 19 70 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 19 71 0x80000000000000000000))
private theorem setSpread_27_14_ok : setSpread_27_14 = true := by decide +kernel

private def setSpread_27_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 19 86 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 19 88 0x340000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 19 105 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 19 120 0x80000000000000000000))
private theorem setSpread_27_15_ok : setSpread_27_15 = true := by decide +kernel

private def setSpread_27_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 26 11 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 26 19 0x284000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 26 26 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 26 27 0x18000000000000000000))
private theorem setSpread_27_16_ok : setSpread_27_16 = true := by decide +kernel

private def setSpread_27_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 26 28 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 26 29 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 26 30 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 26 32 0x20000000000000000000))
private theorem setSpread_27_17_ok : setSpread_27_17 = true := by decide +kernel

private def setSpread_27_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 26 33 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 26 34 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 26 49 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 26 66 0x18000000000000000000))
private theorem setSpread_27_18_ok : setSpread_27_18 = true := by decide +kernel

private def setSpread_27_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 26 67 0x400000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 26 68 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 26 69 0x140000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 26 86 0x20000000000000000000))
private theorem setSpread_27_19_ok : setSpread_27_19 = true := by decide +kernel

private def setSpread_27_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 26 88 0x340000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 26 105 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 26 120 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 27 2 0x2000000000000000000000))
private theorem setSpread_27_20_ok : setSpread_27_20 = true := by decide +kernel

private def setSpread_27_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 27 69 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 66 2 0x2000000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 67 69 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 86 69 0x80000000000000000000))
private theorem setSpread_27_21_ok : setSpread_27_21 = true := by decide +kernel

private def setSpread_27_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 105 0 0xfe000400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 105 1 0x800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 105 2 0x3000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 105 3 0x1ffc000000000000000000))
private theorem setSpread_27_22_ok : setSpread_27_22 = true := by decide +kernel

private def setSpread_27_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 105 10 0x1004000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 105 11 0xff8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 105 18 0x818000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 105 19 0x7e0000000000000000000))
private theorem setSpread_27_23_ok : setSpread_27_23 = true := by decide +kernel

private theorem joinSpread_27 : ((((setSpread_27_00 &&
    (setSpread_27_01 &&
    setSpread_27_02)) &&
    (setSpread_27_03 &&
    (setSpread_27_04 &&
    setSpread_27_05))) &&
    ((setSpread_27_06 &&
    (setSpread_27_07 &&
    setSpread_27_08)) &&
    (setSpread_27_09 &&
    (setSpread_27_10 &&
    setSpread_27_11)))) &&
    (((setSpread_27_12 &&
    (setSpread_27_13 &&
    setSpread_27_14)) &&
    (setSpread_27_15 &&
    (setSpread_27_16 &&
    setSpread_27_17))) &&
    ((setSpread_27_18 &&
    (setSpread_27_19 &&
    setSpread_27_20)) &&
    (setSpread_27_21 &&
    (setSpread_27_22 &&
    setSpread_27_23))))) = true := by
  simp only [setSpread_27_00_ok, setSpread_27_01_ok, setSpread_27_02_ok, setSpread_27_03_ok, setSpread_27_04_ok, setSpread_27_05_ok, setSpread_27_06_ok, setSpread_27_07_ok, setSpread_27_08_ok, setSpread_27_09_ok, setSpread_27_10_ok, setSpread_27_11_ok, setSpread_27_12_ok, setSpread_27_13_ok, setSpread_27_14_ok, setSpread_27_15_ok, setSpread_27_16_ok, setSpread_27_17_ok, setSpread_27_18_ok, setSpread_27_19_ok, setSpread_27_20_ok, setSpread_27_21_ok, setSpread_27_22_ok, setSpread_27_23_ok, Bool.and_true]

theorem verifiedSpread_27 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup27 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_27
  simp only [setSpread_27_00, setSpread_27_01, setSpread_27_02, setSpread_27_03, setSpread_27_04, setSpread_27_05, setSpread_27_06, setSpread_27_07, setSpread_27_08, setSpread_27_09, setSpread_27_10, setSpread_27_11, setSpread_27_12, setSpread_27_13, setSpread_27_14, setSpread_27_15, setSpread_27_16, setSpread_27_17, setSpread_27_18, setSpread_27_19, setSpread_27_20, setSpread_27_21, setSpread_27_22, setSpread_27_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup27, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_27
