import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_12_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 112 0 0x77f0000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 112 1 0x800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 112 2 0x38000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 112 10 0x4c0000000000000000000))
private theorem setSpread_12_00_ok : setSpread_12_00 = true := by decide +kernel

private def setSpread_12_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 112 18 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 112 105 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 112 112 0x50800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 0 0 0xffffffffe7fffffffe00007ffffffffffffffff))
private theorem setSpread_12_01_ok : setSpread_12_01 = true := by decide +kernel

private def setSpread_12_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 0 3 0x7d0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 0 11 0x200000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 0 105 0xfe8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 0 112 0xf0c000000000000000000))
private theorem setSpread_12_02_ok : setSpread_12_02 = true := by decide +kernel

private def setSpread_12_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 1 0 0x800000001000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 1 1 0x1000000000000000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 1 11 0x500000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 1 105 0x4000000000000000000))
private theorem setSpread_12_03_ok : setSpread_12_03 = true := by decide +kernel

private def setSpread_12_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 1 112 0x1000000000080000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 2 2 0x800000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 2 3 0x28000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 2 11 0xf0000000000000000000))
private theorem setSpread_12_04_ok : setSpread_12_04 = true := by decide +kernel

private def setSpread_12_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 2 18 0x7c0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 2 105 0x2000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 2 112 0x62000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 3 0 0x780000000000000000))
private theorem setSpread_12_05_ok : setSpread_12_05 = true := by decide +kernel

private def setSpread_12_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 3 1 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 3 2 0x7000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 3 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 3 18 0x30000000000000000000))
private theorem setSpread_12_06_ok : setSpread_12_06 = true := by decide +kernel

private def setSpread_12_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 3 105 0x11000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 3 112 0x11800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 10 3 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 10 18 0x30000000000000000000))
private theorem setSpread_12_07_ok : setSpread_12_07 = true := by decide +kernel

private def setSpread_12_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 10 105 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 11 0 0x380000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 11 1 0x400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 11 2 0x3800000000000000000))
private theorem setSpread_12_08_ok : setSpread_12_08 = true := by decide +kernel

private def setSpread_12_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 11 10 0xc000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 11 105 0x1800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 11 112 0x11c00000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 18 2 0x400000000000000000))
private theorem setSpread_12_09_ok : setSpread_12_09 = true := by decide +kernel

private def setSpread_12_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 18 3 0x2000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 18 10 0xc800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 18 105 0x1400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 18 112 0x10080000000000000000))
private theorem setSpread_12_10_ok : setSpread_12_10 = true := by decide +kernel

private def setSpread_12_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 19 1 0x80000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 19 2 0x300000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 19 3 0x1800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 19 10 0x2000000000000000000))
private theorem setSpread_12_11_ok : setSpread_12_11 = true := by decide +kernel

private def setSpread_12_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 19 11 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 19 18 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 19 105 0xb00000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 19 112 0x100000000000000000))
private theorem setSpread_12_12_ok : setSpread_12_12 = true := by decide +kernel

private def setSpread_12_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 19 113 0x1e00000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 19 120 0x1600000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 20 121 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 20 128 0x800000000000000000))
private theorem setSpread_12_13_ok : setSpread_12_13 = true := by decide +kernel

private def setSpread_12_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 23 121 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 23 128 0x800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 26 2 0x80000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 26 3 0x1800000000000000000))
private theorem setSpread_12_14_ok : setSpread_12_14 = true := by decide +kernel

private def setSpread_12_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 26 10 0x2000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 26 18 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 26 105 0x880000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 26 112 0x1000000000000000000))
private theorem setSpread_12_15_ok : setSpread_12_15 = true := by decide +kernel

private def setSpread_12_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 26 113 0xc00000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 27 11 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 28 3 0x300000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 28 10 0x300000000000000000))
private theorem setSpread_12_16_ok : setSpread_12_16 = true := by decide +kernel

private def setSpread_12_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 28 105 0x300000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 28 112 0x100000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 28 120 0x400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 28 121 0xa00000000000000000))
private theorem setSpread_12_17_ok : setSpread_12_17 = true := by decide +kernel

private def setSpread_12_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 28 128 0xa00000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 29 113 0x200000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 30 113 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 31 2 0x300000000000000000))
private theorem setSpread_12_18_ok : setSpread_12_18 = true := by decide +kernel

private def setSpread_12_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 31 105 0x300000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 31 112 0x100000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 31 113 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 31 120 0xe00000000000000000))
private theorem setSpread_12_19_ok : setSpread_12_19 = true := by decide +kernel

private def setSpread_12_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 66 11 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 67 3 0x300000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 67 10 0x300000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 67 105 0x200000000000000000))
private theorem setSpread_12_20_ok : setSpread_12_20 = true := by decide +kernel

private def setSpread_12_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 67 113 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 67 120 0x500000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 67 121 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 67 128 0x800000000000000000))
private theorem setSpread_12_21_ok : setSpread_12_21 = true := by decide +kernel

private def setSpread_12_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 68 105 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 68 113 0x200000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 68 121 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 68 128 0x200000000000000000))
private theorem setSpread_12_22_ok : setSpread_12_22 = true := by decide +kernel

private def setSpread_12_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 69 105 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 69 113 0x200000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 69 120 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 89 86 3 0x300000000000000000))
private theorem setSpread_12_23_ok : setSpread_12_23 = true := by decide +kernel

private theorem joinSpread_12 : ((((setSpread_12_00 &&
    (setSpread_12_01 &&
    setSpread_12_02)) &&
    (setSpread_12_03 &&
    (setSpread_12_04 &&
    setSpread_12_05))) &&
    ((setSpread_12_06 &&
    (setSpread_12_07 &&
    setSpread_12_08)) &&
    (setSpread_12_09 &&
    (setSpread_12_10 &&
    setSpread_12_11)))) &&
    (((setSpread_12_12 &&
    (setSpread_12_13 &&
    setSpread_12_14)) &&
    (setSpread_12_15 &&
    (setSpread_12_16 &&
    setSpread_12_17))) &&
    ((setSpread_12_18 &&
    (setSpread_12_19 &&
    setSpread_12_20)) &&
    (setSpread_12_21 &&
    (setSpread_12_22 &&
    setSpread_12_23))))) = true := by
  simp only [setSpread_12_00_ok, setSpread_12_01_ok, setSpread_12_02_ok, setSpread_12_03_ok, setSpread_12_04_ok, setSpread_12_05_ok, setSpread_12_06_ok, setSpread_12_07_ok, setSpread_12_08_ok, setSpread_12_09_ok, setSpread_12_10_ok, setSpread_12_11_ok, setSpread_12_12_ok, setSpread_12_13_ok, setSpread_12_14_ok, setSpread_12_15_ok, setSpread_12_16_ok, setSpread_12_17_ok, setSpread_12_18_ok, setSpread_12_19_ok, setSpread_12_20_ok, setSpread_12_21_ok, setSpread_12_22_ok, setSpread_12_23_ok, Bool.and_true]

theorem verifiedSpread_12 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup12 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_12
  simp only [setSpread_12_00, setSpread_12_01, setSpread_12_02, setSpread_12_03, setSpread_12_04, setSpread_12_05, setSpread_12_06, setSpread_12_07, setSpread_12_08, setSpread_12_09, setSpread_12_10, setSpread_12_11, setSpread_12_12, setSpread_12_13, setSpread_12_14, setSpread_12_15, setSpread_12_16, setSpread_12_17, setSpread_12_18, setSpread_12_19, setSpread_12_20, setSpread_12_21, setSpread_12_22, setSpread_12_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup12, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_12
