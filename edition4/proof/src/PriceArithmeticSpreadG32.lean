import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_32_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 10 69 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 10 86 0x40000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 10 87 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 10 88 0x380000000000000000000))
private theorem setSpread_32_00_ok : setSpread_32_00 = true := by decide +kernel

private def setSpread_32_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 10 112 0x400000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 10 113 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 10 120 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 11 19 0x100000000000000000000))
private theorem setSpread_32_01_ok : setSpread_32_01 = true := by decide +kernel

private def setSpread_32_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 11 27 0xc00000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 11 49 0x300000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 11 66 0x800000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 11 67 0x400000000000000000000))
private theorem setSpread_32_02_ok : setSpread_32_02 = true := by decide +kernel

private def setSpread_32_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 11 69 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 11 86 0x400000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 11 112 0x2f8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 18 19 0x100000000000000000000))
private theorem setSpread_32_03_ok : setSpread_32_03 = true := by decide +kernel

private def setSpread_32_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 18 27 0x800000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 18 28 0x400000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 18 31 0x400000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 18 49 0x300000000000000000000))
private theorem setSpread_32_04_ok : setSpread_32_04 = true := by decide +kernel

private def setSpread_32_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 18 66 0x800000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 18 67 0x400000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 18 69 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 18 87 0x400000000000000000000))
private theorem setSpread_32_05_ok : setSpread_32_05 = true := by decide +kernel

private def setSpread_32_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 18 88 0x400000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 18 112 0x60000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 18 113 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 18 120 0x80000000000000000000))
private theorem setSpread_32_06_ok : setSpread_32_06 = true := by decide +kernel

private def setSpread_32_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 19 112 0x218000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 26 112 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 27 112 0x210000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 66 112 0x210000000000000000000))
private theorem setSpread_32_07_ok : setSpread_32_07 = true := by decide +kernel

private def setSpread_32_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 105 3 0x3f0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 105 11 0x7f0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 105 18 0x808000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 105 19 0x7e0000000000000000000))
private theorem setSpread_32_08_ok : setSpread_32_08 = true := by decide +kernel

private def setSpread_32_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 105 26 0x410000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 105 27 0xe0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 105 28 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 105 31 0x300000000000000000000))
private theorem setSpread_32_09_ok : setSpread_32_09 = true := by decide +kernel

private def setSpread_32_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 105 66 0x20000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 105 67 0x3c0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 105 86 0x3c0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 105 112 0x7ec000000000000000000))
private theorem setSpread_32_10_ok : setSpread_32_10 = true := by decide +kernel

private def setSpread_32_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 105 113 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 105 120 0x10000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 112 3 0x3f0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 112 11 0x7f0000000000000000000))
private theorem setSpread_32_11_ok : setSpread_32_11 = true := by decide +kernel

private def setSpread_32_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 112 18 0x818000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 112 19 0x7e0000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 112 26 0x400000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 112 27 0xe0000000000000000000))
private theorem setSpread_32_12_ok : setSpread_32_12 = true := by decide +kernel

private def setSpread_32_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 112 28 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 112 31 0x300000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 112 66 0x60000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 112 67 0x380000000000000000000))
private theorem setSpread_32_13_ok : setSpread_32_13 = true := by decide +kernel

private def setSpread_32_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 112 86 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 112 105 0x8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 112 112 0x7ec000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 112 113 0x10000000000000000000))
private theorem setSpread_32_14_ok : setSpread_32_14 = true := by decide +kernel

private def setSpread_32_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 100 112 120 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 0 0 0xffffffffffffffffff000ffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 0 2 0x803000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 0 3 0x7fc000000000000000000))
private theorem setSpread_32_15_ok : setSpread_32_15 = true := by decide +kernel

private def setSpread_32_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 0 10 0x4000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 0 11 0x7d8000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 0 18 0x8000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 0 19 0x630000000000000000000))
private theorem setSpread_32_16_ok : setSpread_32_16 = true := by decide +kernel

private def setSpread_32_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 0 26 0x10000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 0 27 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 0 28 0x3c0000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 0 31 0x40000000000000000000))
private theorem setSpread_32_17_ok : setSpread_32_17 = true := by decide +kernel

private def setSpread_32_18 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 0 32 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 0 66 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 0 68 0x380000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 0 69 0x80000000000000000000))
private theorem setSpread_32_18_ok : setSpread_32_18 = true := by decide +kernel

private def setSpread_32_19 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 0 86 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 0 105 0xfff000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 0 112 0xe07000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 1 19 0x80000000000000000000))
private theorem setSpread_32_19_ok : setSpread_32_19 = true := by decide +kernel

private def setSpread_32_20 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 1 20 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 1 23 0x100000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 1 31 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 1 67 0x40000000000000000000))
private theorem setSpread_32_20_ok : setSpread_32_20 = true := by decide +kernel

private def setSpread_32_21 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 1 69 0x100000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 2 11 0x20000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 2 19 0x40000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 2 27 0x400000000000000000000))
private theorem setSpread_32_21_ok : setSpread_32_21 = true := by decide +kernel

private def setSpread_32_22 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 2 32 0x200000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 2 49 0x300000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 2 66 0x400000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 2 69 0x200000000000000000000))
private theorem setSpread_32_22_ok : setSpread_32_22 = true := by decide +kernel

private def setSpread_32_23 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 2 86 0x80000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 2 87 0x300000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 2 88 0x300000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 101 2 112 0x60000000000000000000))
private theorem setSpread_32_23_ok : setSpread_32_23 = true := by decide +kernel

private theorem joinSpread_32 : ((((setSpread_32_00 &&
    (setSpread_32_01 &&
    setSpread_32_02)) &&
    (setSpread_32_03 &&
    (setSpread_32_04 &&
    setSpread_32_05))) &&
    ((setSpread_32_06 &&
    (setSpread_32_07 &&
    setSpread_32_08)) &&
    (setSpread_32_09 &&
    (setSpread_32_10 &&
    setSpread_32_11)))) &&
    (((setSpread_32_12 &&
    (setSpread_32_13 &&
    setSpread_32_14)) &&
    (setSpread_32_15 &&
    (setSpread_32_16 &&
    setSpread_32_17))) &&
    ((setSpread_32_18 &&
    (setSpread_32_19 &&
    setSpread_32_20)) &&
    (setSpread_32_21 &&
    (setSpread_32_22 &&
    setSpread_32_23))))) = true := by
  simp only [setSpread_32_00_ok, setSpread_32_01_ok, setSpread_32_02_ok, setSpread_32_03_ok, setSpread_32_04_ok, setSpread_32_05_ok, setSpread_32_06_ok, setSpread_32_07_ok, setSpread_32_08_ok, setSpread_32_09_ok, setSpread_32_10_ok, setSpread_32_11_ok, setSpread_32_12_ok, setSpread_32_13_ok, setSpread_32_14_ok, setSpread_32_15_ok, setSpread_32_16_ok, setSpread_32_17_ok, setSpread_32_18_ok, setSpread_32_19_ok, setSpread_32_20_ok, setSpread_32_21_ok, setSpread_32_22_ok, setSpread_32_23_ok, Bool.and_true]

theorem verifiedSpread_32 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup32 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_32
  simp only [setSpread_32_00, setSpread_32_01, setSpread_32_02, setSpread_32_03, setSpread_32_04, setSpread_32_05, setSpread_32_06, setSpread_32_07, setSpread_32_08, setSpread_32_09, setSpread_32_10, setSpread_32_11, setSpread_32_12, setSpread_32_13, setSpread_32_14, setSpread_32_15, setSpread_32_16, setSpread_32_17, setSpread_32_18, setSpread_32_19, setSpread_32_20, setSpread_32_21, setSpread_32_22, setSpread_32_23, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup32, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_32
