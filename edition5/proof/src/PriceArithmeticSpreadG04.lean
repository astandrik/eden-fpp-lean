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

private def setSpread_04_00 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 76 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 76 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 76 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 77 0 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_04_01 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 78 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 78 0 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 79 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 79 0 11 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_04_02 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 77 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 78 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 78 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 77 0 18 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_04_03 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 78 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 79 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 79 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 79 0 18 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_04_00 : ((setSpread_04_00 && setSpread_04_01) && (setSpread_04_02 && setSpread_04_03)) = true := by decide +kernel

private theorem setSpread_04_00_ok : setSpread_04_00 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_04_00).1).1

private theorem setSpread_04_01_ok : setSpread_04_01 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_04_00).1).2

private theorem setSpread_04_02_ok : setSpread_04_02 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_04_00).2).1

private theorem setSpread_04_03_ok : setSpread_04_03 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_04_00).2).2

private def setSpread_04_04 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 80 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 80 0 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 82 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 82 0 11 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_04_05 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 80 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 80 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 80 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 82 1 18 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_04_06 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 81 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 81 0 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 81 0 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 82 112 18 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_04_07 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 81 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 81 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 82 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 82 0 112 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_04_04 : ((setSpread_04_04 && setSpread_04_05) && (setSpread_04_06 && setSpread_04_07)) = true := by decide +kernel

private theorem setSpread_04_04_ok : setSpread_04_04 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_04_04).1).1

private theorem setSpread_04_05_ok : setSpread_04_05 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_04_04).1).2

private theorem setSpread_04_06_ok : setSpread_04_06 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_04_04).2).1

private theorem setSpread_04_07_ok : setSpread_04_07 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_04_04).2).2

private def setSpread_04_08 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 83 2 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 83 2 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 83 2 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [222] 16 fast_centerRows16 fast_deltaRows16 83 106 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_04_09 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 83 2 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 83 2 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [222,228] 16 fast_centerRows16 fast_deltaRows16 83 105 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 83 105 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_04_10 : Bool :=
  ((NextSparse.spreadOne [222] 16 fast_centerRows16 fast_deltaRows16 83 106 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [222] 16 fast_centerRows16 fast_deltaRows16 83 106 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 83 109 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 83 109 18 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_04_11 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 83 109 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [222] 16 fast_centerRows16 fast_deltaRows16 83 112 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 5 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 5 105 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_04_08 : ((setSpread_04_08 && setSpread_04_09) && (setSpread_04_10 && setSpread_04_11)) = true := by decide +kernel

private theorem setSpread_04_08_ok : setSpread_04_08 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_04_08).1).1

private theorem setSpread_04_09_ok : setSpread_04_09 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_04_08).1).2

private theorem setSpread_04_10_ok : setSpread_04_10 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_04_08).2).1

private theorem setSpread_04_11_ok : setSpread_04_11 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_04_08).2).2

private def setSpread_04_12 : Bool :=
  ((NextSparse.spreadOne [222] 16 fast_centerRows16 fast_deltaRows16 83 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [222] 16 fast_centerRows16 fast_deltaRows16 83 112 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [222] 16 fast_centerRows16 fast_deltaRows16 83 112 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [222,225] 16 fast_centerRows16 fast_deltaRows16 83 112 18 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_04_13 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 5 14 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 5 15 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 5 20 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 5 23 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_04_14 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 5 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 5 13 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 9 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 9 11 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_04_15 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 6 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 8 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 8 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 8 15 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_04_12 : ((setSpread_04_12 && setSpread_04_13) && (setSpread_04_14 && setSpread_04_15)) = true := by decide +kernel

private theorem setSpread_04_12_ok : setSpread_04_12 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_04_12).1).1

private theorem setSpread_04_13_ok : setSpread_04_13 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_04_12).1).2

private theorem setSpread_04_14_ok : setSpread_04_14 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_04_12).2).1

private theorem setSpread_04_15_ok : setSpread_04_15 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_04_12).2).2

private def setSpread_04_16 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 6 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 6 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 6 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 6 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_04_17 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 8 20 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 8 23 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 8 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 8 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_04_18 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 5 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 5 120 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 8 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 8 120 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_04_19 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 9 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 9 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 9 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 11 18 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_04_16 : ((setSpread_04_16 && setSpread_04_17) && (setSpread_04_18 && setSpread_04_19)) = true := by decide +kernel

private theorem setSpread_04_16_ok : setSpread_04_16 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_04_16).1).1

private theorem setSpread_04_17_ok : setSpread_04_17 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_04_16).1).2

private theorem setSpread_04_18_ok : setSpread_04_18 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_04_16).2).1

private theorem setSpread_04_19_ok : setSpread_04_19 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_04_16).2).2

private def setSpread_04_20 : Bool :=
  ((NextSparse.spreadOne [222,228] 16 fast_centerRows16 fast_deltaRows16 84 10 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [219,222,228] 16 fast_centerRows16 fast_deltaRows16 84 10 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [222] 16 fast_centerRows16 fast_deltaRows16 84 10 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [222,228] 16 fast_centerRows16 fast_deltaRows16 84 10 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_04_21 : Bool :=
  ((NextSparse.spreadOne [225] 16 fast_centerRows16 fast_deltaRows16 84 18 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 105 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 105 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_04_22 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 105 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 112 11 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_04_23 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 113 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 113 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 120 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 84 120 112 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_04_20 : ((setSpread_04_20 && setSpread_04_21) && (setSpread_04_22 && setSpread_04_23)) = true := by decide +kernel

private theorem setSpread_04_20_ok : setSpread_04_20 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_04_20).1).1

private theorem setSpread_04_21_ok : setSpread_04_21 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_04_20).1).2

private theorem setSpread_04_22_ok : setSpread_04_22 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_04_20).2).1

private theorem setSpread_04_23_ok : setSpread_04_23 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_04_20).2).2

private theorem joinSpread_04 : ((((setSpread_04_00 &&
    (setSpread_04_01 &&
    setSpread_04_02)) &&
    (setSpread_04_03 &&
    (setSpread_04_04 &&
    setSpread_04_05))) &&
    ((setSpread_04_06 &&
    (setSpread_04_07 &&
    setSpread_04_08)) &&
    (setSpread_04_09 &&
    (setSpread_04_10 &&
    setSpread_04_11)))) &&
    (((setSpread_04_12 &&
    (setSpread_04_13 &&
    setSpread_04_14)) &&
    (setSpread_04_15 &&
    (setSpread_04_16 &&
    setSpread_04_17))) &&
    ((setSpread_04_18 &&
    (setSpread_04_19 &&
    setSpread_04_20)) &&
    (setSpread_04_21 &&
    (setSpread_04_22 &&
    setSpread_04_23))))) = true := by
  simp only [setSpread_04_00_ok, setSpread_04_01_ok, setSpread_04_02_ok, setSpread_04_03_ok, setSpread_04_04_ok, setSpread_04_05_ok, setSpread_04_06_ok, setSpread_04_07_ok, setSpread_04_08_ok, setSpread_04_09_ok, setSpread_04_10_ok, setSpread_04_11_ok, setSpread_04_12_ok, setSpread_04_13_ok, setSpread_04_14_ok, setSpread_04_15_ok, setSpread_04_16_ok, setSpread_04_17_ok, setSpread_04_18_ok, setSpread_04_19_ok, setSpread_04_20_ok, setSpread_04_21_ok, setSpread_04_22_ok, setSpread_04_23_ok, Bool.and_true]

theorem verifiedSpread_04 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup04 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_04
  simp only [setSpread_04_00, setSpread_04_01, setSpread_04_02, setSpread_04_03, setSpread_04_04, setSpread_04_05, setSpread_04_06, setSpread_04_07, setSpread_04_08, setSpread_04_09, setSpread_04_10, setSpread_04_11, setSpread_04_12, setSpread_04_13, setSpread_04_14, setSpread_04_15, setSpread_04_16, setSpread_04_17, setSpread_04_18, setSpread_04_19, setSpread_04_20, setSpread_04_21, setSpread_04_22, setSpread_04_23, fast_centerRows16_eq, fast_deltaRows16_eq, Bool.and_eq_true] at h
  have table0 := valid_rows centerRows16 center16_well
  rw [center16_rows] at table0
  have table1 := valid_rows deltaRows16 delta16_well
  rw [delta16_rows] at table1
  simp only [spreadQuickCheck, spreadGroup04, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 76 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 76 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 76 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 77 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 78 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 78 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 79 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 79 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 77 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 78 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 78 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 77 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 78 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 79 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 79 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 79 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 80 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 80 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 82 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 82 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 80 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 80 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 80 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 82 1 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 81 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 81 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 81 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 82 112 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 81 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 81 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 82 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 82 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 83 2 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 83 2 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 83 2 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.spread_imp [222] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 83 106 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 83 2 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 83 2 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.spread_imp [222,228] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 83 105 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 83 105 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.spread_imp [222] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 83 106 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.spread_imp [222] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 83 106 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 83 109 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 83 109 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 83 109 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextSparse.spread_imp [222] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 83 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 5 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 5 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.spread_imp [222] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 83 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.spread_imp [222] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 83 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.spread_imp [222] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 83 112 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.spread_imp [222,225] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 83 112 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 5 14 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 5 15 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 5 20 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 5 23 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 5 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 5 13 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 9 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 9 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 6 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 8 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 8 12 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 8 15 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 6 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 6 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 6 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 6 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 8 20 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 8 23 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 8 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 8 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 5 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 5 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 8 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 8 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 9 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 9 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 9 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 11 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextSparse.spread_imp [222,228] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 10 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.spread_imp [219,222,228] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 10 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.spread_imp [222] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 10 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.spread_imp [222,228] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 10 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.spread_imp [225] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 18 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 105 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 105 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 112 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 113 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 113 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 120 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 84 120 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verifiedSpread_04
