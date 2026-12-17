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

private def setSpread_12_00 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 96 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 96 105 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 96 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [255,258,259,261] 16 fast_centerRows16 fast_deltaRows16 96 112 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_12_01 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 96 105 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 96 105 69 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 97 3 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [255] 16 fast_centerRows16 fast_deltaRows16 97 3 69 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_12_02 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 96 113 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 96 113 86 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 96 120 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 96 120 86 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_12_03 : Bool :=
  ((NextSparse.spreadOne [255] 16 fast_centerRows16 fast_deltaRows16 97 3 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [255] 16 fast_centerRows16 fast_deltaRows16 97 3 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 97 3 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [255,258] 16 fast_centerRows16 fast_deltaRows16 97 3 112 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_12_00 : ((setSpread_12_00 && setSpread_12_01) && (setSpread_12_02 && setSpread_12_03)) = true := by decide +kernel

private theorem setSpread_12_00_ok : setSpread_12_00 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_12_00).1).1

private theorem setSpread_12_01_ok : setSpread_12_01 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_12_00).1).2

private theorem setSpread_12_02_ok : setSpread_12_02 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_12_00).2).1

private theorem setSpread_12_03_ok : setSpread_12_03 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_12_00).2).2

private def setSpread_12_04 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 96 105 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 96 105 28 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 97 105 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 97 105 28 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_12_05 : Bool :=
  ((NextSparse.spreadOne [243,246,249,252,254,255,256,258,259] 16 fast_centerRows16 fast_deltaRows16 97 10 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,252,254,255,256,258,259] 16 fast_centerRows16 fast_deltaRows16 97 10 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [243,246,249,252,254,255,256,258,259,261] 16 fast_centerRows16 fast_deltaRows16 98 10 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,252,254,255,256,258,259,261] 16 fast_centerRows16 fast_deltaRows16 98 10 121 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_12_06 : Bool :=
  ((NextSparse.spreadOne [252,255,258] 16 fast_centerRows16 fast_deltaRows16 97 11 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [252,258] 16 fast_centerRows16 fast_deltaRows16 97 11 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [252,255,258,259,261] 16 fast_centerRows16 fast_deltaRows16 97 11 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [252,258] 16 fast_centerRows16 fast_deltaRows16 97 11 69 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_12_07 : Bool :=
  ((NextSparse.spreadOne [240,243,246,249,251,252,254,255,257,258] 16 fast_centerRows16 fast_deltaRows16 96 18 34 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [252,255] 16 fast_centerRows16 fast_deltaRows16 96 19 49 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [240,243,246,249,252,253,254,255,257,258] 16 fast_centerRows16 fast_deltaRows16 96 18 15 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,254,255] 16 fast_centerRows16 fast_deltaRows16 96 18 33 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_12_04 : ((setSpread_12_04 && setSpread_12_05) && (setSpread_12_06 && setSpread_12_07)) = true := by decide +kernel

private theorem setSpread_12_04_ok : setSpread_12_04 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_12_04).1).1

private theorem setSpread_12_05_ok : setSpread_12_05 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_12_04).1).2

private theorem setSpread_12_06_ok : setSpread_12_06 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_12_04).2).1

private theorem setSpread_12_07_ok : setSpread_12_07 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_12_04).2).2

private def setSpread_12_08 : Bool :=
  ((NextSparse.spreadOne [243,246,249,252,254,255,258] 16 fast_centerRows16 fast_deltaRows16 97 18 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,249,252,253,254,255,256,257,258,261] 16 fast_centerRows16 fast_deltaRows16 97 18 15 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246,249,252,254,255,258] 16 fast_centerRows16 fast_deltaRows16 97 18 20 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,255,258] 16 fast_centerRows16 fast_deltaRows16 97 18 23 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_12_09 : Bool :=
  ((NextSparse.spreadOne [249,252] 16 fast_centerRows16 fast_deltaRows16 96 26 50 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,254,255] 16 fast_centerRows16 fast_deltaRows16 96 26 51 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [249,252,255] 16 fast_centerRows16 fast_deltaRows16 97 18 50 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,249,251,252,254,255,257,258,261] 16 fast_centerRows16 fast_deltaRows16 97 18 51 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_12_10 : Bool :=
  ((NextSparse.spreadOne [240,246,249,252,253,254,255,257] 16 fast_centerRows16 fast_deltaRows16 96 18 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,249,251,252,253,254,255,257,258] 16 fast_centerRows16 fast_deltaRows16 96 18 71 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246,249,252,254,255,256,257,258] 16 fast_centerRows16 fast_deltaRows16 97 18 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,252,254,255,256,257,258,261] 16 fast_centerRows16 fast_deltaRows16 97 18 71 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_12_11 : Bool :=
  ((NextSparse.spreadOne [246,249,252,254,255,257,258] 16 fast_centerRows16 fast_deltaRows16 97 26 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,249,252,254,255,257,258,261] 16 fast_centerRows16 fast_deltaRows16 97 26 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [243,246,249,252,254,255,257,258,259,261] 16 fast_centerRows16 fast_deltaRows16 98 18 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,249,252,253,254,255,256,257,258,259,261,264] 16 fast_centerRows16 fast_deltaRows16 98 26 88 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_12_08 : ((setSpread_12_08 && setSpread_12_09) && (setSpread_12_10 && setSpread_12_11)) = true := by decide +kernel

private theorem setSpread_12_08_ok : setSpread_12_08 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_12_08).1).1

private theorem setSpread_12_09_ok : setSpread_12_09 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_12_08).1).2

private theorem setSpread_12_10_ok : setSpread_12_10 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_12_08).2).1

private theorem setSpread_12_11_ok : setSpread_12_11 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_12_08).2).2

private def setSpread_12_12 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 97 105 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 97 105 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [258] 16 fast_centerRows16 fast_deltaRows16 97 105 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 97 105 68 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_12_13 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 97 105 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 97 105 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 97 112 71 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 97 112 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_12_14 : Bool :=
  ((NextSparse.spreadOne [258,261,264] 16 fast_centerRows16 fast_deltaRows16 97 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [258,261,262,264,265] 16 fast_centerRows16 fast_deltaRows16 97 112 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [258,261,262,264,265,266,267,269,270] 16 fast_centerRows16 fast_deltaRows16 97 112 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [258,261,264] 16 fast_centerRows16 fast_deltaRows16 97 112 28 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_12_15 : Bool :=
  ((NextSparse.spreadOne [261,264] 16 fast_centerRows16 fast_deltaRows16 97 112 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [261] 16 fast_centerRows16 fast_deltaRows16 97 112 49 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 97 112 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [261,264] 16 fast_centerRows16 fast_deltaRows16 97 112 70 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_12_12 : ((setSpread_12_12 && setSpread_12_13) && (setSpread_12_14 && setSpread_12_15)) = true := by decide +kernel

private theorem setSpread_12_12_ok : setSpread_12_12 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_12_12).1).1

private theorem setSpread_12_13_ok : setSpread_12_13 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_12_12).1).2

private theorem setSpread_12_14_ok : setSpread_12_14 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_12_12).2).1

private theorem setSpread_12_15_ok : setSpread_12_15 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_12_12).2).2

private def setSpread_12_16 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 97 105 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 97 105 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 97 113 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 97 113 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_12_17 : Bool :=
  ((NextSparse.spreadOne [261,264] 16 fast_centerRows16 fast_deltaRows16 97 120 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [258,261] 16 fast_centerRows16 fast_deltaRows16 97 120 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [258,261] 16 fast_centerRows16 fast_deltaRows16 98 3 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [258] 16 fast_centerRows16 fast_deltaRows16 98 3 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_12_18 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 98 3 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [258] 16 fast_centerRows16 fast_deltaRows16 98 3 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [258] 16 fast_centerRows16 fast_deltaRows16 98 3 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [258] 16 fast_centerRows16 fast_deltaRows16 98 3 31 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_12_19 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 98 3 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,251,252,253,254,255,256,258,259,261] 16 fast_centerRows16 fast_deltaRows16 97 10 128 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [243,246,249,251,252,254,255,257,258,259,261] 16 fast_centerRows16 fast_deltaRows16 97 10 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,255,257,258,259] 16 fast_centerRows16 fast_deltaRows16 97 10 87 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_12_16 : ((setSpread_12_16 && setSpread_12_17) && (setSpread_12_18 && setSpread_12_19)) = true := by decide +kernel

private theorem setSpread_12_16_ok : setSpread_12_16 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_12_16).1).1

private theorem setSpread_12_17_ok : setSpread_12_17 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_12_16).1).2

private theorem setSpread_12_18_ok : setSpread_12_18 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_12_16).2).1

private theorem setSpread_12_19_ok : setSpread_12_19 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_12_16).2).2

private def setSpread_12_20 : Bool :=
  ((NextSparse.spreadOne [243,246,249,252,255,257,258,259,261,262,264,265,267,270] 16 fast_centerRows16 fast_deltaRows16 99 0 24 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,255,257,258,259,261,262,263,264,265,267,270] 16 fast_centerRows16 fast_deltaRows16 99 0 25 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 98 3 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 98 3 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_12_21 : Bool :=
  ((NextSparse.spreadOne [243,246,249,252,254,255,257,258,259,261,262,264] 16 fast_centerRows16 fast_deltaRows16 98 10 20 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,254,255,256,257,258,259,261,262,264] 16 fast_centerRows16 fast_deltaRows16 98 10 23 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246,249,252,255,257,258,259,261,262] 16 fast_centerRows16 fast_deltaRows16 98 10 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,252,254,255,256,258,259,261,262,263,264] 16 fast_centerRows16 fast_deltaRows16 98 10 128 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_12_22 : Bool :=
  ((NextSparse.spreadOne [255,261] 16 fast_centerRows16 fast_deltaRows16 98 11 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [255,261] 16 fast_centerRows16 fast_deltaRows16 98 11 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [261] 16 fast_centerRows16 fast_deltaRows16 98 11 69 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [255,258,261] 16 fast_centerRows16 fast_deltaRows16 98 11 86 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_12_23 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 98 11 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [252,258] 16 fast_centerRows16 fast_deltaRows16 97 11 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [261] 16 fast_centerRows16 fast_deltaRows16 98 11 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 98 105 3 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_12_20 : ((setSpread_12_20 && setSpread_12_21) && (setSpread_12_22 && setSpread_12_23)) = true := by decide +kernel

private theorem setSpread_12_20_ok : setSpread_12_20 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_12_20).1).1

private theorem setSpread_12_21_ok : setSpread_12_21 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_12_20).1).2

private theorem setSpread_12_22_ok : setSpread_12_22 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_12_20).2).1

private theorem setSpread_12_23_ok : setSpread_12_23 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_12_20).2).2

private theorem joinSpread_12 : ((((setSpread_12_00 &&
    (setSpread_12_01 &&
    setSpread_12_02)) &&
    (setSpread_12_03 &&
    (setSpread_12_04 &&
    setSpread_12_05))) &&
    ((setSpread_12_06 &&
    (setSpread_12_07 &&
    setSpread_12_08)) &&
    (setSpread_12_09 &&
    (setSpread_12_10 &&
    setSpread_12_11)))) &&
    (((setSpread_12_12 &&
    (setSpread_12_13 &&
    setSpread_12_14)) &&
    (setSpread_12_15 &&
    (setSpread_12_16 &&
    setSpread_12_17))) &&
    ((setSpread_12_18 &&
    (setSpread_12_19 &&
    setSpread_12_20)) &&
    (setSpread_12_21 &&
    (setSpread_12_22 &&
    setSpread_12_23))))) = true := by
  simp only [setSpread_12_00_ok, setSpread_12_01_ok, setSpread_12_02_ok, setSpread_12_03_ok, setSpread_12_04_ok, setSpread_12_05_ok, setSpread_12_06_ok, setSpread_12_07_ok, setSpread_12_08_ok, setSpread_12_09_ok, setSpread_12_10_ok, setSpread_12_11_ok, setSpread_12_12_ok, setSpread_12_13_ok, setSpread_12_14_ok, setSpread_12_15_ok, setSpread_12_16_ok, setSpread_12_17_ok, setSpread_12_18_ok, setSpread_12_19_ok, setSpread_12_20_ok, setSpread_12_21_ok, setSpread_12_22_ok, setSpread_12_23_ok, Bool.and_true]

theorem verifiedSpread_12 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup12 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_12
  simp only [setSpread_12_00, setSpread_12_01, setSpread_12_02, setSpread_12_03, setSpread_12_04, setSpread_12_05, setSpread_12_06, setSpread_12_07, setSpread_12_08, setSpread_12_09, setSpread_12_10, setSpread_12_11, setSpread_12_12, setSpread_12_13, setSpread_12_14, setSpread_12_15, setSpread_12_16, setSpread_12_17, setSpread_12_18, setSpread_12_19, setSpread_12_20, setSpread_12_21, setSpread_12_22, setSpread_12_23, fast_centerRows16_eq, fast_deltaRows16_eq, Bool.and_eq_true] at h
  have table0 := valid_rows centerRows16 center16_well
  rw [center16_rows] at table0
  have table1 := valid_rows deltaRows16 delta16_well
  rw [delta16_rows] at table1
  simp only [spreadQuickCheck, spreadGroup12, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 105 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.spread_imp [255,258,259,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 105 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 105 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 3 68 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextSparse.spread_imp [255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 3 69 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 113 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 113 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 120 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 120 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextSparse.spread_imp [255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 3 28 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextSparse.spread_imp [255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 3 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextSparse.spread_imp [255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 3 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 105 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 105 28 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 105 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 105 28 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextSparse.spread_imp [243,246,249,252,254,255,256,258,259] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 10 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextSparse.spread_imp [243,246,249,252,254,255,256,258,259] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 10 121 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextSparse.spread_imp [243,246,249,252,254,255,256,258,259,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 10 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextSparse.spread_imp [243,246,249,252,254,255,256,258,259,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 10 121 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextSparse.spread_imp [252,255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 11 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextSparse.spread_imp [252,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 11 19 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextSparse.spread_imp [252,255,258,259,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 11 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.spread_imp [252,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 11 69 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextSparse.spread_imp [240,243,246,249,251,252,254,255,257,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 18 34 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextSparse.spread_imp [252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 19 49 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextSparse.spread_imp [240,243,246,249,252,253,254,255,257,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 18 15 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.spread_imp [246,249,252,254,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 18 33 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.spread_imp [243,246,249,252,254,255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 18 12 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.spread_imp [240,243,246,249,252,253,254,255,256,257,258,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 18 15 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.spread_imp [246,249,252,254,255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 18 20 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.spread_imp [246,249,252,255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 18 23 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextSparse.spread_imp [249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 26 50 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.spread_imp [246,249,252,254,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 26 51 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.spread_imp [249,252,255] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 18 50 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.spread_imp [240,243,246,249,251,252,254,255,257,258,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 18 51 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.spread_imp [240,246,249,252,253,254,255,257] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 18 70 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.spread_imp [240,243,246,249,251,252,253,254,255,257,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 96 18 71 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.spread_imp [246,249,252,254,255,256,257,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 18 70 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.spread_imp [243,246,249,252,254,255,256,257,258,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 18 71 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextSparse.spread_imp [246,249,252,254,255,257,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 26 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextSparse.spread_imp [240,243,246,249,252,254,255,257,258,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 26 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.spread_imp [243,246,249,252,254,255,257,258,259,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 18 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.spread_imp [240,243,246,249,252,253,254,255,256,257,258,259,261,264] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 26 88 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 105 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.spread_imp [258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 105 31 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 105 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 105 69 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 112 71 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextSparse.spread_imp [258,261,264] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 112 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextSparse.spread_imp [258,261,262,264,265] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 112 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextSparse.spread_imp [258,261,262,264,265,266,267,269,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 112 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextSparse.spread_imp [258,261,264] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 112 28 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.spread_imp [261,264] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 112 32 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.spread_imp [261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 112 49 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 112 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.spread_imp [261,264] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 112 70 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 105 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 113 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 113 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.spread_imp [261,264] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 120 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.spread_imp [258,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 120 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.spread_imp [258,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 3 86 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.spread_imp [258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 3 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.spread_imp [258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 3 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextSparse.spread_imp [258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 3 19 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.spread_imp [258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 3 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 3 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.spread_imp [243,246,249,251,252,253,254,255,256,258,259,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 10 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.spread_imp [243,246,249,251,252,254,255,257,258,259,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 10 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.spread_imp [246,249,252,255,257,258,259] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 10 87 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextSparse.spread_imp [243,246,249,252,255,257,258,259,261,262,264,265,267,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 0 24 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.spread_imp [246,249,252,255,257,258,259,261,262,263,264,265,267,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 0 25 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 3 69 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 3 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.spread_imp [243,246,249,252,254,255,257,258,259,261,262,264] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 10 20 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextSparse.spread_imp [246,249,252,254,255,256,257,258,259,261,262,264] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 10 23 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.spread_imp [246,249,252,255,257,258,259,261,262] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 10 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.spread_imp [243,246,249,252,254,255,256,258,259,261,262,263,264] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 10 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextSparse.spread_imp [255,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 11 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextSparse.spread_imp [255,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 11 31 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.spread_imp [261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 11 69 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.spread_imp [255,258,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 11 86 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 11 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.spread_imp [252,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.spread_imp [261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 11 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 105 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verifiedSpread_12
