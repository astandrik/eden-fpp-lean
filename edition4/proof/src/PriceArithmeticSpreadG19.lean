import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_19_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 66 0x404000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 67 0x240000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 68 0x1a0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 69 0x180000000000000000000))
private theorem setSpread_19_00_ok : setSpread_19_00 = true := by decide +kernel

private def setSpread_19_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 86 0x398000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 87 0x60000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 89 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 90 0x40000000000000000000))
private theorem setSpread_19_01_ok : setSpread_19_01 = true := by decide +kernel

private def setSpread_19_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 105 0x1261200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 112 0x1e3f080000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 113 0x1c0300000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 120 0x40300000000000000000))
private theorem setSpread_19_02_ok : setSpread_19_02 = true := by decide +kernel

private def setSpread_19_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 121 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 112 128 0x180000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 113 4 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 113 7 0x100000000000000000))
private theorem setSpread_19_03_ok : setSpread_19_03 = true := by decide +kernel

private def setSpread_19_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 113 11 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 113 18 0x100000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 113 32 0x30000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 113 50 0x20000000000000000000))
private theorem setSpread_19_04_ok : setSpread_19_04 = true := by decide +kernel

private def setSpread_19_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 113 52 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 113 53 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 113 67 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 113 69 0x20000000000000000000))
private theorem setSpread_19_05_ok : setSpread_19_05 = true := by decide +kernel

private def setSpread_19_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 113 89 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 113 90 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 113 105 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 120 11 0x100000000000000000))
private theorem setSpread_19_06_ok : setSpread_19_06 = true := by decide +kernel

private def setSpread_19_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 120 18 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 120 32 0x30000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 120 49 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 120 67 0x18000000000000000000))
private theorem setSpread_19_07_ok : setSpread_19_07 = true := by decide +kernel

private def setSpread_19_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 120 69 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 120 88 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 120 105 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 121 4 0x100000000000000000))
private theorem setSpread_19_08_ok : setSpread_19_08 = true := by decide +kernel

private def setSpread_19_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 121 7 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 128 4 0x100000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 93 128 7 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 0 0 0xffffffffffffc0000000007ffffffffffffffff))
private theorem setSpread_19_09_ok : setSpread_19_09 = true := by decide +kernel

private def setSpread_19_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 0 105 0xd1e800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 0 112 0x1000400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 1 3 0x2000000000000000000))
private theorem setSpread_19_10_ok : setSpread_19_10 = true := by decide +kernel

private def setSpread_19_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 1 105 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 1 112 0x800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 2 0 0x3fe000000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 2 1 0x80000000000000000))
private theorem setSpread_19_11_ok : setSpread_19_11 = true := by decide +kernel

private def setSpread_19_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 2 2 0x400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 2 3 0x1925000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 2 11 0x3a000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 2 19 0x40000000000000000000))
private theorem setSpread_19_12_ok : setSpread_19_12 = true := by decide +kernel

private def setSpread_19_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 2 105 0x12a0700000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 2 112 0x80f180000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 2 113 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 3 0 0x1ffe000000000000000000000))
private theorem setSpread_19_13_ok : setSpread_19_13 = true := by decide +kernel

private def setSpread_19_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 3 2 0xb00000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 3 3 0x6c0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 3 10 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 3 11 0x1fc4000000000000000000))
private theorem setSpread_19_14_ok : setSpread_19_14 = true := by decide +kernel

private def setSpread_19_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 3 18 0x1006000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 3 19 0xfb8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 3 26 0x800000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 3 27 0x408000000000000000000))
private theorem setSpread_19_15_ok : setSpread_19_15 = true := by decide +kernel

private def setSpread_19_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 3 28 0x3f0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 3 31 0x3c0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 3 32 0x30000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 3 49 0x30000000000000000000))
private theorem setSpread_19_16_ok : setSpread_19_16 = true := by decide +kernel

private def setSpread_19_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 3 66 0x418000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 3 67 0x240000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 3 68 0x1a0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 3 69 0x1a0000000000000000000))
private theorem setSpread_19_17_ok : setSpread_19_17 = true := by decide +kernel

private def setSpread_19_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 3 86 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 3 87 0x60000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 3 88 0x60000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 3 105 0x40000000000000000000))
private theorem setSpread_19_18_ok : setSpread_19_18 = true := by decide +kernel

private def setSpread_19_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 3 112 0x670200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 3 113 0x80000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 3 121 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 3 128 0x180000000000000000000))
private theorem setSpread_19_19_ok : setSpread_19_19 = true := by decide +kernel

private def setSpread_19_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 10 0 0x1ffc000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 10 2 0xb00000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 10 3 0x600000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 10 10 0x1000000000000000000))
private theorem setSpread_19_20_ok : setSpread_19_20 = true := by decide +kernel

private def setSpread_19_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 10 11 0x1e04000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 10 18 0x2000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 10 19 0xc2c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 10 28 0x280000000000000000000))
private theorem setSpread_19_21_ok : setSpread_19_21 = true := by decide +kernel

private def setSpread_19_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 10 112 0x30200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 10 113 0x680000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 10 120 0x600000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 11 0 0x2000000000000000000000))
private theorem setSpread_19_22_ok : setSpread_19_22 = true := by decide +kernel

private def setSpread_19_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 11 3 0xc0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 11 11 0x1c0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 11 18 0x1000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 94 11 19 0x390000000000000000000))
private theorem setSpread_19_23_ok : setSpread_19_23 = true := by decide +kernel

private theorem joinSpread_19 : ((((setSpread_19_00 &&
    (setSpread_19_01 &&
    setSpread_19_02)) &&
    (setSpread_19_03 &&
    (setSpread_19_04 &&
    setSpread_19_05))) &&
    ((setSpread_19_06 &&
    (setSpread_19_07 &&
    setSpread_19_08)) &&
    (setSpread_19_09 &&
    (setSpread_19_10 &&
    setSpread_19_11)))) &&
    (((setSpread_19_12 &&
    (setSpread_19_13 &&
    setSpread_19_14)) &&
    (setSpread_19_15 &&
    (setSpread_19_16 &&
    setSpread_19_17))) &&
    ((setSpread_19_18 &&
    (setSpread_19_19 &&
    setSpread_19_20)) &&
    (setSpread_19_21 &&
    (setSpread_19_22 &&
    setSpread_19_23))))) = true := by
  simp only [setSpread_19_00_ok, setSpread_19_01_ok, setSpread_19_02_ok, setSpread_19_03_ok, setSpread_19_04_ok, setSpread_19_05_ok, setSpread_19_06_ok, setSpread_19_07_ok, setSpread_19_08_ok, setSpread_19_09_ok, setSpread_19_10_ok, setSpread_19_11_ok, setSpread_19_12_ok, setSpread_19_13_ok, setSpread_19_14_ok, setSpread_19_15_ok, setSpread_19_16_ok, setSpread_19_17_ok, setSpread_19_18_ok, setSpread_19_19_ok, setSpread_19_20_ok, setSpread_19_21_ok, setSpread_19_22_ok, setSpread_19_23_ok, Bool.and_true]

theorem verifiedSpread_19 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup19 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_19
  simp only [setSpread_19_00, setSpread_19_01, setSpread_19_02, setSpread_19_03, setSpread_19_04, setSpread_19_05, setSpread_19_06, setSpread_19_07, setSpread_19_08, setSpread_19_09, setSpread_19_10, setSpread_19_11, setSpread_19_12, setSpread_19_13, setSpread_19_14, setSpread_19_15, setSpread_19_16, setSpread_19_17, setSpread_19_18, setSpread_19_19, setSpread_19_20, setSpread_19_21, setSpread_19_22, setSpread_19_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup19, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_19
