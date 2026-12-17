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

private def setSpread_17_00 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 126 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 126 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 127 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 127 0 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_17_01 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 128 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 128 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 129 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 129 0 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_17_02 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 127 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [348,351,354] 16 fast_centerRows16 fast_deltaRows16 127 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 128 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [351,354,357] 16 fast_centerRows16 fast_deltaRows16 128 0 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_17_03 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 127 112 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 128 1 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 129 1 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 129 1 18 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_17_00 : ((setSpread_17_00 && setSpread_17_01) && (setSpread_17_02 && setSpread_17_03)) = true := by decide +kernel

private theorem setSpread_17_00_ok : setSpread_17_00 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_17_00).1).1

private theorem setSpread_17_01_ok : setSpread_17_01 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_17_00).1).2

private theorem setSpread_17_02_ok : setSpread_17_02 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_17_00).2).1

private theorem setSpread_17_03_ok : setSpread_17_03 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_17_00).2).2

private def setSpread_17_04 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 128 112 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 131 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 131 0 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 132 0 18 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_17_05 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 129 112 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 130 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 130 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 130 0 105 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_17_06 : Bool :=
  ((NextSparse.spreadOne [354,357,360] 16 fast_centerRows16 fast_deltaRows16 129 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [360] 16 fast_centerRows16 fast_deltaRows16 130 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [354,357,360,363] 16 fast_centerRows16 fast_deltaRows16 130 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [360,363,366,369] 16 fast_centerRows16 fast_deltaRows16 132 1 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_17_07 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 131 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 131 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [357,360,363,366,369] 16 fast_centerRows16 fast_deltaRows16 131 0 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [375,378,381,384] 16 fast_centerRows16 fast_deltaRows16 136 112 121 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_17_04 : ((setSpread_17_04 && setSpread_17_05) && (setSpread_17_06 && setSpread_17_07)) = true := by decide +kernel

private theorem setSpread_17_04_ok : setSpread_17_04 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_17_04).1).1

private theorem setSpread_17_05_ok : setSpread_17_05 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_17_04).1).2

private theorem setSpread_17_06_ok : setSpread_17_06 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_17_04).2).1

private theorem setSpread_17_07_ok : setSpread_17_07 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_17_04).2).2

private def setSpread_17_08 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 132 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 132 0 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 133 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 133 0 11 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_17_09 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 132 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 133 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 133 0 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [366,369,372] 16 fast_centerRows16 fast_deltaRows16 133 0 120 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_17_10 : Bool :=
  ((NextSparse.spreadOne [369] 16 fast_centerRows16 fast_deltaRows16 133 0 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 134 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [372] 16 fast_centerRows16 fast_deltaRows16 134 0 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 135 0 3 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_17_11 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 134 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 134 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [372] 16 fast_centerRows16 fast_deltaRows16 134 0 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [366,369,372,375,378] 16 fast_centerRows16 fast_deltaRows16 134 0 120 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_17_08 : ((setSpread_17_08 && setSpread_17_09) && (setSpread_17_10 && setSpread_17_11)) = true := by decide +kernel

private theorem setSpread_17_08_ok : setSpread_17_08 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_17_08).1).1

private theorem setSpread_17_09_ok : setSpread_17_09 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_17_08).1).2

private theorem setSpread_17_10_ok : setSpread_17_10 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_17_08).2).1

private theorem setSpread_17_11_ok : setSpread_17_11 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_17_08).2).2

private def setSpread_17_12 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 135 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 135 0 18 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 136 0 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [366,369,372,375,377,378,380,381,382,383,384,386,387] 16 fast_centerRows16 fast_deltaRows16 136 0 18 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_17_13 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 135 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [369,372,375,378] 16 fast_centerRows16 fast_deltaRows16 135 0 121 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [369,372,375,378,381] 16 fast_centerRows16 fast_deltaRows16 135 0 128 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [369,372,375,378,381] 16 fast_centerRows16 fast_deltaRows16 136 2 128 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_17_14 : Bool :=
  ((NextSparse.spreadOne [372,375,378] 16 fast_centerRows16 fast_deltaRows16 135 0 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 136 0 3 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [378] 16 fast_centerRows16 fast_deltaRows16 136 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [372,375,378,381] 16 fast_centerRows16 fast_deltaRows16 136 0 113 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_17_15 : Bool :=
  ((NextSparse.spreadOne [363,366,369,372,374,375,377,378,380,381,383,384,386] 16 fast_centerRows16 fast_deltaRows16 136 1 121 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 137 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [378,381,384] 16 fast_centerRows16 fast_deltaRows16 137 0 113 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [372,375,378,381,384,387] 16 fast_centerRows16 fast_deltaRows16 137 0 121 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_17_12 : ((setSpread_17_12 && setSpread_17_13) && (setSpread_17_14 && setSpread_17_15)) = true := by decide +kernel

private theorem setSpread_17_12_ok : setSpread_17_12 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_17_12).1).1

private theorem setSpread_17_13_ok : setSpread_17_13 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_17_12).1).2

private theorem setSpread_17_14_ok : setSpread_17_14 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_17_12).2).1

private theorem setSpread_17_15_ok : setSpread_17_15 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_17_12).2).2

private def setSpread_17_16 : Bool :=
  ((NextSparse.spreadOne [381] 16 fast_centerRows16 fast_deltaRows16 136 113 129 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [381] 16 fast_centerRows16 fast_deltaRows16 136 113 137 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [375,378,381] 16 fast_centerRows16 fast_deltaRows16 136 120 129 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [375,378,381] 16 fast_centerRows16 fast_deltaRows16 136 120 137 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_17_17 : Bool :=
  ((NextSparse.spreadOne [375,378,381] 16 fast_centerRows16 fast_deltaRows16 136 113 145 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [375,378,381] 16 fast_centerRows16 fast_deltaRows16 136 113 151 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [375,378,381] 16 fast_centerRows16 fast_deltaRows16 136 113 152 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [375,378,381] 16 fast_centerRows16 fast_deltaRows16 136 121 145 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_17_18 : Bool :=
  ((NextSparse.spreadOne [375,378,381,384] 16 fast_centerRows16 fast_deltaRows16 136 122 151 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [375,378,381,384] 16 fast_centerRows16 fast_deltaRows16 136 122 152 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [375] 16 fast_centerRows16 fast_deltaRows16 136 125 151 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [375] 16 fast_centerRows16 fast_deltaRows16 136 125 152 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_17_19 : Bool :=
  ((NextSparse.spreadOne [375,378,381] 16 fast_centerRows16 fast_deltaRows16 136 128 145 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [375,378,381,383,384] 16 fast_centerRows16 fast_deltaRows16 136 128 151 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextSparse.spreadOne [375,378,381,383,384] 16 fast_centerRows16 fast_deltaRows16 136 128 152 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [372,375,378,381] 16 fast_centerRows16 fast_deltaRows16 137 1 128 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_17_16 : ((setSpread_17_16 && setSpread_17_17) && (setSpread_17_18 && setSpread_17_19)) = true := by decide +kernel

private theorem setSpread_17_16_ok : setSpread_17_16 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_17_16).1).1

private theorem setSpread_17_17_ok : setSpread_17_17 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_17_16).1).2

private theorem setSpread_17_18_ok : setSpread_17_18 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_17_16).2).1

private theorem setSpread_17_19_ok : setSpread_17_19 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_17_16).2).2

private def setSpread_17_20 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 136 105 129 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [381] 16 fast_centerRows16 fast_deltaRows16 136 105 136 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 137 112 10 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [378,381,384] 16 fast_centerRows16 fast_deltaRows16 137 112 128 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_17_21 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 132 112 112 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 138 112 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 137 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 138 0 3 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_17_22 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 139 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 139 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 138 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [375,378,381,384,387,389,390] 16 fast_centerRows16 fast_deltaRows16 138 0 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_17_23 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 138 1 11 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 137 1 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 137 1 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [381,384] 16 fast_centerRows16 fast_deltaRows16 138 1 18 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_17_20 : ((setSpread_17_20 && setSpread_17_21) && (setSpread_17_22 && setSpread_17_23)) = true := by decide +kernel

private theorem setSpread_17_20_ok : setSpread_17_20 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_17_20).1).1

private theorem setSpread_17_21_ok : setSpread_17_21 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_17_20).1).2

private theorem setSpread_17_22_ok : setSpread_17_22 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_17_20).2).1

private theorem setSpread_17_23_ok : setSpread_17_23 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_17_20).2).2

private theorem joinSpread_17 : ((((setSpread_17_00 &&
    (setSpread_17_01 &&
    setSpread_17_02)) &&
    (setSpread_17_03 &&
    (setSpread_17_04 &&
    setSpread_17_05))) &&
    ((setSpread_17_06 &&
    (setSpread_17_07 &&
    setSpread_17_08)) &&
    (setSpread_17_09 &&
    (setSpread_17_10 &&
    setSpread_17_11)))) &&
    (((setSpread_17_12 &&
    (setSpread_17_13 &&
    setSpread_17_14)) &&
    (setSpread_17_15 &&
    (setSpread_17_16 &&
    setSpread_17_17))) &&
    ((setSpread_17_18 &&
    (setSpread_17_19 &&
    setSpread_17_20)) &&
    (setSpread_17_21 &&
    (setSpread_17_22 &&
    setSpread_17_23))))) = true := by
  simp only [setSpread_17_00_ok, setSpread_17_01_ok, setSpread_17_02_ok, setSpread_17_03_ok, setSpread_17_04_ok, setSpread_17_05_ok, setSpread_17_06_ok, setSpread_17_07_ok, setSpread_17_08_ok, setSpread_17_09_ok, setSpread_17_10_ok, setSpread_17_11_ok, setSpread_17_12_ok, setSpread_17_13_ok, setSpread_17_14_ok, setSpread_17_15_ok, setSpread_17_16_ok, setSpread_17_17_ok, setSpread_17_18_ok, setSpread_17_19_ok, setSpread_17_20_ok, setSpread_17_21_ok, setSpread_17_22_ok, setSpread_17_23_ok, Bool.and_true]

theorem verifiedSpread_17 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup17 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_17
  simp only [setSpread_17_00, setSpread_17_01, setSpread_17_02, setSpread_17_03, setSpread_17_04, setSpread_17_05, setSpread_17_06, setSpread_17_07, setSpread_17_08, setSpread_17_09, setSpread_17_10, setSpread_17_11, setSpread_17_12, setSpread_17_13, setSpread_17_14, setSpread_17_15, setSpread_17_16, setSpread_17_17, setSpread_17_18, setSpread_17_19, setSpread_17_20, setSpread_17_21, setSpread_17_22, setSpread_17_23, fast_centerRows16_eq, fast_deltaRows16_eq, Bool.and_eq_true] at h
  have table0 := valid_rows centerRows16 center16_well
  rw [center16_rows] at table0
  have table1 := valid_rows deltaRows16 delta16_well
  rw [delta16_rows] at table1
  simp only [spreadQuickCheck, spreadGroup17, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 126 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 126 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 127 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 127 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 128 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 128 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 129 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 129 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 127 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.1,
    NextSparse.spread_imp [348,351,354] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 127 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 128 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.1,
    NextSparse.spread_imp [351,354,357] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 128 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 127 112 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 128 1 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 129 1 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 129 1 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 128 112 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 131 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 131 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 132 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 129 112 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 130 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 130 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 130 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2.2,
    NextSparse.spread_imp [354,357,360] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 129 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.1,
    NextSparse.spread_imp [360] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 130 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1.2,
    NextSparse.spread_imp [354,357,360,363] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 130 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.1,
    NextSparse.spread_imp [360,363,366,369] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 132 1 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 131 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 131 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.1.2,
    NextSparse.spread_imp [357,360,363,366,369] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 131 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.1,
    NextSparse.spread_imp [375,378,381,384] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 136 112 121 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 132 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 132 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 133 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 133 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 132 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 133 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 133 0 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextSparse.spread_imp [366,369,372] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 133 0 120 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextSparse.spread_imp [369] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 133 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 134 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1.2,
    NextSparse.spread_imp [372] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 134 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 135 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 134 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 134 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1.2,
    NextSparse.spread_imp [372] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 134 0 113 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.1,
    NextSparse.spread_imp [366,369,372,375,378] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 134 0 120 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 135 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 135 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 136 0 11 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.1,
    NextSparse.spread_imp [366,369,372,375,377,378,380,381,382,383,384,386,387] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 136 0 18 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 135 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.1,
    NextSparse.spread_imp [369,372,375,378] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 135 0 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.1.2,
    NextSparse.spread_imp [369,372,375,378,381] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 135 0 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.1,
    NextSparse.spread_imp [369,372,375,378,381] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 136 2 128 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1.2.2,
    NextSparse.spread_imp [372,375,378] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 135 0 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 136 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.1.2,
    NextSparse.spread_imp [378] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 136 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.1,
    NextSparse.spread_imp [372,375,378,381] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 136 0 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2.2.2,
    NextSparse.spread_imp [363,366,369,372,374,375,377,378,380,381,383,384,386] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 136 1 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 137 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextSparse.spread_imp [378,381,384] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 137 0 113 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextSparse.spread_imp [372,375,378,381,384,387] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 137 0 121 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextSparse.spread_imp [381] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 136 113 129 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.1,
    NextSparse.spread_imp [381] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 136 113 137 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1.2,
    NextSparse.spread_imp [375,378,381] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 136 120 129 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.1,
    NextSparse.spread_imp [375,378,381] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 136 120 137 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2.2,
    NextSparse.spread_imp [375,378,381] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 136 113 145 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.1,
    NextSparse.spread_imp [375,378,381] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 136 113 151 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1.2,
    NextSparse.spread_imp [375,378,381] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 136 113 152 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.1,
    NextSparse.spread_imp [375,378,381] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 136 121 145 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2.2,
    NextSparse.spread_imp [375,378,381,384] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 136 122 151 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextSparse.spread_imp [375,378,381,384] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 136 122 152 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextSparse.spread_imp [375] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 136 125 151 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextSparse.spread_imp [375] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 136 125 152 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextSparse.spread_imp [375,378,381] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 136 128 145 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.1,
    NextSparse.spread_imp [375,378,381,383,384] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 136 128 151 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1.2,
    NextSparse.spread_imp [375,378,381,383,384] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 136 128 152 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.1,
    NextSparse.spread_imp [372,375,378,381] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 137 1 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 136 105 129 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.1,
    NextSparse.spread_imp [381] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 136 105 136 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 137 112 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.1,
    NextSparse.spread_imp [378,381,384] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 137 112 128 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 132 112 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 138 112 10 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 137 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 138 0 3 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 139 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 139 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 138 0 105 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.1,
    NextSparse.spread_imp [375,378,381,384,387,389,390] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 138 0 112 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 138 1 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 137 1 11 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 137 1 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.1,
    NextSparse.spread_imp [381,384] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 138 1 18 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verifiedSpread_17
