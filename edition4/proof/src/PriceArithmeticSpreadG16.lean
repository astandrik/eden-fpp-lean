import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_16_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 3 26 0x7c0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 3 105 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 3 112 0x451300000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 3 113 0x180000000000000000000))
private theorem setSpread_16_00_ok : setSpread_16_00 = true := by decide +kernel

private def setSpread_16_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 3 120 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 10 0 0x2000080000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 10 2 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 10 3 0x1040000000000000000000))
private theorem setSpread_16_01_ok : setSpread_16_01 = true := by decide +kernel

private def setSpread_16_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 10 10 0x1000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 10 11 0xc1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 10 18 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 10 19 0xba0000000000000000000))
private theorem setSpread_16_02_ok : setSpread_16_02 = true := by decide +kernel

private def setSpread_16_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 10 26 0xc00000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 10 27 0x380000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 10 66 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 10 105 0x40300000000000000000))
private theorem setSpread_16_03_ok : setSpread_16_03 = true := by decide +kernel

private def setSpread_16_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 10 112 0x450100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 10 113 0x181000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 10 120 0x181000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 11 2 0x100000000000000000))
private theorem setSpread_16_04_ok : setSpread_16_04 = true := by decide +kernel

private def setSpread_16_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 11 11 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 11 18 0x2000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 11 19 0x1c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 11 26 0x34000000000000000000))
private theorem setSpread_16_05_ok : setSpread_16_05 = true := by decide +kernel

private def setSpread_16_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 11 27 0x48000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 11 66 0x48000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 11 112 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 18 2 0x100000000000000000))
private theorem setSpread_16_06_ok : setSpread_16_06 = true := by decide +kernel

private def setSpread_16_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 18 19 0x16000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 18 27 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 18 66 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 18 113 0x200000000000000000))
private theorem setSpread_16_07_ok : setSpread_16_07 = true := by decide +kernel

private def setSpread_16_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 18 120 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 19 11 0x4000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 19 19 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 19 26 0x32000000000000000000))
private theorem setSpread_16_08_ok : setSpread_16_08 = true := by decide +kernel

private def setSpread_16_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 19 27 0xc000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 19 66 0xc000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 26 19 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 26 27 0x22000000000000000000))
private theorem setSpread_16_09_ok : setSpread_16_09 = true := by decide +kernel

private def setSpread_16_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 26 28 0x1c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 26 66 0x2000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 26 67 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 26 86 0x1c000000000000000000))
private theorem setSpread_16_10_ok : setSpread_16_10 = true := by decide +kernel

private def setSpread_16_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 27 11 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 27 31 0x4000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 27 66 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 27 67 0x4000000000000000000))
private theorem setSpread_16_11_ok : setSpread_16_11 = true := by decide +kernel

private def setSpread_16_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 28 31 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 28 67 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 31 31 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 31 68 0x8000000000000000000))
private theorem setSpread_16_12_ok : setSpread_16_12 = true := by decide +kernel

private def setSpread_16_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 31 69 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 66 12 0x4000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 66 15 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 66 66 0x20000000000000000000))
private theorem setSpread_16_13_ok : setSpread_16_13 = true := by decide +kernel

private def setSpread_16_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 66 67 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 67 31 0x4000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 67 32 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 67 49 0x18000000000000000000))
private theorem setSpread_16_14_ok : setSpread_16_14 = true := by decide +kernel

private def setSpread_16_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 67 68 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 67 69 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 86 31 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 86 32 0x18000000000000000000))
private theorem setSpread_16_15_ok : setSpread_16_15 = true := by decide +kernel

private def setSpread_16_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 86 49 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 86 68 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 86 69 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 105 0 0xffffffe000080000000000000000))
private theorem setSpread_16_16_ok : setSpread_16_16 = true := by decide +kernel

private def setSpread_16_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 105 1 0x700000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 105 2 0x1000800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 105 3 0x6e4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 105 10 0xf000000000000000000))
private theorem setSpread_16_17_ok : setSpread_16_17 = true := by decide +kernel

private def setSpread_16_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 105 11 0xff0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 105 18 0x870000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 105 19 0x780000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 105 26 0x780000000000000000000))
private theorem setSpread_16_18_ok : setSpread_16_18 = true := by decide +kernel

private def setSpread_16_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 105 105 0x1061000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 105 112 0x1673300000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 105 113 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 105 120 0x180000000000000000000))
private theorem setSpread_16_19_ok : setSpread_16_19 = true := by decide +kernel

private def setSpread_16_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 112 0 0x1ffffffe000080000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 112 1 0x700000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 112 2 0x1800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 112 3 0x16e4000000000000000000))
private theorem setSpread_16_20_ok : setSpread_16_20 = true := by decide +kernel

private def setSpread_16_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 112 10 0x100e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 112 11 0xff0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 112 18 0x870000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 112 19 0x780000000000000000000))
private theorem setSpread_16_21_ok : setSpread_16_21 = true := by decide +kernel

private def setSpread_16_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 112 26 0x780000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 112 105 0x1061000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 112 112 0x1e73300000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 112 113 0x180000000000000000000))
private theorem setSpread_16_22_ok : setSpread_16_22 = true := by decide +kernel

private def setSpread_16_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 92 112 120 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 0 0 0xfffffffffffc00000000007ffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 0 3 0x818000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 0 11 0x20000000000000000000))
private theorem setSpread_16_23_ok : setSpread_16_23 = true := by decide +kernel

private theorem joinSpread_16 : ((((setSpread_16_00 &&
    (setSpread_16_01 &&
    setSpread_16_02)) &&
    (setSpread_16_03 &&
    (setSpread_16_04 &&
    setSpread_16_05))) &&
    ((setSpread_16_06 &&
    (setSpread_16_07 &&
    setSpread_16_08)) &&
    (setSpread_16_09 &&
    (setSpread_16_10 &&
    setSpread_16_11)))) &&
    (((setSpread_16_12 &&
    (setSpread_16_13 &&
    setSpread_16_14)) &&
    (setSpread_16_15 &&
    (setSpread_16_16 &&
    setSpread_16_17))) &&
    ((setSpread_16_18 &&
    (setSpread_16_19 &&
    setSpread_16_20)) &&
    (setSpread_16_21 &&
    (setSpread_16_22 &&
    setSpread_16_23))))) = true := by
  simp only [setSpread_16_00_ok, setSpread_16_01_ok, setSpread_16_02_ok, setSpread_16_03_ok, setSpread_16_04_ok, setSpread_16_05_ok, setSpread_16_06_ok, setSpread_16_07_ok, setSpread_16_08_ok, setSpread_16_09_ok, setSpread_16_10_ok, setSpread_16_11_ok, setSpread_16_12_ok, setSpread_16_13_ok, setSpread_16_14_ok, setSpread_16_15_ok, setSpread_16_16_ok, setSpread_16_17_ok, setSpread_16_18_ok, setSpread_16_19_ok, setSpread_16_20_ok, setSpread_16_21_ok, setSpread_16_22_ok, setSpread_16_23_ok, Bool.and_true]

theorem verifiedSpread_16 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup16 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_16
  simp only [setSpread_16_00, setSpread_16_01, setSpread_16_02, setSpread_16_03, setSpread_16_04, setSpread_16_05, setSpread_16_06, setSpread_16_07, setSpread_16_08, setSpread_16_09, setSpread_16_10, setSpread_16_11, setSpread_16_12, setSpread_16_13, setSpread_16_14, setSpread_16_15, setSpread_16_16, setSpread_16_17, setSpread_16_18, setSpread_16_19, setSpread_16_20, setSpread_16_21, setSpread_16_22, setSpread_16_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup16, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_16
