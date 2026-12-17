import NextSparse
import NextRough
import HourRowsSpread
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
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 113 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 113 128 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 120 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 144 118 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_07_01 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 121 111 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 121 116 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [243] 16 fast_centerRows16 fast_deltaRows16 90 129 115 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 121 115 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_07_02 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 121 119 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [237] 16 fast_centerRows16 fast_deltaRows16 90 121 118 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [243] 16 fast_centerRows16 fast_deltaRows16 90 129 118 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 129 119 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_07_03 : Bool :=
  ((NextSparse.spreadOne [243,244] 16 fast_centerRows16 fast_deltaRows16 90 128 107 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,244] 16 fast_centerRows16 fast_deltaRows16 90 128 108 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [237,240,243,244,245,246,248] 16 fast_centerRows16 fast_deltaRows16 90 128 110 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [244] 16 fast_centerRows16 fast_deltaRows16 90 128 129 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_07_00 : ((setSpread_07_00 && setSpread_07_01) && (setSpread_07_02 && setSpread_07_03)) = true := by decide +kernel

private theorem setSpread_07_00_ok : setSpread_07_00 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_07_00).1).1

private theorem setSpread_07_01_ok : setSpread_07_01 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_07_00).1).2

private theorem setSpread_07_02_ok : setSpread_07_02 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_07_00).2).1

private theorem setSpread_07_03_ok : setSpread_07_03 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_07_00).2).2

private def setSpread_07_04 : Bool :=
  ((NextSparse.spreadOne [244] 16 fast_centerRows16 fast_deltaRows16 90 128 136 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 121 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 121 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,244] 16 fast_centerRows16 fast_deltaRows16 90 128 121 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_07_05 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 136 111 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 136 116 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 129 111 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 129 116 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_07_06 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 136 119 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 137 115 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 137 118 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 144 115 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_07_07 : Bool :=
  ((NextSparse.spreadOne [237,240,243] 16 fast_centerRows16 fast_deltaRows16 90 113 106 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243] 16 fast_centerRows16 fast_deltaRows16 90 113 110 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [237,240] 16 fast_centerRows16 fast_deltaRows16 90 121 106 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 121 110 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_07_04 : ((setSpread_07_04 && setSpread_07_05) && (setSpread_07_06 && setSpread_07_07)) = true := by decide +kernel

private theorem setSpread_07_04_ok : setSpread_07_04 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_07_04).1).1

private theorem setSpread_07_05_ok : setSpread_07_05 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_07_04).1).2

private theorem setSpread_07_06_ok : setSpread_07_06 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_07_04).2).1

private theorem setSpread_07_07_ok : setSpread_07_07 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_07_04).2).2

private def setSpread_07_08 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 91 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 91 3 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 91 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 91 11 11 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_07_09 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 105 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243] 16 fast_centerRows16 fast_deltaRows16 90 105 109 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [243] 16 fast_centerRows16 fast_deltaRows16 90 105 106 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243] 16 fast_centerRows16 fast_deltaRows16 91 3 18 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_07_10 : Bool :=
  ((NextSparse.spreadOne [240,243,246] 16 fast_centerRows16 fast_deltaRows16 91 18 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243] 16 fast_centerRows16 fast_deltaRows16 91 18 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [234,237,240,243,246] 16 fast_centerRows16 fast_deltaRows16 91 18 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [234,237,240,243,246] 16 fast_centerRows16 fast_deltaRows16 91 18 120 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_07_11 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 91 19 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 91 19 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [234,237,239,240,243,246] 16 fast_centerRows16 fast_deltaRows16 91 27 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 91 113 18 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_07_08 : ((setSpread_07_08 && setSpread_07_09) && (setSpread_07_10 && setSpread_07_11)) = true := by decide +kernel

private theorem setSpread_07_08_ok : setSpread_07_08 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_07_08).1).1

private theorem setSpread_07_09_ok : setSpread_07_09 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_07_08).1).2

private theorem setSpread_07_10_ok : setSpread_07_10 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_07_08).2).1

private theorem setSpread_07_11_ok : setSpread_07_11 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_07_08).2).2

private def setSpread_07_12 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 91 28 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246] 16 fast_centerRows16 fast_deltaRows16 91 31 26 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 91 67 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 91 86 26 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_07_13 : Bool :=
  ((NextSparse.spreadOne [234,236,237,240,243,246] 16 fast_centerRows16 fast_deltaRows16 91 26 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [237,240,243,246,248,249,251] 16 fast_centerRows16 fast_deltaRows16 92 2 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [237,240,243,246,249,252,255] 16 fast_centerRows16 fast_deltaRows16 94 26 89 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [252] 16 fast_centerRows16 fast_deltaRows16 95 31 89 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_07_14 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 91 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 91 105 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 92 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 92 3 11 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_07_15 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 91 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 91 112 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 91 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,249,251] 16 fast_centerRows16 fast_deltaRows16 91 112 112 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_07_12 : ((setSpread_07_12 && setSpread_07_13) && (setSpread_07_14 && setSpread_07_15)) = true := by decide +kernel

private theorem setSpread_07_12_ok : setSpread_07_12 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_07_12).1).1

private theorem setSpread_07_13_ok : setSpread_07_13 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_07_12).1).2

private theorem setSpread_07_14_ok : setSpread_07_14 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_07_12).2).1

private theorem setSpread_07_15_ok : setSpread_07_15 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_07_12).2).2

private def setSpread_07_16 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 91 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 91 105 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 91 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 91 120 18 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_07_17 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 92 3 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 92 3 26 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 92 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 92 3 120 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_07_18 : Bool :=
  ((NextSparse.spreadOne [237,240,243,246,248,249] 16 fast_centerRows16 fast_deltaRows16 92 10 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [234,237,240,243,244,245,246,248,249] 16 fast_centerRows16 fast_deltaRows16 92 10 12 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [237,240,243,244,246,248,249] 16 fast_centerRows16 fast_deltaRows16 92 10 15 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,249] 16 fast_centerRows16 fast_deltaRows16 92 10 20 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_07_19 : Bool :=
  ((NextSparse.spreadOne [240,243,244,246,248,249] 16 fast_centerRows16 fast_deltaRows16 92 10 23 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [237,240,243,244,246,248,249] 16 fast_centerRows16 fast_deltaRows16 92 10 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [240,243,246,248] 16 fast_centerRows16 fast_deltaRows16 92 10 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243] 16 fast_centerRows16 fast_deltaRows16 92 27 69 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_07_16 : ((setSpread_07_16 && setSpread_07_17) && (setSpread_07_18 && setSpread_07_19)) = true := by decide +kernel

private theorem setSpread_07_16_ok : setSpread_07_16 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_07_16).1).1

private theorem setSpread_07_17_ok : setSpread_07_17 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_07_16).1).2

private theorem setSpread_07_18_ok : setSpread_07_18 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_07_16).2).1

private theorem setSpread_07_19_ok : setSpread_07_19 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_07_16).2).2

private def setSpread_07_20 : Bool :=
  ((NextSparse.spreadOne [243] 16 fast_centerRows16 fast_deltaRows16 92 11 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246] 16 fast_centerRows16 fast_deltaRows16 92 11 66 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [243] 16 fast_centerRows16 fast_deltaRows16 92 19 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243] 16 fast_centerRows16 fast_deltaRows16 92 19 66 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_07_21 : Bool :=
  ((NextSparse.spreadOne [240,243,246] 16 fast_centerRows16 fast_deltaRows16 92 26 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243] 16 fast_centerRows16 fast_deltaRows16 92 26 68 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [234,237,240,243,246,249] 16 fast_centerRows16 fast_deltaRows16 92 26 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 92 28 31 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_07_22 : Bool :=
  ((NextSparse.spreadOne [237,240] 16 fast_centerRows16 fast_deltaRows16 92 67 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 92 86 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [235,240] 16 fast_centerRows16 fast_deltaRows16 93 32 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 49 69 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_07_23 : Bool :=
  ((NextSparse.spreadOne [225,228,231,234,235,237,239,240,243,246,249,252,255] 16 fast_centerRows16 fast_deltaRows16 92 31 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 92 69 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 92 88 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 92 112 11 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_07_20 : ((setSpread_07_20 && setSpread_07_21) && (setSpread_07_22 && setSpread_07_23)) = true := by decide +kernel

private theorem setSpread_07_20_ok : setSpread_07_20 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_07_20).1).1

private theorem setSpread_07_21_ok : setSpread_07_21 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_07_20).1).2

private theorem setSpread_07_22_ok : setSpread_07_22 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_07_20).2).1

private theorem setSpread_07_23_ok : setSpread_07_23 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_07_20).2).2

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
  simp only [setSpread_07_00, setSpread_07_01, setSpread_07_02, setSpread_07_03, setSpread_07_04, setSpread_07_05, setSpread_07_06, setSpread_07_07, setSpread_07_08, setSpread_07_09, setSpread_07_10, setSpread_07_11, setSpread_07_12, setSpread_07_13, setSpread_07_14, setSpread_07_15, setSpread_07_16, setSpread_07_17, setSpread_07_18, setSpread_07_19, setSpread_07_20, setSpread_07_21, setSpread_07_22, setSpread_07_23, fast_centerRows16_eq, fast_deltaRows16_eq, Bool.and_eq_true] at h
  have table0 := valid_rows centerRows16 center16_well
  rw [center16_rows] at table0
  have table1 := valid_rows deltaRows16 delta16_well
  rw [delta16_rows] at table1
  simp only [spreadQuickCheck, spreadGroup07, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 113 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 113 128 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 120 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 144 118 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 121 111 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 121 116 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextSparse.spread_imp [243] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 129 115 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 121 115 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 121 119 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextSparse.spread_imp [237] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 121 118 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextSparse.spread_imp [243] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 129 118 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 129 119 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextSparse.spread_imp [243,244] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 128 107 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextSparse.spread_imp [243,244] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 128 108 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextSparse.spread_imp [237,240,243,244,245,246,248] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 128 110 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextSparse.spread_imp [244] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 128 129 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextSparse.spread_imp [244] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 128 136 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 121 121 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 121 128 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextSparse.spread_imp [240,243,244] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 128 121 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 136 111 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 136 116 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 129 111 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 129 116 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 136 119 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 137 115 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 137 118 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 144 115 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextSparse.spread_imp [237,240,243] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 113 106 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextSparse.spread_imp [243] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 113 110 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextSparse.spread_imp [237,240] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 121 106 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 121 110 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 3 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 3 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 11 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 11 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 105 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.spread_imp [243] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 105 109 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.spread_imp [243] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 105 106 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.spread_imp [243] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 3 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.spread_imp [240,243,246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 18 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.spread_imp [240,243] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 18 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.spread_imp [234,237,240,243,246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 18 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.spread_imp [234,237,240,243,246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 18 120 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 19 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 19 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.spread_imp [234,237,239,240,243,246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 27 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 113 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 28 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.spread_imp [240,243,246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 31 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 67 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 86 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.spread_imp [234,236,237,240,243,246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 26 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.spread_imp [237,240,243,246,248,249,251] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 2 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.spread_imp [237,240,243,246,249,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 26 89 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.spread_imp [252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 31 89 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 105 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 3 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 112 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.spread_imp [240,243,246,249,251] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 105 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 120 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 3 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 3 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 3 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.spread_imp [237,240,243,246,248,249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 10 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.spread_imp [234,237,240,243,244,245,246,248,249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 10 12 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextSparse.spread_imp [237,240,243,244,246,248,249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 10 15 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.spread_imp [240,243,246,249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 10 20 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.spread_imp [240,243,244,246,248,249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 10 23 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.spread_imp [237,240,243,244,246,248,249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 10 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.spread_imp [240,243,246,248] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 10 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.spread_imp [240,243] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 27 69 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextSparse.spread_imp [243] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 11 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.spread_imp [243,246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 11 66 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.spread_imp [243] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 19 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.spread_imp [243] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 19 66 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.spread_imp [240,243,246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 26 28 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextSparse.spread_imp [240,243] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 26 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.spread_imp [234,237,240,243,246,249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 26 86 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 28 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextSparse.spread_imp [237,240] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 67 69 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 86 69 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.spread_imp [235,240] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 32 69 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 49 69 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.spread_imp [225,228,231,234,235,237,239,240,243,246,249,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 31 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 69 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 88 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 112 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verifiedSpread_07
