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

private def setSpread_18_00 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 139 2 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 139 2 10 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 142 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 142 0 10 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_18_01 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 140 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 140 0 11 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 141 0 3 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 141 0 11 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_18_02 : Bool :=
  ((NextSparse.spreadOne [387] 16 fast_centerRows16 fast_deltaRows16 140 0 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 140 0 105 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 141 0 18 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 140 0 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_18_03 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 141 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [387,390,393] 16 fast_centerRows16 fast_deltaRows16 141 0 112 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 142 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextSparse.spreadOne [387,390,393,396,399] 16 fast_centerRows16 fast_deltaRows16 142 0 112 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_18_00 : ((setSpread_18_00 && setSpread_18_01) && (setSpread_18_02 && setSpread_18_03)) = true := by decide +kernel

private theorem setSpread_18_00_ok : setSpread_18_00 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_18_00).1).1

private theorem setSpread_18_01_ok : setSpread_18_01 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_18_00).1).2

private theorem setSpread_18_02_ok : setSpread_18_02 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_18_00).2).1

private theorem setSpread_18_03_ok : setSpread_18_03 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_18_00).2).2

private def setSpread_18_04 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 139 105 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 143 0 2 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 143 0 105 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 143 0 112 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_18_05 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 139 112 2 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 144 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 145 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 146 0 0 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_18_06 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 147 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 148 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 149 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 150 0 0 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_18_07 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 151 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 152 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 153 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 154 0 0 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_18_04 : ((setSpread_18_04 && setSpread_18_05) && (setSpread_18_06 && setSpread_18_07)) = true := by decide +kernel

private theorem setSpread_18_04_ok : setSpread_18_04 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_18_04).1).1

private theorem setSpread_18_05_ok : setSpread_18_05 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_18_04).1).2

private theorem setSpread_18_06_ok : setSpread_18_06 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_18_04).2).1

private theorem setSpread_18_07_ok : setSpread_18_07 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_18_04).2).2

private def setSpread_18_08 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 155 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 156 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 157 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 158 0 0 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_18_09 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 159 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 160 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 161 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 162 0 0 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_18_10 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 163 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 164 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 165 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 166 0 0 0xfffffffffffffffffffffffffffffffffffffff))

private def setSpread_18_11 : Bool :=
  ((NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 167 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 168 0 0 0xfffffffffffffffffffffffffffffffffffffff) &&
    (NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 169 0 0 0xfffffffffffffffffffffffffffffffffffffff &&
    NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 170 0 0 0xfffffffffffffffffffffffffffffffffffffff))

private theorem packetCert_setSpread_18_08 : ((setSpread_18_08 && setSpread_18_09) && (setSpread_18_10 && setSpread_18_11)) = true := by decide +kernel

private theorem setSpread_18_08_ok : setSpread_18_08 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_18_08).1).1

private theorem setSpread_18_09_ok : setSpread_18_09 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_18_08).1).2

private theorem setSpread_18_10_ok : setSpread_18_10 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_18_08).2).1

private theorem setSpread_18_11_ok : setSpread_18_11 = true :=
  (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp packetCert_setSpread_18_08).2).2

private def setSpread_18_12 : Bool :=
  NextRough.spreadOne 16 fast_centerRows16 fast_deltaRows16 171 0 0 0xfffffffffffffffffffffffffffffffffffffff

private theorem packetCert_setSpread_18_12 : setSpread_18_12 = true := by decide +kernel

private theorem setSpread_18_12_ok : setSpread_18_12 = true :=
  packetCert_setSpread_18_12

private theorem joinSpread_18 : (((setSpread_18_00 &&
    (setSpread_18_01 &&
    setSpread_18_02)) &&
    (setSpread_18_03 &&
    (setSpread_18_04 &&
    setSpread_18_05))) &&
    ((setSpread_18_06 &&
    (setSpread_18_07 &&
    setSpread_18_08)) &&
    ((setSpread_18_09 &&
    setSpread_18_10) &&
    (setSpread_18_11 &&
    setSpread_18_12)))) = true := by
  simp only [setSpread_18_00_ok, setSpread_18_01_ok, setSpread_18_02_ok, setSpread_18_03_ok, setSpread_18_04_ok, setSpread_18_05_ok, setSpread_18_06_ok, setSpread_18_07_ok, setSpread_18_08_ok, setSpread_18_09_ok, setSpread_18_10_ok, setSpread_18_11_ok, setSpread_18_12_ok, Bool.and_true]

theorem verifiedSpread_18 : spreadCheck 16 centerRows16 deltaRows16 spreadGroup18 = true := by
  rw [← spreadQuickCheck_eq]
  have h := joinSpread_18
  simp only [setSpread_18_00, setSpread_18_01, setSpread_18_02, setSpread_18_03, setSpread_18_04, setSpread_18_05, setSpread_18_06, setSpread_18_07, setSpread_18_08, setSpread_18_09, setSpread_18_10, setSpread_18_11, setSpread_18_12, fast_centerRows16_eq, fast_deltaRows16_eq, Bool.and_eq_true] at h
  have table0 := valid_rows centerRows16 center16_well
  rw [center16_rows] at table0
  have table1 := valid_rows deltaRows16 delta16_well
  rw [delta16_rows] at table1
  simp only [spreadQuickCheck, spreadGroup18, List.all_cons, List.all_nil, Bool.and_true, spreadQuick]
  simp only [Bool.and_eq_true]
  exact ⟨NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 139 2 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 139 2 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 142 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 142 0 10 0xfffffffffffffffffffffffffffffffffffffff h.1.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 140 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 140 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 141 0 3 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 141 0 11 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.1.2.2,
    NextSparse.spread_imp [387] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 140 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 140 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 141 0 18 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 140 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 141 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.1,
    NextSparse.spread_imp [387,390,393] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 141 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 142 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.1,
    NextSparse.spread_imp [387,390,393,396,399] 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 142 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 139 105 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 143 0 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 143 0 105 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 143 0 112 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 139 112 2 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 144 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 145 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 146 0 0 0xfffffffffffffffffffffffffffffffffffffff h.1.2.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 147 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 148 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 149 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 150 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 151 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 152 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 153 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 154 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 155 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 156 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 157 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 158 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.1.2.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 159 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 160 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 161 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 162 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 163 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 164 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 165 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 166 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.1.2.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 167 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 168 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.1.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 169 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.1,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 170 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.1.2.2,
    NextRough.spread_imp 16 (fromRows centerRows16) (fromRows deltaRows16) (by decide) table0 table1 171 0 0 0xfffffffffffffffffffffffffffffffffffffff h.2.2.2.2⟩

end EdenPrice
#print axioms EdenPrice.verifiedSpread_18
