import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_15_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 3 3 0x2000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 3 10 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 3 11 0x6000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 3 18 0x81e000000000000000000))
private theorem setSpread_15_00_ok : setSpread_15_00 = true := by decide +kernel

private def setSpread_15_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 3 26 0x1e0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 3 105 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 3 112 0x180300000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 3 113 0x1000000000000000000))
private theorem setSpread_15_01_ok : setSpread_15_01 = true := by decide +kernel

private def setSpread_15_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 3 120 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 10 0 0x80000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 10 1 0x1000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 10 18 0x800000000000000000000))
private theorem setSpread_15_02_ok : setSpread_15_02 = true := by decide +kernel

private def setSpread_15_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 10 26 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 10 27 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 10 66 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 10 112 0x180100000000000000000))
private theorem setSpread_15_03_ok : setSpread_15_03 = true := by decide +kernel

private def setSpread_15_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 11 1 0x300000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 11 3 0x2000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 11 10 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 11 11 0x6000000000000000000))
private theorem setSpread_15_04_ok : setSpread_15_04 = true := by decide +kernel

private def setSpread_15_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 11 18 0x1e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 11 26 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 11 105 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 11 112 0x1200000000000000000))
private theorem setSpread_15_05_ok : setSpread_15_05 = true := by decide +kernel

private def setSpread_15_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 18 1 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 18 2 0x100000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 18 3 0x2000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 18 11 0x7000000000000000000))
private theorem setSpread_15_06_ok : setSpread_15_06 = true := by decide +kernel

private def setSpread_15_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 18 19 0x1c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 18 26 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 18 105 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 18 113 0x1000000000000000000))
private theorem setSpread_15_07_ok : setSpread_15_07 = true := by decide +kernel

private def setSpread_15_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 18 120 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 19 18 0x3000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 19 26 0x1c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 19 105 0x1000000000000000000))
private theorem setSpread_15_08_ok : setSpread_15_08 = true := by decide +kernel

private def setSpread_15_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 19 112 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 26 19 0x2000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 26 27 0x14000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 26 66 0x1c000000000000000000))
private theorem setSpread_15_09_ok : setSpread_15_09 = true := by decide +kernel

private def setSpread_15_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 26 113 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 26 120 0x200000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 27 18 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 27 27 0xa000000000000000000))
private theorem setSpread_15_10_ok : setSpread_15_10 = true := by decide +kernel

private def setSpread_15_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 27 66 0x2000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 27 105 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 66 18 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 66 27 0xa000000000000000000))
private theorem setSpread_15_11_ok : setSpread_15_11 = true := by decide +kernel

private def setSpread_15_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 67 66 0x2000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 67 105 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 86 66 0x2000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 87 105 0x1000000000000000000))
private theorem setSpread_15_12_ok : setSpread_15_12 = true := by decide +kernel

private def setSpread_15_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 88 105 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 105 0 0x7000080000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 105 1 0x700000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 105 2 0x1800000000000000000))
private theorem setSpread_15_13_ok : setSpread_15_13 = true := by decide +kernel

private def setSpread_15_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 105 3 0xe6000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 105 10 0x1e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 105 11 0x9c0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 105 18 0xfe0000000000000000000))
private theorem setSpread_15_14_ok : setSpread_15_14 = true := by decide +kernel

private def setSpread_15_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 105 105 0x61000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 105 112 0x7f1300000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 112 0 0xffffff000580000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 112 1 0xa00000000000000000))
private theorem setSpread_15_15_ok : setSpread_15_15 = true := by decide +kernel

private def setSpread_15_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 112 2 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 112 3 0xe6000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 112 10 0x3e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 112 11 0xfc0000000000000000000))
private theorem setSpread_15_16_ok : setSpread_15_16 = true := by decide +kernel

private def setSpread_15_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 112 18 0xdc0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 112 19 0x200000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 112 26 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 112 105 0x61000000000000000000))
private theorem setSpread_15_17_ok : setSpread_15_17 = true := by decide +kernel

private def setSpread_15_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 112 112 0x7f3200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 0 0 0xffffffffffe000000000007ffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 0 3 0x91a000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 0 105 0xf9e800000000000000000))
private theorem setSpread_15_18_ok : setSpread_15_18 = true := by decide +kernel

private def setSpread_15_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 0 112 0xcc00000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 1 0 0x10000000000000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 1 3 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 1 112 0x800000000000000000000))
private theorem setSpread_15_19_ok : setSpread_15_19 = true := by decide +kernel

private def setSpread_15_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 2 0 0xffffffc000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 2 1 0x400000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 2 2 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 2 3 0x6a4000000000000000000))
private theorem setSpread_15_20_ok : setSpread_15_20 = true := by decide +kernel

private def setSpread_15_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 2 11 0xf3a000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 2 19 0x440000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 2 105 0x1021000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 2 112 0x1222000000000000000000))
private theorem setSpread_15_21_ok : setSpread_15_21 = true := by decide +kernel

private def setSpread_15_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 3 0 0x2000080000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 3 1 0x300000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 3 2 0x1000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 3 3 0x40000000000000000000))
private theorem setSpread_15_22_ok : setSpread_15_22 = true := by decide +kernel

private def setSpread_15_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 3 10 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 3 11 0xc4000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 3 18 0x83e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 3 19 0x380000000000000000000))
private theorem setSpread_15_23_ok : setSpread_15_23 = true := by decide +kernel

private theorem joinSpread_15 : ((((setSpread_15_00 &&
    (setSpread_15_01 &&
    setSpread_15_02)) &&
    (setSpread_15_03 &&
    (setSpread_15_04 &&
    setSpread_15_05))) &&
    ((setSpread_15_06 &&
    (setSpread_15_07 &&
    setSpread_15_08)) &&
    (setSpread_15_09 &&
    (setSpread_15_10 &&
    setSpread_15_11)))) &&
    (((setSpread_15_12 &&
    (setSpread_15_13 &&
    setSpread_15_14)) &&
    (setSpread_15_15 &&
    (setSpread_15_16 &&
    setSpread_15_17))) &&
    ((setSpread_15_18 &&
    (setSpread_15_19 &&
    setSpread_15_20)) &&
    (setSpread_15_21 &&
    (setSpread_15_22 &&
    setSpread_15_23))))) = true := by
  simp only [setSpread_15_00_ok, setSpread_15_01_ok, setSpread_15_02_ok, setSpread_15_03_ok, setSpread_15_04_ok, setSpread_15_05_ok, setSpread_15_06_ok, setSpread_15_07_ok, setSpread_15_08_ok, setSpread_15_09_ok, setSpread_15_10_ok, setSpread_15_11_ok, setSpread_15_12_ok, setSpread_15_13_ok, setSpread_15_14_ok, setSpread_15_15_ok, setSpread_15_16_ok, setSpread_15_17_ok, setSpread_15_18_ok, setSpread_15_19_ok, setSpread_15_20_ok, setSpread_15_21_ok, setSpread_15_22_ok, setSpread_15_23_ok, Bool.and_true]

theorem verifiedSpread_15 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup15 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_15
  simp only [setSpread_15_00, setSpread_15_01, setSpread_15_02, setSpread_15_03, setSpread_15_04, setSpread_15_05, setSpread_15_06, setSpread_15_07, setSpread_15_08, setSpread_15_09, setSpread_15_10, setSpread_15_11, setSpread_15_12, setSpread_15_13, setSpread_15_14, setSpread_15_15, setSpread_15_16, setSpread_15_17, setSpread_15_18, setSpread_15_19, setSpread_15_20, setSpread_15_21, setSpread_15_22, setSpread_15_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup15, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_15
