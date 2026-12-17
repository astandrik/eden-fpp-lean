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

private def setSpread_10_00 : Bool :=
  ((NextSparse.spreadOne [249] 16 fast_centerRows16 fast_deltaRows16 94 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249] 16 fast_centerRows16 fast_deltaRows16 94 105 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [249] 16 fast_centerRows16 fast_deltaRows16 94 105 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249] 16 fast_centerRows16 fast_deltaRows16 94 113 3 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_10_01 : Bool :=
  ((NextSparse.spreadOne [249,255] 16 fast_centerRows16 fast_deltaRows16 94 105 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249] 16 fast_centerRows16 fast_deltaRows16 94 105 68 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [249,252,253,254,255,256,257,258] 16 fast_centerRows16 fast_deltaRows16 94 105 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 105 87 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_10_02 : Bool :=
  ((NextSparse.spreadOne [249] 16 fast_centerRows16 fast_deltaRows16 94 105 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252,255] 16 fast_centerRows16 fast_deltaRows16 94 105 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 105 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 105 29 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_10_03 : Bool :=
  ((NextSparse.spreadOne [252,255] 16 fast_centerRows16 fast_deltaRows16 94 112 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [252] 16 fast_centerRows16 fast_deltaRows16 94 112 12 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [249,252,253,255,256,257] 16 fast_centerRows16 fast_deltaRows16 94 112 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252,255] 16 fast_centerRows16 fast_deltaRows16 94 112 29 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_10_00 : ((setSpread_10_00 && setSpread_10_01) && (setSpread_10_02 && setSpread_10_03)) = true := by decide +kernel

private theorem setSpread_10_00_ok : setSpread_10_00 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_10_00).1).1

private theorem setSpread_10_01_ok : setSpread_10_01 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_10_00).1).2

private theorem setSpread_10_02_ok : setSpread_10_02 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_10_00).2).1

private theorem setSpread_10_03_ok : setSpread_10_03 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_10_00).2).2

private def setSpread_10_04 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 112 30 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252,253,255,256] 16 fast_centerRows16 fast_deltaRows16 94 112 68 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [249,252,253,255,257] 16 fast_centerRows16 fast_deltaRows16 94 112 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [252] 16 fast_centerRows16 fast_deltaRows16 94 112 87 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_10_05 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 105 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249] 16 fast_centerRows16 fast_deltaRows16 94 105 128 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [249,252,255] 16 fast_centerRows16 fast_deltaRows16 94 112 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252,253,255,256] 16 fast_centerRows16 fast_deltaRows16 94 112 128 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_10_06 : Bool :=
  ((NextSparse.spreadOne [249] 16 fast_centerRows16 fast_deltaRows16 94 113 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249] 16 fast_centerRows16 fast_deltaRows16 94 113 88 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [249] 16 fast_centerRows16 fast_deltaRows16 94 121 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249] 16 fast_centerRows16 fast_deltaRows16 94 121 88 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_10_07 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 113 71 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,255] 16 fast_centerRows16 fast_deltaRows16 94 113 49 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [249] 16 fast_centerRows16 fast_deltaRows16 94 122 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252] 16 fast_centerRows16 fast_deltaRows16 94 125 49 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_10_04 : ((setSpread_10_04 && setSpread_10_05) && (setSpread_10_06 && setSpread_10_07)) = true := by decide +kernel

private theorem setSpread_10_04_ok : setSpread_10_04 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_10_04).1).1

private theorem setSpread_10_05_ok : setSpread_10_05 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_10_04).1).2

private theorem setSpread_10_06_ok : setSpread_10_06 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_10_04).2).1

private theorem setSpread_10_07_ok : setSpread_10_07 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_10_04).2).2

private def setSpread_10_08 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 70 34 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 70 49 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 70 90 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 72 90 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_10_09 : Bool :=
  ((NextSparse.spreadOne [249,252,253,254,255,256] 16 fast_centerRows16 fast_deltaRows16 94 113 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,249,251,252,254,255] 16 fast_centerRows16 fast_deltaRows16 95 2 30 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [243,246,249,251,252,254,255,256] 16 fast_centerRows16 fast_deltaRows16 95 2 87 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [237,240,243,246,249,251,252,253,254,255,256,257,258] 16 fast_centerRows16 fast_deltaRows16 95 2 121 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_10_10 : Bool :=
  ((NextSparse.spreadOne [249] 16 fast_centerRows16 fast_deltaRows16 94 129 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 129 53 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [249,252,253,254,255,256,257,258] 16 fast_centerRows16 fast_deltaRows16 94 136 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 136 53 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_10_11 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 129 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 136 88 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [249,255] 16 fast_centerRows16 fast_deltaRows16 95 3 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252,255] 16 fast_centerRows16 fast_deltaRows16 95 3 105 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_10_08 : ((setSpread_10_08 && setSpread_10_09) && (setSpread_10_10 && setSpread_10_11)) = true := by decide +kernel

private theorem setSpread_10_08_ok : setSpread_10_08 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_10_08).1).1

private theorem setSpread_10_09_ok : setSpread_10_09 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_10_08).1).2

private theorem setSpread_10_10_ok : setSpread_10_10 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_10_08).2).1

private theorem setSpread_10_11_ok : setSpread_10_11 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_10_08).2).2

private def setSpread_10_12 : Bool :=
  ((NextSparse.spreadOne [249,252,255] 16 fast_centerRows16 fast_deltaRows16 95 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252,255,256,257,258] 16 fast_centerRows16 fast_deltaRows16 95 3 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [249] 16 fast_centerRows16 fast_deltaRows16 95 3 29 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249] 16 fast_centerRows16 fast_deltaRows16 95 3 113 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_10_13 : Bool :=
  ((NextSparse.spreadOne [249,255] 16 fast_centerRows16 fast_deltaRows16 95 3 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,255] 16 fast_centerRows16 fast_deltaRows16 95 3 49 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [249,255] 16 fast_centerRows16 fast_deltaRows16 95 3 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252,255,256,257,258] 16 fast_centerRows16 fast_deltaRows16 95 3 69 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_10_14 : Bool :=
  ((NextSparse.spreadOne [252] 16 fast_centerRows16 fast_deltaRows16 95 19 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252] 16 fast_centerRows16 fast_deltaRows16 95 19 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 128 50 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [252,255] 16 fast_centerRows16 fast_deltaRows16 94 128 52 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_10_15 : Bool :=
  ((NextSparse.spreadOne [240,243,246,249,251,252,254,255] 16 fast_centerRows16 fast_deltaRows16 95 10 20 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,252,255] 16 fast_centerRows16 fast_deltaRows16 95 10 23 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [240,243,246,249,251,252,253,254,255,257] 16 fast_centerRows16 fast_deltaRows16 95 10 29 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [237,240,243,246,249,250,251,252,253,254,255,256,257,258] 16 fast_centerRows16 fast_deltaRows16 95 10 68 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_10_12 : ((setSpread_10_12 && setSpread_10_13) && (setSpread_10_14 && setSpread_10_15)) = true := by decide +kernel

private theorem setSpread_10_12_ok : setSpread_10_12 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_10_12).1).1

private theorem setSpread_10_13_ok : setSpread_10_13 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_10_12).1).2

private theorem setSpread_10_14_ok : setSpread_10_14 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_10_12).2).1

private theorem setSpread_10_15_ok : setSpread_10_15 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_10_12).2).2

private def setSpread_10_16 : Bool :=
  ((NextSparse.spreadOne [237,240,243,246,249,251,252,253,254,255] 16 fast_centerRows16 fast_deltaRows16 95 10 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,249,251,252,253,254,255] 16 fast_centerRows16 fast_deltaRows16 95 10 129 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [237,240,243,246,249,251,252,253,254,255] 16 fast_centerRows16 fast_deltaRows16 95 10 136 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,255] 16 fast_centerRows16 fast_deltaRows16 95 11 3 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_10_17 : Bool :=
  ((NextSparse.spreadOne [246,249,252,255] 16 fast_centerRows16 fast_deltaRows16 95 11 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [252,255] 16 fast_centerRows16 fast_deltaRows16 95 11 32 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 3 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249] 16 fast_centerRows16 fast_deltaRows16 93 3 66 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_10_18 : Bool :=
  ((NextSparse.spreadOne [249,252,255] 16 fast_centerRows16 fast_deltaRows16 95 3 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252] 16 fast_centerRows16 fast_deltaRows16 95 3 128 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [240,243,246,249,251,252] 16 fast_centerRows16 fast_deltaRows16 94 18 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [237,240,243,246,249,251,252,255] 16 fast_centerRows16 fast_deltaRows16 94 18 128 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_10_19 : Bool :=
  ((NextSparse.spreadOne [252,255] 16 fast_centerRows16 fast_deltaRows16 95 11 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252,255] 16 fast_centerRows16 fast_deltaRows16 95 11 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [249,252] 16 fast_centerRows16 fast_deltaRows16 95 19 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249] 16 fast_centerRows16 fast_deltaRows16 95 19 69 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_10_16 : ((setSpread_10_16 && setSpread_10_17) && (setSpread_10_18 && setSpread_10_19)) = true := by decide +kernel

private theorem setSpread_10_16_ok : setSpread_10_16 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_10_16).1).1

private theorem setSpread_10_17_ok : setSpread_10_17 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_10_16).1).2

private theorem setSpread_10_18_ok : setSpread_10_18 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_10_16).2).1

private theorem setSpread_10_19_ok : setSpread_10_19 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_10_16).2).2

private def setSpread_10_20 : Bool :=
  ((NextSparse.spreadOne [252,255] 16 fast_centerRows16 fast_deltaRows16 95 11 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,255] 16 fast_centerRows16 fast_deltaRows16 95 11 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [255,258] 16 fast_centerRows16 fast_deltaRows16 97 19 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [252,255,258] 16 fast_centerRows16 fast_deltaRows16 97 19 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_10_21 : Bool :=
  ((NextSparse.spreadOne [240,243,246,249,251,252] 16 fast_centerRows16 fast_deltaRows16 95 27 34 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,246,249,251,252] 16 fast_centerRows16 fast_deltaRows16 95 27 52 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [237,240,243,246,249,251,252,255,258] 16 fast_centerRows16 fast_deltaRows16 95 66 34 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,249,251,252] 16 fast_centerRows16 fast_deltaRows16 95 66 52 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_10_22 : Bool :=
  ((NextSparse.spreadOne [249,252] 16 fast_centerRows16 fast_deltaRows16 94 120 109 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 95 68 88 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 95 68 107 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 95 68 109 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_10_23 : Bool :=
  ((NextSparse.spreadOne [246,252] 16 fast_centerRows16 fast_deltaRows16 95 28 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252] 16 fast_centerRows16 fast_deltaRows16 95 28 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [240,243,246,249,252,255,258] 16 fast_centerRows16 fast_deltaRows16 95 31 90 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [234,237,240,243,246,249,252,255,258] 16 fast_centerRows16 fast_deltaRows16 95 31 105 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_10_20 : ((setSpread_10_20 && setSpread_10_21) && (setSpread_10_22 && setSpread_10_23)) = true := by decide +kernel

private theorem setSpread_10_20_ok : setSpread_10_20 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_10_20).1).1

private theorem setSpread_10_21_ok : setSpread_10_21 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_10_20).1).2

private theorem setSpread_10_22_ok : setSpread_10_22 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_10_20).2).1

private theorem setSpread_10_23_ok : setSpread_10_23 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_10_20).2).2

private theorem joinSpread_10 : ((((setSpread_10_00 &&
    (setSpread_10_01 &&
    setSpread_10_02)) &&
    (setSpread_10_03 &&
    (setSpread_10_04 &&
    setSpread_10_05))) &&
    ((setSpread_10_06 &&
    (setSpread_10_07 &&
    setSpread_10_08)) &&
    (setSpread_10_09 &&
    (setSpread_10_10 &&
    setSpread_10_11)))) &&
    (((setSpread_10_12 &&
    (setSpread_10_13 &&
    setSpread_10_14)) &&
    (setSpread_10_15 &&
    (setSpread_10_16 &&
    setSpread_10_17))) &&
    ((setSpread_10_18 &&
    (setSpread_10_19 &&
    setSpread_10_20)) &&
    (setSpread_10_21 &&
    (setSpread_10_22 &&
    setSpread_10_23))))) = true := by
  simp only [setSpread_10_00_ok, setSpread_10_01_ok, setSpread_10_02_ok, setSpread_10_03_ok, setSpread_10_04_ok, setSpread_10_05_ok, setSpread_10_06_ok, setSpread_10_07_ok, setSpread_10_08_ok, setSpread_10_09_ok, setSpread_10_10_ok, setSpread_10_11_ok, setSpread_10_12_ok, setSpread_10_13_ok, setSpread_10_14_ok, setSpread_10_15_ok, setSpread_10_16_ok, setSpread_10_17_ok, setSpread_10_18_ok, setSpread_10_19_ok, setSpread_10_20_ok, setSpread_10_21_ok, setSpread_10_22_ok, setSpread_10_23_ok, Bool.and_true]

theorem verifiedSpread_10 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup10 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_10
  simp only [setSpread_10_00, setSpread_10_01, setSpread_10_02, setSpread_10_03, setSpread_10_04, setSpread_10_05, setSpread_10_06, setSpread_10_07, setSpread_10_08, setSpread_10_09, setSpread_10_10, setSpread_10_11, setSpread_10_12, setSpread_10_13, setSpread_10_14, setSpread_10_15, setSpread_10_16, setSpread_10_17, setSpread_10_18, setSpread_10_19, setSpread_10_20, setSpread_10_21, setSpread_10_22, setSpread_10_23, fast_centerRows16_eq, fast_deltaRows16_eq, Bool.and_eq_true] at h
  have table0 := valid_rows centerRows16 center16_well
  rw [center16_rows] at table0
  have table1 := valid_rows deltaRows16 delta16_well
  rw [delta16_rows] at table1
  simp only [spreadQuickCheck, spreadGroup10, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.spread_imp [249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 105 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextSparse.spread_imp [249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 105 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextSparse.spread_imp [249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 105 32 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.spread_imp [249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 113 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextSparse.spread_imp [249,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 105 49 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.spread_imp [249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 105 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextSparse.spread_imp [249,252,253,254,255,256,257,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 105 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 105 87 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextSparse.spread_imp [249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 105 88 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextSparse.spread_imp [249,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 105 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 105 29 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextSparse.spread_imp [252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 112 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextSparse.spread_imp [252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 112 12 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextSparse.spread_imp [249,252,253,255,256,257] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 112 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextSparse.spread_imp [249,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 112 29 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 112 30 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextSparse.spread_imp [249,252,253,255,256] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 112 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextSparse.spread_imp [249,252,253,255,257] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 112 70 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextSparse.spread_imp [252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 112 87 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 105 121 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextSparse.spread_imp [249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 105 128 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextSparse.spread_imp [249,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 112 121 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextSparse.spread_imp [249,252,253,255,256] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 112 128 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextSparse.spread_imp [249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 113 32 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextSparse.spread_imp [249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 113 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextSparse.spread_imp [249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 121 32 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.spread_imp [249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 121 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 113 71 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextSparse.spread_imp [249,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 113 49 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextSparse.spread_imp [249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 122 49 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.spread_imp [249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 125 49 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 70 34 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 70 49 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 70 90 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 72 90 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextSparse.spread_imp [249,252,253,254,255,256] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 113 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.spread_imp [240,243,246,249,251,252,254,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 2 30 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.spread_imp [243,246,249,251,252,254,255,256] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 2 87 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.spread_imp [237,240,243,246,249,251,252,253,254,255,256,257,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 2 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.spread_imp [249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 129 32 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 129 53 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.spread_imp [249,252,253,254,255,256,257,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 136 32 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 136 53 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 129 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 136 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.spread_imp [249,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 3 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.spread_imp [249,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.spread_imp [249,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.spread_imp [249,252,255,256,257,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 3 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.spread_imp [249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 3 29 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.spread_imp [249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 3 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.spread_imp [249,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 3 32 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.spread_imp [249,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 3 49 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.spread_imp [249,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 3 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.spread_imp [249,252,255,256,257,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 3 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextSparse.spread_imp [252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 19 88 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextSparse.spread_imp [249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 19 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 128 50 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextSparse.spread_imp [252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 128 52 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.spread_imp [240,243,246,249,251,252,254,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 10 20 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.spread_imp [243,246,249,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 10 23 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.spread_imp [240,243,246,249,251,252,253,254,255,257] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 10 29 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.spread_imp [237,240,243,246,249,250,251,252,253,254,255,256,257,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 10 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.spread_imp [237,240,243,246,249,251,252,253,254,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 10 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.spread_imp [240,243,246,249,251,252,253,254,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 10 129 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.spread_imp [237,240,243,246,249,251,252,253,254,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 10 136 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.spread_imp [246,249,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.spread_imp [246,249,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 11 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.spread_imp [252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 11 32 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 3 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.spread_imp [249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 3 66 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.spread_imp [249,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 3 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.spread_imp [249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 3 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextSparse.spread_imp [240,243,246,249,251,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 18 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.spread_imp [237,240,243,246,249,251,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 18 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.spread_imp [252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 11 49 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.spread_imp [249,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 11 69 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.spread_imp [249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 19 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.spread_imp [249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 19 69 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextSparse.spread_imp [252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 11 88 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.spread_imp [246,249,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.spread_imp [255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 19 88 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.spread_imp [252,255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 19 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.spread_imp [240,243,246,249,251,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 27 34 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextSparse.spread_imp [240,246,249,251,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 27 52 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.spread_imp [237,240,243,246,249,251,252,255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 66 34 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.spread_imp [240,243,246,249,251,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 66 52 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextSparse.spread_imp [249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 120 109 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 68 88 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 68 107 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 68 109 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.spread_imp [246,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 28 88 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.spread_imp [246,249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 28 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.spread_imp [240,243,246,249,252,255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 31 90 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.spread_imp [234,237,240,243,246,249,252,255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 31 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verifiedSpread_10
