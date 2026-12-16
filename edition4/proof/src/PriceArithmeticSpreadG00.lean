import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_00_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 0 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 0 0 1 0x42000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 0 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 0 0 3 0x18000000000000000000))
private theorem setSpread_00_00_ok : setSpread_00_00 = true := by decide +kernel

private def setSpread_00_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 0 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 0 0 11 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 0 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 0 0 105 0x3c000000000000000000))
private theorem setSpread_00_01_ok : setSpread_00_01 = true := by decide +kernel

private def setSpread_00_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 0 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 1 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 1 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 1 0 2 0x24000000000000000000))
private theorem setSpread_00_02_ok : setSpread_00_02 = true := by decide +kernel

private def setSpread_00_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 1 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 1 0 10 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 1 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 1 0 18 0x10000000000000000000))
private theorem setSpread_00_03_ok : setSpread_00_03 = true := by decide +kernel

private def setSpread_00_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 1 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 1 0 112 0x7e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 2 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 2 0 1 0x42000000000000000000))
private theorem setSpread_00_04_ok : setSpread_00_04 = true := by decide +kernel

private def setSpread_00_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 2 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 2 0 3 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 2 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 2 0 11 0x10000000000000000000))
private theorem setSpread_00_05_ok : setSpread_00_05 = true := by decide +kernel

private def setSpread_00_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 2 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 2 0 105 0x3c000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 2 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 3 0 0 0xfffffffffffffffffff81ffffffffffffffffff))
private theorem setSpread_00_06_ok : setSpread_00_06 = true := by decide +kernel

private def setSpread_00_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 3 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 3 0 2 0x24000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 3 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 3 0 10 0x8000000000000000000))
private theorem setSpread_00_07_ok : setSpread_00_07 = true := by decide +kernel

private def setSpread_00_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 3 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 3 0 18 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 3 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 3 0 112 0x7e000000000000000000))
private theorem setSpread_00_08_ok : setSpread_00_08 = true := by decide +kernel

private def setSpread_00_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 4 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 4 0 1 0x42000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 4 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 4 0 3 0x18000000000000000000))
private theorem setSpread_00_09_ok : setSpread_00_09 = true := by decide +kernel

private def setSpread_00_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 4 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 4 0 11 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 4 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 4 0 105 0x3c000000000000000000))
private theorem setSpread_00_10_ok : setSpread_00_10 = true := by decide +kernel

private def setSpread_00_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 4 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 5 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 5 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 5 0 2 0x24000000000000000000))
private theorem setSpread_00_11_ok : setSpread_00_11 = true := by decide +kernel

private def setSpread_00_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 5 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 5 0 10 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 5 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 5 0 18 0x10000000000000000000))
private theorem setSpread_00_12_ok : setSpread_00_12 = true := by decide +kernel

private def setSpread_00_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 5 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 5 0 112 0x7e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 6 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 6 0 1 0x42000000000000000000))
private theorem setSpread_00_13_ok : setSpread_00_13 = true := by decide +kernel

private def setSpread_00_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 6 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 6 0 3 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 6 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 6 0 11 0x10000000000000000000))
private theorem setSpread_00_14_ok : setSpread_00_14 = true := by decide +kernel

private def setSpread_00_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 6 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 6 0 105 0x3c000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 6 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 7 0 0 0xfffffffffffffffffff81ffffffffffffffffff))
private theorem setSpread_00_15_ok : setSpread_00_15 = true := by decide +kernel

private def setSpread_00_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 7 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 7 0 2 0x24000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 7 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 7 0 10 0x8000000000000000000))
private theorem setSpread_00_16_ok : setSpread_00_16 = true := by decide +kernel

private def setSpread_00_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 7 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 7 0 18 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 7 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 7 0 112 0x7e000000000000000000))
private theorem setSpread_00_17_ok : setSpread_00_17 = true := by decide +kernel

private def setSpread_00_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 8 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 8 0 1 0x42000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 8 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 8 0 3 0x18000000000000000000))
private theorem setSpread_00_18_ok : setSpread_00_18 = true := by decide +kernel

private def setSpread_00_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 8 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 8 0 11 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 8 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 8 0 105 0x3c000000000000000000))
private theorem setSpread_00_19_ok : setSpread_00_19 = true := by decide +kernel

private def setSpread_00_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 8 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 9 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 9 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 9 0 2 0x24000000000000000000))
private theorem setSpread_00_20_ok : setSpread_00_20 = true := by decide +kernel

private def setSpread_00_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 9 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 9 0 10 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 9 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 9 0 18 0x10000000000000000000))
private theorem setSpread_00_21_ok : setSpread_00_21 = true := by decide +kernel

private def setSpread_00_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 9 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 9 0 112 0x7e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 10 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 10 0 1 0x42000000000000000000))
private theorem setSpread_00_22_ok : setSpread_00_22 = true := by decide +kernel

private def setSpread_00_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 10 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 10 0 3 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 10 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 10 0 11 0x10000000000000000000))
private theorem setSpread_00_23_ok : setSpread_00_23 = true := by decide +kernel

private theorem joinSpread_00 : ((((setSpread_00_00 &&
    (setSpread_00_01 &&
    setSpread_00_02)) &&
    (setSpread_00_03 &&
    (setSpread_00_04 &&
    setSpread_00_05))) &&
    ((setSpread_00_06 &&
    (setSpread_00_07 &&
    setSpread_00_08)) &&
    (setSpread_00_09 &&
    (setSpread_00_10 &&
    setSpread_00_11)))) &&
    (((setSpread_00_12 &&
    (setSpread_00_13 &&
    setSpread_00_14)) &&
    (setSpread_00_15 &&
    (setSpread_00_16 &&
    setSpread_00_17))) &&
    ((setSpread_00_18 &&
    (setSpread_00_19 &&
    setSpread_00_20)) &&
    (setSpread_00_21 &&
    (setSpread_00_22 &&
    setSpread_00_23))))) = true := by
  simp only [setSpread_00_00_ok, setSpread_00_01_ok, setSpread_00_02_ok, setSpread_00_03_ok, setSpread_00_04_ok, setSpread_00_05_ok, setSpread_00_06_ok, setSpread_00_07_ok, setSpread_00_08_ok, setSpread_00_09_ok, setSpread_00_10_ok, setSpread_00_11_ok, setSpread_00_12_ok, setSpread_00_13_ok, setSpread_00_14_ok, setSpread_00_15_ok, setSpread_00_16_ok, setSpread_00_17_ok, setSpread_00_18_ok, setSpread_00_19_ok, setSpread_00_20_ok, setSpread_00_21_ok, setSpread_00_22_ok, setSpread_00_23_ok, Bool.and_true]

theorem verifiedSpread_00 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup00 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_00
  simp only [setSpread_00_00, setSpread_00_01, setSpread_00_02, setSpread_00_03, setSpread_00_04, setSpread_00_05, setSpread_00_06, setSpread_00_07, setSpread_00_08, setSpread_00_09, setSpread_00_10, setSpread_00_11, setSpread_00_12, setSpread_00_13, setSpread_00_14, setSpread_00_15, setSpread_00_16, setSpread_00_17, setSpread_00_18, setSpread_00_19, setSpread_00_20, setSpread_00_21, setSpread_00_22, setSpread_00_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup00, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_00
