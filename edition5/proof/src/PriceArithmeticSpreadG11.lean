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

private def setSpread_11_00 : Bool :=
  ((NextSparse.spreadOne [240,243,246,249,251,252,255] 16 fast_centerRows16 fast_deltaRows16 95 27 71 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,249,251,252,255] 16 fast_centerRows16 fast_deltaRows16 95 27 53 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [240,246,249,251,252] 16 fast_centerRows16 fast_deltaRows16 95 27 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,249,251,252,255,258] 16 fast_centerRows16 fast_deltaRows16 95 66 53 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_11_01 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 95 68 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 95 68 108 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 95 69 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243] 16 fast_centerRows16 fast_deltaRows16 95 86 69 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_11_02 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 95 69 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240] 16 fast_centerRows16 fast_deltaRows16 95 69 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 95 86 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,251] 16 fast_centerRows16 fast_deltaRows16 95 86 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_11_03 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 95 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 95 105 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [255,258] 16 fast_centerRows16 fast_deltaRows16 95 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [252,255,258] 16 fast_centerRows16 fast_deltaRows16 95 112 11 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_11_00 : ((setSpread_11_00 && setSpread_11_01) && (setSpread_11_02 && setSpread_11_03)) = true := by decide +kernel

private theorem setSpread_11_00_ok : setSpread_11_00 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_11_00).1).1

private theorem setSpread_11_01_ok : setSpread_11_01 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_11_00).1).2

private theorem setSpread_11_02_ok : setSpread_11_02 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_11_00).2).1

private theorem setSpread_11_03_ok : setSpread_11_03 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_11_00).2).2

private def setSpread_11_04 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 95 105 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 95 105 68 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 95 105 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 95 105 86 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_11_05 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 95 105 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 95 105 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 95 105 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 95 105 120 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_11_06 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 95 105 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [252,255,258] 16 fast_centerRows16 fast_deltaRows16 95 112 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [252,255,258,259] 16 fast_centerRows16 fast_deltaRows16 95 112 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [255,258] 16 fast_centerRows16 fast_deltaRows16 95 112 68 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_11_07 : Bool :=
  ((NextSparse.spreadOne [255] 16 fast_centerRows16 fast_deltaRows16 95 112 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [255] 16 fast_centerRows16 fast_deltaRows16 95 112 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 95 112 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [252,255,258] 16 fast_centerRows16 fast_deltaRows16 95 112 120 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_11_04 : ((setSpread_11_04 && setSpread_11_05) && (setSpread_11_06 && setSpread_11_07)) = true := by decide +kernel

private theorem setSpread_11_04_ok : setSpread_11_04 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_11_04).1).1

private theorem setSpread_11_05_ok : setSpread_11_05 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_11_04).1).2

private theorem setSpread_11_06_ok : setSpread_11_06 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_11_04).2).1

private theorem setSpread_11_07_ok : setSpread_11_07 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_11_04).2).2

private def setSpread_11_08 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 95 113 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 95 113 86 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 95 120 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 95 120 86 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_11_09 : Bool :=
  ((NextSparse.spreadOne [240,243,246,249,251,252,253,254,255,256,257,258,259] 16 fast_centerRows16 fast_deltaRows16 96 2 29 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,251,252,254,255,256,257,258] 16 fast_centerRows16 fast_deltaRows16 96 2 30 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [243,246,249,252,254,255,256,258,259] 16 fast_centerRows16 fast_deltaRows16 97 10 29 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,254,255,258] 16 fast_centerRows16 fast_deltaRows16 97 10 30 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_11_10 : Bool :=
  ((NextSparse.spreadOne [252] 16 fast_centerRows16 fast_deltaRows16 96 3 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [252,255] 16 fast_centerRows16 fast_deltaRows16 96 3 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [252] 16 fast_centerRows16 fast_deltaRows16 96 3 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [252] 16 fast_centerRows16 fast_deltaRows16 96 3 69 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_11_11 : Bool :=
  ((NextSparse.spreadOne [252,255,258] 16 fast_centerRows16 fast_deltaRows16 96 3 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 96 3 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 96 3 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [252] 16 fast_centerRows16 fast_deltaRows16 96 3 120 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_11_08 : ((setSpread_11_08 && setSpread_11_09) && (setSpread_11_10 && setSpread_11_11)) = true := by decide +kernel

private theorem setSpread_11_08_ok : setSpread_11_08 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_11_08).1).1

private theorem setSpread_11_09_ok : setSpread_11_09 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_11_08).1).2

private theorem setSpread_11_10_ok : setSpread_11_10 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_11_08).2).1

private theorem setSpread_11_11_ok : setSpread_11_11 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_11_08).2).2

private def setSpread_11_12 : Bool :=
  ((NextSparse.spreadOne [240,243,246,249,251,252,253,254,255,256,257,258] 16 fast_centerRows16 fast_deltaRows16 96 10 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,249,252,253,254,255,256,258] 16 fast_centerRows16 fast_deltaRows16 96 10 20 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [243,246,249,252,254,255,256,258] 16 fast_centerRows16 fast_deltaRows16 96 10 23 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,249,250,251,252,253,254,255,256,257,258,261] 16 fast_centerRows16 fast_deltaRows16 96 10 68 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_11_13 : Bool :=
  ((NextSparse.spreadOne [243,246,249,252,254,255] 16 fast_centerRows16 fast_deltaRows16 96 10 87 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,249,252,253,254,255,256] 16 fast_centerRows16 fast_deltaRows16 96 10 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [240,243,246,249,251,252,253,254,255,256] 16 fast_centerRows16 fast_deltaRows16 96 10 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [237,240,243,246,249,251,252,253,254,255,256,257,258,261] 16 fast_centerRows16 fast_deltaRows16 96 10 128 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_11_14 : Bool :=
  ((NextSparse.spreadOne [249,252,255,258] 16 fast_centerRows16 fast_deltaRows16 96 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,255] 16 fast_centerRows16 fast_deltaRows16 96 11 15 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [249,252,255,258] 16 fast_centerRows16 fast_deltaRows16 96 11 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,255] 16 fast_centerRows16 fast_deltaRows16 96 11 49 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_11_15 : Bool :=
  ((NextSparse.spreadOne [249,255] 16 fast_centerRows16 fast_deltaRows16 96 11 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,255] 16 fast_centerRows16 fast_deltaRows16 96 11 71 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [249,255] 16 fast_centerRows16 fast_deltaRows16 96 11 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252,255] 16 fast_centerRows16 fast_deltaRows16 96 11 105 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_11_12 : ((setSpread_11_12 && setSpread_11_13) && (setSpread_11_14 && setSpread_11_15)) = true := by decide +kernel

private theorem setSpread_11_12_ok : setSpread_11_12 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_11_12).1).1

private theorem setSpread_11_13_ok : setSpread_11_13 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_11_12).1).2

private theorem setSpread_11_14_ok : setSpread_11_14 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_11_12).2).1

private theorem setSpread_11_15_ok : setSpread_11_15 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_11_12).2).2

private def setSpread_11_16 : Bool :=
  ((NextSparse.spreadOne [240,243,246,249,252,253,254,255,257,258] 16 fast_centerRows16 fast_deltaRows16 96 18 4 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,249,252,254,255,257] 16 fast_centerRows16 fast_deltaRows16 96 18 7 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [240,243,246,249,252,254,255,256,257,258,261] 16 fast_centerRows16 fast_deltaRows16 97 18 4 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,252,254,255,257,258] 16 fast_centerRows16 fast_deltaRows16 97 18 7 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_11_17 : Bool :=
  ((NextSparse.spreadOne [252,255] 16 fast_centerRows16 fast_deltaRows16 96 19 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252,255] 16 fast_centerRows16 fast_deltaRows16 96 19 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 97 11 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [252] 16 fast_centerRows16 fast_deltaRows16 97 11 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_11_18 : Bool :=
  ((NextSparse.spreadOne [240,246,249,251,252,255] 16 fast_centerRows16 fast_deltaRows16 95 26 33 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252] 16 fast_centerRows16 fast_deltaRows16 95 26 50 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [243,246,249,252,254,255,256,257,258,259,261,264] 16 fast_centerRows16 fast_deltaRows16 98 18 15 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252,255] 16 fast_centerRows16 fast_deltaRows16 98 18 50 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_11_19 : Bool :=
  ((NextSparse.spreadOne [240,243,246,249,251,252,254,255,258] 16 fast_centerRows16 fast_deltaRows16 96 26 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [237,240,243,246,249,250,251,252,253,254,255,258,261] 16 fast_centerRows16 fast_deltaRows16 96 26 107 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [240,243,246,249,251,252,254,255,258] 16 fast_centerRows16 fast_deltaRows16 96 26 108 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,249,252,254,255,258] 16 fast_centerRows16 fast_deltaRows16 96 26 109 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_11_16 : ((setSpread_11_16 && setSpread_11_17) && (setSpread_11_18 && setSpread_11_19)) = true := by decide +kernel

private theorem setSpread_11_16_ok : setSpread_11_16 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_11_16).1).1

private theorem setSpread_11_17_ok : setSpread_11_17 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_11_16).1).2

private theorem setSpread_11_18_ok : setSpread_11_18 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_11_16).2).1

private theorem setSpread_11_19_ok : setSpread_11_19 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_11_16).2).2

private def setSpread_11_20 : Bool :=
  ((NextSparse.spreadOne [252] 16 fast_centerRows16 fast_deltaRows16 96 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [252] 16 fast_centerRows16 fast_deltaRows16 96 3 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [258,261] 16 fast_centerRows16 fast_deltaRows16 96 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [255,258,259,261] 16 fast_centerRows16 fast_deltaRows16 96 112 11 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_11_21 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 96 105 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 96 105 86 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [255] 16 fast_centerRows16 fast_deltaRows16 97 3 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [255,261] 16 fast_centerRows16 fast_deltaRows16 97 3 86 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_11_22 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 96 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 96 105 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [255] 16 fast_centerRows16 fast_deltaRows16 97 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [255] 16 fast_centerRows16 fast_deltaRows16 97 3 11 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_11_23 : Bool :=
  ((NextSparse.spreadOne [255,258,261] 16 fast_centerRows16 fast_deltaRows16 96 112 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [255,258,261] 16 fast_centerRows16 fast_deltaRows16 96 112 28 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [258] 16 fast_centerRows16 fast_deltaRows16 96 112 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [255,258,261] 16 fast_centerRows16 fast_deltaRows16 96 112 69 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_11_20 : ((setSpread_11_20 && setSpread_11_21) && (setSpread_11_22 && setSpread_11_23)) = true := by decide +kernel

private theorem setSpread_11_20_ok : setSpread_11_20 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_11_20).1).1

private theorem setSpread_11_21_ok : setSpread_11_21 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_11_20).1).2

private theorem setSpread_11_22_ok : setSpread_11_22 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_11_20).2).1

private theorem setSpread_11_23_ok : setSpread_11_23 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_11_20).2).2

private theorem joinSpread_11 : ((((setSpread_11_00 &&
    (setSpread_11_01 &&
    setSpread_11_02)) &&
    (setSpread_11_03 &&
    (setSpread_11_04 &&
    setSpread_11_05))) &&
    ((setSpread_11_06 &&
    (setSpread_11_07 &&
    setSpread_11_08)) &&
    (setSpread_11_09 &&
    (setSpread_11_10 &&
    setSpread_11_11)))) &&
    (((setSpread_11_12 &&
    (setSpread_11_13 &&
    setSpread_11_14)) &&
    (setSpread_11_15 &&
    (setSpread_11_16 &&
    setSpread_11_17))) &&
    ((setSpread_11_18 &&
    (setSpread_11_19 &&
    setSpread_11_20)) &&
    (setSpread_11_21 &&
    (setSpread_11_22 &&
    setSpread_11_23))))) = true := by
  simp only [setSpread_11_00_ok, setSpread_11_01_ok, setSpread_11_02_ok, setSpread_11_03_ok, setSpread_11_04_ok, setSpread_11_05_ok, setSpread_11_06_ok, setSpread_11_07_ok, setSpread_11_08_ok, setSpread_11_09_ok, setSpread_11_10_ok, setSpread_11_11_ok, setSpread_11_12_ok, setSpread_11_13_ok, setSpread_11_14_ok, setSpread_11_15_ok, setSpread_11_16_ok, setSpread_11_17_ok, setSpread_11_18_ok, setSpread_11_19_ok, setSpread_11_20_ok, setSpread_11_21_ok, setSpread_11_22_ok, setSpread_11_23_ok, Bool.and_true]

theorem verifiedSpread_11 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup11 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_11
  simp only [setSpread_11_00, setSpread_11_01, setSpread_11_02, setSpread_11_03, setSpread_11_04, setSpread_11_05, setSpread_11_06, setSpread_11_07, setSpread_11_08, setSpread_11_09, setSpread_11_10, setSpread_11_11, setSpread_11_12, setSpread_11_13, setSpread_11_14, setSpread_11_15, setSpread_11_16, setSpread_11_17, setSpread_11_18, setSpread_11_19, setSpread_11_20, setSpread_11_21, setSpread_11_22, setSpread_11_23, fast_centerRows16_eq, fast_deltaRows16_eq, Bool.and_eq_true] at h
  have table0 := valid_rows centerRows16 center16_well
  rw [center16_rows] at table0
  have table1 := valid_rows deltaRows16 delta16_well
  rw [delta16_rows] at table1
  simp only [spreadQuickCheck, spreadGroup11, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.spread_imp [240,243,246,249,251,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 27 71 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextSparse.spread_imp [240,243,246,249,251,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 27 53 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextSparse.spread_imp [240,246,249,251,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 27 70 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.spread_imp [240,243,246,249,251,252,255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 66 53 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 68 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 68 108 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 69 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextSparse.spread_imp [243] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 86 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 69 88 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextSparse.spread_imp [240] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 69 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 86 88 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextSparse.spread_imp [240,243,246,251] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 86 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 105 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 105 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextSparse.spread_imp [255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 112 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextSparse.spread_imp [252,255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 112 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 105 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 105 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 105 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 105 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 105 28 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 105 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 105 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 105 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextSparse.spread_imp [252,255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 112 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextSparse.spread_imp [252,255,258,259] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 112 28 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.spread_imp [255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 112 68 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextSparse.spread_imp [255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 112 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextSparse.spread_imp [255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 112 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.spread_imp [252,255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 112 120 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 113 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 113 86 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 120 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 120 86 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextSparse.spread_imp [240,243,246,249,251,252,253,254,255,256,257,258,259] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 2 29 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.spread_imp [243,246,249,251,252,254,255,256,257,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 2 30 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.spread_imp [243,246,249,252,254,255,256,258,259] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 10 29 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.spread_imp [246,249,252,254,255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 10 30 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.spread_imp [252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 3 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.spread_imp [252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 3 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.spread_imp [252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 3 68 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.spread_imp [252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 3 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.spread_imp [252,255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 3 86 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 3 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.spread_imp [252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 3 120 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.spread_imp [240,243,246,249,251,252,253,254,255,256,257,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 10 12 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.spread_imp [240,243,246,249,252,253,254,255,256,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 10 20 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.spread_imp [243,246,249,252,254,255,256,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 10 23 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.spread_imp [240,243,246,249,250,251,252,253,254,255,256,257,258,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 10 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.spread_imp [243,246,249,252,254,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 10 87 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.spread_imp [240,243,246,249,252,253,254,255,256] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 10 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.spread_imp [240,243,246,249,251,252,253,254,255,256] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 10 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.spread_imp [237,240,243,246,249,251,252,253,254,255,256,257,258,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 10 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextSparse.spread_imp [249,252,255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextSparse.spread_imp [249,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 11 15 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextSparse.spread_imp [249,252,255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 11 32 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextSparse.spread_imp [249,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 11 49 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.spread_imp [249,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 11 70 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.spread_imp [249,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 11 71 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.spread_imp [249,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 11 88 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.spread_imp [249,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.spread_imp [240,243,246,249,252,253,254,255,257,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 18 4 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.spread_imp [240,243,246,249,252,254,255,257] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 18 7 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.spread_imp [240,243,246,249,252,254,255,256,257,258,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 18 4 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.spread_imp [243,246,249,252,254,255,257,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 18 7 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.spread_imp [252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 19 88 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.spread_imp [249,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 19 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 11 88 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.spread_imp [252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.spread_imp [240,246,249,251,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 26 33 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.spread_imp [246,249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 26 50 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextSparse.spread_imp [243,246,249,252,254,255,256,257,258,259,261,264] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 18 15 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.spread_imp [249,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 18 50 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.spread_imp [240,243,246,249,251,252,254,255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 26 88 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.spread_imp [237,240,243,246,249,250,251,252,253,254,255,258,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 26 107 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.spread_imp [240,243,246,249,251,252,254,255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 26 108 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.spread_imp [240,243,246,249,252,254,255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 26 109 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextSparse.spread_imp [252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.spread_imp [252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 3 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.spread_imp [258,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.spread_imp [255,258,259,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 112 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 105 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 105 86 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.spread_imp [255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 3 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.spread_imp [255,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 3 86 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 105 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.spread_imp [255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.spread_imp [255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 3 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.spread_imp [255,258,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 112 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.spread_imp [255,258,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 112 28 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.spread_imp [258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 112 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.spread_imp [255,258,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 112 69 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verifiedSpread_11
