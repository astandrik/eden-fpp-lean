import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_30_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 112 67 0x3c0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 112 86 0x3c0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 112 105 0x7ff800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 98 112 112 0xfff800000000000000000))
private theorem setSpread_30_00_ok : setSpread_30_00 = true := by decide +kernel

private def setSpread_30_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 0 0 0xfffffffffffffffffc0003fffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 0 1 0x400000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 0 2 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 0 3 0x1807000000000000000000))
private theorem setSpread_30_01_ok : setSpread_30_01 = true := by decide +kernel

private def setSpread_30_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 0 10 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 0 105 0x1c07800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 0 112 0x1001c00000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 2 11 0xe000000000000000000))
private theorem setSpread_30_02_ok : setSpread_30_02 = true := by decide +kernel

private def setSpread_30_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 2 18 0x2000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 2 19 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 2 68 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 2 105 0x1f8000000000000000000))
private theorem setSpread_30_03_ok : setSpread_30_03 = true := by decide +kernel

private def setSpread_30_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 2 112 0x802000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 2 113 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 3 0 0x2000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 3 3 0x7f8000000000000000000))
private theorem setSpread_30_04_ok : setSpread_30_04 = true := by decide +kernel

private def setSpread_30_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 3 10 0x1000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 3 11 0xff0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 3 18 0xc000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 3 19 0xfe0000000000000000000))
private theorem setSpread_30_05_ok : setSpread_30_05 = true := by decide +kernel

private def setSpread_30_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 3 26 0xc10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 3 27 0x60000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 3 28 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 3 31 0x380000000000000000000))
private theorem setSpread_30_06_ok : setSpread_30_06 = true := by decide +kernel

private def setSpread_30_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 3 66 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 3 67 0x240000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 3 69 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 3 86 0x3c0000000000000000000))
private theorem setSpread_30_07_ok : setSpread_30_07 = true := by decide +kernel

private def setSpread_30_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 3 105 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 3 112 0x6fc000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 3 120 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 10 3 0x798000000000000000000))
private theorem setSpread_30_08_ok : setSpread_30_08 = true := by decide +kernel

private def setSpread_30_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 10 11 0x1800000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 10 18 0x4000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 10 19 0x808000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 10 26 0x8000000000000000000))
private theorem setSpread_30_09_ok : setSpread_30_09 = true := by decide +kernel

private def setSpread_30_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 10 27 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 10 28 0xa0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 10 66 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 10 68 0x200000000000000000000))
private theorem setSpread_30_10_ok : setSpread_30_10 = true := by decide +kernel

private def setSpread_30_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 10 86 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 10 87 0x300000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 10 105 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 10 113 0x80000000000000000000))
private theorem setSpread_30_11_ok : setSpread_30_11 = true := by decide +kernel

private def setSpread_30_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 11 0 0x2000000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 11 3 0x60000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 11 11 0x7f0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 11 18 0x1000000000000000000000))
private theorem setSpread_30_12_ok : setSpread_30_12 = true := by decide +kernel

private def setSpread_30_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 11 19 0x7e0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 11 27 0xc40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 11 28 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 11 31 0x2a0000000000000000000))
private theorem setSpread_30_13_ok : setSpread_30_13 = true := by decide +kernel

private def setSpread_30_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 11 32 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 11 49 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 11 66 0xc00000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 11 67 0x60000000000000000000))
private theorem setSpread_30_14_ok : setSpread_30_14 = true := by decide +kernel

private def setSpread_30_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 11 69 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 11 86 0xc0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 11 88 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 11 112 0x67c000000000000000000))
private theorem setSpread_30_15_ok : setSpread_30_15 = true := by decide +kernel

private def setSpread_30_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 11 120 0x180000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 18 1 0x2000000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 18 3 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 18 11 0x770000000000000000000))
private theorem setSpread_30_16_ok : setSpread_30_16 = true := by decide +kernel

private def setSpread_30_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 18 19 0x14c0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 18 28 0xc40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 18 31 0x860000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 18 32 0x280000000000000000000))
private theorem setSpread_30_17_ok : setSpread_30_17 = true := by decide +kernel

private def setSpread_30_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 18 49 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 18 67 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 18 69 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 18 87 0x4c0000000000000000000))
private theorem setSpread_30_18_ok : setSpread_30_18 = true := by decide +kernel

private def setSpread_30_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 18 88 0x4c0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 18 112 0x200c000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 18 113 0x440000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 18 120 0x5c0000000000000000000))
private theorem setSpread_30_19_ok : setSpread_30_19 = true := by decide +kernel

private def setSpread_30_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 19 3 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 19 11 0x80000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 19 19 0x320000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 19 26 0x1000000000000000000000))
private theorem setSpread_30_20_ok : setSpread_30_20 = true := by decide +kernel

private def setSpread_30_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 19 28 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 19 31 0x400000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 19 32 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 19 49 0x300000000000000000000))
private theorem setSpread_30_21_ok : setSpread_30_21 = true := by decide +kernel

private def setSpread_30_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 19 66 0x800000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 19 67 0x440000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 19 69 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 19 88 0x300000000000000000000))
private theorem setSpread_30_22_ok : setSpread_30_22 = true := by decide +kernel

private def setSpread_30_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 19 112 0x230000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 26 3 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 26 12 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 99 26 15 0x80000000000000000000))
private theorem setSpread_30_23_ok : setSpread_30_23 = true := by decide +kernel

private theorem joinSpread_30 : ((((setSpread_30_00 &&
    (setSpread_30_01 &&
    setSpread_30_02)) &&
    (setSpread_30_03 &&
    (setSpread_30_04 &&
    setSpread_30_05))) &&
    ((setSpread_30_06 &&
    (setSpread_30_07 &&
    setSpread_30_08)) &&
    (setSpread_30_09 &&
    (setSpread_30_10 &&
    setSpread_30_11)))) &&
    (((setSpread_30_12 &&
    (setSpread_30_13 &&
    setSpread_30_14)) &&
    (setSpread_30_15 &&
    (setSpread_30_16 &&
    setSpread_30_17))) &&
    ((setSpread_30_18 &&
    (setSpread_30_19 &&
    setSpread_30_20)) &&
    (setSpread_30_21 &&
    (setSpread_30_22 &&
    setSpread_30_23))))) = true := by
  simp only [setSpread_30_00_ok, setSpread_30_01_ok, setSpread_30_02_ok, setSpread_30_03_ok, setSpread_30_04_ok, setSpread_30_05_ok, setSpread_30_06_ok, setSpread_30_07_ok, setSpread_30_08_ok, setSpread_30_09_ok, setSpread_30_10_ok, setSpread_30_11_ok, setSpread_30_12_ok, setSpread_30_13_ok, setSpread_30_14_ok, setSpread_30_15_ok, setSpread_30_16_ok, setSpread_30_17_ok, setSpread_30_18_ok, setSpread_30_19_ok, setSpread_30_20_ok, setSpread_30_21_ok, setSpread_30_22_ok, setSpread_30_23_ok, Bool.and_true]

theorem verifiedSpread_30 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup30 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_30
  simp only [setSpread_30_00, setSpread_30_01, setSpread_30_02, setSpread_30_03, setSpread_30_04, setSpread_30_05, setSpread_30_06, setSpread_30_07, setSpread_30_08, setSpread_30_09, setSpread_30_10, setSpread_30_11, setSpread_30_12, setSpread_30_13, setSpread_30_14, setSpread_30_15, setSpread_30_16, setSpread_30_17, setSpread_30_18, setSpread_30_19, setSpread_30_20, setSpread_30_21, setSpread_30_22, setSpread_30_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup30, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_30
