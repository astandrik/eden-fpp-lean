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

private def setSpread_02_00 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 37 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 38 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 38 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 37 0 18 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_02_01 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 38 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 39 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 39 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 39 0 18 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_02_02 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 40 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 40 0 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 41 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 41 0 11 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_02_03 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 40 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 40 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 40 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 41 0 105 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_02_00 : ((setSpread_02_00 && setSpread_02_01) && (setSpread_02_02 && setSpread_02_03)) = true := by decide +kernel

private theorem setSpread_02_00_ok : setSpread_02_00 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_02_00).1).1

private theorem setSpread_02_01_ok : setSpread_02_01 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_02_00).1).2

private theorem setSpread_02_02_ok : setSpread_02_02 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_02_00).2).1

private theorem setSpread_02_03_ok : setSpread_02_03 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_02_00).2).2

private def setSpread_02_04 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 42 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 42 0 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 43 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 43 0 11 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_02_05 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 41 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 42 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 42 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 41 0 18 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_02_06 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 42 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 43 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 43 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 43 0 18 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_02_07 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 44 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 44 0 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 45 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 45 0 11 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_02_04 : ((setSpread_02_04 && setSpread_02_05) && (setSpread_02_06 && setSpread_02_07)) = true := by decide +kernel

private theorem setSpread_02_04_ok : setSpread_02_04 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_02_04).1).1

private theorem setSpread_02_05_ok : setSpread_02_05 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_02_04).1).2

private theorem setSpread_02_06_ok : setSpread_02_06 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_02_04).2).1

private theorem setSpread_02_07_ok : setSpread_02_07 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_02_04).2).2

private def setSpread_02_08 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 44 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 44 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 44 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 45 0 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_02_09 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 46 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 46 0 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 47 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 47 0 11 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_02_10 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 45 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 46 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 46 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 45 0 18 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_02_11 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 46 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 47 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 47 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 47 0 18 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_02_08 : ((setSpread_02_08 && setSpread_02_09) && (setSpread_02_10 && setSpread_02_11)) = true := by decide +kernel

private theorem setSpread_02_08_ok : setSpread_02_08 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_02_08).1).1

private theorem setSpread_02_09_ok : setSpread_02_09 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_02_08).1).2

private theorem setSpread_02_10_ok : setSpread_02_10 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_02_08).2).1

private theorem setSpread_02_11_ok : setSpread_02_11 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_02_08).2).2

private def setSpread_02_12 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 48 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 48 0 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 49 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 49 0 11 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_02_13 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 48 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 48 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 48 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 49 0 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_02_14 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 50 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 50 0 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 51 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 51 0 11 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_02_15 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 49 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 50 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 50 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 49 0 18 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_02_12 : ((setSpread_02_12 && setSpread_02_13) && (setSpread_02_14 && setSpread_02_15)) = true := by decide +kernel

private theorem setSpread_02_12_ok : setSpread_02_12 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_02_12).1).1

private theorem setSpread_02_13_ok : setSpread_02_13 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_02_12).1).2

private theorem setSpread_02_14_ok : setSpread_02_14 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_02_12).2).1

private theorem setSpread_02_15_ok : setSpread_02_15 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_02_12).2).2

private def setSpread_02_16 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 50 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 51 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 51 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 51 0 18 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_02_17 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 52 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 52 0 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 53 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 53 0 11 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_02_18 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 52 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 52 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 52 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 53 0 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_02_19 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 54 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 54 0 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 55 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 55 0 11 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_02_16 : ((setSpread_02_16 && setSpread_02_17) && (setSpread_02_18 && setSpread_02_19)) = true := by decide +kernel

private theorem setSpread_02_16_ok : setSpread_02_16 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_02_16).1).1

private theorem setSpread_02_17_ok : setSpread_02_17 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_02_16).1).2

private theorem setSpread_02_18_ok : setSpread_02_18 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_02_16).2).1

private theorem setSpread_02_19_ok : setSpread_02_19 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_02_16).2).2

private def setSpread_02_20 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 53 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 54 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 54 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 53 0 18 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_02_21 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 54 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 55 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 55 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 55 0 18 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_02_22 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 56 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 56 0 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 57 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 57 0 11 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_02_23 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 56 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 56 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 56 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 57 0 105 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_02_20 : ((setSpread_02_20 && setSpread_02_21) && (setSpread_02_22 && setSpread_02_23)) = true := by decide +kernel

private theorem setSpread_02_20_ok : setSpread_02_20 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_02_20).1).1

private theorem setSpread_02_21_ok : setSpread_02_21 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_02_20).1).2

private theorem setSpread_02_22_ok : setSpread_02_22 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_02_20).2).1

private theorem setSpread_02_23_ok : setSpread_02_23 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_02_20).2).2

private theorem joinSpread_02 : ((((setSpread_02_00 &&
    (setSpread_02_01 &&
    setSpread_02_02)) &&
    (setSpread_02_03 &&
    (setSpread_02_04 &&
    setSpread_02_05))) &&
    ((setSpread_02_06 &&
    (setSpread_02_07 &&
    setSpread_02_08)) &&
    (setSpread_02_09 &&
    (setSpread_02_10 &&
    setSpread_02_11)))) &&
    (((setSpread_02_12 &&
    (setSpread_02_13 &&
    setSpread_02_14)) &&
    (setSpread_02_15 &&
    (setSpread_02_16 &&
    setSpread_02_17))) &&
    ((setSpread_02_18 &&
    (setSpread_02_19 &&
    setSpread_02_20)) &&
    (setSpread_02_21 &&
    (setSpread_02_22 &&
    setSpread_02_23))))) = true := by
  simp only [setSpread_02_00_ok, setSpread_02_01_ok, setSpread_02_02_ok, setSpread_02_03_ok, setSpread_02_04_ok, setSpread_02_05_ok, setSpread_02_06_ok, setSpread_02_07_ok, setSpread_02_08_ok, setSpread_02_09_ok, setSpread_02_10_ok, setSpread_02_11_ok, setSpread_02_12_ok, setSpread_02_13_ok, setSpread_02_14_ok, setSpread_02_15_ok, setSpread_02_16_ok, setSpread_02_17_ok, setSpread_02_18_ok, setSpread_02_19_ok, setSpread_02_20_ok, setSpread_02_21_ok, setSpread_02_22_ok, setSpread_02_23_ok, Bool.and_true]

theorem verifiedSpread_02 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup02 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_02
  simp only [setSpread_02_00, setSpread_02_01, setSpread_02_02, setSpread_02_03, setSpread_02_04, setSpread_02_05, setSpread_02_06, setSpread_02_07, setSpread_02_08, setSpread_02_09, setSpread_02_10, setSpread_02_11, setSpread_02_12, setSpread_02_13, setSpread_02_14, setSpread_02_15, setSpread_02_16, setSpread_02_17, setSpread_02_18, setSpread_02_19, setSpread_02_20, setSpread_02_21, setSpread_02_22, setSpread_02_23, fast_centerRows16_eq, fast_deltaRows16_eq, Bool.and_eq_true] at h
  have table0 := valid_rows centerRows16 center16_well
  rw [center16_rows] at table0
  have table1 := valid_rows deltaRows16 delta16_well
  rw [delta16_rows] at table1
  simp only [spreadQuickCheck, spreadGroup02, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 37 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 38 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 38 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 37 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 38 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 39 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 39 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 39 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 40 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 40 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 41 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 41 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 40 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 40 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 40 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 41 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 42 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 42 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 43 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 43 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 41 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 42 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 42 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 41 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 42 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 43 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 43 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 43 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 44 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 44 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 45 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 45 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 44 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 44 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 44 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 45 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 46 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 46 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 47 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 47 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 45 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 46 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 46 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 45 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 46 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 47 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 47 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 47 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 48 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 48 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 49 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 49 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 48 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 48 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 48 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 49 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 50 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 50 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 51 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 51 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 49 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 50 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 50 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 49 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 50 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 51 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 51 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 51 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 52 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 52 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 53 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 53 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 52 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 52 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 52 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 53 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 54 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 54 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 55 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 55 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 53 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 54 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 54 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 53 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 54 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 55 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 55 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 55 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 56 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 56 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 57 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 57 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 56 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 56 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 56 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 57 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verifiedSpread_02
