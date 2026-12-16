import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_23_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 11 120 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 11 121 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 11 128 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 18 2 0x2000000000000000000000))
private theorem setSpread_23_00_ok : setSpread_23_00 = true := by decide +kernel

private def setSpread_23_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 18 11 0x140000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 18 26 0x1004000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 18 27 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 18 28 0xa20000000000000000000))
private theorem setSpread_23_01_ok : setSpread_23_01 = true := by decide +kernel

private def setSpread_23_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 18 31 0xc00000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 18 32 0x200000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 18 66 0x800000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 18 67 0x400000000000000000000))
private theorem setSpread_23_02_ok : setSpread_23_02 = true := by decide +kernel

private def setSpread_23_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 18 68 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 18 69 0x300000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 18 87 0x600000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 18 88 0x780000000000000000000))
private theorem setSpread_23_03_ok : setSpread_23_03 = true := by decide +kernel

private def setSpread_23_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 18 105 0x2000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 18 112 0x2000000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 18 113 0x240000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 18 120 0x240000000000000000000))
private theorem setSpread_23_04_ok : setSpread_23_04 = true := by decide +kernel

private def setSpread_23_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 18 121 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 19 3 0xc0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 19 11 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 19 19 0x380000000000000000000))
private theorem setSpread_23_05_ok : setSpread_23_05 = true := by decide +kernel

private def setSpread_23_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 19 27 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 19 28 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 19 31 0xe0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 19 32 0x100000000000000000000))
private theorem setSpread_23_06_ok : setSpread_23_06 = true := by decide +kernel

private def setSpread_23_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 19 49 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 19 66 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 19 67 0x60000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 19 69 0x80000000000000000000))
private theorem setSpread_23_07_ok : setSpread_23_07 = true := by decide +kernel

private def setSpread_23_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 19 86 0x60000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 19 105 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 19 120 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 19 128 0x100000000000000000000))
private theorem setSpread_23_08_ok : setSpread_23_08 = true := by decide +kernel

private def setSpread_23_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 26 3 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 26 4 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 26 7 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 26 12 0x80000000000000000000))
private theorem setSpread_23_09_ok : setSpread_23_09 = true := by decide +kernel

private def setSpread_23_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 26 15 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 26 19 0x80000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 26 20 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 26 23 0x300000000000000000000))
private theorem setSpread_23_10_ok : setSpread_23_10 = true := by decide +kernel

private def setSpread_23_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 26 28 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 26 32 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 26 49 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 26 67 0x18000000000000000000))
private theorem setSpread_23_11_ok : setSpread_23_11 = true := by decide +kernel

private def setSpread_23_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 26 68 0x60000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 26 69 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 26 86 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 26 87 0x40000000000000000000))
private theorem setSpread_23_12_ok : setSpread_23_12 = true := by decide +kernel

private def setSpread_23_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 27 29 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 27 30 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 27 32 0x190000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 27 49 0x50000000000000000000))
private theorem setSpread_23_13_ok : setSpread_23_13 = true := by decide +kernel

private def setSpread_23_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 27 69 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 27 87 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 27 121 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 27 128 0x180000000000000000000))
private theorem setSpread_23_14_ok : setSpread_23_14 = true := by decide +kernel

private def setSpread_23_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 28 32 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 28 49 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 28 69 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 28 88 0x60000000000000000000))
private theorem setSpread_23_15_ok : setSpread_23_15 = true := by decide +kernel

private def setSpread_23_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 28 105 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 31 32 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 31 88 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 31 105 0x40000000000000000000))
private theorem setSpread_23_16_ok : setSpread_23_16 = true := by decide +kernel

private def setSpread_23_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 32 49 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 32 89 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 32 90 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 33 69 0x20000000000000000000))
private theorem setSpread_23_17_ok : setSpread_23_17 = true := by decide +kernel

private def setSpread_23_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 34 69 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 49 49 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 49 69 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 49 88 0x20000000000000000000))
private theorem setSpread_23_18_ok : setSpread_23_18 = true := by decide +kernel

private def setSpread_23_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 66 29 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 66 30 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 66 32 0x190000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 66 49 0x50000000000000000000))
private theorem setSpread_23_19_ok : setSpread_23_19 = true := by decide +kernel

private def setSpread_23_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 66 87 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 66 121 0x80000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 66 128 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 67 89 0x40000000000000000000))
private theorem setSpread_23_20_ok : setSpread_23_20 = true := by decide +kernel

private def setSpread_23_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 67 90 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 68 32 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 68 49 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 68 69 0xa0000000000000000000))
private theorem setSpread_23_21_ok : setSpread_23_21 = true := by decide +kernel

private def setSpread_23_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 68 88 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 68 107 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 68 108 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 68 109 0x40000000000000000000))
private theorem setSpread_23_22_ok : setSpread_23_22 = true := by decide +kernel

private def setSpread_23_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 69 32 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 69 49 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 69 69 0xa0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 69 88 0x20000000000000000000))
private theorem setSpread_23_23_ok : setSpread_23_23 = true := by decide +kernel

private theorem joinSpread_23 : ((((setSpread_23_00 &&
    (setSpread_23_01 &&
    setSpread_23_02)) &&
    (setSpread_23_03 &&
    (setSpread_23_04 &&
    setSpread_23_05))) &&
    ((setSpread_23_06 &&
    (setSpread_23_07 &&
    setSpread_23_08)) &&
    (setSpread_23_09 &&
    (setSpread_23_10 &&
    setSpread_23_11)))) &&
    (((setSpread_23_12 &&
    (setSpread_23_13 &&
    setSpread_23_14)) &&
    (setSpread_23_15 &&
    (setSpread_23_16 &&
    setSpread_23_17))) &&
    ((setSpread_23_18 &&
    (setSpread_23_19 &&
    setSpread_23_20)) &&
    (setSpread_23_21 &&
    (setSpread_23_22 &&
    setSpread_23_23))))) = true := by
  simp only [setSpread_23_00_ok, setSpread_23_01_ok, setSpread_23_02_ok, setSpread_23_03_ok, setSpread_23_04_ok, setSpread_23_05_ok, setSpread_23_06_ok, setSpread_23_07_ok, setSpread_23_08_ok, setSpread_23_09_ok, setSpread_23_10_ok, setSpread_23_11_ok, setSpread_23_12_ok, setSpread_23_13_ok, setSpread_23_14_ok, setSpread_23_15_ok, setSpread_23_16_ok, setSpread_23_17_ok, setSpread_23_18_ok, setSpread_23_19_ok, setSpread_23_20_ok, setSpread_23_21_ok, setSpread_23_22_ok, setSpread_23_23_ok, Bool.and_true]

theorem verifiedSpread_23 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup23 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_23
  simp only [setSpread_23_00, setSpread_23_01, setSpread_23_02, setSpread_23_03, setSpread_23_04, setSpread_23_05, setSpread_23_06, setSpread_23_07, setSpread_23_08, setSpread_23_09, setSpread_23_10, setSpread_23_11, setSpread_23_12, setSpread_23_13, setSpread_23_14, setSpread_23_15, setSpread_23_16, setSpread_23_17, setSpread_23_18, setSpread_23_19, setSpread_23_20, setSpread_23_21, setSpread_23_22, setSpread_23_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup23, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_23
