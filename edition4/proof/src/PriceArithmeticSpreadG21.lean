import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_21_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 68 67 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 68 69 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 68 88 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 69 33 0x30000000000000000000))
private theorem setSpread_21_00_ok : setSpread_21_00 = true := by decide +kernel

private def setSpread_21_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 69 34 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 69 50 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 69 68 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 69 69 0x10000000000000000000))
private theorem setSpread_21_01_ok : setSpread_21_01 = true := by decide +kernel

private def setSpread_21_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 69 89 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 70 34 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 70 51 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 70 70 0x20000000000000000000))
private theorem setSpread_21_02_ok : setSpread_21_02 = true := by decide +kernel

private def setSpread_21_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 70 71 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 70 90 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 71 34 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 71 52 0x20000000000000000000))
private theorem setSpread_21_03_ok : setSpread_21_03 = true := by decide +kernel

private def setSpread_21_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 71 53 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 71 70 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 71 71 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 71 91 0x20000000000000000000))
private theorem setSpread_21_04_ok : setSpread_21_04 = true := by decide +kernel

private def setSpread_21_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 71 92 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 86 32 0x30000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 86 49 0x30000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 86 67 0x18000000000000000000))
private theorem setSpread_21_05_ok : setSpread_21_05 = true := by decide +kernel

private def setSpread_21_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 86 68 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 86 69 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 86 87 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 86 88 0x60000000000000000000))
private theorem setSpread_21_06_ok : setSpread_21_06 = true := by decide +kernel

private def setSpread_21_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 0 0x3ffffe000080000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 1 0x700000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 2 0x1800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 3 0x1fe4000000000000000000))
private theorem setSpread_21_07_ok : setSpread_21_07 = true := by decide +kernel

private def setSpread_21_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 10 0x2000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 11 0x1ffc000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 18 0x100c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 19 0xff0000000000000000000))
private theorem setSpread_21_08_ok : setSpread_21_08 = true := by decide +kernel

private def setSpread_21_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 26 0x800000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 27 0x410000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 28 0x2e0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 29 0x100000000000000000000))
private theorem setSpread_21_09_ok : setSpread_21_09 = true := by decide +kernel

private def setSpread_21_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 30 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 31 0x140000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 32 0x2a0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 49 0x2a0000000000000000000))
private theorem setSpread_21_10_ok : setSpread_21_10 = true := by decide +kernel

private def setSpread_21_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 66 0x410000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 67 0x240000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 68 0x1a0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 69 0x1a0000000000000000000))
private theorem setSpread_21_11_ok : setSpread_21_11 = true := by decide +kernel

private def setSpread_21_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 86 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 87 0x60000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 88 0x60000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 105 0x12e0000000000000000000))
private theorem setSpread_21_12_ok : setSpread_21_12 = true := by decide +kernel

private def setSpread_21_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 112 0xe7f300000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 113 0x180000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 121 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 105 128 0x180000000000000000000))
private theorem setSpread_21_13_ok : setSpread_21_13 = true := by decide +kernel

private def setSpread_21_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 0 0x3ffffe000080000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 1 0x600000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 2 0x900000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 3 0x1fa7000000000000000000))
private theorem setSpread_21_14_ok : setSpread_21_14 = true := by decide +kernel

private def setSpread_21_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 4 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 7 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 10 0x3000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 11 0x1f7c000000000000000000))
private theorem setSpread_21_15_ok : setSpread_21_15 = true := by decide +kernel

private def setSpread_21_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 12 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 15 0x80000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 18 0x1000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 19 0xffc000000000000000000))
private theorem setSpread_21_16_ok : setSpread_21_16 = true := by decide +kernel

private def setSpread_21_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 27 0xc0c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 28 0x2f0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 29 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 30 0x100000000000000000000))
private theorem setSpread_21_17_ok : setSpread_21_17 = true := by decide +kernel

private def setSpread_21_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 32 0x3c0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 49 0x3d0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 50 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 66 0x804000000000000000000))
private theorem setSpread_21_18_ok : setSpread_21_18 = true := by decide +kernel

private def setSpread_21_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 67 0x458000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 68 0x3a0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 69 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 70 0x80000000000000000000))
private theorem setSpread_21_19_ok : setSpread_21_19 = true := by decide +kernel

private def setSpread_21_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 71 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 86 0x418000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 87 0x3e0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 88 0x380000000000000000000))
private theorem setSpread_21_20_ok : setSpread_21_20 = true := by decide +kernel

private def setSpread_21_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 89 0x60000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 90 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 105 0x12a1100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 107 0x40000000000000000000))
private theorem setSpread_21_21_ok : setSpread_21_21 = true := by decide +kernel

private def setSpread_21_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 108 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 109 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 112 0xa3fb00000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 113 0x5c0000000000000000000))
private theorem setSpread_21_22_ok : setSpread_21_22 = true := by decide +kernel

private def setSpread_21_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 120 0x440000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 121 0x180000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 112 128 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 113 32 0x30000000000000000000))
private theorem setSpread_21_23_ok : setSpread_21_23 = true := by decide +kernel

private theorem joinSpread_21 : ((((setSpread_21_00 &&
    (setSpread_21_01 &&
    setSpread_21_02)) &&
    (setSpread_21_03 &&
    (setSpread_21_04 &&
    setSpread_21_05))) &&
    ((setSpread_21_06 &&
    (setSpread_21_07 &&
    setSpread_21_08)) &&
    (setSpread_21_09 &&
    (setSpread_21_10 &&
    setSpread_21_11)))) &&
    (((setSpread_21_12 &&
    (setSpread_21_13 &&
    setSpread_21_14)) &&
    (setSpread_21_15 &&
    (setSpread_21_16 &&
    setSpread_21_17))) &&
    ((setSpread_21_18 &&
    (setSpread_21_19 &&
    setSpread_21_20)) &&
    (setSpread_21_21 &&
    (setSpread_21_22 &&
    setSpread_21_23))))) = true := by
  simp only [setSpread_21_00_ok, setSpread_21_01_ok, setSpread_21_02_ok, setSpread_21_03_ok, setSpread_21_04_ok, setSpread_21_05_ok, setSpread_21_06_ok, setSpread_21_07_ok, setSpread_21_08_ok, setSpread_21_09_ok, setSpread_21_10_ok, setSpread_21_11_ok, setSpread_21_12_ok, setSpread_21_13_ok, setSpread_21_14_ok, setSpread_21_15_ok, setSpread_21_16_ok, setSpread_21_17_ok, setSpread_21_18_ok, setSpread_21_19_ok, setSpread_21_20_ok, setSpread_21_21_ok, setSpread_21_22_ok, setSpread_21_23_ok, Bool.and_true]

theorem verifiedSpread_21 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup21 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_21
  simp only [setSpread_21_00, setSpread_21_01, setSpread_21_02, setSpread_21_03, setSpread_21_04, setSpread_21_05, setSpread_21_06, setSpread_21_07, setSpread_21_08, setSpread_21_09, setSpread_21_10, setSpread_21_11, setSpread_21_12, setSpread_21_13, setSpread_21_14, setSpread_21_15, setSpread_21_16, setSpread_21_17, setSpread_21_18, setSpread_21_19, setSpread_21_20, setSpread_21_21, setSpread_21_22, setSpread_21_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup21, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_21
