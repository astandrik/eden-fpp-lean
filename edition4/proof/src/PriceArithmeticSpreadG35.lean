import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_35_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 116 0 11 0x70000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 116 0 18 0x70000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 116 0 105 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 116 0 112 0x7e000000000000000000))
private theorem setSpread_35_00_ok : setSpread_35_00 = true := by decide +kernel

private def setSpread_35_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 117 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 117 0 2 0x6000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 117 0 3 0x78000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 117 0 10 0x48000000000000000000))
private theorem setSpread_35_01_ok : setSpread_35_01 = true := by decide +kernel

private def setSpread_35_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 117 0 11 0x30000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 117 0 18 0x30000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 117 0 105 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 117 0 112 0x7e000000000000000000))
private theorem setSpread_35_02_ok : setSpread_35_02 = true := by decide +kernel

private def setSpread_35_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 118 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 118 0 2 0x46000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 118 0 3 0x38000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 118 0 10 0x8000000000000000000))
private theorem setSpread_35_03_ok : setSpread_35_03 = true := by decide +kernel

private def setSpread_35_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 118 0 11 0x30000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 118 0 18 0x30000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 118 0 105 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 118 0 112 0x7e000000000000000000))
private theorem setSpread_35_04_ok : setSpread_35_04 = true := by decide +kernel

private def setSpread_35_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 119 0 0 0xfffffffffffffffffffc1ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 119 0 2 0x6000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 119 0 3 0x38000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 119 0 10 0x8000000000000000000))
private theorem setSpread_35_05_ok : setSpread_35_05 = true := by decide +kernel

private def setSpread_35_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 119 0 11 0x30000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 119 0 18 0x30000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 119 0 105 0x3e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 119 0 112 0x3e000000000000000000))
private theorem setSpread_35_06_ok : setSpread_35_06 = true := by decide +kernel

private def setSpread_35_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 120 0 0 0xfffffffffffffffffffc1ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 120 0 2 0x6000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 120 0 3 0x38000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 120 0 10 0x28000000000000000000))
private theorem setSpread_35_07_ok : setSpread_35_07 = true := by decide +kernel

private def setSpread_35_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 120 0 11 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 120 0 18 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 120 0 105 0x3e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 120 0 112 0x3e000000000000000000))
private theorem setSpread_35_08_ok : setSpread_35_08 = true := by decide +kernel

private def setSpread_35_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 121 0 0 0xfffffffffffffffffffc1ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 121 0 2 0x6000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 121 0 3 0x38000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 121 0 10 0x38000000000000000000))
private theorem setSpread_35_09_ok : setSpread_35_09 = true := by decide +kernel

private def setSpread_35_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 121 0 105 0x3e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 121 0 112 0x3e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 122 0 0 0xfffffffffffffffffffc1ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 122 0 2 0x6000000000000000000))
private theorem setSpread_35_10_ok : setSpread_35_10 = true := by decide +kernel

private def setSpread_35_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 122 0 3 0x38000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 122 0 10 0x38000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 122 0 105 0x3e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 122 0 112 0x3e000000000000000000))
private theorem setSpread_35_11_ok : setSpread_35_11 = true := by decide +kernel

private def setSpread_35_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 123 0 0 0xfffffffffffffffffffc1ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 123 0 2 0x26000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 123 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 123 0 10 0x18000000000000000000))
private theorem setSpread_35_12_ok : setSpread_35_12 = true := by decide +kernel

private def setSpread_35_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 123 0 105 0x3e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 123 0 112 0x3e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 124 0 0 0xfffffffffffffffffffe1ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 124 0 2 0x6000000000000000000))
private theorem setSpread_35_13_ok : setSpread_35_13 = true := by decide +kernel

private def setSpread_35_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 124 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 124 0 10 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 124 0 105 0x1e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 124 0 112 0x1e000000000000000000))
private theorem setSpread_35_14_ok : setSpread_35_14 = true := by decide +kernel

private def setSpread_35_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 125 0 0 0xfffffffffffffffffffe1ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 125 0 2 0x6000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 125 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 125 0 10 0x18000000000000000000))
private theorem setSpread_35_15_ok : setSpread_35_15 = true := by decide +kernel

private def setSpread_35_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 125 0 105 0x1e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 125 0 112 0x1e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 126 0 0 0xfffffffffffffffffffe1ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 126 0 2 0x6000000000000000000))
private theorem setSpread_35_16_ok : setSpread_35_16 = true := by decide +kernel

private def setSpread_35_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 126 0 3 0x18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 126 0 10 0x18000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 126 0 105 0x1e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 126 0 112 0x1e000000000000000000))
private theorem setSpread_35_17_ok : setSpread_35_17 = true := by decide +kernel

private def setSpread_35_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 127 0 0 0xfffffffffffffffffffe1ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 127 0 2 0x16000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 127 0 3 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 127 0 10 0x8000000000000000000))
private theorem setSpread_35_18_ok : setSpread_35_18 = true := by decide +kernel

private def setSpread_35_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 127 0 105 0x1e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 127 0 112 0x1e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 128 0 0 0xfffffffffffffffffffe1ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 128 0 1 0x10000000000000000000))
private theorem setSpread_35_19_ok : setSpread_35_19 = true := by decide +kernel

private def setSpread_35_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 128 0 2 0x6000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 128 0 3 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 128 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 128 0 105 0xe000000000000000000))
private theorem setSpread_35_20_ok : setSpread_35_20 = true := by decide +kernel

private def setSpread_35_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 128 0 112 0x1e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 129 0 0 0xffffffffffffffffffff1ffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 129 0 2 0x6000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 129 0 3 0x8000000000000000000))
private theorem setSpread_35_21_ok : setSpread_35_21 = true := by decide +kernel

private def setSpread_35_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 129 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 129 0 105 0xe000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 129 0 112 0xe000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 130 0 0 0xffffffffffffffffffff1ffffffffffffffffff))
private theorem setSpread_35_22_ok : setSpread_35_22 = true := by decide +kernel

private def setSpread_35_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 130 0 2 0x6000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 130 0 3 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 130 0 10 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 130 0 105 0xe000000000000000000))
private theorem setSpread_35_23_ok : setSpread_35_23 = true := by decide +kernel

private theorem joinSpread_35 : ((((setSpread_35_00 &&
    (setSpread_35_01 &&
    setSpread_35_02)) &&
    (setSpread_35_03 &&
    (setSpread_35_04 &&
    setSpread_35_05))) &&
    ((setSpread_35_06 &&
    (setSpread_35_07 &&
    setSpread_35_08)) &&
    (setSpread_35_09 &&
    (setSpread_35_10 &&
    setSpread_35_11)))) &&
    (((setSpread_35_12 &&
    (setSpread_35_13 &&
    setSpread_35_14)) &&
    (setSpread_35_15 &&
    (setSpread_35_16 &&
    setSpread_35_17))) &&
    ((setSpread_35_18 &&
    (setSpread_35_19 &&
    setSpread_35_20)) &&
    (setSpread_35_21 &&
    (setSpread_35_22 &&
    setSpread_35_23))))) = true := by
  simp only [setSpread_35_00_ok, setSpread_35_01_ok, setSpread_35_02_ok, setSpread_35_03_ok, setSpread_35_04_ok, setSpread_35_05_ok, setSpread_35_06_ok, setSpread_35_07_ok, setSpread_35_08_ok, setSpread_35_09_ok, setSpread_35_10_ok, setSpread_35_11_ok, setSpread_35_12_ok, setSpread_35_13_ok, setSpread_35_14_ok, setSpread_35_15_ok, setSpread_35_16_ok, setSpread_35_17_ok, setSpread_35_18_ok, setSpread_35_19_ok, setSpread_35_20_ok, setSpread_35_21_ok, setSpread_35_22_ok, setSpread_35_23_ok, Bool.and_true]

theorem verifiedSpread_35 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup35 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_35
  simp only [setSpread_35_00, setSpread_35_01, setSpread_35_02, setSpread_35_03, setSpread_35_04, setSpread_35_05, setSpread_35_06, setSpread_35_07, setSpread_35_08, setSpread_35_09, setSpread_35_10, setSpread_35_11, setSpread_35_12, setSpread_35_13, setSpread_35_14, setSpread_35_15, setSpread_35_16, setSpread_35_17, setSpread_35_18, setSpread_35_19, setSpread_35_20, setSpread_35_21, setSpread_35_22, setSpread_35_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup35, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_35
