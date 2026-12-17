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

private def setSpread_08_00 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 92 105 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 92 105 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 92 105 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 92 105 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_08_01 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 92 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 92 105 120 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 92 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249] 16 fast_centerRows16 fast_deltaRows16 92 112 120 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_08_02 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 92 112 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,250,251,252] 16 fast_centerRows16 fast_deltaRows16 92 112 26 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 92 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 92 112 113 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_08_03 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 92 105 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 3 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 3 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,252] 16 fast_centerRows16 fast_deltaRows16 93 3 120 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_08_00 : ((setSpread_08_00 && setSpread_08_01) && (setSpread_08_02 && setSpread_08_03)) = true := by decide +kernel

private theorem setSpread_08_00_ok : setSpread_08_00 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_08_00).1).1

private theorem setSpread_08_01_ok : setSpread_08_01 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_08_00).1).2

private theorem setSpread_08_02_ok : setSpread_08_02 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_08_00).2).1

private theorem setSpread_08_03_ok : setSpread_08_03 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_08_00).2).2

private def setSpread_08_04 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,252] 16 fast_centerRows16 fast_deltaRows16 93 3 27 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246] 16 fast_centerRows16 fast_deltaRows16 93 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,246,249] 16 fast_centerRows16 fast_deltaRows16 93 11 27 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_08_05 : Bool :=
  ((NextSparse.spreadOne [237,240,242,243,245,246,247,248,249,250,251,252,254] 16 fast_centerRows16 fast_deltaRows16 93 2 20 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,248,249,251,254] 16 fast_centerRows16 fast_deltaRows16 93 2 24 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [240,243,246,248,249,251,252,254] 16 fast_centerRows16 fast_deltaRows16 93 2 25 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,249,252] 16 fast_centerRows16 fast_deltaRows16 93 10 113 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_08_06 : Bool :=
  ((NextSparse.spreadOne [240,243,244,246,248,249,251,252] 16 fast_centerRows16 fast_deltaRows16 93 10 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,244,246,248,249,251] 16 fast_centerRows16 fast_deltaRows16 93 10 15 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [243,246,249,252,255] 16 fast_centerRows16 fast_deltaRows16 95 18 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [237,240,243,246,249,252,254,255] 16 fast_centerRows16 fast_deltaRows16 95 18 15 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_08_07 : Bool :=
  ((NextSparse.spreadOne [246] 16 fast_centerRows16 fast_deltaRows16 93 11 67 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246] 16 fast_centerRows16 fast_deltaRows16 93 11 86 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [243,246,249] 16 fast_centerRows16 fast_deltaRows16 93 19 67 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246] 16 fast_centerRows16 fast_deltaRows16 93 19 86 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_08_04 : ((setSpread_08_04 && setSpread_08_05) && (setSpread_08_06 && setSpread_08_07)) = true := by decide +kernel

private theorem setSpread_08_04_ok : setSpread_08_04 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_08_04).1).1

private theorem setSpread_08_05_ok : setSpread_08_05 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_08_04).1).2

private theorem setSpread_08_06_ok : setSpread_08_06 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_08_04).2).1

private theorem setSpread_08_07_ok : setSpread_08_07 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_08_04).2).2

private def setSpread_08_08 : Bool :=
  ((NextSparse.spreadOne [240,243,246,249,252] 16 fast_centerRows16 fast_deltaRows16 93 18 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,249,252] 16 fast_centerRows16 fast_deltaRows16 93 18 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [240,243,246,249,252] 16 fast_centerRows16 fast_deltaRows16 93 18 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,252] 16 fast_centerRows16 fast_deltaRows16 93 105 3 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_08_09 : Bool :=
  ((NextSparse.spreadOne [246] 16 fast_centerRows16 fast_deltaRows16 93 11 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249] 16 fast_centerRows16 fast_deltaRows16 93 11 120 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [243,246] 16 fast_centerRows16 fast_deltaRows16 93 26 29 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246] 16 fast_centerRows16 fast_deltaRows16 93 26 30 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_08_10 : Bool :=
  ((NextSparse.spreadOne [234,235,237,240,243,244,246,249,252,255] 16 fast_centerRows16 fast_deltaRows16 93 26 33 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,249] 16 fast_centerRows16 fast_deltaRows16 93 26 68 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [243,246] 16 fast_centerRows16 fast_deltaRows16 93 26 87 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246] 16 fast_centerRows16 fast_deltaRows16 93 26 89 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_08_11 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 92 68 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 92 87 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [240,243,246,249] 16 fast_centerRows16 fast_deltaRows16 93 26 90 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [235,237,240,243,244] 16 fast_centerRows16 fast_deltaRows16 93 86 49 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_08_08 : ((setSpread_08_08 && setSpread_08_09) && (setSpread_08_10 && setSpread_08_11)) = true := by decide +kernel

private theorem setSpread_08_08_ok : setSpread_08_08 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_08_08).1).1

private theorem setSpread_08_09_ok : setSpread_08_09 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_08_08).1).2

private theorem setSpread_08_10_ok : setSpread_08_10 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_08_08).2).1

private theorem setSpread_08_11_ok : setSpread_08_11 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_08_08).2).2

private def setSpread_08_12 : Bool :=
  ((NextSparse.spreadOne [240,243,246] 16 fast_centerRows16 fast_deltaRows16 93 27 34 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,249,252] 16 fast_centerRows16 fast_deltaRows16 93 27 49 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [228,231,234,235,237,240,243] 16 fast_centerRows16 fast_deltaRows16 93 69 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 87 34 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_08_13 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 68 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 28 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 68 34 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 68 69 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_08_14 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 71 34 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 74 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 88 34 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 88 69 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_08_15 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 73 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 73 72 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 73 85 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,244,246,249,252] 16 fast_centerRows16 fast_deltaRows16 93 19 27 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_08_12 : ((setSpread_08_12 && setSpread_08_13) && (setSpread_08_14 && setSpread_08_15)) = true := by decide +kernel

private theorem setSpread_08_12_ok : setSpread_08_12 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_08_12).1).1

private theorem setSpread_08_13_ok : setSpread_08_13 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_08_12).1).2

private theorem setSpread_08_14_ok : setSpread_08_14 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_08_12).2).1

private theorem setSpread_08_15_ok : setSpread_08_15 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_08_12).2).2

private def setSpread_08_16 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 70 34 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 70 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 85 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 87 69 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_08_17 : Bool :=
  ((NextSparse.spreadOne [246] 16 fast_centerRows16 fast_deltaRows16 93 105 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246] 16 fast_centerRows16 fast_deltaRows16 93 105 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246,252] 16 fast_centerRows16 fast_deltaRows16 93 105 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [252] 16 fast_centerRows16 fast_deltaRows16 93 105 33 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_08_18 : Bool :=
  ((NextSparse.spreadOne [246,252] 16 fast_centerRows16 fast_deltaRows16 93 105 34 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 105 50 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246,249,252] 16 fast_centerRows16 fast_deltaRows16 93 105 52 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252] 16 fast_centerRows16 fast_deltaRows16 93 105 54 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_08_19 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 105 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246] 16 fast_centerRows16 fast_deltaRows16 93 105 70 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246,252] 16 fast_centerRows16 fast_deltaRows16 93 105 71 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 105 87 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_08_16 : ((setSpread_08_16 && setSpread_08_17) && (setSpread_08_18 && setSpread_08_19)) = true := by decide +kernel

private theorem setSpread_08_16_ok : setSpread_08_16 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_08_16).1).1

private theorem setSpread_08_17_ok : setSpread_08_17 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_08_16).1).2

private theorem setSpread_08_18_ok : setSpread_08_18 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_08_16).2).1

private theorem setSpread_08_19_ok : setSpread_08_19 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_08_16).2).2

private def setSpread_08_20 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 105 89 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246] 16 fast_centerRows16 fast_deltaRows16 93 105 91 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246,252] 16 fast_centerRows16 fast_deltaRows16 93 105 93 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,252] 16 fast_centerRows16 fast_deltaRows16 93 105 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_08_21 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 105 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 105 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246,252] 16 fast_centerRows16 fast_deltaRows16 93 105 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252] 16 fast_centerRows16 fast_deltaRows16 94 3 128 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_08_22 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 107 55 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 107 94 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 108 55 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 108 94 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_08_23 : Bool :=
  ((NextSparse.spreadOne [246,249,252,254] 16 fast_centerRows16 fast_deltaRows16 93 109 57 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,254] 16 fast_centerRows16 fast_deltaRows16 93 109 94 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [255,258,261,264,267] 16 fast_centerRows16 fast_deltaRows16 101 0 93 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,255,258,259,261,264,267,268,270,273] 16 fast_centerRows16 fast_deltaRows16 101 0 94 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_08_20 : ((setSpread_08_20 && setSpread_08_21) && (setSpread_08_22 && setSpread_08_23)) = true := by decide +kernel

private theorem setSpread_08_20_ok : setSpread_08_20 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_08_20).1).1

private theorem setSpread_08_21_ok : setSpread_08_21 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_08_20).1).2

private theorem setSpread_08_22_ok : setSpread_08_22 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_08_20).2).1

private theorem setSpread_08_23_ok : setSpread_08_23 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_08_20).2).2

private theorem joinSpread_08 : ((((setSpread_08_00 &&
    (setSpread_08_01 &&
    setSpread_08_02)) &&
    (setSpread_08_03 &&
    (setSpread_08_04 &&
    setSpread_08_05))) &&
    ((setSpread_08_06 &&
    (setSpread_08_07 &&
    setSpread_08_08)) &&
    (setSpread_08_09 &&
    (setSpread_08_10 &&
    setSpread_08_11)))) &&
    (((setSpread_08_12 &&
    (setSpread_08_13 &&
    setSpread_08_14)) &&
    (setSpread_08_15 &&
    (setSpread_08_16 &&
    setSpread_08_17))) &&
    ((setSpread_08_18 &&
    (setSpread_08_19 &&
    setSpread_08_20)) &&
    (setSpread_08_21 &&
    (setSpread_08_22 &&
    setSpread_08_23))))) = true := by
  simp only [setSpread_08_00_ok, setSpread_08_01_ok, setSpread_08_02_ok, setSpread_08_03_ok, setSpread_08_04_ok, setSpread_08_05_ok, setSpread_08_06_ok, setSpread_08_07_ok, setSpread_08_08_ok, setSpread_08_09_ok, setSpread_08_10_ok, setSpread_08_11_ok, setSpread_08_12_ok, setSpread_08_13_ok, setSpread_08_14_ok, setSpread_08_15_ok, setSpread_08_16_ok, setSpread_08_17_ok, setSpread_08_18_ok, setSpread_08_19_ok, setSpread_08_20_ok, setSpread_08_21_ok, setSpread_08_22_ok, setSpread_08_23_ok, Bool.and_true]

theorem verifiedSpread_08 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup08 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_08
  simp only [setSpread_08_00, setSpread_08_01, setSpread_08_02, setSpread_08_03, setSpread_08_04, setSpread_08_05, setSpread_08_06, setSpread_08_07, setSpread_08_08, setSpread_08_09, setSpread_08_10, setSpread_08_11, setSpread_08_12, setSpread_08_13, setSpread_08_14, setSpread_08_15, setSpread_08_16, setSpread_08_17, setSpread_08_18, setSpread_08_19, setSpread_08_20, setSpread_08_21, setSpread_08_22, setSpread_08_23, fast_centerRows16_eq, fast_deltaRows16_eq, Bool.and_eq_true] at h
  have table0 := valid_rows centerRows16 center16_well
  rw [center16_rows] at table0
  have table1 := valid_rows deltaRows16 delta16_well
  rw [delta16_rows] at table1
  simp only [spreadQuickCheck, spreadGroup08, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 105 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 105 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 105 26 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 105 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 105 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 112 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextSparse.spread_imp [246,249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 112 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 112 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextSparse.spread_imp [243,246,249,250,251,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 112 26 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 112 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 105 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 3 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextSparse.spread_imp [243,246,249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 3 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 3 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextSparse.spread_imp [243,246,249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 3 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextSparse.spread_imp [246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 11 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextSparse.spread_imp [240,246,249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 11 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextSparse.spread_imp [237,240,242,243,245,246,247,248,249,250,251,252,254] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 2 20 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextSparse.spread_imp [240,243,246,248,249,251,254] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 2 24 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextSparse.spread_imp [240,243,246,248,249,251,252,254] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 2 25 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextSparse.spread_imp [240,243,246,249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 10 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextSparse.spread_imp [240,243,244,246,248,249,251,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 10 12 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextSparse.spread_imp [240,243,244,246,248,249,251] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 10 15 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextSparse.spread_imp [243,246,249,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 18 12 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.spread_imp [237,240,243,246,249,252,254,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 18 15 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextSparse.spread_imp [246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 11 67 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextSparse.spread_imp [246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 11 86 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextSparse.spread_imp [243,246,249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 19 67 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.spread_imp [246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 19 86 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.spread_imp [240,243,246,249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 18 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.spread_imp [240,243,246,249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 18 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.spread_imp [240,243,246,249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 18 120 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.spread_imp [246,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 105 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextSparse.spread_imp [246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 11 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.spread_imp [243,246,249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 11 120 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.spread_imp [243,246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 26 29 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.spread_imp [243,246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 26 30 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.spread_imp [234,235,237,240,243,244,246,249,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 26 33 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.spread_imp [240,243,246,249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 26 68 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.spread_imp [243,246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 26 87 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.spread_imp [243,246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 26 89 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 68 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 92 87 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.spread_imp [240,243,246,249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 26 90 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.spread_imp [235,237,240,243,244] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 86 49 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.spread_imp [240,243,246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 27 34 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.spread_imp [240,243,246,249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 27 49 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.spread_imp [228,231,234,235,237,240,243] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 69 49 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 87 34 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 68 49 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 28 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 68 34 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 68 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 71 34 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 74 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 88 34 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 88 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 73 70 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 73 72 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 73 85 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.spread_imp [240,243,244,246,249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 19 27 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 70 34 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 70 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 85 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 87 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.spread_imp [246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 105 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.spread_imp [246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 105 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.spread_imp [246,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 105 28 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.spread_imp [252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 105 33 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.spread_imp [246,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 105 34 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 105 50 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextSparse.spread_imp [246,249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 105 52 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.spread_imp [246,249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 105 54 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 105 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.spread_imp [246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 105 70 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.spread_imp [246,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 105 71 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 105 87 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 105 89 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.spread_imp [246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 105 91 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.spread_imp [246,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 105 93 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.spread_imp [246,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 105 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 105 121 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.spread_imp [246,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 105 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.spread_imp [246,249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 3 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 107 55 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 107 94 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 108 55 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 108 94 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.spread_imp [246,249,252,254] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 109 57 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.spread_imp [246,249,252,254] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 109 94 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.spread_imp [255,258,261,264,267] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 0 93 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.spread_imp [246,249,252,255,258,259,261,264,267,268,270,273] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 0 94 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verifiedSpread_08
