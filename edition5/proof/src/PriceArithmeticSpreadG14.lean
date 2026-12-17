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

private def setSpread_14_00 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 100 3 67 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 100 3 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 100 105 67 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 100 105 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_14_01 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 99 11 31 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 100 19 31 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 104 2 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [264,267,273,276,279] 16 fast_centerRows16 fast_deltaRows16 104 2 31 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_14_02 : Bool :=
  ((NextSparse.spreadOne [243,246,249,251,252,253,254,255,256,257,258,259,260,261,262,263,264,265,266,267,268,269,270,271,272,273,274,275,276,277,278] 16 fast_centerRows16 fast_deltaRows16 102 1 4 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,255,256,257,258,259,260,261,262,263,264,266,267,268,269,270,271,272,273,274,275,276] 16 fast_centerRows16 fast_deltaRows16 102 1 7 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [267,270,273] 16 fast_centerRows16 fast_deltaRows16 100 112 67 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 100 112 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_14_03 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 100 105 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 100 105 27 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 100 112 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 100 112 27 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_14_00 : ((setSpread_14_00 && setSpread_14_01) && (setSpread_14_02 && setSpread_14_03)) = true := by decide +kernel

private theorem setSpread_14_00_ok : setSpread_14_00 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_14_00).1).1

private theorem setSpread_14_01_ok : setSpread_14_01 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_14_00).1).2

private theorem setSpread_14_02_ok : setSpread_14_02 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_14_00).2).1

private theorem setSpread_14_03_ok : setSpread_14_03 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_14_00).2).2

private def setSpread_14_04 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 100 105 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 100 105 120 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 100 112 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [270,273] 16 fast_centerRows16 fast_deltaRows16 100 112 120 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_14_05 : Bool :=
  ((NextSparse.spreadOne [243,246,249,252,255,256,258,259,261,264,267,268,270,271,273] 16 fast_centerRows16 fast_deltaRows16 101 0 5 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,252,254,255,256,258,259,261,264,267,268,270,271,273] 16 fast_centerRows16 fast_deltaRows16 101 0 6 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [243,246,249,252,254,255,256,258,259,261,264,267,268,270,273] 16 fast_centerRows16 fast_deltaRows16 101 0 8 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,252,254,255,256,258,259,261,264,267,268,270,271,273] 16 fast_centerRows16 fast_deltaRows16 101 0 9 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_14_06 : Bool :=
  ((NextSparse.spreadOne [246,249,252,255,256,258,259,261,264,267,270,273] 16 fast_centerRows16 fast_deltaRows16 101 0 13 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,255,258,259,261,264,267,270,273] 16 fast_centerRows16 fast_deltaRows16 101 0 14 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246,249,252,255,256,258,259,261,264,267,270,273] 16 fast_centerRows16 fast_deltaRows16 101 0 16 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,255,258,259,261,264,267,270,273] 16 fast_centerRows16 fast_deltaRows16 101 0 17 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_14_07 : Bool :=
  ((NextSparse.spreadOne [249,252,255,258,261,264,267,270] 16 fast_centerRows16 fast_deltaRows16 101 0 68 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [252,255,258,261,264,267,270] 16 fast_centerRows16 fast_deltaRows16 101 0 70 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [255,258,261,264,267,270] 16 fast_centerRows16 fast_deltaRows16 101 0 73 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,255,256,258,259,261,264,267,268,270,273,276] 16 fast_centerRows16 fast_deltaRows16 101 0 74 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_14_04 : ((setSpread_14_04 && setSpread_14_05) && (setSpread_14_06 && setSpread_14_07)) = true := by decide +kernel

private theorem setSpread_14_04_ok : setSpread_14_04 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_14_04).1).1

private theorem setSpread_14_05_ok : setSpread_14_05 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_14_04).1).2

private theorem setSpread_14_06_ok : setSpread_14_06 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_14_04).2).1

private theorem setSpread_14_07_ok : setSpread_14_07 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_14_04).2).2

private def setSpread_14_08 : Bool :=
  ((NextSparse.spreadOne [252,255,258,261,264,267,270] 16 fast_centerRows16 fast_deltaRows16 101 0 85 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [252,255,258,261,264,267] 16 fast_centerRows16 fast_deltaRows16 101 0 87 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [255,258,261,264,267,270] 16 fast_centerRows16 fast_deltaRows16 101 0 89 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [255,258,261,264,267,270] 16 fast_centerRows16 fast_deltaRows16 101 0 91 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_14_09 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 98 113 67 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 98 120 67 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [243,246,249,251,252,253,254,255,256,257,258,259,260,261,262,263,264,265,266,267,268,269,270,271,272,273,274,275,276] 16 fast_centerRows16 fast_deltaRows16 101 1 106 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,248,249,251,252,253,254,255,256,257,258,259,260,261,262,263,264,265,266,267,268,269,270,271,272,273,274,275,276,277,278] 16 fast_centerRows16 fast_deltaRows16 101 1 109 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_14_10 : Bool :=
  ((NextSparse.spreadOne [243,246,249,251,252,253,254,255,256,257,258,259,260,261,262,263,264,265,267,268,270,271] 16 fast_centerRows16 fast_deltaRows16 100 2 20 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [240,243,246,249,251,252,253,254,255,256,257,258,259,260,261,262,263,264,265,266,267,268,269,270,271] 16 fast_centerRows16 fast_deltaRows16 100 2 23 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246,249,252,255,258,259,261,264,267,270] 16 fast_centerRows16 fast_deltaRows16 101 2 20 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,252,254,255,256,258,259,261,263,264,267,270] 16 fast_centerRows16 fast_deltaRows16 101 2 23 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_14_11 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 101 3 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 101 11 27 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 101 11 120 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 102 3 27 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_14_08 : ((setSpread_14_08 && setSpread_14_09) && (setSpread_14_10 && setSpread_14_11)) = true := by decide +kernel

private theorem setSpread_14_08_ok : setSpread_14_08 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_14_08).1).1

private theorem setSpread_14_09_ok : setSpread_14_09 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_14_08).1).2

private theorem setSpread_14_10_ok : setSpread_14_10 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_14_08).2).1

private theorem setSpread_14_11_ok : setSpread_14_11 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_14_08).2).2

private def setSpread_14_12 : Bool :=
  ((NextSparse.spreadOne [255,258,261,264] 16 fast_centerRows16 fast_deltaRows16 101 18 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [252,255,258,261,264,267] 16 fast_centerRows16 fast_deltaRows16 101 18 32 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [258,261,267] 16 fast_centerRows16 fast_deltaRows16 102 10 28 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,255,256,258,259,261,262,264,267,268,270,271,272,273,276,278] 16 fast_centerRows16 fast_deltaRows16 102 10 32 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_14_13 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 101 105 19 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [255,258,261,264,267,270,273] 16 fast_centerRows16 fast_deltaRows16 103 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [252,255,258,261,264,267,270,273] 16 fast_centerRows16 fast_deltaRows16 103 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [252,255,258,261,264,267,270,273] 16 fast_centerRows16 fast_deltaRows16 103 0 19 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_14_14 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 101 112 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 101 112 113 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246,249,252,254,255,256,257,258,259,260,261,262,263,264,266,267,268,270,271,272,273,274,275,276] 16 fast_centerRows16 fast_deltaRows16 102 0 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [255,258,261,264,267,270,273] 16 fast_centerRows16 fast_deltaRows16 103 0 113 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_14_15 : Bool :=
  ((NextSparse.spreadOne [246,249,252,255,256,258,259,261,262,264,267,270,271,272,273,276] 16 fast_centerRows16 fast_deltaRows16 102 0 15 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252,255,258,261,264,267,270] 16 fast_centerRows16 fast_deltaRows16 102 0 20 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246,249,252,255,256,258,259,261,264,267,270,272,273,276] 16 fast_centerRows16 fast_deltaRows16 102 0 23 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [255,258,261,264,267,270] 16 fast_centerRows16 fast_deltaRows16 102 0 68 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_14_12 : ((setSpread_14_12 && setSpread_14_13) && (setSpread_14_14 && setSpread_14_15)) = true := by decide +kernel

private theorem setSpread_14_12_ok : setSpread_14_12 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_14_12).1).1

private theorem setSpread_14_13_ok : setSpread_14_13 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_14_12).1).2

private theorem setSpread_14_14_ok : setSpread_14_14 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_14_12).2).1

private theorem setSpread_14_15_ok : setSpread_14_15 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_14_12).2).2

private def setSpread_14_16 : Bool :=
  ((NextSparse.spreadOne [258,261,267,270] 16 fast_centerRows16 fast_deltaRows16 102 0 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,255,256,258,261,264,267,270,272,273,276,279] 16 fast_centerRows16 fast_deltaRows16 102 0 72 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [267,270,273] 16 fast_centerRows16 fast_deltaRows16 102 0 85 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [258,267] 16 fast_centerRows16 fast_deltaRows16 102 0 87 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_14_17 : Bool :=
  ((NextSparse.spreadOne [246,249,252,255,258,261,264,267,270,271,273,276] 16 fast_centerRows16 fast_deltaRows16 102 0 12 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [267,270] 16 fast_centerRows16 fast_deltaRows16 102 0 89 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [267] 16 fast_centerRows16 fast_deltaRows16 102 0 91 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252,255,258,261,264,267,270,273,276] 16 fast_centerRows16 fast_deltaRows16 102 0 92 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_14_18 : Bool :=
  ((NextSparse.spreadOne [246,249,252,255,258,259,261,263,264] 16 fast_centerRows16 fast_deltaRows16 99 10 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [243,246,249,252,253,255,258,259,261,263,264,267] 16 fast_centerRows16 fast_deltaRows16 99 10 128 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [246,249,252,255,256,258,259,261,262,264,267,270,271,273,276] 16 fast_centerRows16 fast_deltaRows16 102 0 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,255,256,258,259,261,262,264,266,267,270,271,273,276,279] 16 fast_centerRows16 fast_deltaRows16 102 0 128 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_14_19 : Bool :=
  ((NextSparse.spreadOne [249,252,255,258,261] 16 fast_centerRows16 fast_deltaRows16 100 26 32 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252,255,258,261,264,267] 16 fast_centerRows16 fast_deltaRows16 100 26 49 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [249,252,255,258,261,264,267] 16 fast_centerRows16 fast_deltaRows16 101 18 49 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [246,249,252,255,258,259,261,264,265,267,268,270,273,276] 16 fast_centerRows16 fast_deltaRows16 101 18 120 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_14_16 : ((setSpread_14_16 && setSpread_14_17) && (setSpread_14_18 && setSpread_14_19)) = true := by decide +kernel

private theorem setSpread_14_16_ok : setSpread_14_16 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_14_16).1).1

private theorem setSpread_14_17_ok : setSpread_14_17 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_14_16).1).2

private theorem setSpread_14_18_ok : setSpread_14_18 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_14_16).2).1

private theorem setSpread_14_19_ok : setSpread_14_19 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_14_16).2).2

private def setSpread_14_20 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 101 105 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [270,273,276,278,279] 16 fast_centerRows16 fast_deltaRows16 101 105 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 104 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [261,264,270,273,276,278,279,280,281,282,283,285,286,288,291] 16 fast_centerRows16 fast_deltaRows16 104 0 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_14_21 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 102 105 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 105 105 27 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 105 112 27 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 107 1 27 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_14_22 : Bool :=
  ((NextSparse.spreadOne [243,246,249,251,252,253,254,255,256,257,258,259,260,261,262,263,264,265,266,267,268,269,270,271,272,273,274,275,276,277,278,279,280,281] 16 fast_centerRows16 fast_deltaRows16 102 1 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 103 0 68 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 103 0 70 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [255,258,261,264,267,270,273] 16 fast_centerRows16 fast_deltaRows16 103 0 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_14_23 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 98 19 88 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [252,258,261,264,267,270,273,276,279] 16 fast_centerRows16 fast_deltaRows16 103 1 71 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 103 1 87 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [249,252,255,258,261,264,267,270,273,276,279] 16 fast_centerRows16 fast_deltaRows16 103 1 88 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_14_20 : ((setSpread_14_20 && setSpread_14_21) && (setSpread_14_22 && setSpread_14_23)) = true := by decide +kernel

private theorem setSpread_14_20_ok : setSpread_14_20 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_14_20).1).1

private theorem setSpread_14_21_ok : setSpread_14_21 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_14_20).1).2

private theorem setSpread_14_22_ok : setSpread_14_22 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_14_20).2).1

private theorem setSpread_14_23_ok : setSpread_14_23 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_14_20).2).2

private theorem joinSpread_14 : ((((setSpread_14_00 &&
    (setSpread_14_01 &&
    setSpread_14_02)) &&
    (setSpread_14_03 &&
    (setSpread_14_04 &&
    setSpread_14_05))) &&
    ((setSpread_14_06 &&
    (setSpread_14_07 &&
    setSpread_14_08)) &&
    (setSpread_14_09 &&
    (setSpread_14_10 &&
    setSpread_14_11)))) &&
    (((setSpread_14_12 &&
    (setSpread_14_13 &&
    setSpread_14_14)) &&
    (setSpread_14_15 &&
    (setSpread_14_16 &&
    setSpread_14_17))) &&
    ((setSpread_14_18 &&
    (setSpread_14_19 &&
    setSpread_14_20)) &&
    (setSpread_14_21 &&
    (setSpread_14_22 &&
    setSpread_14_23))))) = true := by
  simp only [setSpread_14_00_ok, setSpread_14_01_ok, setSpread_14_02_ok, setSpread_14_03_ok, setSpread_14_04_ok, setSpread_14_05_ok, setSpread_14_06_ok, setSpread_14_07_ok, setSpread_14_08_ok, setSpread_14_09_ok, setSpread_14_10_ok, setSpread_14_11_ok, setSpread_14_12_ok, setSpread_14_13_ok, setSpread_14_14_ok, setSpread_14_15_ok, setSpread_14_16_ok, setSpread_14_17_ok, setSpread_14_18_ok, setSpread_14_19_ok, setSpread_14_20_ok, setSpread_14_21_ok, setSpread_14_22_ok, setSpread_14_23_ok, Bool.and_true]

theorem verifiedSpread_14 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup14 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_14
  simp only [setSpread_14_00, setSpread_14_01, setSpread_14_02, setSpread_14_03, setSpread_14_04, setSpread_14_05, setSpread_14_06, setSpread_14_07, setSpread_14_08, setSpread_14_09, setSpread_14_10, setSpread_14_11, setSpread_14_12, setSpread_14_13, setSpread_14_14, setSpread_14_15, setSpread_14_16, setSpread_14_17, setSpread_14_18, setSpread_14_19, setSpread_14_20, setSpread_14_21, setSpread_14_22, setSpread_14_23, fast_centerRows16_eq, fast_deltaRows16_eq, Bool.and_eq_true] at h
  have table0 := valid_rows centerRows16 center16_well
  rw [center16_rows] at table0
  have table1 := valid_rows deltaRows16 delta16_well
  rw [delta16_rows] at table1
  simp only [spreadQuickCheck, spreadGroup14, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 3 67 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 3 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 105 67 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 105 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 11 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 19 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 104 2 28 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextSparse.spread_imp [264,267,273,276,279] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 104 2 31 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextSparse.spread_imp [243,246,249,251,252,253,254,255,256,257,258,259,260,261,262,263,264,265,266,267,268,269,270,271,272,273,274,275,276,277,278] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 102 1 4 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextSparse.spread_imp [246,249,252,255,256,257,258,259,260,261,262,263,264,266,267,268,269,270,271,272,273,274,275,276] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 102 1 7 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextSparse.spread_imp [267,270,273] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 112 67 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 112 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 105 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 105 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 112 19 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 112 27 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 105 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 105 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 112 113 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextSparse.spread_imp [270,273] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 112 120 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextSparse.spread_imp [243,246,249,252,255,256,258,259,261,264,267,268,270,271,273] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 0 5 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextSparse.spread_imp [243,246,249,252,254,255,256,258,259,261,264,267,268,270,271,273] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 0 6 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextSparse.spread_imp [243,246,249,252,254,255,256,258,259,261,264,267,268,270,273] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 0 8 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextSparse.spread_imp [243,246,249,252,254,255,256,258,259,261,264,267,268,270,271,273] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 0 9 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextSparse.spread_imp [246,249,252,255,256,258,259,261,264,267,270,273] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 0 13 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextSparse.spread_imp [246,249,252,255,258,259,261,264,267,270,273] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 0 14 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextSparse.spread_imp [246,249,252,255,256,258,259,261,264,267,270,273] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 0 16 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.spread_imp [246,249,252,255,258,259,261,264,267,270,273] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 0 17 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextSparse.spread_imp [249,252,255,258,261,264,267,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 0 68 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextSparse.spread_imp [252,255,258,261,264,267,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 0 70 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextSparse.spread_imp [255,258,261,264,267,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 0 73 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.spread_imp [246,249,252,255,256,258,259,261,264,267,268,270,273,276] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 0 74 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextSparse.spread_imp [252,255,258,261,264,267,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 0 85 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextSparse.spread_imp [252,255,258,261,264,267] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 0 87 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextSparse.spread_imp [255,258,261,264,267,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 0 89 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextSparse.spread_imp [255,258,261,264,267,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 0 91 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 113 67 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 120 67 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextSparse.spread_imp [243,246,249,251,252,253,254,255,256,257,258,259,260,261,262,263,264,265,266,267,268,269,270,271,272,273,274,275,276] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 1 106 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.spread_imp [240,243,246,248,249,251,252,253,254,255,256,257,258,259,260,261,262,263,264,265,266,267,268,269,270,271,272,273,274,275,276,277,278] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 1 109 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.spread_imp [243,246,249,251,252,253,254,255,256,257,258,259,260,261,262,263,264,265,267,268,270,271] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 2 20 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextSparse.spread_imp [240,243,246,249,251,252,253,254,255,256,257,258,259,260,261,262,263,264,265,266,267,268,269,270,271] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 2 23 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.spread_imp [246,249,252,255,258,259,261,264,267,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 2 20 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextSparse.spread_imp [243,246,249,252,254,255,256,258,259,261,263,264,267,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 2 23 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 3 120 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 11 27 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 11 120 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 102 3 27 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextSparse.spread_imp [255,258,261,264] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 18 28 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextSparse.spread_imp [252,255,258,261,264,267] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 18 32 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextSparse.spread_imp [258,261,267] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 102 10 28 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.spread_imp [246,249,252,255,256,258,259,261,262,264,267,268,270,271,272,273,276,278] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 102 10 32 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 105 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.spread_imp [255,258,261,264,267,270,273] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 103 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.spread_imp [252,255,258,261,264,267,270,273] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 103 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.spread_imp [252,255,258,261,264,267,270,273] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 103 0 19 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 112 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 112 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextSparse.spread_imp [246,249,252,254,255,256,257,258,259,260,261,262,263,264,266,267,268,270,271,272,273,274,275,276] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 102 0 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextSparse.spread_imp [255,258,261,264,267,270,273] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 103 0 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.spread_imp [246,249,252,255,256,258,259,261,262,264,267,270,271,272,273,276] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 102 0 15 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextSparse.spread_imp [249,252,255,258,261,264,267,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 102 0 20 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.spread_imp [246,249,252,255,256,258,259,261,264,267,270,272,273,276] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 102 0 23 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.spread_imp [255,258,261,264,267,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 102 0 68 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.spread_imp [258,261,267,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 102 0 70 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.spread_imp [246,249,252,255,256,258,261,264,267,270,272,273,276,279] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 102 0 72 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.spread_imp [267,270,273] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 102 0 85 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.spread_imp [258,267] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 102 0 87 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.spread_imp [246,249,252,255,258,261,264,267,270,271,273,276] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 102 0 12 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.spread_imp [267,270] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 102 0 89 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.spread_imp [267] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 102 0 91 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.spread_imp [249,252,255,258,261,264,267,270,273,276] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 102 0 92 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.spread_imp [246,249,252,255,258,259,261,263,264] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 10 121 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.spread_imp [243,246,249,252,253,255,258,259,261,263,264,267] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 99 10 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextSparse.spread_imp [246,249,252,255,256,258,259,261,262,264,267,270,271,273,276] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 102 0 121 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.spread_imp [246,249,252,255,256,258,259,261,262,264,266,267,270,271,273,276,279] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 102 0 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.spread_imp [249,252,255,258,261] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 26 32 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.spread_imp [249,252,255,258,261,264,267] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 100 26 49 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.spread_imp [249,252,255,258,261,264,267] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 18 49 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.spread_imp [246,249,252,255,258,259,261,264,265,267,268,270,273,276] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 18 120 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 105 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.spread_imp [270,273,276,278,279] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 101 105 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 104 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.spread_imp [261,264,270,273,276,278,279,280,281,282,283,285,286,288,291] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 104 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 102 105 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 105 105 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 105 112 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 107 1 27 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextSparse.spread_imp [243,246,249,251,252,253,254,255,256,257,258,259,260,261,262,263,264,265,266,267,268,269,270,271,272,273,274,275,276,277,278,279,280,281] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 102 1 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 103 0 68 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 103 0 70 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.spread_imp [255,258,261,264,267,270,273] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 103 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 98 19 88 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextSparse.spread_imp [252,258,261,264,267,270,273,276,279] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 103 1 71 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 103 1 87 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.spread_imp [249,252,255,258,261,264,267,270,273,276,279] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 103 1 88 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verifiedSpread_14
