import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_13_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 86 10 0x300000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 86 105 0x200000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 86 112 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 86 120 0x400000000000000000))
private theorem setSpread_13_00_ok : setSpread_13_00 = true := by decide +kernel

private def setSpread_13_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 86 121 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 87 105 0x100000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 87 114 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 87 117 0x200000000000000000))
private theorem setSpread_13_01_ok : setSpread_13_01 = true := by decide +kernel

private def setSpread_13_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 87 121 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 87 128 0xa00000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 88 105 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 88 113 0x200000000000000000))
private theorem setSpread_13_02_ok : setSpread_13_02 = true := by decide +kernel

private def setSpread_13_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 88 120 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 88 128 0x800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 105 0 0x180000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 105 1 0x600000000000000000))
private theorem setSpread_13_03_ok : setSpread_13_03 = true := by decide +kernel

private def setSpread_13_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 105 2 0x80c800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 105 3 0x23000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 105 10 0xf3000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 105 18 0x700000000000000000000))
private theorem setSpread_13_04_ok : setSpread_13_04 = true := by decide +kernel

private def setSpread_13_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 105 105 0x13800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 105 112 0x73e00000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 112 0 0x1800000001000180000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 112 1 0x600000000000000000))
private theorem setSpread_13_05_ok : setSpread_13_05 = true := by decide +kernel

private def setSpread_13_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 112 2 0x80c800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 112 3 0x23000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 112 10 0x5f2000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 112 18 0x200000000000000000000))
private theorem setSpread_13_06_ok : setSpread_13_06 = true := by decide +kernel

private def setSpread_13_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 112 105 0x17800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 112 112 0xf3e00000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 113 10 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 120 10 0x1000000000000000000))
private theorem setSpread_13_07_ok : setSpread_13_07 = true := by decide +kernel

private def setSpread_13_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 0 0 0xfffffffff3fffffffc00007ffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 0 3 0x798000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 0 11 0x720000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 0 105 0xfee000000000000000000))
private theorem setSpread_13_08_ok : setSpread_13_08 = true := by decide +kernel

private def setSpread_13_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 0 112 0xe2e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 1 0 0xc00000000000000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 1 3 0x860000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 1 11 0x80000000000000000000))
private theorem setSpread_13_09_ok : setSpread_13_09 = true := by decide +kernel

private def setSpread_13_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 1 105 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 2 0 0x3000000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 2 3 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 2 11 0x850000000000000000000))
private theorem setSpread_13_10_ok : setSpread_13_10 = true := by decide +kernel

private def setSpread_13_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 2 18 0xc00000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 2 19 0x3c0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 2 26 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 2 112 0x1c0400000000000000000))
private theorem setSpread_13_11_ok : setSpread_13_11 = true := by decide +kernel

private def setSpread_13_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 3 0 0x180000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 3 1 0xe00000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 3 3 0x3000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 3 10 0xf000000000000000000))
private theorem setSpread_13_12_ok : setSpread_13_12 = true := by decide +kernel

private def setSpread_13_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 3 18 0x30000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 3 26 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 3 105 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 3 112 0x11a00000000000000000))
private theorem setSpread_13_13_ok : setSpread_13_13 = true := by decide +kernel

private def setSpread_13_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 10 0 0x80000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 10 3 0x2000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 10 11 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 10 18 0x20000000000000000000))
private theorem setSpread_13_14_ok : setSpread_13_14 = true := by decide +kernel

private def setSpread_13_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 10 26 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 10 105 0x800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 11 0 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 11 1 0x600000000000000000))
private theorem setSpread_13_15_ok : setSpread_13_15 = true := by decide +kernel

private def setSpread_13_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 11 2 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 11 3 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 11 10 0x7000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 11 18 0x18000000000000000000))
private theorem setSpread_13_16_ok : setSpread_13_16 = true := by decide +kernel

private def setSpread_13_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 11 105 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 11 112 0x11a00000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 18 1 0x400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 18 2 0x800000000000000000))
private theorem setSpread_13_17_ok : setSpread_13_17 = true := by decide +kernel

private def setSpread_13_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 18 11 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 18 18 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 18 112 0x10900000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 19 1 0x300000000000000000))
private theorem setSpread_13_18_ok : setSpread_13_18 = true := by decide +kernel

private def setSpread_13_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 19 3 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 19 10 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 19 11 0x2000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 19 18 0x6000000000000000000))
private theorem setSpread_13_19_ok : setSpread_13_19 = true := by decide +kernel

private def setSpread_13_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 19 105 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 19 112 0x200000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 19 113 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 19 120 0x1000000000000000000))
private theorem setSpread_13_20_ok : setSpread_13_20 = true := by decide +kernel

private def setSpread_13_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 26 2 0x300000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 26 11 0x2000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 26 18 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 26 105 0x300000000000000000))
private theorem setSpread_13_21_ok : setSpread_13_21 = true := by decide +kernel

private def setSpread_13_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 26 113 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 26 120 0x200000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 27 3 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 27 11 0x1000000000000000000))
private theorem setSpread_13_22_ok : setSpread_13_22 = true := by decide +kernel

private def setSpread_13_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 27 18 0x3000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 28 105 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 28 113 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 28 120 0x1000000000000000000))
private theorem setSpread_13_23_ok : setSpread_13_23 = true := by decide +kernel

private theorem joinSpread_13 : ((((setSpread_13_00 &&
    (setSpread_13_01 &&
    setSpread_13_02)) &&
    (setSpread_13_03 &&
    (setSpread_13_04 &&
    setSpread_13_05))) &&
    ((setSpread_13_06 &&
    (setSpread_13_07 &&
    setSpread_13_08)) &&
    (setSpread_13_09 &&
    (setSpread_13_10 &&
    setSpread_13_11)))) &&
    (((setSpread_13_12 &&
    (setSpread_13_13 &&
    setSpread_13_14)) &&
    (setSpread_13_15 &&
    (setSpread_13_16 &&
    setSpread_13_17))) &&
    ((setSpread_13_18 &&
    (setSpread_13_19 &&
    setSpread_13_20)) &&
    (setSpread_13_21 &&
    (setSpread_13_22 &&
    setSpread_13_23))))) = true := by
  simp only [setSpread_13_00_ok, setSpread_13_01_ok, setSpread_13_02_ok, setSpread_13_03_ok, setSpread_13_04_ok, setSpread_13_05_ok, setSpread_13_06_ok, setSpread_13_07_ok, setSpread_13_08_ok, setSpread_13_09_ok, setSpread_13_10_ok, setSpread_13_11_ok, setSpread_13_12_ok, setSpread_13_13_ok, setSpread_13_14_ok, setSpread_13_15_ok, setSpread_13_16_ok, setSpread_13_17_ok, setSpread_13_18_ok, setSpread_13_19_ok, setSpread_13_20_ok, setSpread_13_21_ok, setSpread_13_22_ok, setSpread_13_23_ok, Bool.and_true]

theorem verifiedSpread_13 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup13 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_13
  simp only [setSpread_13_00, setSpread_13_01, setSpread_13_02, setSpread_13_03, setSpread_13_04, setSpread_13_05, setSpread_13_06, setSpread_13_07, setSpread_13_08, setSpread_13_09, setSpread_13_10, setSpread_13_11, setSpread_13_12, setSpread_13_13, setSpread_13_14, setSpread_13_15, setSpread_13_16, setSpread_13_17, setSpread_13_18, setSpread_13_19, setSpread_13_20, setSpread_13_21, setSpread_13_22, setSpread_13_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup13, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_13
