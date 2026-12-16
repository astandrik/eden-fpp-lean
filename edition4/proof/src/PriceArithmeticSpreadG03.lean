import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_03_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 32 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 32 0 1 0x42000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 32 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 32 0 3 0x18000000000000000000))
private theorem setSpread_03_00_ok : setSpread_03_00 = true := by decide +kernel

private def setSpread_03_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 32 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 32 0 11 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 32 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 32 0 105 0x3c000000000000000000))
private theorem setSpread_03_01_ok : setSpread_03_01 = true := by decide +kernel

private def setSpread_03_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 32 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 33 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 33 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 33 0 2 0x24000000000000000000))
private theorem setSpread_03_02_ok : setSpread_03_02 = true := by decide +kernel

private def setSpread_03_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 33 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 33 0 10 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 33 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 33 0 18 0x10000000000000000000))
private theorem setSpread_03_03_ok : setSpread_03_03 = true := by decide +kernel

private def setSpread_03_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 33 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 33 0 112 0x7e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 34 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 34 0 1 0x42000000000000000000))
private theorem setSpread_03_04_ok : setSpread_03_04 = true := by decide +kernel

private def setSpread_03_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 34 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 34 0 3 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 34 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 34 0 11 0x10000000000000000000))
private theorem setSpread_03_05_ok : setSpread_03_05 = true := by decide +kernel

private def setSpread_03_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 34 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 34 0 105 0x3c000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 34 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 35 0 0 0xfffffffffffffffffff81ffffffffffffffffff))
private theorem setSpread_03_06_ok : setSpread_03_06 = true := by decide +kernel

private def setSpread_03_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 35 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 35 0 2 0x24000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 35 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 35 0 10 0x8000000000000000000))
private theorem setSpread_03_07_ok : setSpread_03_07 = true := by decide +kernel

private def setSpread_03_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 35 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 35 0 18 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 35 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 35 0 112 0x7e000000000000000000))
private theorem setSpread_03_08_ok : setSpread_03_08 = true := by decide +kernel

private def setSpread_03_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 36 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 36 0 1 0x42000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 36 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 36 0 3 0x18000000000000000000))
private theorem setSpread_03_09_ok : setSpread_03_09 = true := by decide +kernel

private def setSpread_03_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 36 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 36 0 11 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 36 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 36 0 105 0x3c000000000000000000))
private theorem setSpread_03_10_ok : setSpread_03_10 = true := by decide +kernel

private def setSpread_03_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 36 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 37 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 37 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 37 0 2 0x24000000000000000000))
private theorem setSpread_03_11_ok : setSpread_03_11 = true := by decide +kernel

private def setSpread_03_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 37 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 37 0 10 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 37 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 37 0 18 0x10000000000000000000))
private theorem setSpread_03_12_ok : setSpread_03_12 = true := by decide +kernel

private def setSpread_03_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 37 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 37 0 112 0x7e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 38 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 38 0 1 0x42000000000000000000))
private theorem setSpread_03_13_ok : setSpread_03_13 = true := by decide +kernel

private def setSpread_03_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 38 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 38 0 3 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 38 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 38 0 11 0x10000000000000000000))
private theorem setSpread_03_14_ok : setSpread_03_14 = true := by decide +kernel

private def setSpread_03_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 38 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 38 0 105 0x3c000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 38 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 39 0 0 0xfffffffffffffffffff81ffffffffffffffffff))
private theorem setSpread_03_15_ok : setSpread_03_15 = true := by decide +kernel

private def setSpread_03_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 39 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 39 0 2 0x24000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 39 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 39 0 10 0x8000000000000000000))
private theorem setSpread_03_16_ok : setSpread_03_16 = true := by decide +kernel

private def setSpread_03_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 39 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 39 0 18 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 39 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 39 0 112 0x7e000000000000000000))
private theorem setSpread_03_17_ok : setSpread_03_17 = true := by decide +kernel

private def setSpread_03_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 40 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 40 0 1 0x42000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 40 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 40 0 3 0x18000000000000000000))
private theorem setSpread_03_18_ok : setSpread_03_18 = true := by decide +kernel

private def setSpread_03_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 40 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 40 0 11 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 40 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 40 0 105 0x3c000000000000000000))
private theorem setSpread_03_19_ok : setSpread_03_19 = true := by decide +kernel

private def setSpread_03_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 40 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 41 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 41 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 41 0 2 0x24000000000000000000))
private theorem setSpread_03_20_ok : setSpread_03_20 = true := by decide +kernel

private def setSpread_03_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 41 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 41 0 10 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 41 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 41 0 18 0x10000000000000000000))
private theorem setSpread_03_21_ok : setSpread_03_21 = true := by decide +kernel

private def setSpread_03_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 41 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 41 0 112 0x7e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 42 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 42 0 1 0x42000000000000000000))
private theorem setSpread_03_22_ok : setSpread_03_22 = true := by decide +kernel

private def setSpread_03_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 42 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 42 0 3 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 42 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 42 0 11 0x10000000000000000000))
private theorem setSpread_03_23_ok : setSpread_03_23 = true := by decide +kernel

private theorem joinSpread_03 : ((((setSpread_03_00 &&
    (setSpread_03_01 &&
    setSpread_03_02)) &&
    (setSpread_03_03 &&
    (setSpread_03_04 &&
    setSpread_03_05))) &&
    ((setSpread_03_06 &&
    (setSpread_03_07 &&
    setSpread_03_08)) &&
    (setSpread_03_09 &&
    (setSpread_03_10 &&
    setSpread_03_11)))) &&
    (((setSpread_03_12 &&
    (setSpread_03_13 &&
    setSpread_03_14)) &&
    (setSpread_03_15 &&
    (setSpread_03_16 &&
    setSpread_03_17))) &&
    ((setSpread_03_18 &&
    (setSpread_03_19 &&
    setSpread_03_20)) &&
    (setSpread_03_21 &&
    (setSpread_03_22 &&
    setSpread_03_23))))) = true := by
  simp only [setSpread_03_00_ok, setSpread_03_01_ok, setSpread_03_02_ok, setSpread_03_03_ok, setSpread_03_04_ok, setSpread_03_05_ok, setSpread_03_06_ok, setSpread_03_07_ok, setSpread_03_08_ok, setSpread_03_09_ok, setSpread_03_10_ok, setSpread_03_11_ok, setSpread_03_12_ok, setSpread_03_13_ok, setSpread_03_14_ok, setSpread_03_15_ok, setSpread_03_16_ok, setSpread_03_17_ok, setSpread_03_18_ok, setSpread_03_19_ok, setSpread_03_20_ok, setSpread_03_21_ok, setSpread_03_22_ok, setSpread_03_23_ok, Bool.and_true]

theorem verifiedSpread_03 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup03 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_03
  simp only [setSpread_03_00, setSpread_03_01, setSpread_03_02, setSpread_03_03, setSpread_03_04, setSpread_03_05, setSpread_03_06, setSpread_03_07, setSpread_03_08, setSpread_03_09, setSpread_03_10, setSpread_03_11, setSpread_03_12, setSpread_03_13, setSpread_03_14, setSpread_03_15, setSpread_03_16, setSpread_03_17, setSpread_03_18, setSpread_03_19, setSpread_03_20, setSpread_03_21, setSpread_03_22, setSpread_03_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup03, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_03
