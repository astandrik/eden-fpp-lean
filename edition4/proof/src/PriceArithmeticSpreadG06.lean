import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_06_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 64 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 64 0 1 0x42000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 64 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 64 0 3 0x18000000000000000000))
private theorem setSpread_06_00_ok : setSpread_06_00 = true := by decide +kernel

private def setSpread_06_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 64 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 64 0 11 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 64 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 64 0 105 0x3c000000000000000000))
private theorem setSpread_06_01_ok : setSpread_06_01 = true := by decide +kernel

private def setSpread_06_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 64 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 65 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 65 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 65 0 2 0x24000000000000000000))
private theorem setSpread_06_02_ok : setSpread_06_02 = true := by decide +kernel

private def setSpread_06_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 65 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 65 0 10 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 65 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 65 0 18 0x10000000000000000000))
private theorem setSpread_06_03_ok : setSpread_06_03 = true := by decide +kernel

private def setSpread_06_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 65 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 65 0 112 0x7e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 66 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 66 0 1 0x42000000000000000000))
private theorem setSpread_06_04_ok : setSpread_06_04 = true := by decide +kernel

private def setSpread_06_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 66 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 66 0 3 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 66 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 66 0 11 0x10000000000000000000))
private theorem setSpread_06_05_ok : setSpread_06_05 = true := by decide +kernel

private def setSpread_06_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 66 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 66 0 105 0x3c000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 66 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 67 0 0 0xfffffffffffffffffff81ffffffffffffffffff))
private theorem setSpread_06_06_ok : setSpread_06_06 = true := by decide +kernel

private def setSpread_06_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 67 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 67 0 2 0x24000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 67 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 67 0 10 0x8000000000000000000))
private theorem setSpread_06_07_ok : setSpread_06_07 = true := by decide +kernel

private def setSpread_06_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 67 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 67 0 18 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 67 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 67 0 112 0x7e000000000000000000))
private theorem setSpread_06_08_ok : setSpread_06_08 = true := by decide +kernel

private def setSpread_06_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 68 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 68 0 1 0x42000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 68 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 68 0 3 0x18000000000000000000))
private theorem setSpread_06_09_ok : setSpread_06_09 = true := by decide +kernel

private def setSpread_06_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 68 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 68 0 11 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 68 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 68 0 105 0x3c000000000000000000))
private theorem setSpread_06_10_ok : setSpread_06_10 = true := by decide +kernel

private def setSpread_06_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 68 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 69 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 69 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 69 0 2 0x24000000000000000000))
private theorem setSpread_06_11_ok : setSpread_06_11 = true := by decide +kernel

private def setSpread_06_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 69 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 69 0 10 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 69 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 69 0 18 0x10000000000000000000))
private theorem setSpread_06_12_ok : setSpread_06_12 = true := by decide +kernel

private def setSpread_06_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 69 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 69 0 112 0x7e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 70 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 70 0 1 0x42000000000000000000))
private theorem setSpread_06_13_ok : setSpread_06_13 = true := by decide +kernel

private def setSpread_06_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 70 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 70 0 3 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 70 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 70 0 11 0x10000000000000000000))
private theorem setSpread_06_14_ok : setSpread_06_14 = true := by decide +kernel

private def setSpread_06_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 70 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 70 0 105 0x3c000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 70 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 71 0 0 0xfffffffffffffffffff81ffffffffffffffffff))
private theorem setSpread_06_15_ok : setSpread_06_15 = true := by decide +kernel

private def setSpread_06_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 71 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 71 0 2 0x24000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 71 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 71 0 10 0x8000000000000000000))
private theorem setSpread_06_16_ok : setSpread_06_16 = true := by decide +kernel

private def setSpread_06_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 71 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 71 0 18 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 71 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 71 0 112 0x7e000000000000000000))
private theorem setSpread_06_17_ok : setSpread_06_17 = true := by decide +kernel

private def setSpread_06_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 72 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 72 0 1 0x42000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 72 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 72 0 3 0x18000000000000000000))
private theorem setSpread_06_18_ok : setSpread_06_18 = true := by decide +kernel

private def setSpread_06_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 72 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 72 0 11 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 72 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 72 0 105 0x3c000000000000000000))
private theorem setSpread_06_19_ok : setSpread_06_19 = true := by decide +kernel

private def setSpread_06_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 72 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 73 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 73 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 73 0 2 0x24000000000000000000))
private theorem setSpread_06_20_ok : setSpread_06_20 = true := by decide +kernel

private def setSpread_06_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 73 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 73 0 10 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 73 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 73 0 18 0x10000000000000000000))
private theorem setSpread_06_21_ok : setSpread_06_21 = true := by decide +kernel

private def setSpread_06_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 73 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 73 0 112 0x7e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 74 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 74 0 1 0x42000000000000000000))
private theorem setSpread_06_22_ok : setSpread_06_22 = true := by decide +kernel

private def setSpread_06_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 74 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 74 0 3 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 74 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 74 0 11 0x10000000000000000000))
private theorem setSpread_06_23_ok : setSpread_06_23 = true := by decide +kernel

private theorem joinSpread_06 : ((((setSpread_06_00 &&
    (setSpread_06_01 &&
    setSpread_06_02)) &&
    (setSpread_06_03 &&
    (setSpread_06_04 &&
    setSpread_06_05))) &&
    ((setSpread_06_06 &&
    (setSpread_06_07 &&
    setSpread_06_08)) &&
    (setSpread_06_09 &&
    (setSpread_06_10 &&
    setSpread_06_11)))) &&
    (((setSpread_06_12 &&
    (setSpread_06_13 &&
    setSpread_06_14)) &&
    (setSpread_06_15 &&
    (setSpread_06_16 &&
    setSpread_06_17))) &&
    ((setSpread_06_18 &&
    (setSpread_06_19 &&
    setSpread_06_20)) &&
    (setSpread_06_21 &&
    (setSpread_06_22 &&
    setSpread_06_23))))) = true := by
  simp only [setSpread_06_00_ok, setSpread_06_01_ok, setSpread_06_02_ok, setSpread_06_03_ok, setSpread_06_04_ok, setSpread_06_05_ok, setSpread_06_06_ok, setSpread_06_07_ok, setSpread_06_08_ok, setSpread_06_09_ok, setSpread_06_10_ok, setSpread_06_11_ok, setSpread_06_12_ok, setSpread_06_13_ok, setSpread_06_14_ok, setSpread_06_15_ok, setSpread_06_16_ok, setSpread_06_17_ok, setSpread_06_18_ok, setSpread_06_19_ok, setSpread_06_20_ok, setSpread_06_21_ok, setSpread_06_22_ok, setSpread_06_23_ok, Bool.and_true]

theorem verifiedSpread_06 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup06 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_06
  simp only [setSpread_06_00, setSpread_06_01, setSpread_06_02, setSpread_06_03, setSpread_06_04, setSpread_06_05, setSpread_06_06, setSpread_06_07, setSpread_06_08, setSpread_06_09, setSpread_06_10, setSpread_06_11, setSpread_06_12, setSpread_06_13, setSpread_06_14, setSpread_06_15, setSpread_06_16, setSpread_06_17, setSpread_06_18, setSpread_06_19, setSpread_06_20, setSpread_06_21, setSpread_06_22, setSpread_06_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup06, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_06
