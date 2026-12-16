import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_09_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 6 112 0x780000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 7 2 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 8 1 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 8 2 0x80000000000000000))
private theorem setSpread_09_00_ok : setSpread_09_00 = true := by decide +kernel

private def setSpread_09_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 8 3 0x700000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 8 10 0x500000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 8 12 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 8 15 0x200000000000000000))
private theorem setSpread_09_01_ok : setSpread_09_01 = true := by decide +kernel

private def setSpread_09_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 8 20 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 8 23 0x200000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 8 26 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 8 105 0x780000000000000000))
private theorem setSpread_09_02_ok : setSpread_09_02 = true := by decide +kernel

private def setSpread_09_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 8 112 0x580000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 8 113 0x200000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 8 120 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 9 1 0x800000000000000000))
private theorem setSpread_09_03_ok : setSpread_09_03 = true := by decide +kernel

private def setSpread_09_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 9 2 0x480000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 9 3 0x300000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 9 10 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 9 11 0x200000000000000000))
private theorem setSpread_09_04_ok : setSpread_09_04 = true := by decide +kernel

private def setSpread_09_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 9 18 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 9 105 0x780000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 9 112 0x780000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 10 0 0x60000000000000000))
private theorem setSpread_09_05_ok : setSpread_09_05 = true := by decide +kernel

private def setSpread_09_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 10 2 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 10 10 0x2000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 10 18 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 10 112 0x2000000000000000000))
private theorem setSpread_09_06_ok : setSpread_09_06 = true := by decide +kernel

private def setSpread_09_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 11 1 0x400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 11 112 0x400000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 12 0 0xb80000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 15 0 0xb00000000000000000))
private theorem setSpread_09_07_ok : setSpread_09_07 = true := by decide +kernel

private def setSpread_09_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 15 1 0x80000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 15 112 0x80000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 18 0 0x100000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 18 1 0xe80000000000000000))
private theorem setSpread_09_08_ok : setSpread_09_08 = true := by decide +kernel

private def setSpread_09_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 18 112 0xe80000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 105 0 0x1fc000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 105 1 0x200000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 105 2 0x400000000000000000))
private theorem setSpread_09_09_ok : setSpread_09_09 = true := by decide +kernel

private def setSpread_09_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 105 3 0xf800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 105 10 0xb800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 105 11 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 105 18 0x14000000000000000000))
private theorem setSpread_09_10_ok : setSpread_09_10 = true := by decide +kernel

private def setSpread_09_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 105 105 0x3c00000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 105 112 0x6e00000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 112 0 0x3fffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 112 3 0x1e000000000000000000))
private theorem setSpread_09_11_ok : setSpread_09_11 = true := by decide +kernel

private def setSpread_09_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 112 10 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 112 11 0x1c000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 112 19 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 112 26 0x8000000000000000000))
private theorem setSpread_09_12_ok : setSpread_09_12 = true := by decide +kernel

private def setSpread_09_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 112 105 0xd000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 112 112 0x1c000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 113 0 0xc00000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 113 2 0x1000000000000000000))
private theorem setSpread_09_13_ok : setSpread_09_13 = true := by decide +kernel

private def setSpread_09_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 113 10 0x2000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 113 18 0x14000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 113 105 0x2000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 113 112 0x2000000000000000000))
private theorem setSpread_09_14_ok : setSpread_09_14 = true := by decide +kernel

private def setSpread_09_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 120 0 0xc00000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 120 2 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 120 10 0x2000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 120 18 0x14000000000000000000))
private theorem setSpread_09_15_ok : setSpread_09_15 = true := by decide +kernel

private def setSpread_09_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 120 105 0x2000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 84 120 112 0x2000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 0 0 0xffffffffffffffffffc0000ffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 0 2 0x380000000000000000000))
private theorem setSpread_09_16_ok : setSpread_09_16 = true := by decide +kernel

private def setSpread_09_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 0 3 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 0 10 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 0 105 0x3e0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 0 112 0x3a0000000000000000000))
private theorem setSpread_09_17_ok : setSpread_09_17 = true := by decide +kernel

private def setSpread_09_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 0 113 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 0 120 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 1 2 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 1 105 0x18000000000000000000))
private theorem setSpread_09_18_ok : setSpread_09_18 = true := by decide +kernel

private def setSpread_09_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 1 112 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 2 0 0x50000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 2 2 0x10020000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 2 3 0x4000000000000000000))
private theorem setSpread_09_19_ok : setSpread_09_19 = true := by decide +kernel

private def setSpread_09_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 2 105 0x7020000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 2 112 0x7000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 2 113 0x20000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 2 120 0x20000000000000000))
private theorem setSpread_09_20_ok : setSpread_09_20 = true := by decide +kernel

private def setSpread_09_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 3 0 0x380000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 3 2 0xbc00000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 3 10 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 3 105 0xc00000000000000000))
private theorem setSpread_09_21_ok : setSpread_09_21 = true := by decide +kernel

private def setSpread_09_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 3 112 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 4 112 0x400000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 7 112 0x400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 10 0 0x180000000000000000))
private theorem setSpread_09_22_ok : setSpread_09_22 = true := by decide +kernel

private def setSpread_09_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 10 2 0x9800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 10 3 0x2000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 10 10 0x6000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 85 10 105 0x800000000000000000))
private theorem setSpread_09_23_ok : setSpread_09_23 = true := by decide +kernel

private theorem joinSpread_09 : ((((setSpread_09_00 &&
    (setSpread_09_01 &&
    setSpread_09_02)) &&
    (setSpread_09_03 &&
    (setSpread_09_04 &&
    setSpread_09_05))) &&
    ((setSpread_09_06 &&
    (setSpread_09_07 &&
    setSpread_09_08)) &&
    (setSpread_09_09 &&
    (setSpread_09_10 &&
    setSpread_09_11)))) &&
    (((setSpread_09_12 &&
    (setSpread_09_13 &&
    setSpread_09_14)) &&
    (setSpread_09_15 &&
    (setSpread_09_16 &&
    setSpread_09_17))) &&
    ((setSpread_09_18 &&
    (setSpread_09_19 &&
    setSpread_09_20)) &&
    (setSpread_09_21 &&
    (setSpread_09_22 &&
    setSpread_09_23))))) = true := by
  simp only [setSpread_09_00_ok, setSpread_09_01_ok, setSpread_09_02_ok, setSpread_09_03_ok, setSpread_09_04_ok, setSpread_09_05_ok, setSpread_09_06_ok, setSpread_09_07_ok, setSpread_09_08_ok, setSpread_09_09_ok, setSpread_09_10_ok, setSpread_09_11_ok, setSpread_09_12_ok, setSpread_09_13_ok, setSpread_09_14_ok, setSpread_09_15_ok, setSpread_09_16_ok, setSpread_09_17_ok, setSpread_09_18_ok, setSpread_09_19_ok, setSpread_09_20_ok, setSpread_09_21_ok, setSpread_09_22_ok, setSpread_09_23_ok, Bool.and_true]

theorem verifiedSpread_09 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup09 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_09
  simp only [setSpread_09_00, setSpread_09_01, setSpread_09_02, setSpread_09_03, setSpread_09_04, setSpread_09_05, setSpread_09_06, setSpread_09_07, setSpread_09_08, setSpread_09_09, setSpread_09_10, setSpread_09_11, setSpread_09_12, setSpread_09_13, setSpread_09_14, setSpread_09_15, setSpread_09_16, setSpread_09_17, setSpread_09_18, setSpread_09_19, setSpread_09_20, setSpread_09_21, setSpread_09_22, setSpread_09_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup09, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_09
