import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_24_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 69 105 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 86 32 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 86 49 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 86 69 0xa0000000000000000000))
private theorem setSpread_24_00_ok : setSpread_24_00 = true := by decide +kernel

private def setSpread_24_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 86 88 0x60000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 86 105 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 105 0 0x1fffe000c00000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 105 2 0x7000000000000000000))
private theorem setSpread_24_01_ok : setSpread_24_01 = true := by decide +kernel

private def setSpread_24_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 105 3 0x1fe0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 105 10 0x1008000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 105 11 0xff0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 105 18 0x10000000000000000000))
private theorem setSpread_24_02_ok : setSpread_24_02 = true := by decide +kernel

private def setSpread_24_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 105 19 0xfe0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 105 26 0xc00000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 105 27 0xe0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 105 28 0x300000000000000000000))
private theorem setSpread_24_03_ok : setSpread_24_03 = true := by decide +kernel

private def setSpread_24_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 105 31 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 105 66 0x60000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 105 67 0x280000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 105 68 0x100000000000000000000))
private theorem setSpread_24_04_ok : setSpread_24_04 = true := by decide +kernel

private def setSpread_24_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 105 69 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 105 86 0x380000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 105 105 0x3f1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 105 112 0xeff000000000000000000))
private theorem setSpread_24_05_ok : setSpread_24_05 = true := by decide +kernel

private def setSpread_24_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 105 120 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 112 0 0x3fffe000400000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 112 1 0x300000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 112 2 0x3800000000000000000))
private theorem setSpread_24_06_ok : setSpread_24_06 = true := by decide +kernel

private def setSpread_24_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 112 3 0x1fec000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 112 10 0xc000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 112 11 0x1ff0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 112 18 0x1010000000000000000000))
private theorem setSpread_24_07_ok : setSpread_24_07 = true := by decide +kernel

private def setSpread_24_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 112 19 0xfe0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 112 26 0x800000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 112 27 0x460000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 112 28 0x380000000000000000000))
private theorem setSpread_24_08_ok : setSpread_24_08 = true := by decide +kernel

private def setSpread_24_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 112 31 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 112 32 0x200000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 112 49 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 112 66 0x440000000000000000000))
private theorem setSpread_24_09_ok : setSpread_24_09 = true := by decide +kernel

private def setSpread_24_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 112 67 0x220000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 112 68 0x180000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 112 69 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 112 86 0x1a0000000000000000000))
private theorem setSpread_24_10_ok : setSpread_24_10 = true := by decide +kernel

private def setSpread_24_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 112 87 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 112 88 0x200000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 112 105 0x3f3800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 112 112 0xe7f800000000000000000))
private theorem setSpread_24_11_ok : setSpread_24_11 = true := by decide +kernel

private def setSpread_24_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 112 113 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 95 112 120 0x180000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 0 0 0xffffffffffffffe0000001fffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 0 1 0x200000000000000000))
private theorem setSpread_24_12_ok : setSpread_24_12 = true := by decide +kernel

private def setSpread_24_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 0 3 0x1000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 0 105 0x1c00000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 0 112 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 2 0 0x1e00000000000000000000000))
private theorem setSpread_24_13_ok : setSpread_24_13 = true := by decide +kernel

private def setSpread_24_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 2 3 0x81e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 2 68 0x180000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 2 105 0x39f800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 2 112 0x1000400000000000000000))
private theorem setSpread_24_14_ok : setSpread_24_14 = true := by decide +kernel

private def setSpread_24_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 2 113 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 3 0 0x1fe000000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 3 1 0x400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 3 2 0x1800000000000000000))
private theorem setSpread_24_15_ok : setSpread_24_15 = true := by decide +kernel

private def setSpread_24_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 3 3 0x7e0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 3 10 0x6000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 3 11 0x1ff8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 3 18 0x1008000000000000000000))
private theorem setSpread_24_16_ok : setSpread_24_16 = true := by decide +kernel

private def setSpread_24_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 3 19 0xff0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 3 26 0x810000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 3 27 0x460000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 3 28 0x380000000000000000000))
private theorem setSpread_24_17_ok : setSpread_24_17 = true := by decide +kernel

private def setSpread_24_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 3 31 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 3 66 0x460000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 3 67 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 3 69 0x180000000000000000000))
private theorem setSpread_24_18_ok : setSpread_24_18 = true := by decide +kernel

private def setSpread_24_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 3 86 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 3 105 0x60000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 3 112 0xe7f800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 3 120 0x180000000000000000000))
private theorem setSpread_24_19_ok : setSpread_24_19 = true := by decide +kernel

private def setSpread_24_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 10 0 0x1f8000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 10 1 0x400000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 10 3 0x721000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 10 11 0x183e000000000000000000))
private theorem setSpread_24_20_ok : setSpread_24_20 = true := by decide +kernel

private def setSpread_24_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 10 19 0x1c48000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 10 28 0x4c0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 10 68 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 10 87 0x780000000000000000000))
private theorem setSpread_24_21_ok : setSpread_24_21 = true := by decide +kernel

private def setSpread_24_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 10 105 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 10 112 0x80d800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 10 113 0x440000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 10 120 0x440000000000000000000))
private theorem setSpread_24_22_ok : setSpread_24_22 = true := by decide +kernel

private def setSpread_24_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 10 121 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 10 128 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 0 0x6000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 96 11 2 0x800000000000000000))
private theorem setSpread_24_23_ok : setSpread_24_23 = true := by decide +kernel

private theorem joinSpread_24 : ((((setSpread_24_00 &&
    (setSpread_24_01 &&
    setSpread_24_02)) &&
    (setSpread_24_03 &&
    (setSpread_24_04 &&
    setSpread_24_05))) &&
    ((setSpread_24_06 &&
    (setSpread_24_07 &&
    setSpread_24_08)) &&
    (setSpread_24_09 &&
    (setSpread_24_10 &&
    setSpread_24_11)))) &&
    (((setSpread_24_12 &&
    (setSpread_24_13 &&
    setSpread_24_14)) &&
    (setSpread_24_15 &&
    (setSpread_24_16 &&
    setSpread_24_17))) &&
    ((setSpread_24_18 &&
    (setSpread_24_19 &&
    setSpread_24_20)) &&
    (setSpread_24_21 &&
    (setSpread_24_22 &&
    setSpread_24_23))))) = true := by
  simp only [setSpread_24_00_ok, setSpread_24_01_ok, setSpread_24_02_ok, setSpread_24_03_ok, setSpread_24_04_ok, setSpread_24_05_ok, setSpread_24_06_ok, setSpread_24_07_ok, setSpread_24_08_ok, setSpread_24_09_ok, setSpread_24_10_ok, setSpread_24_11_ok, setSpread_24_12_ok, setSpread_24_13_ok, setSpread_24_14_ok, setSpread_24_15_ok, setSpread_24_16_ok, setSpread_24_17_ok, setSpread_24_18_ok, setSpread_24_19_ok, setSpread_24_20_ok, setSpread_24_21_ok, setSpread_24_22_ok, setSpread_24_23_ok, Bool.and_true]

theorem verifiedSpread_24 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup24 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_24
  simp only [setSpread_24_00, setSpread_24_01, setSpread_24_02, setSpread_24_03, setSpread_24_04, setSpread_24_05, setSpread_24_06, setSpread_24_07, setSpread_24_08, setSpread_24_09, setSpread_24_10, setSpread_24_11, setSpread_24_12, setSpread_24_13, setSpread_24_14, setSpread_24_15, setSpread_24_16, setSpread_24_17, setSpread_24_18, setSpread_24_19, setSpread_24_20, setSpread_24_21, setSpread_24_22, setSpread_24_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup24, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_24
