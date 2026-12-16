import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_01_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 10 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 10 0 105 0x3c000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 10 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 11 0 0 0xfffffffffffffffffff81ffffffffffffffffff))
private theorem setSpread_01_00_ok : setSpread_01_00 = true := by decide +kernel

private def setSpread_01_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 11 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 11 0 2 0x24000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 11 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 11 0 10 0x8000000000000000000))
private theorem setSpread_01_01_ok : setSpread_01_01 = true := by decide +kernel

private def setSpread_01_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 11 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 11 0 18 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 11 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 11 0 112 0x7e000000000000000000))
private theorem setSpread_01_02_ok : setSpread_01_02 = true := by decide +kernel

private def setSpread_01_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 12 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 12 0 1 0x42000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 12 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 12 0 3 0x18000000000000000000))
private theorem setSpread_01_03_ok : setSpread_01_03 = true := by decide +kernel

private def setSpread_01_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 12 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 12 0 11 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 12 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 12 0 105 0x3c000000000000000000))
private theorem setSpread_01_04_ok : setSpread_01_04 = true := by decide +kernel

private def setSpread_01_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 12 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 13 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 13 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 13 0 2 0x24000000000000000000))
private theorem setSpread_01_05_ok : setSpread_01_05 = true := by decide +kernel

private def setSpread_01_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 13 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 13 0 10 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 13 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 13 0 18 0x10000000000000000000))
private theorem setSpread_01_06_ok : setSpread_01_06 = true := by decide +kernel

private def setSpread_01_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 13 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 13 0 112 0x7e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 14 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 14 0 1 0x42000000000000000000))
private theorem setSpread_01_07_ok : setSpread_01_07 = true := by decide +kernel

private def setSpread_01_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 14 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 14 0 3 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 14 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 14 0 11 0x10000000000000000000))
private theorem setSpread_01_08_ok : setSpread_01_08 = true := by decide +kernel

private def setSpread_01_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 14 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 14 0 105 0x3c000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 14 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 15 0 0 0xfffffffffffffffffff81ffffffffffffffffff))
private theorem setSpread_01_09_ok : setSpread_01_09 = true := by decide +kernel

private def setSpread_01_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 15 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 15 0 2 0x24000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 15 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 15 0 10 0x8000000000000000000))
private theorem setSpread_01_10_ok : setSpread_01_10 = true := by decide +kernel

private def setSpread_01_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 15 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 15 0 18 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 15 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 15 0 112 0x7e000000000000000000))
private theorem setSpread_01_11_ok : setSpread_01_11 = true := by decide +kernel

private def setSpread_01_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 16 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 16 0 1 0x42000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 16 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 16 0 3 0x18000000000000000000))
private theorem setSpread_01_12_ok : setSpread_01_12 = true := by decide +kernel

private def setSpread_01_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 16 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 16 0 11 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 16 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 16 0 105 0x3c000000000000000000))
private theorem setSpread_01_13_ok : setSpread_01_13 = true := by decide +kernel

private def setSpread_01_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 16 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 17 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 17 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 17 0 2 0x24000000000000000000))
private theorem setSpread_01_14_ok : setSpread_01_14 = true := by decide +kernel

private def setSpread_01_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 17 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 17 0 10 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 17 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 17 0 18 0x10000000000000000000))
private theorem setSpread_01_15_ok : setSpread_01_15 = true := by decide +kernel

private def setSpread_01_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 17 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 17 0 112 0x7e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 18 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 18 0 1 0x42000000000000000000))
private theorem setSpread_01_16_ok : setSpread_01_16 = true := by decide +kernel

private def setSpread_01_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 18 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 18 0 3 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 18 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 18 0 11 0x10000000000000000000))
private theorem setSpread_01_17_ok : setSpread_01_17 = true := by decide +kernel

private def setSpread_01_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 18 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 18 0 105 0x3c000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 18 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 19 0 0 0xfffffffffffffffffff81ffffffffffffffffff))
private theorem setSpread_01_18_ok : setSpread_01_18 = true := by decide +kernel

private def setSpread_01_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 19 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 19 0 2 0x24000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 19 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 19 0 10 0x8000000000000000000))
private theorem setSpread_01_19_ok : setSpread_01_19 = true := by decide +kernel

private def setSpread_01_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 19 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 19 0 18 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 19 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 19 0 112 0x7e000000000000000000))
private theorem setSpread_01_20_ok : setSpread_01_20 = true := by decide +kernel

private def setSpread_01_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 20 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 20 0 1 0x42000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 20 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 20 0 3 0x18000000000000000000))
private theorem setSpread_01_21_ok : setSpread_01_21 = true := by decide +kernel

private def setSpread_01_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 20 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 20 0 11 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 20 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 20 0 105 0x3c000000000000000000))
private theorem setSpread_01_22_ok : setSpread_01_22 = true := by decide +kernel

private def setSpread_01_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 20 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 21 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 21 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 21 0 2 0x24000000000000000000))
private theorem setSpread_01_23_ok : setSpread_01_23 = true := by decide +kernel

private theorem joinSpread_01 : ((((setSpread_01_00 &&
    (setSpread_01_01 &&
    setSpread_01_02)) &&
    (setSpread_01_03 &&
    (setSpread_01_04 &&
    setSpread_01_05))) &&
    ((setSpread_01_06 &&
    (setSpread_01_07 &&
    setSpread_01_08)) &&
    (setSpread_01_09 &&
    (setSpread_01_10 &&
    setSpread_01_11)))) &&
    (((setSpread_01_12 &&
    (setSpread_01_13 &&
    setSpread_01_14)) &&
    (setSpread_01_15 &&
    (setSpread_01_16 &&
    setSpread_01_17))) &&
    ((setSpread_01_18 &&
    (setSpread_01_19 &&
    setSpread_01_20)) &&
    (setSpread_01_21 &&
    (setSpread_01_22 &&
    setSpread_01_23))))) = true := by
  simp only [setSpread_01_00_ok, setSpread_01_01_ok, setSpread_01_02_ok, setSpread_01_03_ok, setSpread_01_04_ok, setSpread_01_05_ok, setSpread_01_06_ok, setSpread_01_07_ok, setSpread_01_08_ok, setSpread_01_09_ok, setSpread_01_10_ok, setSpread_01_11_ok, setSpread_01_12_ok, setSpread_01_13_ok, setSpread_01_14_ok, setSpread_01_15_ok, setSpread_01_16_ok, setSpread_01_17_ok, setSpread_01_18_ok, setSpread_01_19_ok, setSpread_01_20_ok, setSpread_01_21_ok, setSpread_01_22_ok, setSpread_01_23_ok, Bool.and_true]

theorem verifiedSpread_01 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup01 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_01
  simp only [setSpread_01_00, setSpread_01_01, setSpread_01_02, setSpread_01_03, setSpread_01_04, setSpread_01_05, setSpread_01_06, setSpread_01_07, setSpread_01_08, setSpread_01_09, setSpread_01_10, setSpread_01_11, setSpread_01_12, setSpread_01_13, setSpread_01_14, setSpread_01_15, setSpread_01_16, setSpread_01_17, setSpread_01_18, setSpread_01_19, setSpread_01_20, setSpread_01_21, setSpread_01_22, setSpread_01_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup01, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_01
