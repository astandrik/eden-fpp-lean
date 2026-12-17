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

private def setSpread_06_00 : Bool :=
  ((NextSparse.spreadOne [231,234,237,240] 16 fast_centerRows16 fast_deltaRows16 89 19 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [234,237] 16 fast_centerRows16 fast_deltaRows16 89 19 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [228,234,240] 16 fast_centerRows16 fast_deltaRows16 89 28 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [228,234] 16 fast_centerRows16 fast_deltaRows16 89 28 11 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_06_01 : Bool :=
  ((NextSparse.spreadOne [231,234,237] 16 fast_centerRows16 fast_deltaRows16 89 19 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [231,234,237,240,243] 16 fast_centerRows16 fast_deltaRows16 89 19 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 29 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 30 113 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_06_02 : Bool :=
  ((NextSparse.spreadOne [234] 16 fast_centerRows16 fast_deltaRows16 89 19 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [234,237] 16 fast_centerRows16 fast_deltaRows16 89 19 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [234] 16 fast_centerRows16 fast_deltaRows16 89 20 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [228,234,237,240,243] 16 fast_centerRows16 fast_deltaRows16 90 26 121 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_06_03 : Bool :=
  ((NextSparse.spreadOne [228,231,234,237,240,243,246] 16 fast_centerRows16 fast_deltaRows16 90 26 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [228,231,234,237,240,243] 16 fast_centerRows16 fast_deltaRows16 89 28 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [228,231,234,237,240] 16 fast_centerRows16 fast_deltaRows16 89 28 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [228,231] 16 fast_centerRows16 fast_deltaRows16 89 67 128 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_06_00 : ((setSpread_06_00 && setSpread_06_01) && (setSpread_06_02 && setSpread_06_03)) = true := by decide +kernel

private theorem setSpread_06_00_ok : setSpread_06_00 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_06_00).1).1

private theorem setSpread_06_01_ok : setSpread_06_01 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_06_00).1).2

private theorem setSpread_06_02_ok : setSpread_06_02 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_06_00).2).1

private theorem setSpread_06_03_ok : setSpread_06_03 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_06_00).2).2

private def setSpread_06_04 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 31 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 31 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 87 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 87 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_06_05 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 31 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 88 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 88 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [234,237,240] 16 fast_centerRows16 fast_deltaRows16 89 23 128 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_06_06 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 69 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 68 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 68 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 69 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_06_07 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 67 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 67 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [228,231] 16 fast_centerRows16 fast_deltaRows16 89 67 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [228] 16 fast_centerRows16 fast_deltaRows16 89 86 3 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_06_04 : ((setSpread_06_04 && setSpread_06_05) && (setSpread_06_06 && setSpread_06_07)) = true := by decide +kernel

private theorem setSpread_06_04_ok : setSpread_06_04 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_06_04).1).1

private theorem setSpread_06_05_ok : setSpread_06_05 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_06_04).1).2

private theorem setSpread_06_06_ok : setSpread_06_06 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_06_04).2).1

private theorem setSpread_06_07_ok : setSpread_06_07 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_06_04).2).2

private def setSpread_06_08 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 87 114 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 87 117 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [228,231,234,237,240,243] 16 fast_centerRows16 fast_deltaRows16 90 66 114 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [228,231,234,237,240,243,246] 16 fast_centerRows16 fast_deltaRows16 90 66 117 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_06_09 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 31 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 31 120 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 88 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 88 120 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_06_10 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 105 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 113 10 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_06_11 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 105 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240] 16 fast_centerRows16 fast_deltaRows16 89 112 112 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_06_08 : ((setSpread_06_08 && setSpread_06_09) && (setSpread_06_10 && setSpread_06_11)) = true := by decide +kernel

private theorem setSpread_06_08_ok : setSpread_06_08 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_06_08).1).1

private theorem setSpread_06_09_ok : setSpread_06_09 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_06_08).1).2

private theorem setSpread_06_10_ok : setSpread_06_10 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_06_08).2).1

private theorem setSpread_06_11_ok : setSpread_06_11 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_06_08).2).2

private def setSpread_06_12 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 120 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 11 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 11 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 11 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_06_13 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 3 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [228,234,240] 16 fast_centerRows16 fast_deltaRows16 89 28 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_06_14 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 3 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 11 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [240,243,246,249,251,252,253,254,255,257] 16 fast_centerRows16 fast_deltaRows16 94 2 87 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [234,237,240,242,243,244,245,246,248,249,250,251,252,253,254,255,256,257] 16 fast_centerRows16 fast_deltaRows16 94 2 121 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_06_15 : Bool :=
  ((NextSparse.spreadOne [237,240] 16 fast_centerRows16 fast_deltaRows16 90 19 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 19 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 19 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 19 120 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_06_12 : ((setSpread_06_12 && setSpread_06_13) && (setSpread_06_14 && setSpread_06_15)) = true := by decide +kernel

private theorem setSpread_06_12_ok : setSpread_06_12 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_06_12).1).1

private theorem setSpread_06_13_ok : setSpread_06_13 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_06_12).1).2

private theorem setSpread_06_14_ok : setSpread_06_14 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_06_12).2).1

private theorem setSpread_06_15_ok : setSpread_06_15 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_06_12).2).2

private def setSpread_06_16 : Bool :=
  ((NextSparse.spreadOne [228,234] 16 fast_centerRows16 fast_deltaRows16 89 28 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [236] 16 fast_centerRows16 fast_deltaRows16 90 27 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [236,237,243] 16 fast_centerRows16 fast_deltaRows16 90 27 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [228,231,234,236,237,240,243,246] 16 fast_centerRows16 fast_deltaRows16 90 66 11 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_06_17 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,244] 16 fast_centerRows16 fast_deltaRows16 90 112 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 105 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 112 11 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_06_18 : Bool :=
  ((NextSparse.spreadOne [237] 16 fast_centerRows16 fast_deltaRows16 90 28 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 31 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 31 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [237] 16 fast_centerRows16 fast_deltaRows16 90 28 113 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_06_19 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 67 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 67 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 88 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 86 105 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_06_16 : ((setSpread_06_16 && setSpread_06_17) && (setSpread_06_18 && setSpread_06_19)) = true := by decide +kernel

private theorem setSpread_06_16_ok : setSpread_06_16 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_06_16).1).1

private theorem setSpread_06_17_ok : setSpread_06_17 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_06_16).1).2

private theorem setSpread_06_18_ok : setSpread_06_18 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_06_16).2).1

private theorem setSpread_06_19_ok : setSpread_06_19 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_06_16).2).2

private def setSpread_06_20 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 87 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 87 128 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 105 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 105 128 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_06_21 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 87 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 91 11 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 91 11 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246] 16 fast_centerRows16 fast_deltaRows16 91 11 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_06_22 : Bool :=
  ((NextSparse.spreadOne [243] 16 fast_centerRows16 fast_deltaRows16 91 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 91 3 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 91 3 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243] 16 fast_centerRows16 fast_deltaRows16 90 105 113 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_06_23 : Bool :=
  ((NextSparse.spreadOne [243] 16 fast_centerRows16 fast_deltaRows16 90 113 111 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [237,240,243,248] 16 fast_centerRows16 fast_deltaRows16 90 113 114 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [237,240,243,248] 16 fast_centerRows16 fast_deltaRows16 90 113 117 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 90 113 121 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_06_20 : ((setSpread_06_20 && setSpread_06_21) && (setSpread_06_22 && setSpread_06_23)) = true := by decide +kernel

private theorem setSpread_06_20_ok : setSpread_06_20 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_06_20).1).1

private theorem setSpread_06_21_ok : setSpread_06_21 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_06_20).1).2

private theorem setSpread_06_22_ok : setSpread_06_22 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_06_20).2).1

private theorem setSpread_06_23_ok : setSpread_06_23 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_06_20).2).2

private theorem joinSpread_06 : ((((setSpread_06_00 &&
    (setSpread_06_01 &&
    setSpread_06_02)) &&
    (setSpread_06_03 &&
    (setSpread_06_04 &&
    setSpread_06_05))) &&
    ((setSpread_06_06 &&
    (setSpread_06_07 &&
    setSpread_06_08)) &&
    (setSpread_06_09 &&
    (setSpread_06_10 &&
    setSpread_06_11)))) &&
    (((setSpread_06_12 &&
    (setSpread_06_13 &&
    setSpread_06_14)) &&
    (setSpread_06_15 &&
    (setSpread_06_16 &&
    setSpread_06_17))) &&
    ((setSpread_06_18 &&
    (setSpread_06_19 &&
    setSpread_06_20)) &&
    (setSpread_06_21 &&
    (setSpread_06_22 &&
    setSpread_06_23))))) = true := by
  simp only [setSpread_06_00_ok, setSpread_06_01_ok, setSpread_06_02_ok, setSpread_06_03_ok, setSpread_06_04_ok, setSpread_06_05_ok, setSpread_06_06_ok, setSpread_06_07_ok, setSpread_06_08_ok, setSpread_06_09_ok, setSpread_06_10_ok, setSpread_06_11_ok, setSpread_06_12_ok, setSpread_06_13_ok, setSpread_06_14_ok, setSpread_06_15_ok, setSpread_06_16_ok, setSpread_06_17_ok, setSpread_06_18_ok, setSpread_06_19_ok, setSpread_06_20_ok, setSpread_06_21_ok, setSpread_06_22_ok, setSpread_06_23_ok, Bool.and_true]

theorem verifiedSpread_06 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup06 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_06
  simp only [setSpread_06_00, setSpread_06_01, setSpread_06_02, setSpread_06_03, setSpread_06_04, setSpread_06_05, setSpread_06_06, setSpread_06_07, setSpread_06_08, setSpread_06_09, setSpread_06_10, setSpread_06_11, setSpread_06_12, setSpread_06_13, setSpread_06_14, setSpread_06_15, setSpread_06_16, setSpread_06_17, setSpread_06_18, setSpread_06_19, setSpread_06_20, setSpread_06_21, setSpread_06_22, setSpread_06_23, fast_centerRows16_eq, fast_deltaRows16_eq, Bool.and_eq_true] at h
  have table0 := valid_rows centerRows16 center16_well
  rw [center16_rows] at table0
  have table1 := valid_rows deltaRows16 delta16_well
  rw [delta16_rows] at table1
  simp only [spreadQuickCheck, spreadGroup06, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.spread_imp [231,234,237,240] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 19 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextSparse.spread_imp [234,237] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 19 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextSparse.spread_imp [228,234,240] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 28 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.spread_imp [228,234] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 28 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextSparse.spread_imp [231,234,237] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 19 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.spread_imp [231,234,237,240,243] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 19 121 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 29 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 30 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextSparse.spread_imp [234] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 19 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextSparse.spread_imp [234,237] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 19 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextSparse.spread_imp [234] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 20 128 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextSparse.spread_imp [228,234,237,240,243] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 26 121 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextSparse.spread_imp [228,231,234,237,240,243,246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 26 128 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextSparse.spread_imp [228,231,234,237,240,243] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 28 121 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextSparse.spread_imp [228,231,234,237,240] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 28 128 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextSparse.spread_imp [228,231] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 67 128 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 31 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 31 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 87 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 87 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 31 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 88 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 88 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextSparse.spread_imp [234,237,240] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 23 128 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 69 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 68 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 68 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 69 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 67 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 67 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextSparse.spread_imp [228,231] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 67 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.spread_imp [228] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 86 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 87 114 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 87 117 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.spread_imp [228,231,234,237,240,243] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 66 114 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.spread_imp [228,231,234,237,240,243,246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 66 117 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 31 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 31 120 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 88 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 88 120 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 105 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 105 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 112 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 113 10 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 105 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.spread_imp [240] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 120 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 11 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 3 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.spread_imp [228,234,240] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 28 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 11 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextSparse.spread_imp [240,243,246,249,251,252,253,254,255,257] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 2 87 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextSparse.spread_imp [234,237,240,242,243,244,245,246,248,249,250,251,252,253,254,255,256,257] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 2 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.spread_imp [237,240] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 19 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 19 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 19 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 19 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.spread_imp [228,234] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 28 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.spread_imp [236] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 27 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.spread_imp [236,237,243] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 27 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.spread_imp [228,231,234,236,237,240,243,246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 66 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.spread_imp [243,244] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 105 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 112 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.spread_imp [237] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 28 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 31 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 31 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.spread_imp [237] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 28 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 67 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 67 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 88 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 86 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 87 121 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 87 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 105 121 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 105 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 87 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 11 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.spread_imp [240,243,246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 11 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextSparse.spread_imp [243] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 3 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 3 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.spread_imp [243] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 105 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.spread_imp [243] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 113 111 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.spread_imp [237,240,243,248] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 113 114 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.spread_imp [237,240,243,248] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 113 117 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 113 121 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verifiedSpread_06
