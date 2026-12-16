import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_17_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 0 105 0xd9e800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 0 112 0xc00000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 1 3 0x3000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 1 105 0x1000000000000000000))
private theorem setSpread_17_00_ok : setSpread_17_00 = true := by decide +kernel

private def setSpread_17_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 1 112 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 2 0 0x3fffff8000000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 2 2 0xc00000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 2 3 0x724000000000000000000))
private theorem setSpread_17_01_ok : setSpread_17_01 = true := by decide +kernel

private def setSpread_17_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 2 10 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 2 11 0x812000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 2 19 0xc60000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 2 105 0x1200400000000000000000))
private theorem setSpread_17_02_ok : setSpread_17_02 = true := by decide +kernel

private def setSpread_17_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 2 112 0x1827000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 3 0 0x6000080000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 3 1 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 3 2 0x100000000000000000))
private theorem setSpread_17_03_ok : setSpread_17_03 = true := by decide +kernel

private def setSpread_17_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 3 3 0x10c0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 3 10 0x1000000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 3 11 0x7cc000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 3 18 0x1e000000000000000000))
private theorem setSpread_17_04_ok : setSpread_17_04 = true := by decide +kernel

private def setSpread_17_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 3 19 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 3 26 0xcc0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 3 27 0x320000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 3 66 0x320000000000000000000))
private theorem setSpread_17_05_ok : setSpread_17_05 = true := by decide +kernel

private def setSpread_17_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 3 105 0x60100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 3 112 0x650300000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 3 113 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 3 120 0x180000000000000000000))
private theorem setSpread_17_06_ok : setSpread_17_06 = true := by decide +kernel

private def setSpread_17_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 10 0 0x4000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 10 1 0x80000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 10 2 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 10 3 0x1080000000000000000000))
private theorem setSpread_17_07_ok : setSpread_17_07 = true := by decide +kernel

private def setSpread_17_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 10 11 0x1708000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 10 18 0x1000000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 10 19 0x386000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 10 26 0x2000000000000000000))
private theorem setSpread_17_08_ok : setSpread_17_08 = true := by decide +kernel

private def setSpread_17_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 10 27 0xc00000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 10 28 0x280000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 10 31 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 10 66 0x800000000000000000000))
private theorem setSpread_17_09_ok : setSpread_17_09 = true := by decide +kernel

private def setSpread_17_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 10 67 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 10 86 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 10 105 0x20300000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 10 112 0x210080000000000000000))
private theorem setSpread_17_10_ok : setSpread_17_10 = true := by decide +kernel

private def setSpread_17_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 10 113 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 11 0 0x2000000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 11 2 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 11 3 0x40000000000000000000))
private theorem setSpread_17_11_ok : setSpread_17_11 = true := by decide +kernel

private def setSpread_17_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 11 11 0xc4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 11 19 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 11 26 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 11 27 0x78000000000000000000))
private theorem setSpread_17_12_ok : setSpread_17_12 = true := by decide +kernel

private def setSpread_17_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 11 28 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 11 31 0x280000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 11 66 0x458000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 11 67 0x1a0000000000000000000))
private theorem setSpread_17_13_ok : setSpread_17_13 = true := by decide +kernel

private def setSpread_17_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 11 86 0x2a0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 11 105 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 11 112 0x440300000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 11 120 0x180000000000000000000))
private theorem setSpread_17_14_ok : setSpread_17_14 = true := by decide +kernel

private def setSpread_17_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 18 0 0x2000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 18 3 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 18 11 0xc0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 18 19 0x10000000000000000000))
private theorem setSpread_17_15_ok : setSpread_17_15 = true := by decide +kernel

private def setSpread_17_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 18 28 0x148000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 18 31 0x2c0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 18 66 0x400000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 18 67 0x1c0000000000000000000))
private theorem setSpread_17_16_ok : setSpread_17_16 = true := by decide +kernel

private def setSpread_17_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 18 86 0x2c0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 18 105 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 18 112 0x440100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 18 113 0x200000000000000000))
private theorem setSpread_17_17_ok : setSpread_17_17 = true := by decide +kernel

private def setSpread_17_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 18 120 0x180200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 19 2 0x100000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 19 11 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 19 19 0x8000000000000000000))
private theorem setSpread_17_18_ok : setSpread_17_18 = true := by decide +kernel

private def setSpread_17_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 19 27 0x34000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 19 31 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 19 66 0x34000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 19 67 0x8000000000000000000))
private theorem setSpread_17_19_ok : setSpread_17_19 = true := by decide +kernel

private def setSpread_17_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 19 86 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 26 2 0x100000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 26 12 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 26 15 0x4000000000000000000))
private theorem setSpread_17_20_ok : setSpread_17_20 = true := by decide +kernel

private def setSpread_17_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 26 20 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 26 23 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 26 28 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 26 31 0x4000000000000000000))
private theorem setSpread_17_21_ok : setSpread_17_21 = true := by decide +kernel

private def setSpread_17_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 26 67 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 26 86 0x4000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 27 28 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 27 31 0x20000000000000000000))
private theorem setSpread_17_22_ok : setSpread_17_22 = true := by decide +kernel

private def setSpread_17_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 27 49 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 27 67 0x30000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 27 86 0x38000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 28 31 0x8000000000000000000))
private theorem setSpread_17_23_ok : setSpread_17_23 = true := by decide +kernel

private theorem joinSpread_17 : ((((setSpread_17_00 &&
    (setSpread_17_01 &&
    setSpread_17_02)) &&
    (setSpread_17_03 &&
    (setSpread_17_04 &&
    setSpread_17_05))) &&
    ((setSpread_17_06 &&
    (setSpread_17_07 &&
    setSpread_17_08)) &&
    (setSpread_17_09 &&
    (setSpread_17_10 &&
    setSpread_17_11)))) &&
    (((setSpread_17_12 &&
    (setSpread_17_13 &&
    setSpread_17_14)) &&
    (setSpread_17_15 &&
    (setSpread_17_16 &&
    setSpread_17_17))) &&
    ((setSpread_17_18 &&
    (setSpread_17_19 &&
    setSpread_17_20)) &&
    (setSpread_17_21 &&
    (setSpread_17_22 &&
    setSpread_17_23))))) = true := by
  simp only [setSpread_17_00_ok, setSpread_17_01_ok, setSpread_17_02_ok, setSpread_17_03_ok, setSpread_17_04_ok, setSpread_17_05_ok, setSpread_17_06_ok, setSpread_17_07_ok, setSpread_17_08_ok, setSpread_17_09_ok, setSpread_17_10_ok, setSpread_17_11_ok, setSpread_17_12_ok, setSpread_17_13_ok, setSpread_17_14_ok, setSpread_17_15_ok, setSpread_17_16_ok, setSpread_17_17_ok, setSpread_17_18_ok, setSpread_17_19_ok, setSpread_17_20_ok, setSpread_17_21_ok, setSpread_17_22_ok, setSpread_17_23_ok, Bool.and_true]

theorem verifiedSpread_17 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup17 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_17
  simp only [setSpread_17_00, setSpread_17_01, setSpread_17_02, setSpread_17_03, setSpread_17_04, setSpread_17_05, setSpread_17_06, setSpread_17_07, setSpread_17_08, setSpread_17_09, setSpread_17_10, setSpread_17_11, setSpread_17_12, setSpread_17_13, setSpread_17_14, setSpread_17_15, setSpread_17_16, setSpread_17_17, setSpread_17_18, setSpread_17_19, setSpread_17_20, setSpread_17_21, setSpread_17_22, setSpread_17_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup17, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_17
