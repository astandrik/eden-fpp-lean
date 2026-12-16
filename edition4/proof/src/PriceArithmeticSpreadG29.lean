import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_29_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 18 0 0x4000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 18 3 0x4a0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 18 11 0xf76000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 18 12 0x80000000000000000000))
private theorem setSpread_29_00_ok : setSpread_29_00 = true := by decide +kernel

private def setSpread_29_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 18 15 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 18 18 0x2000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 18 19 0x1c5c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 18 26 0x4000000000000000000))
private theorem setSpread_29_01_ok : setSpread_29_01 = true := by decide +kernel

private def setSpread_29_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 18 28 0xce0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 18 31 0x800000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 18 32 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 18 66 0x10000000000000000000))
private theorem setSpread_29_02_ok : setSpread_29_02 = true := by decide +kernel

private def setSpread_29_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 18 67 0x800000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 18 68 0x200000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 18 86 0x800000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 18 87 0x580000000000000000000))
private theorem setSpread_29_03_ok : setSpread_29_03 = true := by decide +kernel

private def setSpread_29_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 18 88 0x480000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 18 105 0x2040000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 18 112 0x200e800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 18 113 0x640000000000000000000))
private theorem setSpread_29_04_ok : setSpread_29_04 = true := by decide +kernel

private def setSpread_29_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 18 120 0x640000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 18 121 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 18 128 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 19 2 0x2000000000000000000000))
private theorem setSpread_29_05_ok : setSpread_29_05 = true := by decide +kernel

private def setSpread_29_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 19 3 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 19 19 0x3a0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 19 26 0x1008000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 19 27 0x10000000000000000000))
private theorem setSpread_29_06_ok : setSpread_29_06 = true := by decide +kernel

private def setSpread_29_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 19 28 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 19 31 0x4e0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 19 32 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 19 49 0x300000000000000000000))
private theorem setSpread_29_07_ok : setSpread_29_07 = true := by decide +kernel

private def setSpread_29_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 19 67 0x460000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 19 69 0x380000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 19 86 0x60000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 19 88 0x300000000000000000000))
private theorem setSpread_29_08_ok : setSpread_29_08 = true := by decide +kernel

private def setSpread_29_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 19 112 0x30000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 19 120 0x80000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 26 4 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 26 7 0x40000000000000000000))
private theorem setSpread_29_09_ok : setSpread_29_09 = true := by decide +kernel

private def setSpread_29_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 26 19 0x2a0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 26 20 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 26 23 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 26 27 0x1018000000000000000000))
private theorem setSpread_29_10_ok : setSpread_29_10 = true := by decide +kernel

private def setSpread_29_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 26 31 0x440000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 26 32 0xa0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 26 33 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 26 34 0x100000000000000000000))
private theorem setSpread_29_11_ok : setSpread_29_11 = true := by decide +kernel

private def setSpread_29_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 26 49 0xa0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 26 50 0x300000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 26 51 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 26 66 0x1008000000000000000000))
private theorem setSpread_29_12_ok : setSpread_29_12 = true := by decide +kernel

private def setSpread_29_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 26 67 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 26 69 0x200000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 26 70 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 26 71 0x100000000000000000000))
private theorem setSpread_29_13_ok : setSpread_29_13 = true := by decide +kernel

private def setSpread_29_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 26 86 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 26 87 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 26 88 0x340000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 26 112 0x30000000000000000000))
private theorem setSpread_29_14_ok : setSpread_29_14 = true := by decide +kernel

private def setSpread_29_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 26 120 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 27 2 0x2000000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 27 28 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 27 67 0x440000000000000000000))
private theorem setSpread_29_15_ok : setSpread_29_15 = true := by decide +kernel

private def setSpread_29_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 27 69 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 66 2 0x2000000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 66 28 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 66 67 0x440000000000000000000))
private theorem setSpread_29_16_ok : setSpread_29_16 = true := by decide +kernel

private def setSpread_29_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 66 69 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 105 0 0xe000000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 105 2 0x7800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 105 3 0xff8000000000000000000))
private theorem setSpread_29_17_ok : setSpread_29_17 = true := by decide +kernel

private def setSpread_29_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 105 10 0x1008000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 105 11 0xff0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 105 18 0x810000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 105 19 0x7e0000000000000000000))
private theorem setSpread_29_18_ok : setSpread_29_18 = true := by decide +kernel

private def setSpread_29_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 105 26 0x460000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 105 27 0x180000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 105 28 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 105 31 0x200000000000000000000))
private theorem setSpread_29_19_ok : setSpread_29_19 = true := by decide +kernel

private def setSpread_29_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 105 66 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 105 67 0x200000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 105 86 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 105 105 0x7ff000000000000000000))
private theorem setSpread_29_20_ok : setSpread_29_20 = true := by decide +kernel

private def setSpread_29_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 105 112 0xfff800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 112 0 0xe000000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 112 2 0x3800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 112 3 0xffc000000000000000000))
private theorem setSpread_29_21_ok : setSpread_29_21 = true := by decide +kernel

private def setSpread_29_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 112 10 0x100c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 112 11 0xff0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 112 18 0x810000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 112 19 0x7e0000000000000000000))
private theorem setSpread_29_22_ok : setSpread_29_22 = true := by decide +kernel

private def setSpread_29_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 112 26 0x420000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 112 27 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 112 28 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 112 31 0x380000000000000000000))
private theorem setSpread_29_23_ok : setSpread_29_23 = true := by decide +kernel

private theorem joinSpread_29 : ((((setSpread_29_00 &&
    (setSpread_29_01 &&
    setSpread_29_02)) &&
    (setSpread_29_03 &&
    (setSpread_29_04 &&
    setSpread_29_05))) &&
    ((setSpread_29_06 &&
    (setSpread_29_07 &&
    setSpread_29_08)) &&
    (setSpread_29_09 &&
    (setSpread_29_10 &&
    setSpread_29_11)))) &&
    (((setSpread_29_12 &&
    (setSpread_29_13 &&
    setSpread_29_14)) &&
    (setSpread_29_15 &&
    (setSpread_29_16 &&
    setSpread_29_17))) &&
    ((setSpread_29_18 &&
    (setSpread_29_19 &&
    setSpread_29_20)) &&
    (setSpread_29_21 &&
    (setSpread_29_22 &&
    setSpread_29_23))))) = true := by
  simp only [setSpread_29_00_ok, setSpread_29_01_ok, setSpread_29_02_ok, setSpread_29_03_ok, setSpread_29_04_ok, setSpread_29_05_ok, setSpread_29_06_ok, setSpread_29_07_ok, setSpread_29_08_ok, setSpread_29_09_ok, setSpread_29_10_ok, setSpread_29_11_ok, setSpread_29_12_ok, setSpread_29_13_ok, setSpread_29_14_ok, setSpread_29_15_ok, setSpread_29_16_ok, setSpread_29_17_ok, setSpread_29_18_ok, setSpread_29_19_ok, setSpread_29_20_ok, setSpread_29_21_ok, setSpread_29_22_ok, setSpread_29_23_ok, Bool.and_true]

theorem verifiedSpread_29 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup29 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_29
  simp only [setSpread_29_00, setSpread_29_01, setSpread_29_02, setSpread_29_03, setSpread_29_04, setSpread_29_05, setSpread_29_06, setSpread_29_07, setSpread_29_08, setSpread_29_09, setSpread_29_10, setSpread_29_11, setSpread_29_12, setSpread_29_13, setSpread_29_14, setSpread_29_15, setSpread_29_16, setSpread_29_17, setSpread_29_18, setSpread_29_19, setSpread_29_20, setSpread_29_21, setSpread_29_22, setSpread_29_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup29, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_29
