import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_22_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 113 51 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 113 69 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 113 90 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 120 32 0x10000000000000000000))
private theorem setSpread_22_00_ok : setSpread_22_00 = true := by decide +kernel

private def setSpread_22_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 120 33 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 120 70 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 120 71 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 121 34 0x20000000000000000000))
private theorem setSpread_22_01_ok : setSpread_22_01 = true := by decide +kernel

private def setSpread_22_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 121 52 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 121 53 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 121 90 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 128 34 0x20000000000000000000))
private theorem setSpread_22_02_ok : setSpread_22_02 = true := by decide +kernel

private def setSpread_22_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 128 52 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 128 54 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 128 55 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 128 90 0x20000000000000000000))
private theorem setSpread_22_03_ok : setSpread_22_03 = true := by decide +kernel

private def setSpread_22_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 0 0 0xfffffffffffffc00000000fffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 0 3 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 0 105 0x1c0c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 0 112 0x1000300000000000000000))
private theorem setSpread_22_04_ok : setSpread_22_04 = true := by decide +kernel

private def setSpread_22_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 0 113 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 1 0 0x20000000000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 1 1 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 1 2 0x200000000000000000))
private theorem setSpread_22_05_ok : setSpread_22_05 = true := by decide +kernel

private def setSpread_22_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 1 3 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 1 105 0x2200000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 2 0 0x1e000000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 2 2 0x400000000000000000))
private theorem setSpread_22_06_ok : setSpread_22_06 = true := by decide +kernel

private def setSpread_22_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 2 3 0x1907000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 2 11 0x28000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 2 19 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 2 28 0x80000000000000000000))
private theorem setSpread_22_07_ok : setSpread_22_07 = true := by decide +kernel

private def setSpread_22_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 2 105 0x3b1c00000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 2 112 0x9c00000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 2 113 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 0 0x1ffe000000000000000000000))
private theorem setSpread_22_08_ok : setSpread_22_08 = true := by decide +kernel

private def setSpread_22_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 2 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 3 0x6e0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 10 0x3000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 11 0x1fd4000000000000000000))
private theorem setSpread_22_09_ok : setSpread_22_09 = true := by decide +kernel

private def setSpread_22_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 18 0x100c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 19 0xfb0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 26 0x800000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 27 0x410000000000000000000))
private theorem setSpread_22_10_ok : setSpread_22_10 = true := by decide +kernel

private def setSpread_22_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 28 0x260000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 29 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 30 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 31 0x40000000000000000000))
private theorem setSpread_22_11_ok : setSpread_22_11 = true := by decide +kernel

private def setSpread_22_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 32 0x3a0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 49 0x3a0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 66 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 67 0x640000000000000000000))
private theorem setSpread_22_12_ok : setSpread_22_12 = true := by decide +kernel

private def setSpread_22_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 68 0x1a0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 69 0x1a0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 86 0x4a0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 87 0x340000000000000000000))
private theorem setSpread_22_13_ok : setSpread_22_13 = true := by decide +kernel

private def setSpread_22_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 88 0x340000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 105 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 112 0xe76000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 120 0x80000000000000000000))
private theorem setSpread_22_14_ok : setSpread_22_14 = true := by decide +kernel

private def setSpread_22_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 121 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 3 128 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 10 0 0x1ffc000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 10 2 0x800000000000000000))
private theorem setSpread_22_15_ok : setSpread_22_15 = true := by decide +kernel

private def setSpread_22_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 10 3 0x620000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 10 10 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 10 11 0x1e16000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 10 18 0x2000000000000000000))
private theorem setSpread_22_16_ok : setSpread_22_16 = true := by decide +kernel

private def setSpread_22_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 10 19 0x1c3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 10 28 0x440000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 10 68 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 10 87 0x180000000000000000000))
private theorem setSpread_22_17_ok : setSpread_22_17 = true := by decide +kernel

private def setSpread_22_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 10 112 0x836000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 10 113 0x400000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 10 120 0x400000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 11 0 0x2000000000000000000000))
private theorem setSpread_22_18_ok : setSpread_22_18 = true := by decide +kernel

private def setSpread_22_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 11 3 0xc0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 11 11 0x1c0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 11 19 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 11 26 0x100c000000000000000000))
private theorem setSpread_22_19_ok : setSpread_22_19 = true := by decide +kernel

private def setSpread_22_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 11 27 0x810000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 11 28 0x220000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 11 29 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 11 30 0x100000000000000000000))
private theorem setSpread_22_20_ok : setSpread_22_20 = true := by decide +kernel

private def setSpread_22_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 11 31 0x5c0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 11 32 0x220000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 11 49 0x220000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 11 66 0x810000000000000000000))
private theorem setSpread_22_21_ok : setSpread_22_21 = true := by decide +kernel

private def setSpread_22_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 11 67 0x640000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 11 68 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 11 69 0x1a0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 11 86 0x620000000000000000000))
private theorem setSpread_22_22_ok : setSpread_22_22 = true := by decide +kernel

private def setSpread_22_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 11 87 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 11 88 0x1c0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 11 105 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 11 112 0x240000000000000000000))
private theorem setSpread_22_23_ok : setSpread_22_23 = true := by decide +kernel

private theorem joinSpread_22 : ((((setSpread_22_00 &&
    (setSpread_22_01 &&
    setSpread_22_02)) &&
    (setSpread_22_03 &&
    (setSpread_22_04 &&
    setSpread_22_05))) &&
    ((setSpread_22_06 &&
    (setSpread_22_07 &&
    setSpread_22_08)) &&
    (setSpread_22_09 &&
    (setSpread_22_10 &&
    setSpread_22_11)))) &&
    (((setSpread_22_12 &&
    (setSpread_22_13 &&
    setSpread_22_14)) &&
    (setSpread_22_15 &&
    (setSpread_22_16 &&
    setSpread_22_17))) &&
    ((setSpread_22_18 &&
    (setSpread_22_19 &&
    setSpread_22_20)) &&
    (setSpread_22_21 &&
    (setSpread_22_22 &&
    setSpread_22_23))))) = true := by
  simp only [setSpread_22_00_ok, setSpread_22_01_ok, setSpread_22_02_ok, setSpread_22_03_ok, setSpread_22_04_ok, setSpread_22_05_ok, setSpread_22_06_ok, setSpread_22_07_ok, setSpread_22_08_ok, setSpread_22_09_ok, setSpread_22_10_ok, setSpread_22_11_ok, setSpread_22_12_ok, setSpread_22_13_ok, setSpread_22_14_ok, setSpread_22_15_ok, setSpread_22_16_ok, setSpread_22_17_ok, setSpread_22_18_ok, setSpread_22_19_ok, setSpread_22_20_ok, setSpread_22_21_ok, setSpread_22_22_ok, setSpread_22_23_ok, Bool.and_true]

theorem verifiedSpread_22 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup22 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_22
  simp only [setSpread_22_00, setSpread_22_01, setSpread_22_02, setSpread_22_03, setSpread_22_04, setSpread_22_05, setSpread_22_06, setSpread_22_07, setSpread_22_08, setSpread_22_09, setSpread_22_10, setSpread_22_11, setSpread_22_12, setSpread_22_13, setSpread_22_14, setSpread_22_15, setSpread_22_16, setSpread_22_17, setSpread_22_18, setSpread_22_19, setSpread_22_20, setSpread_22_21, setSpread_22_22, setSpread_22_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup22, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_22
