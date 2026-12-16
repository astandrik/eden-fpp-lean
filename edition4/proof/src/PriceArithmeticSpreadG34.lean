import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_34_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 106 0 3 0x1f8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 106 0 10 0x108000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 106 0 11 0xf0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 106 0 18 0x30000000000000000000))
private theorem setSpread_34_00_ok : setSpread_34_00 = true := by decide +kernel

private def setSpread_34_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 106 0 19 0xc0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 106 0 26 0xc0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 106 0 105 0x1fe000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 106 0 112 0x1fe000000000000000000))
private theorem setSpread_34_01_ok : setSpread_34_01 = true := by decide +kernel

private def setSpread_34_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 107 0 0 0xfffffffffffffffffff01ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 107 0 2 0x6000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 107 0 3 0xf8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 107 0 10 0x8000000000000000000))
private theorem setSpread_34_02_ok : setSpread_34_02 = true := by decide +kernel

private def setSpread_34_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 107 0 11 0xf0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 107 0 18 0x30000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 107 0 19 0xc0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 107 0 26 0xc0000000000000000000))
private theorem setSpread_34_03_ok : setSpread_34_03 = true := by decide +kernel

private def setSpread_34_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 107 0 105 0xfe000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 107 0 112 0xfe000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 108 0 0 0xfffffffffffffffffff01ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 108 0 2 0x6000000000000000000))
private theorem setSpread_34_04_ok : setSpread_34_04 = true := by decide +kernel

private def setSpread_34_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 108 0 3 0xf8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 108 0 10 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 108 0 11 0xf0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 108 0 18 0x30000000000000000000))
private theorem setSpread_34_05_ok : setSpread_34_05 = true := by decide +kernel

private def setSpread_34_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 108 0 19 0xc0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 108 0 26 0xc0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 108 0 105 0xfe000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 108 0 112 0xfe000000000000000000))
private theorem setSpread_34_06_ok : setSpread_34_06 = true := by decide +kernel

private def setSpread_34_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 109 0 0 0xfffffffffffffffffff01ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 109 0 2 0x6000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 109 0 3 0xf8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 109 0 10 0x8000000000000000000))
private theorem setSpread_34_07_ok : setSpread_34_07 = true := by decide +kernel

private def setSpread_34_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 109 0 11 0xf0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 109 0 18 0xb0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 109 0 19 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 109 0 26 0x40000000000000000000))
private theorem setSpread_34_08_ok : setSpread_34_08 = true := by decide +kernel

private def setSpread_34_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 109 0 105 0xfe000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 109 0 112 0xfe000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 110 0 0 0xfffffffffffffffffff01ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 110 0 2 0x6000000000000000000))
private theorem setSpread_34_09_ok : setSpread_34_09 = true := by decide +kernel

private def setSpread_34_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 110 0 3 0xf8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 110 0 10 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 110 0 11 0xf0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 110 0 18 0xb0000000000000000000))
private theorem setSpread_34_10_ok : setSpread_34_10 = true := by decide +kernel

private def setSpread_34_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 110 0 19 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 110 0 26 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 110 0 105 0xfe000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 110 0 112 0xfe000000000000000000))
private theorem setSpread_34_11_ok : setSpread_34_11 = true := by decide +kernel

private def setSpread_34_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 111 0 0 0xfffffffffffffffffff01ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 111 0 2 0x6000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 111 0 3 0xf8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 111 0 10 0x8000000000000000000))
private theorem setSpread_34_12_ok : setSpread_34_12 = true := by decide +kernel

private def setSpread_34_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 111 0 11 0xf0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 111 0 18 0xb0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 111 0 19 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 111 0 26 0x40000000000000000000))
private theorem setSpread_34_13_ok : setSpread_34_13 = true := by decide +kernel

private def setSpread_34_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 111 0 105 0xfe000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 111 0 112 0xfe000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 112 0 0 0xfffffffffffffffffff01ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 112 0 2 0x6000000000000000000))
private theorem setSpread_34_14_ok : setSpread_34_14 = true := by decide +kernel

private def setSpread_34_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 112 0 3 0xf8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 112 0 10 0x88000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 112 0 11 0x70000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 112 0 18 0x30000000000000000000))
private theorem setSpread_34_15_ok : setSpread_34_15 = true := by decide +kernel

private def setSpread_34_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 112 0 19 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 112 0 26 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 112 0 105 0xfe000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 112 0 112 0xfe000000000000000000))
private theorem setSpread_34_16_ok : setSpread_34_16 = true := by decide +kernel

private def setSpread_34_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 113 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 113 0 2 0x6000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 113 0 3 0x78000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 113 0 10 0x8000000000000000000))
private theorem setSpread_34_17_ok : setSpread_34_17 = true := by decide +kernel

private def setSpread_34_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 113 0 11 0x70000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 113 0 18 0x70000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 113 0 105 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 113 0 112 0x7e000000000000000000))
private theorem setSpread_34_18_ok : setSpread_34_18 = true := by decide +kernel

private def setSpread_34_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 114 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 114 0 2 0x6000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 114 0 3 0x78000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 114 0 10 0x8000000000000000000))
private theorem setSpread_34_19_ok : setSpread_34_19 = true := by decide +kernel

private def setSpread_34_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 114 0 11 0x70000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 114 0 18 0x70000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 114 0 105 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 114 0 112 0x7e000000000000000000))
private theorem setSpread_34_20_ok : setSpread_34_20 = true := by decide +kernel

private def setSpread_34_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 115 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 115 0 2 0x6000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 115 0 3 0x78000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 115 0 10 0x8000000000000000000))
private theorem setSpread_34_21_ok : setSpread_34_21 = true := by decide +kernel

private def setSpread_34_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 115 0 11 0x70000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 115 0 18 0x70000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 115 0 105 0x7e000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 115 0 112 0x7e000000000000000000))
private theorem setSpread_34_22_ok : setSpread_34_22 = true := by decide +kernel

private def setSpread_34_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 116 0 0 0xfffffffffffffffffff81ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 116 0 2 0x6000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 116 0 3 0x78000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 116 0 10 0x8000000000000000000))
private theorem setSpread_34_23_ok : setSpread_34_23 = true := by decide +kernel

private theorem joinSpread_34 : ((((setSpread_34_00 &&
    (setSpread_34_01 &&
    setSpread_34_02)) &&
    (setSpread_34_03 &&
    (setSpread_34_04 &&
    setSpread_34_05))) &&
    ((setSpread_34_06 &&
    (setSpread_34_07 &&
    setSpread_34_08)) &&
    (setSpread_34_09 &&
    (setSpread_34_10 &&
    setSpread_34_11)))) &&
    (((setSpread_34_12 &&
    (setSpread_34_13 &&
    setSpread_34_14)) &&
    (setSpread_34_15 &&
    (setSpread_34_16 &&
    setSpread_34_17))) &&
    ((setSpread_34_18 &&
    (setSpread_34_19 &&
    setSpread_34_20)) &&
    (setSpread_34_21 &&
    (setSpread_34_22 &&
    setSpread_34_23))))) = true := by
  simp only [setSpread_34_00_ok, setSpread_34_01_ok, setSpread_34_02_ok, setSpread_34_03_ok, setSpread_34_04_ok, setSpread_34_05_ok, setSpread_34_06_ok, setSpread_34_07_ok, setSpread_34_08_ok, setSpread_34_09_ok, setSpread_34_10_ok, setSpread_34_11_ok, setSpread_34_12_ok, setSpread_34_13_ok, setSpread_34_14_ok, setSpread_34_15_ok, setSpread_34_16_ok, setSpread_34_17_ok, setSpread_34_18_ok, setSpread_34_19_ok, setSpread_34_20_ok, setSpread_34_21_ok, setSpread_34_22_ok, setSpread_34_23_ok, Bool.and_true]

theorem verifiedSpread_34 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup34 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_34
  simp only [setSpread_34_00, setSpread_34_01, setSpread_34_02, setSpread_34_03, setSpread_34_04, setSpread_34_05, setSpread_34_06, setSpread_34_07, setSpread_34_08, setSpread_34_09, setSpread_34_10, setSpread_34_11, setSpread_34_12, setSpread_34_13, setSpread_34_14, setSpread_34_15, setSpread_34_16, setSpread_34_17, setSpread_34_18, setSpread_34_19, setSpread_34_20, setSpread_34_21, setSpread_34_22, setSpread_34_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup34, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_34
