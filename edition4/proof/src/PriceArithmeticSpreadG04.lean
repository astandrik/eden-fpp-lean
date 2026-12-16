import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_04_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 42 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 42 0 105 0x3c000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 42 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 43 0 0 0xfffffffffffffffffff81ffffffffffffffffff))
private theorem setSpread_04_00_ok : setSpread_04_00 = true := by decide +kernel

private def setSpread_04_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 43 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 43 0 2 0x24000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 43 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 43 0 10 0x8000000000000000000))
private theorem setSpread_04_01_ok : setSpread_04_01 = true := by decide +kernel

private def setSpread_04_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 43 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 43 0 18 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 43 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 43 0 112 0x7e000000000000000000))
private theorem setSpread_04_02_ok : setSpread_04_02 = true := by decide +kernel

private def setSpread_04_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 44 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 44 0 1 0x42000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 44 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 44 0 3 0x18000000000000000000))
private theorem setSpread_04_03_ok : setSpread_04_03 = true := by decide +kernel

private def setSpread_04_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 44 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 44 0 11 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 44 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 44 0 105 0x3c000000000000000000))
private theorem setSpread_04_04_ok : setSpread_04_04 = true := by decide +kernel

private def setSpread_04_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 44 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 45 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 45 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 45 0 2 0x24000000000000000000))
private theorem setSpread_04_05_ok : setSpread_04_05 = true := by decide +kernel

private def setSpread_04_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 45 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 45 0 10 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 45 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 45 0 18 0x10000000000000000000))
private theorem setSpread_04_06_ok : setSpread_04_06 = true := by decide +kernel

private def setSpread_04_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 45 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 45 0 112 0x7e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 46 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 46 0 1 0x42000000000000000000))
private theorem setSpread_04_07_ok : setSpread_04_07 = true := by decide +kernel

private def setSpread_04_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 46 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 46 0 3 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 46 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 46 0 11 0x10000000000000000000))
private theorem setSpread_04_08_ok : setSpread_04_08 = true := by decide +kernel

private def setSpread_04_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 46 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 46 0 105 0x3c000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 46 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 47 0 0 0xfffffffffffffffffff81ffffffffffffffffff))
private theorem setSpread_04_09_ok : setSpread_04_09 = true := by decide +kernel

private def setSpread_04_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 47 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 47 0 2 0x24000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 47 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 47 0 10 0x8000000000000000000))
private theorem setSpread_04_10_ok : setSpread_04_10 = true := by decide +kernel

private def setSpread_04_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 47 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 47 0 18 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 47 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 47 0 112 0x7e000000000000000000))
private theorem setSpread_04_11_ok : setSpread_04_11 = true := by decide +kernel

private def setSpread_04_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 48 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 48 0 1 0x42000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 48 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 48 0 3 0x18000000000000000000))
private theorem setSpread_04_12_ok : setSpread_04_12 = true := by decide +kernel

private def setSpread_04_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 48 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 48 0 11 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 48 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 48 0 105 0x3c000000000000000000))
private theorem setSpread_04_13_ok : setSpread_04_13 = true := by decide +kernel

private def setSpread_04_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 48 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 49 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 49 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 49 0 2 0x24000000000000000000))
private theorem setSpread_04_14_ok : setSpread_04_14 = true := by decide +kernel

private def setSpread_04_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 49 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 49 0 10 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 49 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 49 0 18 0x10000000000000000000))
private theorem setSpread_04_15_ok : setSpread_04_15 = true := by decide +kernel

private def setSpread_04_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 49 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 49 0 112 0x7e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 50 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 50 0 1 0x42000000000000000000))
private theorem setSpread_04_16_ok : setSpread_04_16 = true := by decide +kernel

private def setSpread_04_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 50 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 50 0 3 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 50 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 50 0 11 0x10000000000000000000))
private theorem setSpread_04_17_ok : setSpread_04_17 = true := by decide +kernel

private def setSpread_04_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 50 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 50 0 105 0x3c000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 50 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 51 0 0 0xfffffffffffffffffff81ffffffffffffffffff))
private theorem setSpread_04_18_ok : setSpread_04_18 = true := by decide +kernel

private def setSpread_04_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 51 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 51 0 2 0x24000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 51 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 51 0 10 0x8000000000000000000))
private theorem setSpread_04_19_ok : setSpread_04_19 = true := by decide +kernel

private def setSpread_04_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 51 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 51 0 18 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 51 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 51 0 112 0x7e000000000000000000))
private theorem setSpread_04_20_ok : setSpread_04_20 = true := by decide +kernel

private def setSpread_04_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 52 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 52 0 1 0x42000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 52 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 52 0 3 0x18000000000000000000))
private theorem setSpread_04_21_ok : setSpread_04_21 = true := by decide +kernel

private def setSpread_04_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 52 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 52 0 11 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 52 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 52 0 105 0x3c000000000000000000))
private theorem setSpread_04_22_ok : setSpread_04_22 = true := by decide +kernel

private def setSpread_04_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 52 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 53 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 53 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 53 0 2 0x24000000000000000000))
private theorem setSpread_04_23_ok : setSpread_04_23 = true := by decide +kernel

private theorem joinSpread_04 : ((((setSpread_04_00 &&
    (setSpread_04_01 &&
    setSpread_04_02)) &&
    (setSpread_04_03 &&
    (setSpread_04_04 &&
    setSpread_04_05))) &&
    ((setSpread_04_06 &&
    (setSpread_04_07 &&
    setSpread_04_08)) &&
    (setSpread_04_09 &&
    (setSpread_04_10 &&
    setSpread_04_11)))) &&
    (((setSpread_04_12 &&
    (setSpread_04_13 &&
    setSpread_04_14)) &&
    (setSpread_04_15 &&
    (setSpread_04_16 &&
    setSpread_04_17))) &&
    ((setSpread_04_18 &&
    (setSpread_04_19 &&
    setSpread_04_20)) &&
    (setSpread_04_21 &&
    (setSpread_04_22 &&
    setSpread_04_23))))) = true := by
  simp only [setSpread_04_00_ok, setSpread_04_01_ok, setSpread_04_02_ok, setSpread_04_03_ok, setSpread_04_04_ok, setSpread_04_05_ok, setSpread_04_06_ok, setSpread_04_07_ok, setSpread_04_08_ok, setSpread_04_09_ok, setSpread_04_10_ok, setSpread_04_11_ok, setSpread_04_12_ok, setSpread_04_13_ok, setSpread_04_14_ok, setSpread_04_15_ok, setSpread_04_16_ok, setSpread_04_17_ok, setSpread_04_18_ok, setSpread_04_19_ok, setSpread_04_20_ok, setSpread_04_21_ok, setSpread_04_22_ok, setSpread_04_23_ok, Bool.and_true]

theorem verifiedSpread_04 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup04 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_04
  simp only [setSpread_04_00, setSpread_04_01, setSpread_04_02, setSpread_04_03, setSpread_04_04, setSpread_04_05, setSpread_04_06, setSpread_04_07, setSpread_04_08, setSpread_04_09, setSpread_04_10, setSpread_04_11, setSpread_04_12, setSpread_04_13, setSpread_04_14, setSpread_04_15, setSpread_04_16, setSpread_04_17, setSpread_04_18, setSpread_04_19, setSpread_04_20, setSpread_04_21, setSpread_04_22, setSpread_04_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup04, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_04
