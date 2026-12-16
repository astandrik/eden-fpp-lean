import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_18_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 28 32 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 28 67 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 31 32 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 31 49 0x8000000000000000000))
private theorem setSpread_18_00_ok : setSpread_18_00 = true := by decide +kernel

private def setSpread_18_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 31 68 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 32 69 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 49 69 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 66 32 0x28000000000000000000))
private theorem setSpread_18_01_ok : setSpread_18_01 = true := by decide +kernel

private def setSpread_18_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 66 49 0x28000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 66 68 0x28000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 66 69 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 66 86 0x10000000000000000000))
private theorem setSpread_18_02_ok : setSpread_18_02 = true := by decide +kernel

private def setSpread_18_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 66 87 0x28000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 66 88 0x28000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 67 28 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 67 68 0x10000000000000000000))
private theorem setSpread_18_03_ok : setSpread_18_03 = true := by decide +kernel

private def setSpread_18_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 67 69 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 68 32 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 68 49 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 68 69 0x8000000000000000000))
private theorem setSpread_18_04_ok : setSpread_18_04 = true := by decide +kernel

private def setSpread_18_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 69 33 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 69 49 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 69 70 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 70 34 0x10000000000000000000))
private theorem setSpread_18_05_ok : setSpread_18_05 = true := by decide +kernel

private def setSpread_18_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 70 71 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 71 34 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 72 72 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 73 85 0x8000000000000000000))
private theorem setSpread_18_06_ok : setSpread_18_06 = true := by decide +kernel

private def setSpread_18_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 74 85 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 85 71 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 86 28 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 86 49 0x10000000000000000000))
private theorem setSpread_18_07_ok : setSpread_18_07 = true := by decide +kernel

private def setSpread_18_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 86 67 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 87 32 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 87 69 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 88 33 0x10000000000000000000))
private theorem setSpread_18_08_ok : setSpread_18_08 = true := by decide +kernel

private def setSpread_18_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 88 34 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 88 69 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 0 0x3fffffe000080000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 1 0x400000000000000000))
private theorem setSpread_18_09_ok : setSpread_18_09 = true := by decide +kernel

private def setSpread_18_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 2 0xa00000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 3 0x17e4100000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 10 0x1003100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 11 0xfdc000000000000000000))
private theorem setSpread_18_10_ok : setSpread_18_10 = true := by decide +kernel

private def setSpread_18_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 19 0xffc000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 26 0x804000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 27 0x408000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 28 0x3f0000000000000000000))
private theorem setSpread_18_11_ok : setSpread_18_11 = true := by decide +kernel

private def setSpread_18_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 31 0x3c0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 33 0x30000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 34 0x30000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 49 0x10000000000000000000))
private theorem setSpread_18_12_ok : setSpread_18_12 = true := by decide +kernel

private def setSpread_18_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 50 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 52 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 66 0x400000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 67 0x258000000000000000000))
private theorem setSpread_18_13_ok : setSpread_18_13 = true := by decide +kernel

private def setSpread_18_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 68 0x1a0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 69 0x180000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 70 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 71 0x20000000000000000000))
private theorem setSpread_18_14_ok : setSpread_18_14 = true := by decide +kernel

private def setSpread_18_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 86 0x398000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 87 0x60000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 88 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 89 0x20000000000000000000))
private theorem setSpread_18_15_ok : setSpread_18_15 = true := by decide +kernel

private def setSpread_18_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 91 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 105 0x1260300000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 112 0x1e77100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 113 0x180200000000000000000))
private theorem setSpread_18_16_ok : setSpread_18_16 = true := by decide +kernel

private def setSpread_18_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 120 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 121 0x180000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 105 128 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 106 54 0x20000000000000000000))
private theorem setSpread_18_17_ok : setSpread_18_17 = true := by decide +kernel

private def setSpread_18_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 106 93 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 107 55 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 107 94 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 108 55 0x20000000000000000000))
private theorem setSpread_18_18_ok : setSpread_18_18 = true := by decide +kernel

private def setSpread_18_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 108 94 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 109 54 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 110 55 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 110 92 0x20000000000000000000))
private theorem setSpread_18_19_ok : setSpread_18_19 = true := by decide +kernel

private def setSpread_18_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 111 55 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 111 92 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 0 0x3fffffe000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 1 0x480000000000000000))
private theorem setSpread_18_20_ok : setSpread_18_20 = true := by decide +kernel

private def setSpread_18_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 2 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 3 0x17e7200000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 10 0x1200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 11 0x1fde000000000000000000))
private theorem setSpread_18_21_ok : setSpread_18_21 = true := by decide +kernel

private def setSpread_18_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 18 0x1002000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 19 0xffc000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 26 0x800000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 27 0x404000000000000000000))
private theorem setSpread_18_22_ok : setSpread_18_22 = true := by decide +kernel

private def setSpread_18_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 28 0x3f8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 31 0x388000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 32 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 49 0x50000000000000000000))
private theorem setSpread_18_23_ok : setSpread_18_23 = true := by decide +kernel

private theorem joinSpread_18 : ((((setSpread_18_00 &&
    (setSpread_18_01 &&
    setSpread_18_02)) &&
    (setSpread_18_03 &&
    (setSpread_18_04 &&
    setSpread_18_05))) &&
    ((setSpread_18_06 &&
    (setSpread_18_07 &&
    setSpread_18_08)) &&
    (setSpread_18_09 &&
    (setSpread_18_10 &&
    setSpread_18_11)))) &&
    (((setSpread_18_12 &&
    (setSpread_18_13 &&
    setSpread_18_14)) &&
    (setSpread_18_15 &&
    (setSpread_18_16 &&
    setSpread_18_17))) &&
    ((setSpread_18_18 &&
    (setSpread_18_19 &&
    setSpread_18_20)) &&
    (setSpread_18_21 &&
    (setSpread_18_22 &&
    setSpread_18_23))))) = true := by
  simp only [setSpread_18_00_ok, setSpread_18_01_ok, setSpread_18_02_ok, setSpread_18_03_ok, setSpread_18_04_ok, setSpread_18_05_ok, setSpread_18_06_ok, setSpread_18_07_ok, setSpread_18_08_ok, setSpread_18_09_ok, setSpread_18_10_ok, setSpread_18_11_ok, setSpread_18_12_ok, setSpread_18_13_ok, setSpread_18_14_ok, setSpread_18_15_ok, setSpread_18_16_ok, setSpread_18_17_ok, setSpread_18_18_ok, setSpread_18_19_ok, setSpread_18_20_ok, setSpread_18_21_ok, setSpread_18_22_ok, setSpread_18_23_ok, Bool.and_true]

theorem verifiedSpread_18 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup18 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_18
  simp only [setSpread_18_00, setSpread_18_01, setSpread_18_02, setSpread_18_03, setSpread_18_04, setSpread_18_05, setSpread_18_06, setSpread_18_07, setSpread_18_08, setSpread_18_09, setSpread_18_10, setSpread_18_11, setSpread_18_12, setSpread_18_13, setSpread_18_14, setSpread_18_15, setSpread_18_16, setSpread_18_17, setSpread_18_18, setSpread_18_19, setSpread_18_20, setSpread_18_21, setSpread_18_22, setSpread_18_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup18, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_18
