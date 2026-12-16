import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_28_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 105 26 0x400000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 105 27 0x60000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 105 28 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 105 31 0x380000000000000000000))
private theorem setSpread_28_00_ok : setSpread_28_00 = true := by decide +kernel

private def setSpread_28_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 105 66 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 105 67 0x240000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 105 68 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 105 69 0x180000000000000000000))
private theorem setSpread_28_01_ok : setSpread_28_01 = true := by decide +kernel

private def setSpread_28_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 105 86 0x3c0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 105 105 0x7ff000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 105 112 0x1eff800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 105 113 0x100000000000000000000))
private theorem setSpread_28_02_ok : setSpread_28_02 = true := by decide +kernel

private def setSpread_28_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 105 120 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 112 0 0xfe000400000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 112 2 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 112 3 0x1fff000000000000000000))
private theorem setSpread_28_03_ok : setSpread_28_03 = true := by decide +kernel

private def setSpread_28_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 112 10 0x1001000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 112 11 0xffe000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 112 18 0x2000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 112 19 0xffc000000000000000000))
private theorem setSpread_28_04_ok : setSpread_28_04 = true := by decide +kernel

private def setSpread_28_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 112 26 0x804000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 112 27 0x418000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 112 28 0x3e0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 112 31 0x260000000000000000000))
private theorem setSpread_28_05_ok : setSpread_28_05 = true := by decide +kernel

private def setSpread_28_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 112 32 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 112 49 0x180000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 112 66 0x418000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 112 67 0x20000000000000000000))
private theorem setSpread_28_06_ok : setSpread_28_06 = true := by decide +kernel

private def setSpread_28_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 112 68 0x3c0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 112 69 0x340000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 112 70 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 112 71 0x80000000000000000000))
private theorem setSpread_28_07_ok : setSpread_28_07 = true := by decide +kernel

private def setSpread_28_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 112 86 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 112 87 0x3c0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 112 88 0x3c0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 112 105 0x7ff800000000000000000))
private theorem setSpread_28_08_ok : setSpread_28_08 = true := by decide +kernel

private def setSpread_28_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 112 112 0x1efd800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 112 113 0x102000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 97 112 120 0x102000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 0 0 0xfffffffffffffffff00003fffffffffffffffff))
private theorem setSpread_28_09_ok : setSpread_28_09 = true := by decide +kernel

private def setSpread_28_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 0 1 0x400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 0 3 0x1000000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 0 105 0x1800000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 0 112 0x1000400000000000000000))
private theorem setSpread_28_10_ok : setSpread_28_10 = true := by decide +kernel

private def setSpread_28_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 1 105 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 2 0 0x8000000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 2 2 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 2 3 0x800000000000000000000))
private theorem setSpread_28_11_ok : setSpread_28_11 = true := by decide +kernel

private def setSpread_28_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 2 10 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 2 68 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 2 105 0x58b000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 2 113 0x100000000000000000000))
private theorem setSpread_28_12_ok : setSpread_28_12 = true := by decide +kernel

private def setSpread_28_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 3 0 0x6000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 3 2 0x2000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 3 3 0x7fd000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 3 10 0x1004000000000000000000))
private theorem setSpread_28_13_ok : setSpread_28_13 = true := by decide +kernel

private def setSpread_28_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 3 11 0xff8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 3 18 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 3 19 0xfe0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 3 26 0x800000000000000000000))
private theorem setSpread_28_14_ok : setSpread_28_14 = true := by decide +kernel

private def setSpread_28_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 3 27 0x460000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 3 28 0x380000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 3 31 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 3 66 0x420000000000000000000))
private theorem setSpread_28_15_ok : setSpread_28_15 = true := by decide +kernel

private def setSpread_28_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 3 67 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 3 68 0x280000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 3 69 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 3 86 0x3c0000000000000000000))
private theorem setSpread_28_16_ok : setSpread_28_16 = true := by decide +kernel

private def setSpread_28_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 3 105 0x274000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 3 112 0xeff800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 3 120 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 10 3 0x31f000000000000000000))
private theorem setSpread_28_17_ok : setSpread_28_17 = true := by decide +kernel

private def setSpread_28_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 10 11 0x1008000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 10 68 0x80000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 10 87 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 10 105 0x234000000000000000000))
private theorem setSpread_28_18_ok : setSpread_28_18 = true := by decide +kernel

private def setSpread_28_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 10 112 0x801000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 10 113 0x80000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 11 0 0x6000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 11 3 0x4e0000000000000000000))
private theorem setSpread_28_19_ok : setSpread_28_19 = true := by decide +kernel

private def setSpread_28_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 11 10 0x6000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 11 11 0xff0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 11 18 0x1008000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 11 19 0xff0000000000000000000))
private theorem setSpread_28_20_ok : setSpread_28_20 = true := by decide +kernel

private def setSpread_28_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 11 26 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 11 27 0xc60000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 11 28 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 11 31 0x380000000000000000000))
private theorem setSpread_28_21_ok : setSpread_28_21 = true := by decide +kernel

private def setSpread_28_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 11 66 0x840000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 11 67 0x620000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 11 69 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 11 86 0x5a0000000000000000000))
private theorem setSpread_28_22_ok : setSpread_28_22 = true := by decide +kernel

private def setSpread_28_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 11 88 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 11 105 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 11 112 0x67e800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 11 120 0x180000000000000000000))
private theorem setSpread_28_23_ok : setSpread_28_23 = true := by decide +kernel

private theorem joinSpread_28 : ((((setSpread_28_00 &&
    (setSpread_28_01 &&
    setSpread_28_02)) &&
    (setSpread_28_03 &&
    (setSpread_28_04 &&
    setSpread_28_05))) &&
    ((setSpread_28_06 &&
    (setSpread_28_07 &&
    setSpread_28_08)) &&
    (setSpread_28_09 &&
    (setSpread_28_10 &&
    setSpread_28_11)))) &&
    (((setSpread_28_12 &&
    (setSpread_28_13 &&
    setSpread_28_14)) &&
    (setSpread_28_15 &&
    (setSpread_28_16 &&
    setSpread_28_17))) &&
    ((setSpread_28_18 &&
    (setSpread_28_19 &&
    setSpread_28_20)) &&
    (setSpread_28_21 &&
    (setSpread_28_22 &&
    setSpread_28_23))))) = true := by
  simp only [setSpread_28_00_ok, setSpread_28_01_ok, setSpread_28_02_ok, setSpread_28_03_ok, setSpread_28_04_ok, setSpread_28_05_ok, setSpread_28_06_ok, setSpread_28_07_ok, setSpread_28_08_ok, setSpread_28_09_ok, setSpread_28_10_ok, setSpread_28_11_ok, setSpread_28_12_ok, setSpread_28_13_ok, setSpread_28_14_ok, setSpread_28_15_ok, setSpread_28_16_ok, setSpread_28_17_ok, setSpread_28_18_ok, setSpread_28_19_ok, setSpread_28_20_ok, setSpread_28_21_ok, setSpread_28_22_ok, setSpread_28_23_ok, Bool.and_true]

theorem verifiedSpread_28 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup28 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_28
  simp only [setSpread_28_00, setSpread_28_01, setSpread_28_02, setSpread_28_03, setSpread_28_04, setSpread_28_05, setSpread_28_06, setSpread_28_07, setSpread_28_08, setSpread_28_09, setSpread_28_10, setSpread_28_11, setSpread_28_12, setSpread_28_13, setSpread_28_14, setSpread_28_15, setSpread_28_16, setSpread_28_17, setSpread_28_18, setSpread_28_19, setSpread_28_20, setSpread_28_21, setSpread_28_22, setSpread_28_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup28, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_28
