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

private def setSpread_09_00 : Bool :=
  ((NextSparse.spreadOne [246,249,252,254] 16 fast_centerRows16 fast_deltaRows16 93 109 56 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,253,254,255,257] 16 fast_centerRows16 fast_deltaRows16 93 112 28 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246,249,252,254] 16 fast_centerRows16 fast_deltaRows16 93 112 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 101 3 27 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_09_01 : Bool :=
  ((NextSparse.spreadOne [246,249,252,257] 16 fast_centerRows16 fast_deltaRows16 93 113 7 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,252] 16 fast_centerRows16 fast_deltaRows16 93 113 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246] 16 fast_centerRows16 fast_deltaRows16 93 113 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252] 16 fast_centerRows16 fast_deltaRows16 93 113 32 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_09_02 : Bool :=
  ((NextSparse.spreadOne [246] 16 fast_centerRows16 fast_deltaRows16 93 113 50 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246] 16 fast_centerRows16 fast_deltaRows16 93 113 52 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246,252] 16 fast_centerRows16 fast_deltaRows16 93 113 53 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,257] 16 fast_centerRows16 fast_deltaRows16 93 113 69 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_09_03 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 113 87 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 93 113 89 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246,252] 16 fast_centerRows16 fast_deltaRows16 93 113 90 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,252] 16 fast_centerRows16 fast_deltaRows16 93 113 105 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_09_00 : ((setSpread_09_00 && setSpread_09_01) && (setSpread_09_02 && setSpread_09_03)) = true := by decide +kernel

private theorem setSpread_09_00_ok : setSpread_09_00 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_09_00).1).1

private theorem setSpread_09_01_ok : setSpread_09_01 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_09_00).1).2

private theorem setSpread_09_02_ok : setSpread_09_02 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_09_00).2).1

private theorem setSpread_09_03_ok : setSpread_09_03 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_09_00).2).2

private def setSpread_09_04 : Bool :=
  ((NextSparse.spreadOne [246,249,252,254] 16 fast_centerRows16 fast_deltaRows16 93 120 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,254] 16 fast_centerRows16 fast_deltaRows16 93 120 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [249,252] 16 fast_centerRows16 fast_deltaRows16 93 120 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252] 16 fast_centerRows16 fast_deltaRows16 93 120 49 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_09_05 : Bool :=
  ((NextSparse.spreadOne [252] 16 fast_centerRows16 fast_deltaRows16 93 120 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,254] 16 fast_centerRows16 fast_deltaRows16 93 120 86 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [237,240,243,244,245,246,247,248,249,250,251,252,253,254,255,256,257,258] 16 fast_centerRows16 fast_deltaRows16 94 0 16 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [237,240,243,246,248,249,251,252,253,254,255,256] 16 fast_centerRows16 fast_deltaRows16 94 0 17 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_09_06 : Bool :=
  ((NextSparse.spreadOne [231,234,237,240,243] 16 fast_centerRows16 fast_deltaRows16 90 18 4 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [228,231,234,235,236,237,240,243,246] 16 fast_centerRows16 fast_deltaRows16 90 18 7 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246] 16 fast_centerRows16 fast_deltaRows16 93 121 4 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249] 16 fast_centerRows16 fast_deltaRows16 93 121 7 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_09_07 : Bool :=
  ((NextSparse.spreadOne [246,249,252,253,254,255] 16 fast_centerRows16 fast_deltaRows16 93 120 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [237,240,243,246,249,251,252,253,254,255,256] 16 fast_centerRows16 fast_deltaRows16 94 1 13 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [240,243,246,249,251,252,253,254,255,256] 16 fast_centerRows16 fast_deltaRows16 94 1 14 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,248,249,250,251,252,253,254,255,256,257] 16 fast_centerRows16 fast_deltaRows16 94 1 30 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_09_04 : ((setSpread_09_04 && setSpread_09_05) && (setSpread_09_06 && setSpread_09_07)) = true := by decide +kernel

private theorem setSpread_09_04_ok : setSpread_09_04 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_09_04).1).1

private theorem setSpread_09_05_ok : setSpread_09_05 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_09_04).1).2

private theorem setSpread_09_06_ok : setSpread_09_06 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_09_04).2).1

private theorem setSpread_09_07_ok : setSpread_09_07 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_09_04).2).2

private def setSpread_09_08 : Bool :=
  ((NextSparse.spreadOne [246,249,251,252,254] 16 fast_centerRows16 fast_deltaRows16 93 129 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,253,254] 16 fast_centerRows16 fast_deltaRows16 93 136 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246,249,252] 16 fast_centerRows16 fast_deltaRows16 94 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246] 16 fast_centerRows16 fast_deltaRows16 94 3 19 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_09_09 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 3 29 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252] 16 fast_centerRows16 fast_deltaRows16 94 3 32 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246,249,252,255] 16 fast_centerRows16 fast_deltaRows16 94 3 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246] 16 fast_centerRows16 fast_deltaRows16 94 3 68 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_09_10 : Bool :=
  ((NextSparse.spreadOne [246,249,252] 16 fast_centerRows16 fast_deltaRows16 94 3 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252] 16 fast_centerRows16 fast_deltaRows16 94 3 88 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246,249,252] 16 fast_centerRows16 fast_deltaRows16 94 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 3 113 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_09_11 : Bool :=
  ((NextSparse.spreadOne [246,249,252] 16 fast_centerRows16 fast_deltaRows16 93 113 4 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,249,252,254] 16 fast_centerRows16 fast_deltaRows16 94 10 29 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [240,243,246,249,251,252,254] 16 fast_centerRows16 fast_deltaRows16 94 10 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [231,234,237,240,243,246,247,249,250,251,252,253,254,255] 16 fast_centerRows16 fast_deltaRows16 94 10 113 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_09_08 : ((setSpread_09_08 && setSpread_09_09) && (setSpread_09_10 && setSpread_09_11)) = true := by decide +kernel

private theorem setSpread_09_08_ok : setSpread_09_08 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_09_08).1).1

private theorem setSpread_09_09_ok : setSpread_09_09 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_09_08).1).2

private theorem setSpread_09_10_ok : setSpread_09_10 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_09_08).2).1

private theorem setSpread_09_11_ok : setSpread_09_11 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_09_08).2).2

private def setSpread_09_12 : Bool :=
  ((NextSparse.spreadOne [249] 16 fast_centerRows16 fast_deltaRows16 94 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249] 16 fast_centerRows16 fast_deltaRows16 94 11 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [249,252] 16 fast_centerRows16 fast_deltaRows16 94 11 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 11 69 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_09_13 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 11 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249] 16 fast_centerRows16 fast_deltaRows16 94 11 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [249,252] 16 fast_centerRows16 fast_deltaRows16 94 11 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249] 16 fast_centerRows16 fast_deltaRows16 94 19 88 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_09_14 : Bool :=
  ((NextSparse.spreadOne [237,240,243,246,249,251,252] 16 fast_centerRows16 fast_deltaRows16 94 18 4 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,249,252] 16 fast_centerRows16 fast_deltaRows16 94 18 7 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [234,237,240,243,246,247,249,250,251,252,253,254,255,258] 16 fast_centerRows16 fast_deltaRows16 95 18 4 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [237,240,243,246,249,252,254,255] 16 fast_centerRows16 fast_deltaRows16 95 18 7 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_09_15 : Bool :=
  ((NextSparse.spreadOne [249] 16 fast_centerRows16 fast_deltaRows16 94 19 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249] 16 fast_centerRows16 fast_deltaRows16 94 19 49 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246,249] 16 fast_centerRows16 fast_deltaRows16 94 19 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249] 16 fast_centerRows16 fast_deltaRows16 94 19 105 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_09_12 : ((setSpread_09_12 && setSpread_09_13) && (setSpread_09_14 && setSpread_09_15)) = true := by decide +kernel

private theorem setSpread_09_12_ok : setSpread_09_12 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_09_12).1).1

private theorem setSpread_09_13_ok : setSpread_09_13 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_09_12).1).2

private theorem setSpread_09_14_ok : setSpread_09_14 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_09_12).2).1

private theorem setSpread_09_15_ok : setSpread_09_15 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_09_12).2).2

private def setSpread_09_16 : Bool :=
  ((NextSparse.spreadOne [231,234,237,240,243,246] 16 fast_centerRows16 fast_deltaRows16 91 66 106 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [228,231,234,237,239,240,243,246,249] 16 fast_centerRows16 fast_deltaRows16 91 66 109 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [234,237,240,243,246,249,252] 16 fast_centerRows16 fast_deltaRows16 94 26 106 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,252] 16 fast_centerRows16 fast_deltaRows16 94 26 109 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_09_17 : Bool :=
  ((NextSparse.spreadOne [240,243,246,249,252] 16 fast_centerRows16 fast_deltaRows16 94 27 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,249] 16 fast_centerRows16 fast_deltaRows16 94 27 71 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 70 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 70 71 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_09_18 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 28 90 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,249] 16 fast_centerRows16 fast_deltaRows16 94 28 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 68 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 68 90 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_09_19 : Bool :=
  ((NextSparse.spreadOne [235,240,243,244,246,249,252,255] 16 fast_centerRows16 fast_deltaRows16 94 31 34 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [237,240,243,245,246,249,252,255] 16 fast_centerRows16 fast_deltaRows16 94 31 49 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [240,243,246,249,252,255] 16 fast_centerRows16 fast_deltaRows16 94 31 90 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,249] 16 fast_centerRows16 fast_deltaRows16 94 31 33 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_09_16 : ((setSpread_09_16 && setSpread_09_17) && (setSpread_09_18 && setSpread_09_19)) = true := by decide +kernel

private theorem setSpread_09_16_ok : setSpread_09_16 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_09_16).1).1

private theorem setSpread_09_17_ok : setSpread_09_17 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_09_16).1).2

private theorem setSpread_09_18_ok : setSpread_09_18 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_09_16).2).1

private theorem setSpread_09_19_ok : setSpread_09_19 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_09_16).2).2

private def setSpread_09_20 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 69 33 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252,255] 16 fast_centerRows16 fast_deltaRows16 94 120 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [249,252,255] 16 fast_centerRows16 fast_deltaRows16 94 120 71 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252,253,254,255,256,257,258] 16 fast_centerRows16 fast_deltaRows16 94 120 106 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_09_21 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 68 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 71 34 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 71 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 71 71 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_09_22 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 73 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 74 49 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 85 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 85 90 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_09_23 : Bool :=
  ((NextSparse.spreadOne [240] 16 fast_centerRows16 fast_deltaRows16 94 86 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 86 49 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [240] 16 fast_centerRows16 fast_deltaRows16 94 86 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 94 86 90 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_09_20 : ((setSpread_09_20 && setSpread_09_21) && (setSpread_09_22 && setSpread_09_23)) = true := by decide +kernel

private theorem setSpread_09_20_ok : setSpread_09_20 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_09_20).1).1

private theorem setSpread_09_21_ok : setSpread_09_21 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_09_20).1).2

private theorem setSpread_09_22_ok : setSpread_09_22 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_09_20).2).1

private theorem setSpread_09_23_ok : setSpread_09_23 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_09_20).2).2

private theorem joinSpread_09 : ((((setSpread_09_00 &&
    (setSpread_09_01 &&
    setSpread_09_02)) &&
    (setSpread_09_03 &&
    (setSpread_09_04 &&
    setSpread_09_05))) &&
    ((setSpread_09_06 &&
    (setSpread_09_07 &&
    setSpread_09_08)) &&
    (setSpread_09_09 &&
    (setSpread_09_10 &&
    setSpread_09_11)))) &&
    (((setSpread_09_12 &&
    (setSpread_09_13 &&
    setSpread_09_14)) &&
    (setSpread_09_15 &&
    (setSpread_09_16 &&
    setSpread_09_17))) &&
    ((setSpread_09_18 &&
    (setSpread_09_19 &&
    setSpread_09_20)) &&
    (setSpread_09_21 &&
    (setSpread_09_22 &&
    setSpread_09_23))))) = true := by
  simp only [setSpread_09_00_ok, setSpread_09_01_ok, setSpread_09_02_ok, setSpread_09_03_ok, setSpread_09_04_ok, setSpread_09_05_ok, setSpread_09_06_ok, setSpread_09_07_ok, setSpread_09_08_ok, setSpread_09_09_ok, setSpread_09_10_ok, setSpread_09_11_ok, setSpread_09_12_ok, setSpread_09_13_ok, setSpread_09_14_ok, setSpread_09_15_ok, setSpread_09_16_ok, setSpread_09_17_ok, setSpread_09_18_ok, setSpread_09_19_ok, setSpread_09_20_ok, setSpread_09_21_ok, setSpread_09_22_ok, setSpread_09_23_ok, Bool.and_true]

theorem verifiedSpread_09 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup09 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_09
  simp only [setSpread_09_00, setSpread_09_01, setSpread_09_02, setSpread_09_03, setSpread_09_04, setSpread_09_05, setSpread_09_06, setSpread_09_07, setSpread_09_08, setSpread_09_09, setSpread_09_10, setSpread_09_11, setSpread_09_12, setSpread_09_13, setSpread_09_14, setSpread_09_15, setSpread_09_16, setSpread_09_17, setSpread_09_18, setSpread_09_19, setSpread_09_20, setSpread_09_21, setSpread_09_22, setSpread_09_23, fast_centerRows16_eq, fast_deltaRows16_eq, Bool.and_eq_true] at h
  have table0 := valid_rows centerRows16 center16_well
  rw [center16_rows] at table0
  have table1 := valid_rows deltaRows16 delta16_well
  rw [delta16_rows] at table1
  simp only [spreadQuickCheck, spreadGroup09, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.spread_imp [246,249,252,254] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 109 56 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextSparse.spread_imp [246,249,252,253,254,255,257] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 112 28 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextSparse.spread_imp [246,249,252,254] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 112 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 3 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextSparse.spread_imp [246,249,252,257] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 113 7 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.spread_imp [246,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 113 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextSparse.spread_imp [246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 113 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextSparse.spread_imp [246,249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 113 32 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextSparse.spread_imp [246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 113 50 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextSparse.spread_imp [246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 113 52 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextSparse.spread_imp [246,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 113 53 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextSparse.spread_imp [246,249,252,257] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 113 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 113 87 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 113 89 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextSparse.spread_imp [246,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 113 90 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextSparse.spread_imp [246,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 113 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextSparse.spread_imp [246,249,252,254] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 120 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextSparse.spread_imp [246,249,252,254] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 120 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextSparse.spread_imp [249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 120 32 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextSparse.spread_imp [249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 120 49 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextSparse.spread_imp [252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 120 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextSparse.spread_imp [246,249,252,254] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 120 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextSparse.spread_imp [237,240,243,244,245,246,247,248,249,250,251,252,253,254,255,256,257,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 0 16 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextSparse.spread_imp [237,240,243,246,248,249,251,252,253,254,255,256] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 0 17 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextSparse.spread_imp [231,234,237,240,243] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 18 4 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextSparse.spread_imp [228,231,234,235,236,237,240,243,246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 90 18 7 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextSparse.spread_imp [246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 121 4 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.spread_imp [246,249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 121 7 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextSparse.spread_imp [246,249,252,253,254,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 120 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextSparse.spread_imp [237,240,243,246,249,251,252,253,254,255,256] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 1 13 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextSparse.spread_imp [240,243,246,249,251,252,253,254,255,256] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 1 14 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.spread_imp [240,243,246,248,249,250,251,252,253,254,255,256,257] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 1 30 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.spread_imp [246,249,251,252,254] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 129 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.spread_imp [246,249,252,253,254] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 136 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.spread_imp [246,249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 3 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.spread_imp [246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 3 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 3 29 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.spread_imp [246,249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 3 32 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.spread_imp [246,249,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 3 49 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.spread_imp [246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 3 68 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.spread_imp [246,249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 3 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.spread_imp [246,249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 3 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.spread_imp [246,249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 3 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.spread_imp [246,249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 113 4 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextSparse.spread_imp [240,243,246,249,252,254] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 10 29 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.spread_imp [240,243,246,249,251,252,254] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 10 68 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.spread_imp [231,234,237,240,243,246,247,249,250,251,252,253,254,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 10 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.spread_imp [249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.spread_imp [249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 11 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.spread_imp [249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 11 31 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 11 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 11 88 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.spread_imp [249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.spread_imp [249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 11 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.spread_imp [246,249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 19 88 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextSparse.spread_imp [237,240,243,246,249,251,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 18 4 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextSparse.spread_imp [240,243,246,249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 18 7 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextSparse.spread_imp [234,237,240,243,246,247,249,250,251,252,253,254,255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 18 4 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextSparse.spread_imp [237,240,243,246,249,252,254,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 95 18 7 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.spread_imp [249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 19 32 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.spread_imp [249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 19 49 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.spread_imp [246,249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 19 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.spread_imp [246,249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 19 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.spread_imp [231,234,237,240,243,246] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 66 106 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.spread_imp [228,231,234,237,239,240,243,246,249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 91 66 109 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.spread_imp [234,237,240,243,246,249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 26 106 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.spread_imp [243,246,249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 26 109 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.spread_imp [240,243,246,249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 27 70 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.spread_imp [240,243,246,249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 27 71 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 70 70 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 70 71 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 28 90 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.spread_imp [243,249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 28 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 68 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 68 90 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.spread_imp [235,240,243,244,246,249,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 31 34 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.spread_imp [237,240,243,245,246,249,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 31 49 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.spread_imp [240,243,246,249,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 31 90 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.spread_imp [240,243,249] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 31 33 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 69 33 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.spread_imp [249,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 120 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.spread_imp [249,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 120 71 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.spread_imp [249,252,253,254,255,256,257,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 120 106 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 68 69 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 71 34 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 71 70 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 71 71 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 73 49 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 74 49 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 85 49 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 85 90 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.spread_imp [240] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 86 32 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 86 49 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.spread_imp [240] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 86 69 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 94 86 90 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verifiedSpread_09
