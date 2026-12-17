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

private def setSpread_13_00 : Bool :=
  ((NextSparse.spreadOne [246,249,252,255,258] 16 fast_centerRows16 fast_deltaRows16 97 18 33 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,254,255,256,257,258,261] 16 fast_centerRows16 fast_deltaRows16 97 18 34 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [249,252,255,258] 16 fast_centerRows16 fast_deltaRows16 98 18 33 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,255,258,259,261] 16 fast_centerRows16 fast_deltaRows16 98 18 34 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_13_01 : Bool :=
  ((NextSparse.spreadOne [246,249,252,254,255,258,259,261] 16 fast_centerRows16 fast_deltaRows16 98 18 51 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,255,258,261] 16 fast_centerRows16 fast_deltaRows16 98 18 70 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246,249,252,255,258,261] 16 fast_centerRows16 fast_deltaRows16 98 18 71 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252,255,258] 16 fast_centerRows16 fast_deltaRows16 98 18 87 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_13_02 : Bool :=
  ((NextSparse.spreadOne [243,246,249,252,254,255,257,258,259,261] 16 fast_centerRows16 fast_deltaRows16 98 18 4 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,255,258,259,261] 16 fast_centerRows16 fast_deltaRows16 98 18 7 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246,249,252,255,258,259,261] 16 fast_centerRows16 fast_deltaRows16 98 18 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,255,258,259,261,263,264] 16 fast_centerRows16 fast_deltaRows16 99 10 113 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_13_03 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 98 105 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 98 105 19 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 98 105 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 98 105 31 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_13_00 : ((setSpread_13_00 && setSpread_13_01) && (setSpread_13_02 && setSpread_13_03)) = true := by decide +kernel

private theorem setSpread_13_00_ok : setSpread_13_00 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_13_00).1).1

private theorem setSpread_13_01_ok : setSpread_13_01 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_13_00).1).2

private theorem setSpread_13_02_ok : setSpread_13_02 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_13_00).2).1

private theorem setSpread_13_03_ok : setSpread_13_03 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_13_00).2).2

private def setSpread_13_04 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 98 105 67 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 98 105 86 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 98 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 98 105 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_13_05 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 98 112 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 98 112 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 98 112 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 98 112 28 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_13_06 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 98 112 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [261,264] 16 fast_centerRows16 fast_deltaRows16 98 112 86 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 98 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [264] 16 fast_centerRows16 fast_deltaRows16 98 112 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_13_07 : Bool :=
  ((NextSparse.spreadOne [249,252,255,258,261,264,267] 16 fast_centerRows16 fast_deltaRows16 100 0 93 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,248,249,251,252,253,254,255,256,257,258,259,260,261,262,263,264,265,266,267,268,269,270,271,272,273,274,275,276] 16 fast_centerRows16 fast_deltaRows16 100 0 94 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 99 128 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,252,254,255,256,258,259,260,261,263,264,265,267,268,270,273] 16 fast_centerRows16 fast_deltaRows16 100 0 8 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_13_04 : ((setSpread_13_04 && setSpread_13_05) && (setSpread_13_06 && setSpread_13_07)) = true := by decide +kernel

private theorem setSpread_13_04_ok : setSpread_13_04 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_13_04).1).1

private theorem setSpread_13_05_ok : setSpread_13_05 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_13_04).1).2

private theorem setSpread_13_06_ok : setSpread_13_06 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_13_04).2).1

private theorem setSpread_13_07_ok : setSpread_13_07 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_13_04).2).2

private def setSpread_13_08 : Bool :=
  ((NextSparse.spreadOne [243,246,249,252,253,255,256,257,258,259,260,261,262,263,264,265,267,270] 16 fast_centerRows16 fast_deltaRows16 99 0 8 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,252,253,255,256,257,258,259,260,261,262,263,264,265,267,270,271] 16 fast_centerRows16 fast_deltaRows16 99 0 9 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [243,246,249,252,253,255,256,257,258,259,260,261,262,263,264,265,267,270] 16 fast_centerRows16 fast_deltaRows16 99 0 13 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,252,253,255,257,258,259,261,262,263,264,265,267,270] 16 fast_centerRows16 fast_deltaRows16 99 0 14 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_13_09 : Bool :=
  ((NextSparse.spreadOne [243,246,249,252,253,255,256,257,258,259,260,261,262,263,264,267,270] 16 fast_centerRows16 fast_deltaRows16 99 0 16 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,252,253,255,257,258,259,261,262,263,264,265,267,270] 16 fast_centerRows16 fast_deltaRows16 99 0 17 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [243,246,249,252,255,257,258,259,261,262,263,264,265,267,270] 16 fast_centerRows16 fast_deltaRows16 99 0 21 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,253,255,257,258,259,261,262,263,264,265,267,270] 16 fast_centerRows16 fast_deltaRows16 99 0 22 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_13_10 : Bool :=
  ((NextSparse.spreadOne [246,249,252,254,255,257,258,259,261,262,264,265] 16 fast_centerRows16 fast_deltaRows16 98 2 29 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,254,255,257,258,259,261,264,265] 16 fast_centerRows16 fast_deltaRows16 98 2 30 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246,249,252,255,258,261,264] 16 fast_centerRows16 fast_deltaRows16 99 2 29 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252,255,258,261,264] 16 fast_centerRows16 fast_deltaRows16 99 2 30 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_13_11 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 99 3 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [261,264] 16 fast_centerRows16 fast_deltaRows16 99 3 67 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 99 3 86 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 99 3 105 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_13_08 : ((setSpread_13_08 && setSpread_13_09) && (setSpread_13_10 && setSpread_13_11)) = true := by decide +kernel

private theorem setSpread_13_08_ok : setSpread_13_08 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_13_08).1).1

private theorem setSpread_13_09_ok : setSpread_13_09 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_13_08).1).2

private theorem setSpread_13_10_ok : setSpread_13_10 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_13_08).2).1

private theorem setSpread_13_11_ok : setSpread_13_11 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_13_08).2).2

private def setSpread_13_12 : Bool :=
  ((NextSparse.spreadOne [261] 16 fast_centerRows16 fast_deltaRows16 99 3 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252,255,258,261,264] 16 fast_centerRows16 fast_deltaRows16 99 10 68 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [249,252,255,258,261] 16 fast_centerRows16 fast_deltaRows16 99 10 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,255,257,258,259,261,264,265] 16 fast_centerRows16 fast_deltaRows16 99 10 71 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_13_13 : Bool :=
  ((NextSparse.spreadOne [249,252,255,258,261] 16 fast_centerRows16 fast_deltaRows16 99 10 87 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [252,255,258,261] 16 fast_centerRows16 fast_deltaRows16 99 10 89 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246,249,252,253,254,255,256,257,258,259,261,262,263,264,265,267] 16 fast_centerRows16 fast_deltaRows16 99 10 90 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,252,253,255,257,258,259,260,261,262,263,264,265,267] 16 fast_centerRows16 fast_deltaRows16 99 10 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_13_14 : Bool :=
  ((NextSparse.spreadOne [249,252,255,258,261,264,267,270,273,276,279] 16 fast_centerRows16 fast_deltaRows16 103 0 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,252,255,256,258,259,261,263,264,265,266,267,270] 16 fast_centerRows16 fast_deltaRows16 100 18 120 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246,249,252,255,256,258,261,264,265,267] 16 fast_centerRows16 fast_deltaRows16 100 18 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252,255,258,261,264] 16 fast_centerRows16 fast_deltaRows16 100 18 113 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_13_15 : Bool :=
  ((NextSparse.spreadOne [252,255,258] 16 fast_centerRows16 fast_deltaRows16 99 18 33 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252,255,258,261] 16 fast_centerRows16 fast_deltaRows16 99 18 34 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [252,255,258] 16 fast_centerRows16 fast_deltaRows16 99 18 50 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,255,258,261,264] 16 fast_centerRows16 fast_deltaRows16 99 18 51 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_13_12 : ((setSpread_13_12 && setSpread_13_13) && (setSpread_13_14 && setSpread_13_15)) = true := by decide +kernel

private theorem setSpread_13_12_ok : setSpread_13_12 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_13_12).1).1

private theorem setSpread_13_13_ok : setSpread_13_13 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_13_12).1).2

private theorem setSpread_13_14_ok : setSpread_13_14 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_13_12).2).1

private theorem setSpread_13_15_ok : setSpread_13_15 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_13_12).2).2

private def setSpread_13_16 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 99 105 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 99 105 66 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [264,267] 16 fast_centerRows16 fast_deltaRows16 99 113 26 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 99 121 26 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_13_17 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 99 105 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 99 105 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 99 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 99 112 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_13_18 : Bool :=
  ((NextSparse.spreadOne [243,246,249,252,253,255,256,257,258,259,260,261,262,263,264,265,267,270] 16 fast_centerRows16 fast_deltaRows16 99 0 5 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,252,253,254,255,256,257,258,259,260,261,262,263,264,265,267,270,271] 16 fast_centerRows16 fast_deltaRows16 99 0 6 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [243,246,249,252,254,255,256,258,259,260,261,262,263,264,265,267,268,270,273] 16 fast_centerRows16 fast_deltaRows16 100 0 5 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,252,254,255,256,258,259,260,261,262,263,264,265,267,268,270,271,273] 16 fast_centerRows16 fast_deltaRows16 100 0 6 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_13_19 : Bool :=
  ((NextSparse.spreadOne [243,246,249,252,254,255,256,258,259,260,261,262,263,264,265,267,268,270,273] 16 fast_centerRows16 fast_deltaRows16 100 0 9 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,252,255,256,258,259,261,262,263,264,265,267,268,270,273] 16 fast_centerRows16 fast_deltaRows16 100 0 13 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [243,246,249,252,255,256,258,259,261,263,264,265,267,268,270,273] 16 fast_centerRows16 fast_deltaRows16 100 0 14 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,252,255,256,258,259,261,262,263,264,265,267,268,270,273] 16 fast_centerRows16 fast_deltaRows16 100 0 16 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_13_16 : ((setSpread_13_16 && setSpread_13_17) && (setSpread_13_18 && setSpread_13_19)) = true := by decide +kernel

private theorem setSpread_13_16_ok : setSpread_13_16 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_13_16).1).1

private theorem setSpread_13_17_ok : setSpread_13_17 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_13_16).1).2

private theorem setSpread_13_18_ok : setSpread_13_18 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_13_16).2).1

private theorem setSpread_13_19_ok : setSpread_13_19 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_13_16).2).2

private def setSpread_13_20 : Bool :=
  ((NextSparse.spreadOne [243,246,249,252,255,256,258,261,263,264,265,267,268,270,273] 16 fast_centerRows16 fast_deltaRows16 100 0 17 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252,255,258,261,264,267,270] 16 fast_centerRows16 fast_deltaRows16 100 0 87 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [249,252,255,258,261,264,267,270] 16 fast_centerRows16 fast_deltaRows16 100 0 89 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252,255,258,261,264,267,270] 16 fast_centerRows16 fast_deltaRows16 100 0 91 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_13_21 : Bool :=
  ((NextSparse.spreadOne [246,249,252,254] 16 fast_centerRows16 fast_deltaRows16 93 112 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252] 16 fast_centerRows16 fast_deltaRows16 93 112 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246,249,252,253] 16 fast_centerRows16 fast_deltaRows16 93 112 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,252,253,254,255,256,258,259,260,261,262,263,264,265,266,267,268,270,271,272,273] 16 fast_centerRows16 fast_deltaRows16 101 2 113 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_13_22 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 100 3 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [264] 16 fast_centerRows16 fast_deltaRows16 100 3 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [261,267] 16 fast_centerRows16 fast_deltaRows16 100 11 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [261,270] 16 fast_centerRows16 fast_deltaRows16 100 11 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_13_23 : Bool :=
  ((NextSparse.spreadOne [252,255,258,261,264] 16 fast_centerRows16 fast_deltaRows16 100 10 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [252,255,261,264] 16 fast_centerRows16 fast_deltaRows16 100 10 70 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [249,252,255,258,261,264,267] 16 fast_centerRows16 fast_deltaRows16 100 10 71 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,252,254,255,256,258,259,260,261,262,263,264,265,267,268,270] 16 fast_centerRows16 fast_deltaRows16 100 10 105 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_13_20 : ((setSpread_13_20 && setSpread_13_21) && (setSpread_13_22 && setSpread_13_23)) = true := by decide +kernel

private theorem setSpread_13_20_ok : setSpread_13_20 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_13_20).1).1

private theorem setSpread_13_21_ok : setSpread_13_21 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_13_20).1).2

private theorem setSpread_13_22_ok : setSpread_13_22 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_13_20).2).1

private theorem setSpread_13_23_ok : setSpread_13_23 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_13_20).2).2

private theorem joinSpread_13 : ((((setSpread_13_00 &&
    (setSpread_13_01 &&
    setSpread_13_02)) &&
    (setSpread_13_03 &&
    (setSpread_13_04 &&
    setSpread_13_05))) &&
    ((setSpread_13_06 &&
    (setSpread_13_07 &&
    setSpread_13_08)) &&
    (setSpread_13_09 &&
    (setSpread_13_10 &&
    setSpread_13_11)))) &&
    (((setSpread_13_12 &&
    (setSpread_13_13 &&
    setSpread_13_14)) &&
    (setSpread_13_15 &&
    (setSpread_13_16 &&
    setSpread_13_17))) &&
    ((setSpread_13_18 &&
    (setSpread_13_19 &&
    setSpread_13_20)) &&
    (setSpread_13_21 &&
    (setSpread_13_22 &&
    setSpread_13_23))))) = true := by
  simp only [setSpread_13_00_ok, setSpread_13_01_ok, setSpread_13_02_ok, setSpread_13_03_ok, setSpread_13_04_ok, setSpread_13_05_ok, setSpread_13_06_ok, setSpread_13_07_ok, setSpread_13_08_ok, setSpread_13_09_ok, setSpread_13_10_ok, setSpread_13_11_ok, setSpread_13_12_ok, setSpread_13_13_ok, setSpread_13_14_ok, setSpread_13_15_ok, setSpread_13_16_ok, setSpread_13_17_ok, setSpread_13_18_ok, setSpread_13_19_ok, setSpread_13_20_ok, setSpread_13_21_ok, setSpread_13_22_ok, setSpread_13_23_ok, Bool.and_true]

theorem verifiedSpread_13 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup13 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_13
  simp only [setSpread_13_00, setSpread_13_01, setSpread_13_02, setSpread_13_03, setSpread_13_04, setSpread_13_05, setSpread_13_06, setSpread_13_07, setSpread_13_08, setSpread_13_09, setSpread_13_10, setSpread_13_11, setSpread_13_12, setSpread_13_13, setSpread_13_14, setSpread_13_15, setSpread_13_16, setSpread_13_17, setSpread_13_18, setSpread_13_19, setSpread_13_20, setSpread_13_21, setSpread_13_22, setSpread_13_23, fast_centerRows16_eq, fast_deltaRows16_eq, Bool.and_eq_true] at h
  have table0 := valid_rows centerRows16 center16_well
  rw [center16_rows] at table0
  have table1 := valid_rows deltaRows16 delta16_well
  rw [delta16_rows] at table1
  simp only [spreadQuickCheck, spreadGroup13, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  simp only [Bool.and_eq_true]
  exact ⟨NextSparse.spread_imp [246,249,252,255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 18 33 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextSparse.spread_imp [246,249,252,254,255,256,257,258,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 97 18 34 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextSparse.spread_imp [249,252,255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 18 33 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextSparse.spread_imp [246,249,252,255,258,259,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 18 34 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextSparse.spread_imp [246,249,252,254,255,258,259,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 18 51 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextSparse.spread_imp [246,249,252,255,258,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 18 70 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextSparse.spread_imp [246,249,252,255,258,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 18 71 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextSparse.spread_imp [249,252,255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 18 87 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextSparse.spread_imp [243,246,249,252,254,255,257,258,259,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 18 4 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextSparse.spread_imp [246,249,252,255,258,259,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 18 7 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextSparse.spread_imp [246,249,252,255,258,259,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 18 12 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextSparse.spread_imp [246,249,252,255,258,259,261,263,264] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 10 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 105 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 105 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 105 28 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 105 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 105 67 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 105 86 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 105 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 112 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 112 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 112 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 112 28 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 112 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextSparse.spread_imp [261,264] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 112 86 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.spread_imp [264] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 112 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextSparse.spread_imp [249,252,255,258,261,264,267] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 0 93 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextSparse.spread_imp [240,243,246,248,249,251,252,253,254,255,256,257,258,259,260,261,262,263,264,265,266,267,268,269,270,271,272,273,274,275,276] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 0 94 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 128 26 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.spread_imp [243,246,249,252,254,255,256,258,259,260,261,263,264,265,267,268,270,273] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 0 8 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.spread_imp [243,246,249,252,253,255,256,257,258,259,260,261,262,263,264,265,267,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 0 8 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.spread_imp [243,246,249,252,253,255,256,257,258,259,260,261,262,263,264,265,267,270,271] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 0 9 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.spread_imp [243,246,249,252,253,255,256,257,258,259,260,261,262,263,264,265,267,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 0 13 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.spread_imp [243,246,249,252,253,255,257,258,259,261,262,263,264,265,267,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 0 14 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextSparse.spread_imp [243,246,249,252,253,255,256,257,258,259,260,261,262,263,264,267,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 0 16 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextSparse.spread_imp [243,246,249,252,253,255,257,258,259,261,262,263,264,265,267,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 0 17 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.spread_imp [243,246,249,252,255,257,258,259,261,262,263,264,265,267,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 0 21 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.spread_imp [246,249,252,253,255,257,258,259,261,262,263,264,265,267,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 0 22 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.spread_imp [246,249,252,254,255,257,258,259,261,262,264,265] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 2 29 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.spread_imp [246,249,252,254,255,257,258,259,261,264,265] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 2 30 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.spread_imp [246,249,252,255,258,261,264] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 2 29 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.spread_imp [249,252,255,258,261,264] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 2 30 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 3 31 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextSparse.spread_imp [261,264] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 3 67 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 3 86 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.spread_imp [261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.spread_imp [249,252,255,258,261,264] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 10 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.spread_imp [249,252,255,258,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 10 70 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.spread_imp [246,249,252,255,257,258,259,261,264,265] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 10 71 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextSparse.spread_imp [249,252,255,258,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 10 87 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.spread_imp [252,255,258,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 10 89 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.spread_imp [246,249,252,253,254,255,256,257,258,259,261,262,263,264,265,267] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 10 90 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.spread_imp [243,246,249,252,253,255,257,258,259,260,261,262,263,264,265,267] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 10 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextSparse.spread_imp [249,252,255,258,261,264,267,270,273,276,279] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 103 0 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextSparse.spread_imp [243,246,249,252,255,256,258,259,261,263,264,265,266,267,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 18 120 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextSparse.spread_imp [246,249,252,255,256,258,261,264,265,267] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 18 28 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextSparse.spread_imp [249,252,255,258,261,264] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 18 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.spread_imp [252,255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 18 33 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.spread_imp [249,252,255,258,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 18 34 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.spread_imp [252,255,258] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 18 50 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.spread_imp [246,249,252,255,258,261,264] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 18 51 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 105 27 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 105 66 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.spread_imp [264,267] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 113 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 121 26 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 105 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.spread_imp [243,246,249,252,253,255,256,257,258,259,260,261,262,263,264,265,267,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 0 5 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.spread_imp [243,246,249,252,253,254,255,256,257,258,259,260,261,262,263,264,265,267,270,271] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 0 6 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextSparse.spread_imp [243,246,249,252,254,255,256,258,259,260,261,262,263,264,265,267,268,270,273] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 0 5 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.spread_imp [243,246,249,252,254,255,256,258,259,260,261,262,263,264,265,267,268,270,271,273] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 0 6 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.spread_imp [243,246,249,252,254,255,256,258,259,260,261,262,263,264,265,267,268,270,273] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 0 9 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.spread_imp [243,246,249,252,255,256,258,259,261,262,263,264,265,267,268,270,273] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 0 13 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.spread_imp [243,246,249,252,255,256,258,259,261,263,264,265,267,268,270,273] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 0 14 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.spread_imp [243,246,249,252,255,256,258,259,261,262,263,264,265,267,268,270,273] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 0 16 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextSparse.spread_imp [243,246,249,252,255,256,258,261,263,264,265,267,268,270,273] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 0 17 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.spread_imp [249,252,255,258,261,264,267,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 0 87 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextSparse.spread_imp [249,252,255,258,261,264,267,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 0 89 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.spread_imp [249,252,255,258,261,264,267,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 0 91 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextSparse.spread_imp [246,249,252,254] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 112 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextSparse.spread_imp [249,252] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 112 121 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextSparse.spread_imp [246,249,252,253] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 93 112 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextSparse.spread_imp [243,246,249,252,253,254,255,256,258,259,260,261,262,263,264,265,266,267,268,270,271,272,273] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 2 113 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 3 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextSparse.spread_imp [264] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 3 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextSparse.spread_imp [261,267] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 11 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.spread_imp [261,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 11 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextSparse.spread_imp [252,255,258,261,264] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 10 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.spread_imp [252,255,261,264] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 10 70 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextSparse.spread_imp [249,252,255,258,261,264,267] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 10 71 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.spread_imp [243,246,249,252,254,255,256,258,259,260,261,262,263,264,265,267,268,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 10 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verifiedSpread_13
