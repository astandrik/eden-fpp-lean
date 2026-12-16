import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_10_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 10 112 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 11 0 0x200000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 11 1 0x400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 11 112 0x400000000000000000))
private theorem setSpread_10_00_ok : setSpread_10_00 = true := by decide +kernel

private def setSpread_10_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 18 0 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 18 1 0x400000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 18 112 0x400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 105 0 0x7fd0000000000000000))
private theorem setSpread_10_01_ok : setSpread_10_01 = true := by decide +kernel

private def setSpread_10_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 105 2 0x18020000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 105 105 0x20000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 105 113 0x20000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 105 120 0x20000000000000000))
private theorem setSpread_10_02_ok : setSpread_10_02 = true := by decide +kernel

private def setSpread_10_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 112 0 0x1fd0000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 112 1 0x2000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 112 2 0x3c020000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 112 105 0x1c020000000000000000))
private theorem setSpread_10_03_ok : setSpread_10_03 = true := by decide +kernel

private def setSpread_10_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 112 112 0x1e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 112 113 0x20000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 112 120 0x20000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 0 0 0xffffffffbfffffffffc00000000000000000000))
private theorem setSpread_10_04_ok : setSpread_10_04 = true := by decide +kernel

private def setSpread_10_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 0 2 0x4000000000300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 0 3 0xc0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 0 10 0xc0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 0 105 0x40000000003f0000000000000000000))
private theorem setSpread_10_05_ok : setSpread_10_05 = true := by decide +kernel

private def setSpread_10_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 0 112 0x40000000003f8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 1 0 0x1fffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 1 2 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 1 105 0x8000000000000000000))
private theorem setSpread_10_06_ok : setSpread_10_06 = true := by decide +kernel

private def setSpread_10_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 2 0 0x1e000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 2 2 0x1c000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 2 105 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 2 112 0x6000000000000000000))
private theorem setSpread_10_07_ok : setSpread_10_07 = true := by decide +kernel

private def setSpread_10_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 3 0 0x13e0000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 3 1 0x2c00000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 3 112 0xc00000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 10 0 0x1e0000000000000000))
private theorem setSpread_10_08_ok : setSpread_10_08 = true := by decide +kernel

private def setSpread_10_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 10 1 0x2000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 10 2 0x1800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 10 105 0x1800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 10 112 0x1800000000000000000))
private theorem setSpread_10_09_ok : setSpread_10_09 = true := by decide +kernel

private def setSpread_10_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 11 0 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 11 1 0x400000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 11 112 0x400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 18 0 0x200000000000000000))
private theorem setSpread_10_10_ok : setSpread_10_10 = true := by decide +kernel

private def setSpread_10_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 18 1 0x400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 18 112 0x400000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 105 0 0x67fe000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 105 1 0x1800000000000000000))
private theorem setSpread_10_11_ok : setSpread_10_11 = true := by decide +kernel

private def setSpread_10_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 105 2 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 105 112 0x1800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 112 0 0x77fffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 112 1 0x8800000000000000000))
private theorem setSpread_10_12_ok : setSpread_10_12 = true := by decide +kernel

private def setSpread_10_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 112 2 0x30000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 86 112 112 0x800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 0 0 0xffffffff9fffffffff800000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 0 2 0x6000000000000000000000000000000))
private theorem setSpread_10_13_ok : setSpread_10_13 = true := by decide +kernel

private def setSpread_10_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 0 3 0x7c0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 0 10 0x600000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 0 11 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 0 18 0x100000000000000000000))
private theorem setSpread_10_14_ok : setSpread_10_14 = true := by decide +kernel

private def setSpread_10_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 0 105 0x60000000007e8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 0 112 0x60000000007e8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 1 3 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 1 10 0xc0000000000000000000))
private theorem setSpread_10_15_ok : setSpread_10_15 = true := by decide +kernel

private def setSpread_10_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 1 105 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 1 112 0x4000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 2 0 0xffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 2 3 0x10000000000000000000))
private theorem setSpread_10_16_ok : setSpread_10_16 = true := by decide +kernel

private def setSpread_10_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 2 10 0x30000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 2 105 0x4000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 2 112 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 3 0 0x23f0000000000000000))
private theorem setSpread_10_17_ok : setSpread_10_17 = true := by decide +kernel

private def setSpread_10_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 3 1 0x400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 3 2 0xd800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 3 105 0x1800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 3 112 0x1400000000000000000))
private theorem setSpread_10_18_ok : setSpread_10_18 = true := by decide +kernel

private def setSpread_10_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 3 113 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 3 120 0x800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 10 0 0x10000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 10 2 0xe000000000000000000))
private theorem setSpread_10_19_ok : setSpread_10_19 = true := by decide +kernel

private def setSpread_10_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 10 105 0x3000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 10 112 0x3000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 11 0 0x60000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 11 1 0x300000000000000000))
private theorem setSpread_10_20_ok : setSpread_10_20 = true := by decide +kernel

private def setSpread_10_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 11 2 0x1c00000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 11 105 0xc00000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 11 112 0x300000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 11 113 0xc00000000000000000))
private theorem setSpread_10_21_ok : setSpread_10_21 = true := by decide +kernel

private def setSpread_10_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 11 120 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 12 0 0x80000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 12 120 0x400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 15 0 0x80000000000000000))
private theorem setSpread_10_22_ok : setSpread_10_22 = true := by decide +kernel

private def setSpread_10_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 15 120 0x400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 18 0 0xe0000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 18 1 0x700000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 18 2 0x1800000000000000000))
private theorem setSpread_10_23_ok : setSpread_10_23 = true := by decide +kernel

private theorem joinSpread_10 : ((((setSpread_10_00 &&
    (setSpread_10_01 &&
    setSpread_10_02)) &&
    (setSpread_10_03 &&
    (setSpread_10_04 &&
    setSpread_10_05))) &&
    ((setSpread_10_06 &&
    (setSpread_10_07 &&
    setSpread_10_08)) &&
    (setSpread_10_09 &&
    (setSpread_10_10 &&
    setSpread_10_11)))) &&
    (((setSpread_10_12 &&
    (setSpread_10_13 &&
    setSpread_10_14)) &&
    (setSpread_10_15 &&
    (setSpread_10_16 &&
    setSpread_10_17))) &&
    ((setSpread_10_18 &&
    (setSpread_10_19 &&
    setSpread_10_20)) &&
    (setSpread_10_21 &&
    (setSpread_10_22 &&
    setSpread_10_23))))) = true := by
  simp only [setSpread_10_00_ok, setSpread_10_01_ok, setSpread_10_02_ok, setSpread_10_03_ok, setSpread_10_04_ok, setSpread_10_05_ok, setSpread_10_06_ok, setSpread_10_07_ok, setSpread_10_08_ok, setSpread_10_09_ok, setSpread_10_10_ok, setSpread_10_11_ok, setSpread_10_12_ok, setSpread_10_13_ok, setSpread_10_14_ok, setSpread_10_15_ok, setSpread_10_16_ok, setSpread_10_17_ok, setSpread_10_18_ok, setSpread_10_19_ok, setSpread_10_20_ok, setSpread_10_21_ok, setSpread_10_22_ok, setSpread_10_23_ok, Bool.and_true]

theorem verifiedSpread_10 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup10 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_10
  simp only [setSpread_10_00, setSpread_10_01, setSpread_10_02, setSpread_10_03, setSpread_10_04, setSpread_10_05, setSpread_10_06, setSpread_10_07, setSpread_10_08, setSpread_10_09, setSpread_10_10, setSpread_10_11, setSpread_10_12, setSpread_10_13, setSpread_10_14, setSpread_10_15, setSpread_10_16, setSpread_10_17, setSpread_10_18, setSpread_10_19, setSpread_10_20, setSpread_10_21, setSpread_10_22, setSpread_10_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup10, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_10
