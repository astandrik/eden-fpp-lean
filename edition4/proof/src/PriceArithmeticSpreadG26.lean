import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_26_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 67 69 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 67 105 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 86 69 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 86 105 0x40000000000000000000))
private theorem setSpread_26_00_ok : setSpread_26_00 = true := by decide +kernel

private def setSpread_26_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 105 0 0x1ffe001400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 105 2 0x2800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 105 3 0xffc000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 105 10 0x100c000000000000000000))
private theorem setSpread_26_01_ok : setSpread_26_01 = true := by decide +kernel

private def setSpread_26_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 105 11 0xff0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 105 18 0x810000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 105 19 0x7e0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 105 26 0x420000000000000000000))
private theorem setSpread_26_02_ok : setSpread_26_02 = true := by decide +kernel

private def setSpread_26_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 105 27 0xc0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 105 28 0x300000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 105 31 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 105 66 0x40000000000000000000))
private theorem setSpread_26_03_ok : setSpread_26_03 = true := by decide +kernel

private def setSpread_26_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 105 67 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 105 68 0x180000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 105 69 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 105 86 0x380000000000000000000))
private theorem setSpread_26_04_ok : setSpread_26_04 = true := by decide +kernel

private def setSpread_26_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 105 105 0x3fe800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 105 112 0x1e7e800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 105 113 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 105 120 0x180000000000000000000))
private theorem setSpread_26_05_ok : setSpread_26_05 = true := by decide +kernel

private def setSpread_26_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 112 0 0x1ffe000400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 112 2 0x800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 112 3 0xfff000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 112 10 0x1007000000000000000000))
private theorem setSpread_26_06_ok : setSpread_26_06 = true := by decide +kernel

private def setSpread_26_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 112 11 0xff8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 112 18 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 112 19 0xfe0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 112 26 0x800000000000000000000))
private theorem setSpread_26_07_ok : setSpread_26_07 = true := by decide +kernel

private def setSpread_26_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 112 27 0x460000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 112 28 0x380000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 112 31 0x280000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 112 32 0x100000000000000000000))
private theorem setSpread_26_08_ok : setSpread_26_08 = true := by decide +kernel

private def setSpread_26_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 112 49 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 112 66 0x420000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 112 67 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 112 68 0x380000000000000000000))
private theorem setSpread_26_09_ok : setSpread_26_09 = true := by decide +kernel

private def setSpread_26_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 112 69 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 112 86 0xc0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 112 87 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 112 88 0x300000000000000000000))
private theorem setSpread_26_10_ok : setSpread_26_10 = true := by decide +kernel

private def setSpread_26_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 112 105 0x3ff800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 112 112 0x1e7f800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 112 113 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 112 120 0x180000000000000000000))
private theorem setSpread_26_11_ok : setSpread_26_11 = true := by decide +kernel

private def setSpread_26_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 0 0 0xffffffffffffffff000003fffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 0 105 0x1800000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 2 0 0xc0000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 2 1 0x400000000000000000))
private theorem setSpread_26_12_ok : setSpread_26_12 = true := by decide +kernel

private def setSpread_26_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 2 3 0x1800000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 2 68 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 2 105 0x58c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 2 112 0x1000400000000000000000))
private theorem setSpread_26_13_ok : setSpread_26_13 = true := by decide +kernel

private def setSpread_26_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 2 113 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 3 0 0x3e000000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 3 2 0x3800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 3 3 0x7fc000000000000000000))
private theorem setSpread_26_14_ok : setSpread_26_14 = true := by decide +kernel

private def setSpread_26_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 3 10 0x100c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 3 11 0xff0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 3 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 3 19 0xfe0000000000000000000))
private theorem setSpread_26_15_ok : setSpread_26_15 = true := by decide +kernel

private def setSpread_26_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 3 26 0x800000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 3 27 0x460000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 3 28 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 3 31 0x380000000000000000000))
private theorem setSpread_26_16_ok : setSpread_26_16 = true := by decide +kernel

private def setSpread_26_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 3 66 0x460000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 3 67 0x200000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 3 68 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 3 69 0x180000000000000000000))
private theorem setSpread_26_17_ok : setSpread_26_17 = true := by decide +kernel

private def setSpread_26_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 3 86 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 3 105 0x273800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 3 112 0xe7f800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 3 113 0x80000000000000000000))
private theorem setSpread_26_18_ok : setSpread_26_18 = true := by decide +kernel

private def setSpread_26_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 3 120 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 10 0 0x38000000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 10 2 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 10 3 0x73f000000000000000000))
private theorem setSpread_26_19_ok : setSpread_26_19 = true := by decide +kernel

private def setSpread_26_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 10 11 0x182c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 10 19 0x1040000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 10 28 0x480000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 10 68 0x280000000000000000000))
private theorem setSpread_26_20_ok : setSpread_26_20 = true := by decide +kernel

private def setSpread_26_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 10 87 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 10 105 0x233800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 10 112 0x808000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 10 113 0x4c0000000000000000000))
private theorem setSpread_26_21_ok : setSpread_26_21 = true := by decide +kernel

private def setSpread_26_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 10 120 0x440000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 11 0 0x6000000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 11 3 0xc0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 11 10 0x3000000000000000000))
private theorem setSpread_26_22_ok : setSpread_26_22 = true := by decide +kernel

private def setSpread_26_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 11 11 0x7d0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 11 18 0xc000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 11 19 0xfb0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 11 26 0x1010000000000000000000))
private theorem setSpread_26_23_ok : setSpread_26_23 = true := by decide +kernel

private theorem joinSpread_26 : ((((setSpread_26_00 &&
    (setSpread_26_01 &&
    setSpread_26_02)) &&
    (setSpread_26_03 &&
    (setSpread_26_04 &&
    setSpread_26_05))) &&
    ((setSpread_26_06 &&
    (setSpread_26_07 &&
    setSpread_26_08)) &&
    (setSpread_26_09 &&
    (setSpread_26_10 &&
    setSpread_26_11)))) &&
    (((setSpread_26_12 &&
    (setSpread_26_13 &&
    setSpread_26_14)) &&
    (setSpread_26_15 &&
    (setSpread_26_16 &&
    setSpread_26_17))) &&
    ((setSpread_26_18 &&
    (setSpread_26_19 &&
    setSpread_26_20)) &&
    (setSpread_26_21 &&
    (setSpread_26_22 &&
    setSpread_26_23))))) = true := by
  simp only [setSpread_26_00_ok, setSpread_26_01_ok, setSpread_26_02_ok, setSpread_26_03_ok, setSpread_26_04_ok, setSpread_26_05_ok, setSpread_26_06_ok, setSpread_26_07_ok, setSpread_26_08_ok, setSpread_26_09_ok, setSpread_26_10_ok, setSpread_26_11_ok, setSpread_26_12_ok, setSpread_26_13_ok, setSpread_26_14_ok, setSpread_26_15_ok, setSpread_26_16_ok, setSpread_26_17_ok, setSpread_26_18_ok, setSpread_26_19_ok, setSpread_26_20_ok, setSpread_26_21_ok, setSpread_26_22_ok, setSpread_26_23_ok, Bool.and_true]

theorem verifiedSpread_26 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup26 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_26
  simp only [setSpread_26_00, setSpread_26_01, setSpread_26_02, setSpread_26_03, setSpread_26_04, setSpread_26_05, setSpread_26_06, setSpread_26_07, setSpread_26_08, setSpread_26_09, setSpread_26_10, setSpread_26_11, setSpread_26_12, setSpread_26_13, setSpread_26_14, setSpread_26_15, setSpread_26_16, setSpread_26_17, setSpread_26_18, setSpread_26_19, setSpread_26_20, setSpread_26_21, setSpread_26_22, setSpread_26_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup26, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_26
