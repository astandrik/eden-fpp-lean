import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_07_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 74 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 74 0 105 0x3c000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 74 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 75 0 0 0xfffffffffffffffffff81ffffffffffffffffff))
private theorem setSpread_07_00_ok : setSpread_07_00 = true := by decide +kernel

private def setSpread_07_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 75 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 75 0 2 0x24000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 75 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 75 0 10 0x8000000000000000000))
private theorem setSpread_07_01_ok : setSpread_07_01 = true := by decide +kernel

private def setSpread_07_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 75 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 75 0 18 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 75 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 75 0 112 0x7e000000000000000000))
private theorem setSpread_07_02_ok : setSpread_07_02 = true := by decide +kernel

private def setSpread_07_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 76 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 76 0 1 0x42000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 76 0 2 0x24000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 76 0 3 0x18000000000000000000))
private theorem setSpread_07_03_ok : setSpread_07_03 = true := by decide +kernel

private def setSpread_07_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 76 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 76 0 11 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 76 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 76 0 105 0x3c000000000000000000))
private theorem setSpread_07_04_ok : setSpread_07_04 = true := by decide +kernel

private def setSpread_07_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 76 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 77 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 77 0 1 0x42000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 77 0 2 0x24000000000000000000))
private theorem setSpread_07_05_ok : setSpread_07_05 = true := by decide +kernel

private def setSpread_07_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 77 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 77 0 10 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 77 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 77 0 18 0x10000000000000000000))
private theorem setSpread_07_06_ok : setSpread_07_06 = true := by decide +kernel

private def setSpread_07_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 77 0 105 0x3c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 77 0 112 0x7e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 78 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 78 0 1 0x40000000000000000000))
private theorem setSpread_07_07_ok : setSpread_07_07 = true := by decide +kernel

private def setSpread_07_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 78 0 2 0x26000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 78 0 3 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 78 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 78 0 11 0x10000000000000000000))
private theorem setSpread_07_08_ok : setSpread_07_08 = true := by decide +kernel

private def setSpread_07_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 78 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 78 0 105 0x3e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 78 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 79 0 0 0xfffffffffffffffffff81ffffffffffffffffff))
private theorem setSpread_07_09_ok : setSpread_07_09 = true := by decide +kernel

private def setSpread_07_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 79 0 1 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 79 0 2 0x26000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 79 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 79 0 10 0x8000000000000000000))
private theorem setSpread_07_10_ok : setSpread_07_10 = true := by decide +kernel

private def setSpread_07_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 79 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 79 0 18 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 79 0 105 0x3e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 79 0 112 0x7e000000000000000000))
private theorem setSpread_07_11_ok : setSpread_07_11 = true := by decide +kernel

private def setSpread_07_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 80 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 80 0 1 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 80 0 2 0x22000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 80 0 3 0x1c000000000000000000))
private theorem setSpread_07_12_ok : setSpread_07_12 = true := by decide +kernel

private def setSpread_07_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 80 0 10 0xc000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 80 0 11 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 80 0 18 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 80 0 105 0x3e000000000000000000))
private theorem setSpread_07_13_ok : setSpread_07_13 = true := by decide +kernel

private def setSpread_07_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 80 0 112 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 81 0 0 0xfffffffffffffffffff81ffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 81 0 2 0x60000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 81 0 3 0x1c000000000000000000))
private theorem setSpread_07_14_ok : setSpread_07_14 = true := by decide +kernel

private def setSpread_07_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 81 0 10 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 81 0 11 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 81 0 18 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 81 0 105 0x7c000000000000000000))
private theorem setSpread_07_15_ok : setSpread_07_15 = true := by decide +kernel

private def setSpread_07_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 81 0 112 0x7c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 81 1 2 0x2000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 81 1 105 0x2000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 81 1 112 0x2000000000000000000))
private theorem setSpread_07_16_ok : setSpread_07_16 = true := by decide +kernel

private def setSpread_07_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 81 112 1 0x2000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 81 112 112 0x2000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 82 0 0 0xfffffffffffffffffff80ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 82 0 2 0x60000000000000000000))
private theorem setSpread_07_17_ok : setSpread_07_17 = true := by decide +kernel

private def setSpread_07_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 82 0 3 0x1e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 82 0 10 0x2000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 82 0 11 0x1c000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 82 0 18 0xc000000000000000000))
private theorem setSpread_07_18_ok : setSpread_07_18 = true := by decide +kernel

private def setSpread_07_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 82 0 105 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 82 0 112 0x7e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 82 1 0 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 82 1 18 0x10000000000000000000))
private theorem setSpread_07_19_ok : setSpread_07_19 = true := by decide +kernel

private def setSpread_07_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 82 112 0 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 82 112 18 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 0 0 0xfffffffffffffffffff80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 0 2 0x40000000000000000000))
private theorem setSpread_07_20_ok : setSpread_07_20 = true := by decide +kernel

private def setSpread_07_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 0 3 0x12000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 0 11 0x4000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 0 19 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 0 105 0x71000000000000000000))
private theorem setSpread_07_21_ok : setSpread_07_21 = true := by decide +kernel

private def setSpread_07_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 0 112 0x71000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 1 2 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 1 3 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 1 11 0x18000000000000000000))
private theorem setSpread_07_22_ok : setSpread_07_22 = true := by decide +kernel

private def setSpread_07_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 1 19 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 1 105 0xe000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 1 112 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 83 2 0 0xb7ffffffffffffffff))
private theorem setSpread_07_23_ok : setSpread_07_23 = true := by decide +kernel

private theorem joinSpread_07 : ((((setSpread_07_00 &&
    (setSpread_07_01 &&
    setSpread_07_02)) &&
    (setSpread_07_03 &&
    (setSpread_07_04 &&
    setSpread_07_05))) &&
    ((setSpread_07_06 &&
    (setSpread_07_07 &&
    setSpread_07_08)) &&
    (setSpread_07_09 &&
    (setSpread_07_10 &&
    setSpread_07_11)))) &&
    (((setSpread_07_12 &&
    (setSpread_07_13 &&
    setSpread_07_14)) &&
    (setSpread_07_15 &&
    (setSpread_07_16 &&
    setSpread_07_17))) &&
    ((setSpread_07_18 &&
    (setSpread_07_19 &&
    setSpread_07_20)) &&
    (setSpread_07_21 &&
    (setSpread_07_22 &&
    setSpread_07_23))))) = true := by
  simp only [setSpread_07_00_ok, setSpread_07_01_ok, setSpread_07_02_ok, setSpread_07_03_ok, setSpread_07_04_ok, setSpread_07_05_ok, setSpread_07_06_ok, setSpread_07_07_ok, setSpread_07_08_ok, setSpread_07_09_ok, setSpread_07_10_ok, setSpread_07_11_ok, setSpread_07_12_ok, setSpread_07_13_ok, setSpread_07_14_ok, setSpread_07_15_ok, setSpread_07_16_ok, setSpread_07_17_ok, setSpread_07_18_ok, setSpread_07_19_ok, setSpread_07_20_ok, setSpread_07_21_ok, setSpread_07_22_ok, setSpread_07_23_ok, Bool.and_true]

theorem verifiedSpread_07 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup07 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_07
  simp only [setSpread_07_00, setSpread_07_01, setSpread_07_02, setSpread_07_03, setSpread_07_04, setSpread_07_05, setSpread_07_06, setSpread_07_07, setSpread_07_08, setSpread_07_09, setSpread_07_10, setSpread_07_11, setSpread_07_12, setSpread_07_13, setSpread_07_14, setSpread_07_15, setSpread_07_16, setSpread_07_17, setSpread_07_18, setSpread_07_19, setSpread_07_20, setSpread_07_21, setSpread_07_22, setSpread_07_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup07, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_07
