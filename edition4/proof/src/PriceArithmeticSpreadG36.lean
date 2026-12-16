import PriceSpreadWindow
import PriceSpread16
import SpreadPlan01

namespace EdenPrice
open Lanes
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000

private def setSpread_36_00 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 130 0 112 0xe000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 131 0 0 0xffffffffffffffffffff1ffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 131 0 2 0xe000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 131 0 105 0xe000000000000000000))
private theorem setSpread_36_00_ok : setSpread_36_00 = true := by decide +kernel

private def setSpread_36_01 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 131 0 112 0xe000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 132 0 0 0xffffffffffffffffffff1ffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 132 0 2 0xe000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 132 0 105 0xe000000000000000000))
private theorem setSpread_36_01_ok : setSpread_36_01 = true := by decide +kernel

private def setSpread_36_02 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 132 0 112 0xe000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 133 0 0 0xffffffffffffffffffff8ffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 133 0 1 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 133 0 2 0x6000000000000000000))
private theorem setSpread_36_02_ok : setSpread_36_02 = true := by decide +kernel

private def setSpread_36_03 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 133 0 105 0x6000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 133 0 112 0x7000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 134 0 0 0xffffffffffffffffffff8ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 134 0 2 0x7000000000000000000))
private theorem setSpread_36_03_ok : setSpread_36_03 = true := by decide +kernel

private def setSpread_36_04 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 134 0 105 0x7000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 134 0 112 0x7000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 135 0 0 0xffffffffffffffffffff8ffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 135 0 2 0x7000000000000000000))
private theorem setSpread_36_04_ok : setSpread_36_04 = true := by decide +kernel

private def setSpread_36_05 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 135 0 105 0x7000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 135 0 112 0x7000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 136 0 0 0xffffffffffffffffffffc7fffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 136 0 1 0x800000000000000000))
private theorem setSpread_36_05_ok : setSpread_36_05 = true := by decide +kernel

private def setSpread_36_06 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 136 0 2 0x3000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 136 0 105 0x3000000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 136 0 112 0x3800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 137 0 0 0xffffffffffffffffffffe7fffffffffffffffff))
private theorem setSpread_36_06_ok : setSpread_36_06 = true := by decide +kernel

private def setSpread_36_07 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 137 0 2 0x1800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 137 0 105 0x1800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 137 0 112 0x1800000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 138 0 0 0xffffffffffffffffffffe3fffffffffffffffff))
private theorem setSpread_36_07_ok : setSpread_36_07 = true := by decide +kernel

private def setSpread_36_08 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 138 0 1 0x1000000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 138 0 112 0x1800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 138 1 0 0x400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 138 1 1 0x800000000000000000))
private theorem setSpread_36_08_ok : setSpread_36_08 = true := by decide +kernel

private def setSpread_36_09 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 138 112 0 0x400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 138 112 1 0x800000000000000000) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 139 0 0 0xfffffffffffffffffffffbfffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 139 1 0 0x400000000000000000))
private theorem setSpread_36_09_ok : setSpread_36_09 = true := by decide +kernel

private def setSpread_36_10 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 139 112 0 0x400000000000000000 &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 140 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 141 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 142 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem setSpread_36_10_ok : setSpread_36_10 = true := by decide +kernel

private def setSpread_36_11 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 143 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 144 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 145 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 146 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem setSpread_36_11_ok : setSpread_36_11 = true := by decide +kernel

private def setSpread_36_12 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 147 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 148 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 149 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 150 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem setSpread_36_12_ok : setSpread_36_12 = true := by decide +kernel

private def setSpread_36_13 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 151 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 152 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 153 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 154 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem setSpread_36_13_ok : setSpread_36_13 = true := by decide +kernel

private def setSpread_36_14 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 155 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 156 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 157 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 158 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem setSpread_36_14_ok : setSpread_36_14 = true := by decide +kernel

private def setSpread_36_15 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 159 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 160 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 161 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 162 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem setSpread_36_15_ok : setSpread_36_15 = true := by decide +kernel

private def setSpread_36_16 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 163 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 164 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 165 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 166 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem setSpread_36_16_ok : setSpread_36_16 = true := by decide +kernel

private def setSpread_36_17 : Bool :=
  ((spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 167 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 168 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 169 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 170 0 0 0xfffffffffffffffffffffffffffffffffffffff))
private theorem setSpread_36_17_ok : setSpread_36_17 = true := by decide +kernel

private def setSpread_36_18 : Bool :=
  spreadQuickOne 16 (fromRows centerRows16) (fromRows deltaRows16) 171 0 0 0xfffffffffffffffffffffffffffffffffffffff
private theorem setSpread_36_18_ok : setSpread_36_18 = true := by decide +kernel

private theorem joinSpread_36 : ((((setSpread_36_00 &&
    setSpread_36_01) &&
    (setSpread_36_02 &&
    setSpread_36_03)) &&
    ((setSpread_36_04 &&
    setSpread_36_05) &&
    (setSpread_36_06 &&
    (setSpread_36_07 &&
    setSpread_36_08)))) &&
    (((setSpread_36_09 &&
    setSpread_36_10) &&
    (setSpread_36_11 &&
    (setSpread_36_12 &&
    setSpread_36_13))) &&
    ((setSpread_36_14 &&
    setSpread_36_15) &&
    (setSpread_36_16 &&
    (setSpread_36_17 &&
    setSpread_36_18))))) = true := by
  simp only [setSpread_36_00_ok, setSpread_36_01_ok, setSpread_36_02_ok, setSpread_36_03_ok, setSpread_36_04_ok, setSpread_36_05_ok, setSpread_36_06_ok, setSpread_36_07_ok, setSpread_36_08_ok, setSpread_36_09_ok, setSpread_36_10_ok, setSpread_36_11_ok, setSpread_36_12_ok, setSpread_36_13_ok, setSpread_36_14_ok, setSpread_36_15_ok, setSpread_36_16_ok, setSpread_36_17_ok, setSpread_36_18_ok, Bool.and_true]

theorem verifiedSpread_36 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup36 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_36
  simp only [setSpread_36_00, setSpread_36_01, setSpread_36_02, setSpread_36_03, setSpread_36_04, setSpread_36_05, setSpread_36_06, setSpread_36_07, setSpread_36_08, setSpread_36_09, setSpread_36_10, setSpread_36_11, setSpread_36_12, setSpread_36_13, setSpread_36_14, setSpread_36_15, setSpread_36_16, setSpread_36_17, setSpread_36_18, Bool.and_assoc] at h
  simp only [spreadQuickCheck, spreadGroup36, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  exact h

end EdenPrice
#print axioms EdenPrice.verifiedSpread_36
