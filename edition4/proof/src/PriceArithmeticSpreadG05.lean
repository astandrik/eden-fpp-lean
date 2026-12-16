import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_05_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 53 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 53 0 10 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 53 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 53 0 18 0x10000000000000000000))
private theorem setSpread_05_00_ok : setSpread_05_00 = true := by decide +kernel

private def setSpread_05_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 53 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 53 0 112 0x7e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 54 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 54 0 1 0x42000000000000000000))
private theorem setSpread_05_01_ok : setSpread_05_01 = true := by decide +kernel

private def setSpread_05_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 54 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 54 0 3 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 54 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 54 0 11 0x10000000000000000000))
private theorem setSpread_05_02_ok : setSpread_05_02 = true := by decide +kernel

private def setSpread_05_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 54 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 54 0 105 0x3c000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 54 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 55 0 0 0xfffffffffffffffffff81ffffffffffffffffff))
private theorem setSpread_05_03_ok : setSpread_05_03 = true := by decide +kernel

private def setSpread_05_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 55 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 55 0 2 0x24000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 55 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 55 0 10 0x8000000000000000000))
private theorem setSpread_05_04_ok : setSpread_05_04 = true := by decide +kernel

private def setSpread_05_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 55 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 55 0 18 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 55 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 55 0 112 0x7e000000000000000000))
private theorem setSpread_05_05_ok : setSpread_05_05 = true := by decide +kernel

private def setSpread_05_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 56 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 56 0 1 0x42000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 56 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 56 0 3 0x18000000000000000000))
private theorem setSpread_05_06_ok : setSpread_05_06 = true := by decide +kernel

private def setSpread_05_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 56 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 56 0 11 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 56 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 56 0 105 0x3c000000000000000000))
private theorem setSpread_05_07_ok : setSpread_05_07 = true := by decide +kernel

private def setSpread_05_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 56 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 57 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 57 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 57 0 2 0x24000000000000000000))
private theorem setSpread_05_08_ok : setSpread_05_08 = true := by decide +kernel

private def setSpread_05_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 57 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 57 0 10 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 57 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 57 0 18 0x10000000000000000000))
private theorem setSpread_05_09_ok : setSpread_05_09 = true := by decide +kernel

private def setSpread_05_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 57 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 57 0 112 0x7e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 58 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 58 0 1 0x42000000000000000000))
private theorem setSpread_05_10_ok : setSpread_05_10 = true := by decide +kernel

private def setSpread_05_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 58 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 58 0 3 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 58 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 58 0 11 0x10000000000000000000))
private theorem setSpread_05_11_ok : setSpread_05_11 = true := by decide +kernel

private def setSpread_05_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 58 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 58 0 105 0x3c000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 58 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 59 0 0 0xfffffffffffffffffff81ffffffffffffffffff))
private theorem setSpread_05_12_ok : setSpread_05_12 = true := by decide +kernel

private def setSpread_05_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 59 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 59 0 2 0x24000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 59 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 59 0 10 0x8000000000000000000))
private theorem setSpread_05_13_ok : setSpread_05_13 = true := by decide +kernel

private def setSpread_05_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 59 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 59 0 18 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 59 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 59 0 112 0x7e000000000000000000))
private theorem setSpread_05_14_ok : setSpread_05_14 = true := by decide +kernel

private def setSpread_05_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 60 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 60 0 1 0x42000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 60 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 60 0 3 0x18000000000000000000))
private theorem setSpread_05_15_ok : setSpread_05_15 = true := by decide +kernel

private def setSpread_05_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 60 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 60 0 11 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 60 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 60 0 105 0x3c000000000000000000))
private theorem setSpread_05_16_ok : setSpread_05_16 = true := by decide +kernel

private def setSpread_05_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 60 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 61 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 61 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 61 0 2 0x24000000000000000000))
private theorem setSpread_05_17_ok : setSpread_05_17 = true := by decide +kernel

private def setSpread_05_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 61 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 61 0 10 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 61 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 61 0 18 0x10000000000000000000))
private theorem setSpread_05_18_ok : setSpread_05_18 = true := by decide +kernel

private def setSpread_05_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 61 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 61 0 112 0x7e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 62 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 62 0 1 0x42000000000000000000))
private theorem setSpread_05_19_ok : setSpread_05_19 = true := by decide +kernel

private def setSpread_05_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 62 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 62 0 3 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 62 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 62 0 11 0x10000000000000000000))
private theorem setSpread_05_20_ok : setSpread_05_20 = true := by decide +kernel

private def setSpread_05_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 62 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 62 0 105 0x3c000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 62 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 63 0 0 0xfffffffffffffffffff81ffffffffffffffffff))
private theorem setSpread_05_21_ok : setSpread_05_21 = true := by decide +kernel

private def setSpread_05_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 63 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 63 0 2 0x24000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 63 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 63 0 10 0x8000000000000000000))
private theorem setSpread_05_22_ok : setSpread_05_22 = true := by decide +kernel

private def setSpread_05_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 63 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 63 0 18 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 63 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 63 0 112 0x7e000000000000000000))
private theorem setSpread_05_23_ok : setSpread_05_23 = true := by decide +kernel

private theorem joinSpread_05 : ((((setSpread_05_00 &&
    (setSpread_05_01 &&
    setSpread_05_02)) &&
    (setSpread_05_03 &&
    (setSpread_05_04 &&
    setSpread_05_05))) &&
    ((setSpread_05_06 &&
    (setSpread_05_07 &&
    setSpread_05_08)) &&
    (setSpread_05_09 &&
    (setSpread_05_10 &&
    setSpread_05_11)))) &&
    (((setSpread_05_12 &&
    (setSpread_05_13 &&
    setSpread_05_14)) &&
    (setSpread_05_15 &&
    (setSpread_05_16 &&
    setSpread_05_17))) &&
    ((setSpread_05_18 &&
    (setSpread_05_19 &&
    setSpread_05_20)) &&
    (setSpread_05_21 &&
    (setSpread_05_22 &&
    setSpread_05_23))))) = true := by
  simp only [setSpread_05_00_ok, setSpread_05_01_ok, setSpread_05_02_ok, setSpread_05_03_ok, setSpread_05_04_ok, setSpread_05_05_ok, setSpread_05_06_ok, setSpread_05_07_ok, setSpread_05_08_ok, setSpread_05_09_ok, setSpread_05_10_ok, setSpread_05_11_ok, setSpread_05_12_ok, setSpread_05_13_ok, setSpread_05_14_ok, setSpread_05_15_ok, setSpread_05_16_ok, setSpread_05_17_ok, setSpread_05_18_ok, setSpread_05_19_ok, setSpread_05_20_ok, setSpread_05_21_ok, setSpread_05_22_ok, setSpread_05_23_ok, Bool.and_true]

theorem verifiedSpread_05 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup05 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_05
  simp only [setSpread_05_00, setSpread_05_01, setSpread_05_02, setSpread_05_03, setSpread_05_04, setSpread_05_05, setSpread_05_06, setSpread_05_07, setSpread_05_08, setSpread_05_09, setSpread_05_10, setSpread_05_11, setSpread_05_12, setSpread_05_13, setSpread_05_14, setSpread_05_15, setSpread_05_16, setSpread_05_17, setSpread_05_18, setSpread_05_19, setSpread_05_20, setSpread_05_21, setSpread_05_22, setSpread_05_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup05, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_05
