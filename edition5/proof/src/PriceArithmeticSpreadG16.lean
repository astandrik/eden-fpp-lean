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

private def setSpread_16_00 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 112 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 112 0 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 113 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 113 0 11 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_16_01 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 113 3 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 112 105 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 113 105 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 113 112 18 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_16_02 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 112 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [303,306,309] 16 fast_centerRows16 fast_deltaRows16 112 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 113 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [306,309,312] 16 fast_centerRows16 fast_deltaRows16 113 0 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_16_03 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 120 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 112 112 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 114 112 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 117 0 3 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_16_00 : ((setSpread_16_00 && setSpread_16_01) && (setSpread_16_02 && setSpread_16_03)) = true := by decide +kernel

private theorem setSpread_16_00_ok : setSpread_16_00 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_16_00).1).1

private theorem setSpread_16_01_ok : setSpread_16_01 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_16_00).1).2

private theorem setSpread_16_02_ok : setSpread_16_02 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_16_00).2).1

private theorem setSpread_16_03_ok : setSpread_16_03 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_16_00).2).2

private def setSpread_16_04 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 114 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 114 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 115 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 115 0 11 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_16_05 : Bool :=
  ((NextSparse.spreadOne [306,309] 16 fast_centerRows16 fast_deltaRows16 114 2 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [312] 16 fast_centerRows16 fast_deltaRows16 115 2 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [315] 16 fast_centerRows16 fast_deltaRows16 116 2 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 117 2 18 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_16_06 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 114 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [309,312,315] 16 fast_centerRows16 fast_deltaRows16 114 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [312,315,318] 16 fast_centerRows16 fast_deltaRows16 115 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 115 0 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_16_07 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 116 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 116 0 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 116 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [315,318,321] 16 fast_centerRows16 fast_deltaRows16 116 0 112 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_16_04 : ((setSpread_16_04 && setSpread_16_05) && (setSpread_16_06 && setSpread_16_07)) = true := by decide +kernel

private theorem setSpread_16_04_ok : setSpread_16_04 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_16_04).1).1

private theorem setSpread_16_05_ok : setSpread_16_05 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_16_04).1).2

private theorem setSpread_16_06_ok : setSpread_16_06 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_16_04).2).1

private theorem setSpread_16_07_ok : setSpread_16_07 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_16_04).2).2

private def setSpread_16_08 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 114 105 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 116 105 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 118 2 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 118 105 18 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_16_09 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 115 105 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 115 112 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 116 112 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 117 0 11 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_16_10 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 112 2 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 112 2 26 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 111 10 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 113 10 18 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_16_11 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 117 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [318,321,324] 16 fast_centerRows16 fast_deltaRows16 117 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 118 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [321,324,327] 16 fast_centerRows16 fast_deltaRows16 118 0 112 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_16_08 : ((setSpread_16_08 && setSpread_16_09) && (setSpread_16_10 && setSpread_16_11)) = true := by decide +kernel

private theorem setSpread_16_08_ok : setSpread_16_08 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_16_08).1).1

private theorem setSpread_16_09_ok : setSpread_16_09 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_16_08).1).2

private theorem setSpread_16_10_ok : setSpread_16_10 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_16_08).2).1

private theorem setSpread_16_11_ok : setSpread_16_11 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_16_08).2).2

private def setSpread_16_12 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 118 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 118 0 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 119 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 119 0 11 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_16_13 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 119 0 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 120 0 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [324,327,330] 16 fast_centerRows16 fast_deltaRows16 119 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [327,330,333] 16 fast_centerRows16 fast_deltaRows16 120 0 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_16_14 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 121 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 121 0 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 120 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 124 0 19 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_16_15 : Bool :=
  ((NextSparse.spreadOne [330,333] 16 fast_centerRows16 fast_deltaRows16 120 0 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 120 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [321,324,327,330] 16 fast_centerRows16 fast_deltaRows16 119 0 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 119 0 105 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_16_12 : ((setSpread_16_12 && setSpread_16_13) && (setSpread_16_14 && setSpread_16_15)) = true := by decide +kernel

private theorem setSpread_16_12_ok : setSpread_16_12 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_16_12).1).1

private theorem setSpread_16_13_ok : setSpread_16_13 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_16_12).1).2

private theorem setSpread_16_14_ok : setSpread_16_14 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_16_12).2).1

private theorem setSpread_16_15_ok : setSpread_16_15 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_16_12).2).2

private def setSpread_16_16 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 121 0 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [330,333,336] 16 fast_centerRows16 fast_deltaRows16 121 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 122 0 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [333,336,339] 16 fast_centerRows16 fast_deltaRows16 122 0 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_16_17 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 122 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 122 0 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 123 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 123 0 11 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_16_18 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 121 0 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 122 0 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 122 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 121 0 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_16_19 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 123 0 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 123 0 26 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [336,339,342] 16 fast_centerRows16 fast_deltaRows16 123 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [339,342,345] 16 fast_centerRows16 fast_deltaRows16 124 0 112 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_16_16 : ((setSpread_16_16 && setSpread_16_17) && (setSpread_16_18 && setSpread_16_19)) = true := by decide +kernel

private theorem setSpread_16_16_ok : setSpread_16_16 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_16_16).1).1

private theorem setSpread_16_17_ok : setSpread_16_17 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_16_16).1).2

private theorem setSpread_16_18_ok : setSpread_16_18 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_16_16).2).1

private theorem setSpread_16_19_ok : setSpread_16_19 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_16_16).2).2

private def setSpread_16_20 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 124 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 124 0 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 124 0 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 124 0 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_16_21 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 123 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 125 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 125 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 125 112 18 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_16_22 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 125 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [342,345,348] 16 fast_centerRows16 fast_deltaRows16 125 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 126 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [345,348,351] 16 fast_centerRows16 fast_deltaRows16 126 0 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_16_23 : Bool :=
  ((NextSparse.spreadOne [345,348] 16 fast_centerRows16 fast_deltaRows16 126 1 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [336,339,342,345,348,351] 16 fast_centerRows16 fast_deltaRows16 125 1 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 126 112 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 127 1 18 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_16_20 : ((setSpread_16_20 && setSpread_16_21) && (setSpread_16_22 && setSpread_16_23)) = true := by decide +kernel

private theorem setSpread_16_20_ok : setSpread_16_20 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_16_20).1).1

private theorem setSpread_16_21_ok : setSpread_16_21 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_16_20).1).2

private theorem setSpread_16_22_ok : setSpread_16_22 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_16_20).2).1

private theorem setSpread_16_23_ok : setSpread_16_23 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_16_20).2).2

private theorem joinSpread_16 : ((((setSpread_16_00 &&
    (setSpread_16_01 &&
    setSpread_16_02)) &&
    (setSpread_16_03 &&
    (setSpread_16_04 &&
    setSpread_16_05))) &&
    ((setSpread_16_06 &&
    (setSpread_16_07 &&
    setSpread_16_08)) &&
    (setSpread_16_09 &&
    (setSpread_16_10 &&
    setSpread_16_11)))) &&
    (((setSpread_16_12 &&
    (setSpread_16_13 &&
    setSpread_16_14)) &&
    (setSpread_16_15 &&
    (setSpread_16_16 &&
    setSpread_16_17))) &&
    ((setSpread_16_18 &&
    (setSpread_16_19 &&
    setSpread_16_20)) &&
    (setSpread_16_21 &&
    (setSpread_16_22 &&
    setSpread_16_23))))) = true := by
  simp only [setSpread_16_00_ok, setSpread_16_01_ok, setSpread_16_02_ok, setSpread_16_03_ok, setSpread_16_04_ok, setSpread_16_05_ok, setSpread_16_06_ok, setSpread_16_07_ok, setSpread_16_08_ok, setSpread_16_09_ok, setSpread_16_10_ok, setSpread_16_11_ok, setSpread_16_12_ok, setSpread_16_13_ok, setSpread_16_14_ok, setSpread_16_15_ok, setSpread_16_16_ok, setSpread_16_17_ok, setSpread_16_18_ok, setSpread_16_19_ok, setSpread_16_20_ok, setSpread_16_21_ok, setSpread_16_22_ok, setSpread_16_23_ok, Bool.and_true]

theorem verifiedSpread_16 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup16 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_16
  simp only [setSpread_16_00, setSpread_16_01, setSpread_16_02, setSpread_16_03, setSpread_16_04, setSpread_16_05, setSpread_16_06, setSpread_16_07, setSpread_16_08, setSpread_16_09, setSpread_16_10, setSpread_16_11, setSpread_16_12, setSpread_16_13, setSpread_16_14, setSpread_16_15, setSpread_16_16, setSpread_16_17, setSpread_16_18, setSpread_16_19, setSpread_16_20, setSpread_16_21, setSpread_16_22, setSpread_16_23, fast_centerRows16_eq, fast_deltaRows16_eq, Bool.and_eq_true] at h
  have table0 := valid_rows centerRows16 center16_well
  rw [center16_rows] at table0
  have table1 := valid_rows deltaRows16 delta16_well
  rw [delta16_rows] at table1
  simp only [spreadQuickCheck, spreadGroup16, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 112 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 112 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 113 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 113 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 113 3 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 112 105 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 113 105 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 113 112 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 112 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextSparse.spread_imp [303,306,309] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 112 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 113 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextSparse.spread_imp [306,309,312] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 113 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 120 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 112 112 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 114 112 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 117 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 114 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 114 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 115 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 115 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextSparse.spread_imp [306,309] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 114 2 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextSparse.spread_imp [312] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 115 2 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextSparse.spread_imp [315] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 116 2 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 117 2 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 114 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextSparse.spread_imp [309,312,315] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 114 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextSparse.spread_imp [312,315,318] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 115 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 115 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 116 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 116 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 116 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.spread_imp [315,318,321] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 116 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 114 105 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 116 105 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 118 2 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 118 105 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 115 105 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 115 112 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 116 112 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 117 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 112 2 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 112 2 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 111 10 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 113 10 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 117 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextSparse.spread_imp [318,321,324] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 117 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 118 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.spread_imp [321,324,327] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 118 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 118 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 118 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 119 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 119 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 119 0 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 120 0 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.spread_imp [324,327,330] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 119 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.spread_imp [327,330,333] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 120 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 121 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 121 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 120 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 124 0 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.spread_imp [330,333] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 120 0 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 120 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.spread_imp [321,324,327,330] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 119 0 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 119 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 121 0 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.spread_imp [330,333,336] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 121 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 122 0 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.spread_imp [333,336,339] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 122 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 122 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 122 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 123 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 123 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 121 0 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 122 0 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 122 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 121 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 123 0 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 123 0 26 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.spread_imp [336,339,342] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 123 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.spread_imp [339,342,345] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 124 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 124 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 124 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 124 0 26 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 124 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 123 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 125 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 125 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 125 112 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 125 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextSparse.spread_imp [342,345,348] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 125 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 126 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.spread_imp [345,348,351] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 126 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.spread_imp [345,348] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 126 1 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.spread_imp [336,339,342,345,348,351] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 125 1 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 126 112 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 127 1 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verifiedSpread_16
