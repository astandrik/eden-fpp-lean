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

private def setSpread_05_00 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 113 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 85 11 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 85 11 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [228] 16 fast_centerRows16 fast_deltaRows16 85 11 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_05_01 : Bool :=
  ((NextSparse.spreadOne [225,228] 16 fast_centerRows16 fast_deltaRows16 85 3 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [228] 16 fast_centerRows16 fast_deltaRows16 85 3 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [228] 16 fast_centerRows16 fast_deltaRows16 85 3 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [228] 16 fast_centerRows16 fast_deltaRows16 85 3 120 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_05_02 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 120 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 85 18 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 85 18 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 85 18 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_05_03 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 85 105 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 85 105 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 86 10 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 86 10 105 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_05_00 : ((setSpread_05_00 && setSpread_05_01) && (setSpread_05_02 && setSpread_05_03)) = true := by decide +kernel

private theorem setSpread_05_00_ok : setSpread_05_00 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_05_00).1).1

private theorem setSpread_05_01_ok : setSpread_05_01 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_05_00).1).2

private theorem setSpread_05_02_ok : setSpread_05_02 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_05_00).2).1

private theorem setSpread_05_03_ok : setSpread_05_03 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_05_00).2).2

private def setSpread_05_04 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 86 3 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 86 105 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 86 113 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 86 120 2 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_05_05 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 85 105 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 85 112 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 85 112 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 85 112 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_05_06 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 86 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 86 3 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 86 11 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 86 18 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_05_07 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 86 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 86 105 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 86 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 86 112 112 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_05_04 : ((setSpread_05_04 && setSpread_05_05) && (setSpread_05_06 && setSpread_05_07)) = true := by decide +kernel

private theorem setSpread_05_04_ok : setSpread_05_04 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_05_04).1).1

private theorem setSpread_05_05_ok : setSpread_05_05 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_05_04).1).2

private theorem setSpread_05_06_ok : setSpread_05_06 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_05_04).2).1

private theorem setSpread_05_07_ok : setSpread_05_07 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_05_04).2).2

private def setSpread_05_08 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 87 3 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 87 3 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 87 3 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 87 3 120 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_05_09 : Bool :=
  ((NextSparse.spreadOne [228] 16 fast_centerRows16 fast_deltaRows16 87 11 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [228] 16 fast_centerRows16 fast_deltaRows16 87 19 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [228,231,237] 16 fast_centerRows16 fast_deltaRows16 88 20 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [228,231,234,237] 16 fast_centerRows16 fast_deltaRows16 88 20 2 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_05_10 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 87 11 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [228,231,234] 16 fast_centerRows16 fast_deltaRows16 87 11 128 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 87 18 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [225,228,231,234] 16 fast_centerRows16 fast_deltaRows16 87 18 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_05_11 : Bool :=
  ((NextSparse.spreadOne [228,231,234] 16 fast_centerRows16 fast_deltaRows16 87 26 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 87 105 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 87 113 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 87 120 2 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_05_08 : ((setSpread_05_08 && setSpread_05_09) && (setSpread_05_10 && setSpread_05_11)) = true := by decide +kernel

private theorem setSpread_05_08_ok : setSpread_05_08 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_05_08).1).1

private theorem setSpread_05_09_ok : setSpread_05_09 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_05_08).1).2

private theorem setSpread_05_10_ok : setSpread_05_10 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_05_08).2).1

private theorem setSpread_05_11_ok : setSpread_05_11 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_05_08).2).2

private def setSpread_05_12 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 87 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 87 105 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 87 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 87 112 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_05_13 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 88 3 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 88 3 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 88 3 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [231] 16 fast_centerRows16 fast_deltaRows16 88 11 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_05_14 : Bool :=
  ((NextSparse.spreadOne [231] 16 fast_centerRows16 fast_deltaRows16 88 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [231] 16 fast_centerRows16 fast_deltaRows16 88 11 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [231] 16 fast_centerRows16 fast_deltaRows16 88 23 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [231] 16 fast_centerRows16 fast_deltaRows16 88 23 10 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_05_15 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 88 12 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [231] 16 fast_centerRows16 fast_deltaRows16 88 15 128 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 88 21 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 88 22 128 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_05_12 : ((setSpread_05_12 && setSpread_05_13) && (setSpread_05_14 && setSpread_05_15)) = true := by decide +kernel

private theorem setSpread_05_12_ok : setSpread_05_12 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_05_12).1).1

private theorem setSpread_05_13_ok : setSpread_05_13 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_05_12).1).2

private theorem setSpread_05_14_ok : setSpread_05_14 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_05_12).2).1

private theorem setSpread_05_15_ok : setSpread_05_15 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_05_12).2).2

private def setSpread_05_16 : Bool :=
  ((NextSparse.spreadOne [228] 16 fast_centerRows16 fast_deltaRows16 87 11 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [228,231] 16 fast_centerRows16 fast_deltaRows16 87 11 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [231,234] 16 fast_centerRows16 fast_deltaRows16 88 11 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [225,228,231,232,234,236,237,240] 16 fast_centerRows16 fast_deltaRows16 88 11 121 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_05_17 : Bool :=
  ((NextSparse.spreadOne [228,231] 16 fast_centerRows16 fast_deltaRows16 88 20 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [231] 16 fast_centerRows16 fast_deltaRows16 88 20 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [231] 16 fast_centerRows16 fast_deltaRows16 88 23 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [231] 16 fast_centerRows16 fast_deltaRows16 88 23 113 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_05_18 : Bool :=
  ((NextSparse.spreadOne [231,237] 16 fast_centerRows16 fast_deltaRows16 88 23 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [228,231,237] 16 fast_centerRows16 fast_deltaRows16 88 23 129 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [228,231,234,237,240] 16 fast_centerRows16 fast_deltaRows16 88 23 136 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [231,234] 16 fast_centerRows16 fast_deltaRows16 88 26 121 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_05_19 : Bool :=
  ((NextSparse.spreadOne [228,231,234] 16 fast_centerRows16 fast_deltaRows16 88 26 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [228,231] 16 fast_centerRows16 fast_deltaRows16 88 26 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [228,231] 16 fast_centerRows16 fast_deltaRows16 88 26 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [228,231,234] 16 fast_centerRows16 fast_deltaRows16 88 26 128 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_05_16 : ((setSpread_05_16 && setSpread_05_17) && (setSpread_05_18 && setSpread_05_19)) = true := by decide +kernel

private theorem setSpread_05_16_ok : setSpread_05_16 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_05_16).1).1

private theorem setSpread_05_17_ok : setSpread_05_17 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_05_16).1).2

private theorem setSpread_05_18_ok : setSpread_05_18 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_05_16).2).1

private theorem setSpread_05_19_ok : setSpread_05_19 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_05_16).2).2

private def setSpread_05_20 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 88 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 88 105 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 3 10 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_05_21 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 88 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 88 105 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 3 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_05_22 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 88 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 88 112 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 88 113 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 88 120 2 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_05_23 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 11 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 11 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 89 11 112 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_05_20 : ((setSpread_05_20 && setSpread_05_21) && (setSpread_05_22 && setSpread_05_23)) = true := by decide +kernel

private theorem setSpread_05_20_ok : setSpread_05_20 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_05_20).1).1

private theorem setSpread_05_21_ok : setSpread_05_21 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_05_20).1).2

private theorem setSpread_05_22_ok : setSpread_05_22 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_05_20).2).1

private theorem setSpread_05_23_ok : setSpread_05_23 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_05_20).2).2

private theorem joinSpread_05 : ((((setSpread_05_00 &&
    (setSpread_05_01 &&
    setSpread_05_02)) &&
    (setSpread_05_03 &&
    (setSpread_05_04 &&
    setSpread_05_05))) &&
    ((setSpread_05_06 &&
    (setSpread_05_07 &&
    setSpread_05_08)) &&
    (setSpread_05_09 &&
    (setSpread_05_10 &&
    setSpread_05_11)))) &&
    (((setSpread_05_12 &&
    (setSpread_05_13 &&
    setSpread_05_14)) &&
    (setSpread_05_15 &&
    (setSpread_05_16 &&
    setSpread_05_17))) &&
    ((setSpread_05_18 &&
    (setSpread_05_19 &&
    setSpread_05_20)) &&
    (setSpread_05_21 &&
    (setSpread_05_22 &&
    setSpread_05_23))))) = true := by
  simp only [setSpread_05_00_ok, setSpread_05_01_ok, setSpread_05_02_ok, setSpread_05_03_ok, setSpread_05_04_ok, setSpread_05_05_ok, setSpread_05_06_ok, setSpread_05_07_ok, setSpread_05_08_ok, setSpread_05_09_ok, setSpread_05_10_ok, setSpread_05_11_ok, setSpread_05_12_ok, setSpread_05_13_ok, setSpread_05_14_ok, setSpread_05_15_ok, setSpread_05_16_ok, setSpread_05_17_ok, setSpread_05_18_ok, setSpread_05_19_ok, setSpread_05_20_ok, setSpread_05_21_ok, setSpread_05_22_ok, setSpread_05_23_ok, Bool.and_true]

theorem verifiedSpread_05 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup05 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_05
  simp only [setSpread_05_00, setSpread_05_01, setSpread_05_02, setSpread_05_03, setSpread_05_04, setSpread_05_05, setSpread_05_06, setSpread_05_07, setSpread_05_08, setSpread_05_09, setSpread_05_10, setSpread_05_11, setSpread_05_12, setSpread_05_13, setSpread_05_14, setSpread_05_15, setSpread_05_16, setSpread_05_17, setSpread_05_18, setSpread_05_19, setSpread_05_20, setSpread_05_21, setSpread_05_22, setSpread_05_23, fast_centerRows16_eq, fast_deltaRows16_eq, Bool.and_eq_true] at h
  have table0 := valid_rows centerRows16 center16_well
  rw [center16_rows] at table0
  have table1 := valid_rows deltaRows16 delta16_well
  rw [delta16_rows] at table1
  simp only [spreadQuickCheck, spreadGroup05, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 113 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 85 11 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 85 11 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.spread_imp [228] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 85 11 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextSparse.spread_imp [225,228] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 85 3 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.spread_imp [228] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 85 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextSparse.spread_imp [228] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 85 3 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextSparse.spread_imp [228] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 85 3 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 120 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 85 18 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 85 18 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 85 18 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 85 105 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 85 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 86 10 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 86 10 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 86 3 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 86 105 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 86 113 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 86 120 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 85 105 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 85 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 85 112 2 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 85 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 86 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 86 3 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 86 11 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 86 18 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 86 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 86 105 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 86 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 86 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 87 3 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 87 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 87 3 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 87 3 120 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextSparse.spread_imp [228] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 87 11 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.spread_imp [228] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 87 19 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.spread_imp [228,231,237] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 20 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.spread_imp [228,231,234,237] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 20 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 87 11 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.spread_imp [228,231,234] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 87 11 128 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 87 18 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.spread_imp [225,228,231,234] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 87 18 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.spread_imp [228,231,234] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 87 26 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 87 105 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 87 113 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 87 120 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 87 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 87 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 87 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 87 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 3 2 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.spread_imp [231] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextSparse.spread_imp [231] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextSparse.spread_imp [231] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 11 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextSparse.spread_imp [231] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 23 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextSparse.spread_imp [231] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 23 10 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 12 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.spread_imp [231] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 15 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 21 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 22 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.spread_imp [228] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 87 11 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.spread_imp [228,231] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 87 11 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.spread_imp [231,234] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 11 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.spread_imp [225,228,231,232,234,236,237,240] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 11 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.spread_imp [228,231] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 20 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.spread_imp [231] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 20 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.spread_imp [231] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 23 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.spread_imp [231] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 23 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.spread_imp [231,237] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 23 121 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.spread_imp [228,231,237] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 23 129 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextSparse.spread_imp [228,231,234,237,240] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 23 136 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.spread_imp [231,234] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 26 121 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.spread_imp [228,231,234] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 26 2 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.spread_imp [228,231] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 26 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.spread_imp [228,231] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 26 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.spread_imp [228,231,234] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 26 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 105 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 3 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 113 2 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 88 120 2 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 11 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 89 11 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verifiedSpread_05
