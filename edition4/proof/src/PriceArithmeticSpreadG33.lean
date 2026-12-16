import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_33_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 3 112 0x188000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 3 113 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 3 120 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 10 113 0x100000000000000000000))
private theorem setSpread_33_00_ok : setSpread_33_00 = true := by decide +kernel

private def setSpread_33_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 10 120 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 11 112 0x98000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 18 112 0x88000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 19 113 0x10000000000000000000))
private theorem setSpread_33_01_ok : setSpread_33_01 = true := by decide +kernel

private def setSpread_33_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 19 120 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 27 113 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 27 120 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 66 113 0x10000000000000000000))
private theorem setSpread_33_02_ok : setSpread_33_02 = true := by decide +kernel

private def setSpread_33_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 66 120 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 105 11 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 105 19 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 105 27 0x400000000000000000000))
private theorem setSpread_33_03_ok : setSpread_33_03 = true := by decide +kernel

private def setSpread_33_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 105 31 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 105 49 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 105 66 0x400000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 105 69 0x200000000000000000000))
private theorem setSpread_33_04_ok : setSpread_33_04 = true := by decide +kernel

private def setSpread_33_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 105 86 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 105 112 0x1f8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 112 11 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 112 19 0x1c0000000000000000000))
private theorem setSpread_33_05_ok : setSpread_33_05 = true := by decide +kernel

private def setSpread_33_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 112 27 0x400000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 112 31 0x280000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 112 49 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 112 66 0x400000000000000000000))
private theorem setSpread_33_06_ok : setSpread_33_06 = true := by decide +kernel

private def setSpread_33_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 112 67 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 112 69 0x300000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 112 86 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 112 112 0x1e8000000000000000000))
private theorem setSpread_33_07_ok : setSpread_33_07 = true := by decide +kernel

private def setSpread_33_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 112 113 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 112 120 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 102 0 0 0xffffffffffffffffffc01ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 102 0 2 0x2000000000000000000))
private theorem setSpread_33_08_ok : setSpread_33_08 = true := by decide +kernel

private def setSpread_33_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 102 0 3 0x3fc000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 102 0 10 0xc000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 102 0 11 0x3f0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 102 0 18 0x10000000000000000000))
private theorem setSpread_33_09_ok : setSpread_33_09 = true := by decide +kernel

private def setSpread_33_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 102 0 19 0x3e0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 102 0 26 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 102 0 27 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 102 0 28 0x380000000000000000000))
private theorem setSpread_33_10_ok : setSpread_33_10 = true := by decide +kernel

private def setSpread_33_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 102 0 31 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 102 0 67 0x3c0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 102 0 86 0x3c0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 102 0 105 0x3fe000000000000000000))
private theorem setSpread_33_11_ok : setSpread_33_11 = true := by decide +kernel

private def setSpread_33_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 102 0 112 0x3e6000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 102 0 113 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 102 1 120 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 102 3 112 0x8000000000000000000))
private theorem setSpread_33_12_ok : setSpread_33_12 = true := by decide +kernel

private def setSpread_33_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 102 10 112 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 102 105 112 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 102 112 112 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 102 112 120 0x10000000000000000000))
private theorem setSpread_33_13_ok : setSpread_33_13 = true := by decide +kernel

private def setSpread_33_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 103 0 0 0xffffffffffffffffffc01ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 103 0 2 0x2000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 103 0 3 0x3fc000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 103 0 10 0x20c000000000000000000))
private theorem setSpread_33_14_ok : setSpread_33_14 = true := by decide +kernel

private def setSpread_33_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 103 0 11 0x1f0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 103 0 18 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 103 0 19 0x1e0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 103 0 26 0x20000000000000000000))
private theorem setSpread_33_15_ok : setSpread_33_15 = true := by decide +kernel

private def setSpread_33_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 103 0 27 0x1c0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 103 0 66 0xc0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 103 0 67 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 103 0 86 0x100000000000000000000))
private theorem setSpread_33_16_ok : setSpread_33_16 = true := by decide +kernel

private def setSpread_33_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 103 0 105 0x3fe000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 103 0 112 0x3ee000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 103 0 113 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 103 0 120 0x10000000000000000000))
private theorem setSpread_33_17_ok : setSpread_33_17 = true := by decide +kernel

private def setSpread_33_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 104 0 0 0xffffffffffffffffffe01ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 104 0 2 0x2000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 104 0 3 0x1fc000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 104 0 10 0xc000000000000000000))
private theorem setSpread_33_18_ok : setSpread_33_18 = true := by decide +kernel

private def setSpread_33_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 104 0 11 0x1f0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 104 0 18 0x30000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 104 0 19 0x1c0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 104 0 26 0x140000000000000000000))
private theorem setSpread_33_19_ok : setSpread_33_19 = true := by decide +kernel

private def setSpread_33_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 104 0 27 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 104 0 66 0x80000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 104 0 105 0x1fe000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 104 0 112 0x1fe000000000000000000))
private theorem setSpread_33_20_ok : setSpread_33_20 = true := by decide +kernel

private def setSpread_33_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 105 0 0 0xffffffffffffffffffe01ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 105 0 2 0x2000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 105 0 3 0x1fc000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 105 0 10 0xc000000000000000000))
private theorem setSpread_33_21_ok : setSpread_33_21 = true := by decide +kernel

private def setSpread_33_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 105 0 11 0x1f0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 105 0 18 0x130000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 105 0 19 0xc0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 105 0 26 0xc0000000000000000000))
private theorem setSpread_33_22_ok : setSpread_33_22 = true := by decide +kernel

private def setSpread_33_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 105 0 105 0x1fe000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 105 0 112 0x1fe000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 106 0 0 0xffffffffffffffffffe01ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 106 0 2 0x6000000000000000000))
private theorem setSpread_33_23_ok : setSpread_33_23 = true := by decide +kernel

private theorem joinSpread_33 : ((((setSpread_33_00 &&
    (setSpread_33_01 &&
    setSpread_33_02)) &&
    (setSpread_33_03 &&
    (setSpread_33_04 &&
    setSpread_33_05))) &&
    ((setSpread_33_06 &&
    (setSpread_33_07 &&
    setSpread_33_08)) &&
    (setSpread_33_09 &&
    (setSpread_33_10 &&
    setSpread_33_11)))) &&
    (((setSpread_33_12 &&
    (setSpread_33_13 &&
    setSpread_33_14)) &&
    (setSpread_33_15 &&
    (setSpread_33_16 &&
    setSpread_33_17))) &&
    ((setSpread_33_18 &&
    (setSpread_33_19 &&
    setSpread_33_20)) &&
    (setSpread_33_21 &&
    (setSpread_33_22 &&
    setSpread_33_23))))) = true := by
  simp only [setSpread_33_00_ok, setSpread_33_01_ok, setSpread_33_02_ok, setSpread_33_03_ok, setSpread_33_04_ok, setSpread_33_05_ok, setSpread_33_06_ok, setSpread_33_07_ok, setSpread_33_08_ok, setSpread_33_09_ok, setSpread_33_10_ok, setSpread_33_11_ok, setSpread_33_12_ok, setSpread_33_13_ok, setSpread_33_14_ok, setSpread_33_15_ok, setSpread_33_16_ok, setSpread_33_17_ok, setSpread_33_18_ok, setSpread_33_19_ok, setSpread_33_20_ok, setSpread_33_21_ok, setSpread_33_22_ok, setSpread_33_23_ok, Bool.and_true]

theorem verifiedSpread_33 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup33 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_33
  simp only [setSpread_33_00, setSpread_33_01, setSpread_33_02, setSpread_33_03, setSpread_33_04, setSpread_33_05, setSpread_33_06, setSpread_33_07, setSpread_33_08, setSpread_33_09, setSpread_33_10, setSpread_33_11, setSpread_33_12, setSpread_33_13, setSpread_33_14, setSpread_33_15, setSpread_33_16, setSpread_33_17, setSpread_33_18, setSpread_33_19, setSpread_33_20, setSpread_33_21, setSpread_33_22, setSpread_33_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup33, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_33
