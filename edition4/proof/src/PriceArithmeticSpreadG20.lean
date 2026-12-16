import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_20_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 11 26 0x1c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 11 27 0xc60000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 11 28 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 11 31 0x380000000000000000000))
private theorem setSpread_20_00_ok : setSpread_20_00 = true := by decide +kernel

private def setSpread_20_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 11 66 0xc40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 11 67 0x2a0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 11 68 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 11 69 0x100000000000000000000))
private theorem setSpread_20_01_ok : setSpread_20_01 = true := by decide +kernel

private def setSpread_20_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 11 86 0x3a0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 11 105 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 11 112 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 11 120 0x80000000000000000000))
private theorem setSpread_20_02_ok : setSpread_20_02 = true := by decide +kernel

private def setSpread_20_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 11 121 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 11 128 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 18 0 0x2000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 18 3 0x80000000000000000000))
private theorem setSpread_20_03_ok : setSpread_20_03 = true := by decide +kernel

private def setSpread_20_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 18 11 0x140000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 18 18 0x1000000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 18 19 0x390000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 18 27 0xc04000000000000000000))
private theorem setSpread_20_04_ok : setSpread_20_04 = true := by decide +kernel

private def setSpread_20_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 18 28 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 18 32 0x300000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 18 49 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 18 66 0x804000000000000000000))
private theorem setSpread_20_05_ok : setSpread_20_05 = true := by decide +kernel

private def setSpread_20_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 18 67 0x600000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 18 68 0x180000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 18 69 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 18 86 0x400000000000000000000))
private theorem setSpread_20_06_ok : setSpread_20_06 = true := by decide +kernel

private def setSpread_20_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 18 87 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 18 88 0x380000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 19 3 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 19 11 0x80000000000000000000))
private theorem setSpread_20_07_ok : setSpread_20_07 = true := by decide +kernel

private def setSpread_20_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 19 27 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 19 28 0x120000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 19 31 0xc0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 19 32 0x20000000000000000000))
private theorem setSpread_20_08_ok : setSpread_20_08 = true := by decide +kernel

private def setSpread_20_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 19 49 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 19 66 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 19 67 0x60000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 19 69 0x80000000000000000000))
private theorem setSpread_20_09_ok : setSpread_20_09 = true := by decide +kernel

private def setSpread_20_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 19 86 0x60000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 19 105 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 19 112 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 19 120 0x80000000000000000000))
private theorem setSpread_20_10_ok : setSpread_20_10 = true := by decide +kernel

private def setSpread_20_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 19 121 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 19 128 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 26 11 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 26 28 0x128000000000000000000))
private theorem setSpread_20_11_ok : setSpread_20_11 = true := by decide +kernel

private def setSpread_20_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 26 31 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 26 68 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 26 69 0xc0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 26 86 0x18000000000000000000))
private theorem setSpread_20_12_ok : setSpread_20_12 = true := by decide +kernel

private def setSpread_20_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 26 87 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 26 113 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 26 120 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 26 121 0x100000000000000000000))
private theorem setSpread_20_13_ok : setSpread_20_13 = true := by decide +kernel

private def setSpread_20_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 26 128 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 27 3 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 27 28 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 27 31 0xc0000000000000000000))
private theorem setSpread_20_14_ok : setSpread_20_14 = true := by decide +kernel

private def setSpread_20_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 27 88 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 27 105 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 27 120 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 28 31 0x30000000000000000000))
private theorem setSpread_20_15_ok : setSpread_20_15 = true := by decide +kernel

private def setSpread_20_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 28 67 0x38000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 28 86 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 31 32 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 31 49 0x30000000000000000000))
private theorem setSpread_20_16_ok : setSpread_20_16 = true := by decide +kernel

private def setSpread_20_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 31 67 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 31 68 0x28000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 31 69 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 31 87 0x20000000000000000000))
private theorem setSpread_20_17_ok : setSpread_20_17 = true := by decide +kernel

private def setSpread_20_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 32 33 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 32 34 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 32 70 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 32 71 0x20000000000000000000))
private theorem setSpread_20_18_ok : setSpread_20_18 = true := by decide +kernel

private def setSpread_20_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 32 89 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 32 90 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 49 32 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 49 69 0x20000000000000000000))
private theorem setSpread_20_19_ok : setSpread_20_19 = true := by decide +kernel

private def setSpread_20_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 49 88 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 66 3 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 66 28 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 66 31 0x80000000000000000000))
private theorem setSpread_20_20_ok : setSpread_20_20 = true := by decide +kernel

private def setSpread_20_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 66 32 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 66 49 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 66 105 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 66 121 0x80000000000000000000))
private theorem setSpread_20_21_ok : setSpread_20_21 = true := by decide +kernel

private def setSpread_20_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 66 128 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 67 49 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 67 68 0x28000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 67 69 0x8000000000000000000))
private theorem setSpread_20_22_ok : setSpread_20_22 = true := by decide +kernel

private def setSpread_20_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 67 87 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 67 88 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 68 32 0x30000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 68 49 0x20000000000000000000))
private theorem setSpread_20_23_ok : setSpread_20_23 = true := by decide +kernel

private theorem joinSpread_20 : ((((setSpread_20_00 &&
    (setSpread_20_01 &&
    setSpread_20_02)) &&
    (setSpread_20_03 &&
    (setSpread_20_04 &&
    setSpread_20_05))) &&
    ((setSpread_20_06 &&
    (setSpread_20_07 &&
    setSpread_20_08)) &&
    (setSpread_20_09 &&
    (setSpread_20_10 &&
    setSpread_20_11)))) &&
    (((setSpread_20_12 &&
    (setSpread_20_13 &&
    setSpread_20_14)) &&
    (setSpread_20_15 &&
    (setSpread_20_16 &&
    setSpread_20_17))) &&
    ((setSpread_20_18 &&
    (setSpread_20_19 &&
    setSpread_20_20)) &&
    (setSpread_20_21 &&
    (setSpread_20_22 &&
    setSpread_20_23))))) = true := by
  simp only [setSpread_20_00_ok, setSpread_20_01_ok, setSpread_20_02_ok, setSpread_20_03_ok, setSpread_20_04_ok, setSpread_20_05_ok, setSpread_20_06_ok, setSpread_20_07_ok, setSpread_20_08_ok, setSpread_20_09_ok, setSpread_20_10_ok, setSpread_20_11_ok, setSpread_20_12_ok, setSpread_20_13_ok, setSpread_20_14_ok, setSpread_20_15_ok, setSpread_20_16_ok, setSpread_20_17_ok, setSpread_20_18_ok, setSpread_20_19_ok, setSpread_20_20_ok, setSpread_20_21_ok, setSpread_20_22_ok, setSpread_20_23_ok, Bool.and_true]

theorem verifiedSpread_20 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup20 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_20
  simp only [setSpread_20_00, setSpread_20_01, setSpread_20_02, setSpread_20_03, setSpread_20_04, setSpread_20_05, setSpread_20_06, setSpread_20_07, setSpread_20_08, setSpread_20_09, setSpread_20_10, setSpread_20_11, setSpread_20_12, setSpread_20_13, setSpread_20_14, setSpread_20_15, setSpread_20_16, setSpread_20_17, setSpread_20_18, setSpread_20_19, setSpread_20_20, setSpread_20_21, setSpread_20_22, setSpread_20_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup20, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_20
