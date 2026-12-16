import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_14_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 31 105 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 31 113 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 31 120 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 66 3 0x1000000000000000000))
private theorem setSpread_14_00_ok : setSpread_14_00 = true := by decide +kernel

private def setSpread_14_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 66 11 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 66 19 0x2000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 66 26 0x2000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 66 66 0x1000000000000000000))
private theorem setSpread_14_01_ok : setSpread_14_01 = true := by decide +kernel

private def setSpread_14_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 66 121 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 66 128 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 67 19 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 67 27 0x1000000000000000000))
private theorem setSpread_14_02_ok : setSpread_14_02 = true := by decide +kernel

private def setSpread_14_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 67 105 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 67 113 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 86 19 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 86 27 0x1000000000000000000))
private theorem setSpread_14_03_ok : setSpread_14_03 = true := by decide +kernel

private def setSpread_14_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 86 105 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 86 113 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 105 0 0x3000780000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 105 1 0x800000000000000000))
private theorem setSpread_14_04_ok : setSpread_14_04 = true := by decide +kernel

private def setSpread_14_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 105 3 0x7000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 105 10 0x819000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 105 11 0x46000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 105 18 0x7e6000000000000000000))
private theorem setSpread_14_05_ok : setSpread_14_05 = true := by decide +kernel

private def setSpread_14_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 105 106 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 105 109 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 105 112 0x1d0800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 105 113 0x1000000000000000000))
private theorem setSpread_14_06_ok : setSpread_14_06 = true := by decide +kernel

private def setSpread_14_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 105 121 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 105 128 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 112 0 0xc00000003000580000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 112 1 0x200000000000000000))
private theorem setSpread_14_07_ok : setSpread_14_07 = true := by decide +kernel

private def setSpread_14_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 112 2 0x800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 112 3 0x867000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 112 10 0x800000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 112 11 0xdf000000000000000000))
private theorem setSpread_14_08_ok : setSpread_14_08 = true := by decide +kernel

private def setSpread_14_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 112 18 0x7f1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 112 19 0xe000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 112 26 0xe000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 112 105 0x10800000000000000000))
private theorem setSpread_14_09_ok : setSpread_14_09 = true := by decide +kernel

private def setSpread_14_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 112 112 0x1d0a00000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 113 106 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 113 110 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 113 111 0x1000000000000000000))
private theorem setSpread_14_10_ok : setSpread_14_10 = true := by decide +kernel

private def setSpread_14_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 113 114 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 113 117 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 113 121 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 113 128 0x1000000000000000000))
private theorem setSpread_14_11_ok : setSpread_14_11 = true := by decide +kernel

private def setSpread_14_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 121 106 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 121 110 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 121 111 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 121 115 0x1000000000000000000))
private theorem setSpread_14_12_ok : setSpread_14_12 = true := by decide +kernel

private def setSpread_14_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 121 116 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 121 118 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 121 119 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 121 121 0x1000000000000000000))
private theorem setSpread_14_13_ok : setSpread_14_13 = true := by decide +kernel

private def setSpread_14_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 121 128 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 128 107 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 128 108 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 128 110 0x1000000000000000000))
private theorem setSpread_14_14_ok : setSpread_14_14 = true := by decide +kernel

private def setSpread_14_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 128 121 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 128 129 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 128 136 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 129 111 0x1000000000000000000))
private theorem setSpread_14_15_ok : setSpread_14_15 = true := by decide +kernel

private def setSpread_14_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 129 115 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 129 116 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 129 118 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 129 119 0x1000000000000000000))
private theorem setSpread_14_16_ok : setSpread_14_16 = true := by decide +kernel

private def setSpread_14_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 136 111 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 136 116 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 136 119 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 137 115 0x1000000000000000000))
private theorem setSpread_14_17_ok : setSpread_14_17 = true := by decide +kernel

private def setSpread_14_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 137 118 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 144 115 0x1000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 90 144 118 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 0 0 0xffffffffffff00000000007ffffffffffffffff))
private theorem setSpread_14_18_ok : setSpread_14_18 = true := by decide +kernel

private def setSpread_14_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 0 3 0xf18000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 0 105 0xf9e000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 0 112 0x80c800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 1 0 0xfffff8000000000000000000000))
private theorem setSpread_14_19_ok : setSpread_14_19 = true := by decide +kernel

private def setSpread_14_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 1 11 0x620000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 1 105 0x800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 1 112 0x2400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 2 0 0x6000000000000000000000))
private theorem setSpread_14_20_ok : setSpread_14_20 = true := by decide +kernel

private def setSpread_14_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 2 1 0x400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 2 2 0x800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 2 3 0xe5000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 2 11 0x9d8000000000000000000))
private theorem setSpread_14_21_ok : setSpread_14_21 = true := by decide +kernel

private def setSpread_14_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 2 19 0x7e0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 2 26 0x400000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 2 27 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 2 66 0x200000000000000000000))
private theorem setSpread_14_22_ok : setSpread_14_22 = true := by decide +kernel

private def setSpread_14_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 2 105 0x60000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 2 112 0x1670000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 3 0 0x80000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 91 3 1 0x1000300000000000000000))
private theorem setSpread_14_23_ok : setSpread_14_23 = true := by decide +kernel

private theorem joinSpread_14 : ((((setSpread_14_00 &&
    (setSpread_14_01 &&
    setSpread_14_02)) &&
    (setSpread_14_03 &&
    (setSpread_14_04 &&
    setSpread_14_05))) &&
    ((setSpread_14_06 &&
    (setSpread_14_07 &&
    setSpread_14_08)) &&
    (setSpread_14_09 &&
    (setSpread_14_10 &&
    setSpread_14_11)))) &&
    (((setSpread_14_12 &&
    (setSpread_14_13 &&
    setSpread_14_14)) &&
    (setSpread_14_15 &&
    (setSpread_14_16 &&
    setSpread_14_17))) &&
    ((setSpread_14_18 &&
    (setSpread_14_19 &&
    setSpread_14_20)) &&
    (setSpread_14_21 &&
    (setSpread_14_22 &&
    setSpread_14_23))))) = true := by
  simp only [setSpread_14_00_ok, setSpread_14_01_ok, setSpread_14_02_ok, setSpread_14_03_ok, setSpread_14_04_ok, setSpread_14_05_ok, setSpread_14_06_ok, setSpread_14_07_ok, setSpread_14_08_ok, setSpread_14_09_ok, setSpread_14_10_ok, setSpread_14_11_ok, setSpread_14_12_ok, setSpread_14_13_ok, setSpread_14_14_ok, setSpread_14_15_ok, setSpread_14_16_ok, setSpread_14_17_ok, setSpread_14_18_ok, setSpread_14_19_ok, setSpread_14_20_ok, setSpread_14_21_ok, setSpread_14_22_ok, setSpread_14_23_ok, Bool.and_true]

theorem verifiedSpread_14 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup14 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_14
  simp only [setSpread_14_00, setSpread_14_01, setSpread_14_02, setSpread_14_03, setSpread_14_04, setSpread_14_05, setSpread_14_06, setSpread_14_07, setSpread_14_08, setSpread_14_09, setSpread_14_10, setSpread_14_11, setSpread_14_12, setSpread_14_13, setSpread_14_14, setSpread_14_15, setSpread_14_16, setSpread_14_17, setSpread_14_18, setSpread_14_19, setSpread_14_20, setSpread_14_21, setSpread_14_22, setSpread_14_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup14, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_14
