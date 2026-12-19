import W6Quick
import W6BaseSheet
import X6Lower170

/-! Internal controls for the distinction between an arbitrary input
and an input which has traversed an exterior row. -/
namespace V6Exterior
open Signed1184
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 25000000
set_option exponentiation.threshold 21000000

def digit (p d i j : ℕ) :=
  ((p >>> (bits*(nx d*j+i))) % 2^bits : ℕ)

theorem extracted {d u v : ℕ} (hd : d < 21) (hu : u < 11) (hv : v < 11)
    (i j : ℕ) (hi : i < nx d) (hj : j < ny) :
    (digit (Fast1184.packet d u v) d i j : ℤ) =
      cBase d u v i j + 2^(bits-1) := by
  have pos : 0 < nx d := by unfold nx; omega
  have idx : nx d*j+i < nx d*ny := by
    have t := Nat.mul_le_mul_left (nx d) hj
    rw [Nat.mul_succ] at t
    omega
  let exp := Series.expansion (nx d) ny bits (packetBase d u v) pos (cBase d u v)
    (fun i _ j _ ↦ abs_cBase d u v i j hd hu hv) (packetBase_correct d u v hu hv)
  have eq := Carry.decode (by decide : 0 < bits) exp.coeff exp.bounded _ idx
  rw [← exp.eq] at eq
  have h : exp.coeff (nx d*j+i) = cBase d u v i j := by
    change cBase d u v ((nx d*j+i)%nx d) ((nx d*j+i)/nx d) = _
    rw [Nat.add_comm (nx d*j),Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hi,
      Nat.add_mul_div_left _ _ pos,Nat.div_eq_of_lt hi,zero_add]
  have low := (abs_lt.mp (abs_cBase d u v i j hd hu hv)).1
  have nn : 0 ≤ cBase d u v i j + 2^(bits-1) := by omega
  rw [h, ← Fast1184.packet_eq _ _ _ hd hu hv] at eq
  rw [digit,eq,Int.toNat_of_nonneg nn]

def negativeEntry : ℤ :=
  -8491237408510592911961629735904018985236780076199252868653611072563119069976833783146251283958465455265583783985098832237204742596934832

theorem numeric :
    (digit (Fast1184.packet 0 8 8) 0 63 63 : ℤ) =
      negativeEntry + 2^(bits-1) := by decide +kernel

theorem raw :
    cBase 0 8 8 63 63 = negativeEntry ∧ cBase 0 8 8 63 63 < 0 := by
  have h := numeric
  rw [extracted (d:=0) (u:=8) (v:=8) (by decide) (by decide) (by decide) 63 63 (by decide) (by decide),
    add_left_inj] at h
  exact ⟨h,h.trans_lt (by decide)⟩

theorem prefix_price :
    Layout.short 0 4 Shared.D170.cells 78 0 = 5601469342847850 ∧
      Layout.pick Shared.D170.cells 78 12 = 5601469342838978 := by decide +kernel

end V6Exterior
#check V6Exterior.raw
#print axioms V6Exterior.extracted
#print axioms V6Exterior.numeric
#print axioms V6Exterior.raw
#print axioms V6Exterior.prefix_price
