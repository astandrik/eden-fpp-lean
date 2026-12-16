import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_11_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 18 105 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 18 112 0xf00000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 105 0 0x3ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 105 1 0x4000000000000000000))
private theorem setSpread_11_00_ok : setSpread_11_00 = true := by decide +kernel

private def setSpread_11_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 105 2 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 105 10 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 105 112 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 112 0 0x6ffffffffffffffffff))
private theorem setSpread_11_01_ok : setSpread_11_01 = true := by decide +kernel

private def setSpread_11_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 112 1 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 112 2 0x38000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 112 10 0xc0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 112 105 0x10000000000000000000))
private theorem setSpread_11_02_ok : setSpread_11_02 = true := by decide +kernel

private def setSpread_11_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 87 112 112 0x11000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 0 0 0xffffffffcfffffffff00000ffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 0 1 0x1000000000000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 0 2 0x2000000000800000000000000000000))
private theorem setSpread_11_03_ok : setSpread_11_03 = true := by decide +kernel

private def setSpread_11_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 0 3 0x7c0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 0 11 0x300000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 0 105 0x2000000000fe8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 0 112 0x3000000000fa8000000000000000000))
private theorem setSpread_11_04_ok : setSpread_11_04 = true := by decide +kernel

private def setSpread_11_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 1 0 0x10000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 1 3 0x30000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 1 11 0x400000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 1 18 0x700000000000000000000))
private theorem setSpread_11_05_ok : setSpread_11_05 = true := by decide +kernel

private def setSpread_11_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 1 112 0x44000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 2 3 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 2 10 0xe0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 2 105 0x14000000000000000000))
private theorem setSpread_11_06_ok : setSpread_11_06 = true := by decide +kernel

private def setSpread_11_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 3 0 0x37e0000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 3 1 0x800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 3 2 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 3 10 0x18000000000000000000))
private theorem setSpread_11_07_ok : setSpread_11_07 = true := by decide +kernel

private def setSpread_11_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 3 112 0x10800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 10 0 0x20000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 10 2 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 10 10 0x18000000000000000000))
private theorem setSpread_11_08_ok : setSpread_11_08 = true := by decide +kernel

private def setSpread_11_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 10 105 0x3000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 10 112 0x12000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 11 0 0x40000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 11 1 0x180000000000000000))
private theorem setSpread_11_09_ok : setSpread_11_09 = true := by decide +kernel

private def setSpread_11_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 11 2 0x2e00000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 11 3 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 11 10 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 11 105 0xe00000000000000000))
private theorem setSpread_11_10_ok : setSpread_11_10 = true := by decide +kernel

private def setSpread_11_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 11 112 0x1380000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 11 113 0xc00000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 11 120 0x400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 12 121 0x800000000000000000))
private theorem setSpread_11_11_ok : setSpread_11_11 = true := by decide +kernel

private def setSpread_11_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 12 128 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 15 121 0x800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 15 128 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 18 0 0x40000000000000000))
private theorem setSpread_11_12_ok : setSpread_11_12 = true := by decide +kernel

private def setSpread_11_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 18 2 0x2000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 18 3 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 18 10 0x1800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 18 112 0x1000000000000000000))
private theorem setSpread_11_13_ok : setSpread_11_13 = true := by decide +kernel

private def setSpread_11_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 19 2 0x480000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 19 3 0x800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 19 105 0xe80000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 19 112 0x80000000000000000))
private theorem setSpread_11_14_ok : setSpread_11_14 = true := by decide +kernel

private def setSpread_11_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 19 113 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 20 2 0x200000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 20 112 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 20 113 0x600000000000000000))
private theorem setSpread_11_15_ok : setSpread_11_15 = true := by decide +kernel

private def setSpread_11_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 20 120 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 20 121 0xc00000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 21 1 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 21 128 0xc00000000000000000))
private theorem setSpread_11_16_ok : setSpread_11_16 = true := by decide +kernel

private def setSpread_11_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 22 1 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 22 128 0xc00000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 23 2 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 23 3 0x100000000000000000))
private theorem setSpread_11_17_ok : setSpread_11_17 = true := by decide +kernel

private def setSpread_11_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 23 10 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 23 105 0x100000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 23 112 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 23 113 0x600000000000000000))
private theorem setSpread_11_18_ok : setSpread_11_18 = true := by decide +kernel

private def setSpread_11_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 23 120 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 23 121 0xc00000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 23 128 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 24 128 0x400000000000000000))
private theorem setSpread_11_19_ok : setSpread_11_19 = true := by decide +kernel

private def setSpread_11_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 25 128 0x400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 26 1 0x180000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 26 2 0x600000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 26 3 0x800000000000000000))
private theorem setSpread_11_20_ok : setSpread_11_20 = true := by decide +kernel

private def setSpread_11_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 26 105 0xe00000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 26 112 0x180000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 26 113 0xe00000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 26 120 0x600000000000000000))
private theorem setSpread_11_21_ok : setSpread_11_21 = true := by decide +kernel

private def setSpread_11_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 26 121 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 26 128 0x800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 105 0 0x3fe0000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 105 1 0x4000000000000000000))
private theorem setSpread_11_22_ok : setSpread_11_22 = true := by decide +kernel

private def setSpread_11_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 105 2 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 105 10 0xf0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 105 105 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 88 105 112 0x10000000000000000000))
private theorem setSpread_11_23_ok : setSpread_11_23 = true := by decide +kernel

private theorem joinSpread_11 : ((((setSpread_11_00 &&
    (setSpread_11_01 &&
    setSpread_11_02)) &&
    (setSpread_11_03 &&
    (setSpread_11_04 &&
    setSpread_11_05))) &&
    ((setSpread_11_06 &&
    (setSpread_11_07 &&
    setSpread_11_08)) &&
    (setSpread_11_09 &&
    (setSpread_11_10 &&
    setSpread_11_11)))) &&
    (((setSpread_11_12 &&
    (setSpread_11_13 &&
    setSpread_11_14)) &&
    (setSpread_11_15 &&
    (setSpread_11_16 &&
    setSpread_11_17))) &&
    ((setSpread_11_18 &&
    (setSpread_11_19 &&
    setSpread_11_20)) &&
    (setSpread_11_21 &&
    (setSpread_11_22 &&
    setSpread_11_23))))) = true := by
  simp only [setSpread_11_00_ok, setSpread_11_01_ok, setSpread_11_02_ok, setSpread_11_03_ok, setSpread_11_04_ok, setSpread_11_05_ok, setSpread_11_06_ok, setSpread_11_07_ok, setSpread_11_08_ok, setSpread_11_09_ok, setSpread_11_10_ok, setSpread_11_11_ok, setSpread_11_12_ok, setSpread_11_13_ok, setSpread_11_14_ok, setSpread_11_15_ok, setSpread_11_16_ok, setSpread_11_17_ok, setSpread_11_18_ok, setSpread_11_19_ok, setSpread_11_20_ok, setSpread_11_21_ok, setSpread_11_22_ok, setSpread_11_23_ok, Bool.and_true]

theorem verifiedSpread_11 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup11 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_11
  simp only [setSpread_11_00, setSpread_11_01, setSpread_11_02, setSpread_11_03, setSpread_11_04, setSpread_11_05, setSpread_11_06, setSpread_11_07, setSpread_11_08, setSpread_11_09, setSpread_11_10, setSpread_11_11, setSpread_11_12, setSpread_11_13, setSpread_11_14, setSpread_11_15, setSpread_11_16, setSpread_11_17, setSpread_11_18, setSpread_11_19, setSpread_11_20, setSpread_11_21, setSpread_11_22, setSpread_11_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup11, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_11
