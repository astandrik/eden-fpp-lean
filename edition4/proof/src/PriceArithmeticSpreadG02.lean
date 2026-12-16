import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_02_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 21 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 21 0 10 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 21 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 21 0 18 0x10000000000000000000))
private theorem setSpread_02_00_ok : setSpread_02_00 = true := by decide +kernel

private def setSpread_02_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 21 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 21 0 112 0x7e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 22 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 22 0 1 0x42000000000000000000))
private theorem setSpread_02_01_ok : setSpread_02_01 = true := by decide +kernel

private def setSpread_02_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 22 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 22 0 3 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 22 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 22 0 11 0x10000000000000000000))
private theorem setSpread_02_02_ok : setSpread_02_02 = true := by decide +kernel

private def setSpread_02_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 22 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 22 0 105 0x3c000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 22 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 23 0 0 0xfffffffffffffffffff81ffffffffffffffffff))
private theorem setSpread_02_03_ok : setSpread_02_03 = true := by decide +kernel

private def setSpread_02_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 23 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 23 0 2 0x24000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 23 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 23 0 10 0x8000000000000000000))
private theorem setSpread_02_04_ok : setSpread_02_04 = true := by decide +kernel

private def setSpread_02_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 23 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 23 0 18 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 23 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 23 0 112 0x7e000000000000000000))
private theorem setSpread_02_05_ok : setSpread_02_05 = true := by decide +kernel

private def setSpread_02_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 24 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 24 0 1 0x42000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 24 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 24 0 3 0x18000000000000000000))
private theorem setSpread_02_06_ok : setSpread_02_06 = true := by decide +kernel

private def setSpread_02_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 24 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 24 0 11 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 24 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 24 0 105 0x3c000000000000000000))
private theorem setSpread_02_07_ok : setSpread_02_07 = true := by decide +kernel

private def setSpread_02_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 24 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 25 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 25 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 25 0 2 0x24000000000000000000))
private theorem setSpread_02_08_ok : setSpread_02_08 = true := by decide +kernel

private def setSpread_02_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 25 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 25 0 10 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 25 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 25 0 18 0x10000000000000000000))
private theorem setSpread_02_09_ok : setSpread_02_09 = true := by decide +kernel

private def setSpread_02_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 25 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 25 0 112 0x7e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 26 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 26 0 1 0x42000000000000000000))
private theorem setSpread_02_10_ok : setSpread_02_10 = true := by decide +kernel

private def setSpread_02_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 26 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 26 0 3 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 26 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 26 0 11 0x10000000000000000000))
private theorem setSpread_02_11_ok : setSpread_02_11 = true := by decide +kernel

private def setSpread_02_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 26 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 26 0 105 0x3c000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 26 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 27 0 0 0xfffffffffffffffffff81ffffffffffffffffff))
private theorem setSpread_02_12_ok : setSpread_02_12 = true := by decide +kernel

private def setSpread_02_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 27 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 27 0 2 0x24000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 27 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 27 0 10 0x8000000000000000000))
private theorem setSpread_02_13_ok : setSpread_02_13 = true := by decide +kernel

private def setSpread_02_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 27 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 27 0 18 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 27 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 27 0 112 0x7e000000000000000000))
private theorem setSpread_02_14_ok : setSpread_02_14 = true := by decide +kernel

private def setSpread_02_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 28 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 28 0 1 0x42000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 28 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 28 0 3 0x18000000000000000000))
private theorem setSpread_02_15_ok : setSpread_02_15 = true := by decide +kernel

private def setSpread_02_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 28 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 28 0 11 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 28 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 28 0 105 0x3c000000000000000000))
private theorem setSpread_02_16_ok : setSpread_02_16 = true := by decide +kernel

private def setSpread_02_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 28 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 29 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 29 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 29 0 2 0x24000000000000000000))
private theorem setSpread_02_17_ok : setSpread_02_17 = true := by decide +kernel

private def setSpread_02_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 29 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 29 0 10 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 29 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 29 0 18 0x10000000000000000000))
private theorem setSpread_02_18_ok : setSpread_02_18 = true := by decide +kernel

private def setSpread_02_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 29 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 29 0 112 0x7e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 30 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 30 0 1 0x42000000000000000000))
private theorem setSpread_02_19_ok : setSpread_02_19 = true := by decide +kernel

private def setSpread_02_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 30 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 30 0 3 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 30 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 30 0 11 0x10000000000000000000))
private theorem setSpread_02_20_ok : setSpread_02_20 = true := by decide +kernel

private def setSpread_02_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 30 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 30 0 105 0x3c000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 30 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 31 0 0 0xfffffffffffffffffff81ffffffffffffffffff))
private theorem setSpread_02_21_ok : setSpread_02_21 = true := by decide +kernel

private def setSpread_02_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 31 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 31 0 2 0x24000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 31 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 31 0 10 0x8000000000000000000))
private theorem setSpread_02_22_ok : setSpread_02_22 = true := by decide +kernel

private def setSpread_02_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 31 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 31 0 18 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 31 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 31 0 112 0x7e000000000000000000))
private theorem setSpread_02_23_ok : setSpread_02_23 = true := by decide +kernel

private theorem joinSpread_02 : ((((setSpread_02_00 &&
    (setSpread_02_01 &&
    setSpread_02_02)) &&
    (setSpread_02_03 &&
    (setSpread_02_04 &&
    setSpread_02_05))) &&
    ((setSpread_02_06 &&
    (setSpread_02_07 &&
    setSpread_02_08)) &&
    (setSpread_02_09 &&
    (setSpread_02_10 &&
    setSpread_02_11)))) &&
    (((setSpread_02_12 &&
    (setSpread_02_13 &&
    setSpread_02_14)) &&
    (setSpread_02_15 &&
    (setSpread_02_16 &&
    setSpread_02_17))) &&
    ((setSpread_02_18 &&
    (setSpread_02_19 &&
    setSpread_02_20)) &&
    (setSpread_02_21 &&
    (setSpread_02_22 &&
    setSpread_02_23))))) = true := by
  simp only [setSpread_02_00_ok, setSpread_02_01_ok, setSpread_02_02_ok, setSpread_02_03_ok, setSpread_02_04_ok, setSpread_02_05_ok, setSpread_02_06_ok, setSpread_02_07_ok, setSpread_02_08_ok, setSpread_02_09_ok, setSpread_02_10_ok, setSpread_02_11_ok, setSpread_02_12_ok, setSpread_02_13_ok, setSpread_02_14_ok, setSpread_02_15_ok, setSpread_02_16_ok, setSpread_02_17_ok, setSpread_02_18_ok, setSpread_02_19_ok, setSpread_02_20_ok, setSpread_02_21_ok, setSpread_02_22_ok, setSpread_02_23_ok, Bool.and_true]

theorem verifiedSpread_02 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup02 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_02
  simp only [setSpread_02_00, setSpread_02_01, setSpread_02_02, setSpread_02_03, setSpread_02_04, setSpread_02_05, setSpread_02_06, setSpread_02_07, setSpread_02_08, setSpread_02_09, setSpread_02_10, setSpread_02_11, setSpread_02_12, setSpread_02_13, setSpread_02_14, setSpread_02_15, setSpread_02_16, setSpread_02_17, setSpread_02_18, setSpread_02_19, setSpread_02_20, setSpread_02_21, setSpread_02_22, setSpread_02_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup02, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_02
