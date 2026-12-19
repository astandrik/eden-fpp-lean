import SepOper

/-! Digit extraction and one-sided truncation of a nonnegative projection. -/
noncomputable section
namespace EdenTri.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 30000000

open Finset

variable {w b : ℤ} {f : ViewFn} {t : ℕ} {z : ℤ}

theorem addr_lt (ht : t < 312) (hi : z ≤ 53) : addr t z < size := by
  unfold addr size
  omega

theorem Matches.reading (u : Matches w b f) (lt : b < 2^159)
    (ht : t < 312) (lo : -54 ≤ z) (hi : z ≤ 53) :
    (digit 160 (w+bias).toNat (addr t z):ℤ) = f t z + 2^159 := by
  obtain ⟨a,rfl,h,g⟩ := u
  let e : Plane.Expansion 160 154 312 (plane 312 a+bias).toNat :=
    Series.expansion _ _ _ _ (by decide) a (fun i l j k ↦ (h i l j k).trans_lt lt)
      (by rw [bias_eq];rfl)
  have y := e.eq
  have non : 0 ≤ e.coeff (addr t z) + 2^(160-1) := by
    have v := e.bounded _ (addr_lt ht hi)
    exact neg_le_iff_add_nonneg.mp (abs_lt.mp v).1.le
  rw [digit,y,Carry.decode (by decide) _ e.bounded _ (addr_lt ht hi),Int.toNat_of_nonneg non]
  change a ((154*t+(23+(z+54).toNat))%154) ((154*t+(23+(z+54).toNat))/154) + 2^159 = _
  rw [Nat.add_comm (154*t),Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (by omega),
    Nat.add_mul_div_left _ _ (by decide),Nat.div_eq_of_lt (by omega :
      23+(z+54).toNat<154),zero_add,g _ ht z lo hi]

def take (k : ℕ) (v : ℕ) := v &&& rep 160 (2^k-1) size
def field (k v t : ℕ) (z : ℤ) : ℤ := digit 160 (take k v) (addr t z)

theorem take_matches (k v : ℕ) (hk : k < 160) :
    Matches (take k v) (2^k) (field k v) := by
  have he : 2^k-1 < (2:ℕ)^160 :=
    Nat.sub_lt_of_lt (Nat.pow_lt_pow_right (by decide) hk)
  have hs : take k v < 2^(160*(154*312)) := masked_size (by decide) he size _
  refine ⟨_,as_plane hs,?_,fun _ _ _ _ _ ↦ rfl⟩
  intro i hi t ht
  have hb : 154*t+i < size := by unfold size;omega
  have v0 := masked_digit (by decide : 0 < 160) he v hb
  rw [abs_of_nonneg (Int.natCast_nonneg _)]
  exact_mod_cast v0.trans (Nat.sub_le _ _)

theorem field_eq (k v t : ℕ) (z : ℤ) (hk : k < 160) (ht : t < 312) (hz : z ≤ 53) :
    field k v t z = (digit 160 v (addr t z) % 2^k:ℕ) := by
  have he : 2^k-1 < (2:ℕ)^160 :=
    Nat.sub_lt_of_lt (Nat.pow_lt_pow_right (by decide) hk)
  have eq := place_digit he (addr_lt ht hz)
  rw [field,take,rep_eq (by decide) he,digit,Nat.shiftRight_and_distrib,Nat.and_mod_two_pow]
  unfold digit at eq
  rw [eq,Nat.and_two_pow_sub_one_eq_mod]
  rfl

def scaled (w : ℤ) : ℕ := take 56 ((w+bias).toNat >>> 71)

theorem Matches.scale (u : Matches w b f) (lt : b < 2^159)
    (h : ∀ t < 312, ∀ z, -54 ≤ z → z ≤ 53 → 0 ≤ f t z ∧ f t z < 2^127) :
    Matches (scaled w) (2^56) (fun t z ↦ f t z / 2^71) := by
  refine (take_matches 56 _ (by decide)).congr ?_
  intro i hi x hx h0
  rw [field_eq _ _ _ _ (by decide) hi h0]
  have e := u.reading lt hi hx h0
  have d : digit 160 ((w+bias).toNat >>> 71) (addr i x) % 2^56 =
      (digit 160 (w+bias).toNat (addr i x) / 2^71) % 2^56 := by
    simp only [digit,Nat.shiftRight_eq_div_pow]
    rw [Nat.div_div_eq_div_mul,Nat.mul_comm (2^71),← Nat.div_div_eq_div_mul,
      Nat.mod_mod_of_dvd _ (by norm_num)]
    have fix (n : ℕ) : n / 2^71 % 2^56 = n % 2^160 / 2^71 % 2^56 := by omega
    exact fix _
  rw [d,Int.natCast_emod,Int.natCast_ediv,e]
  push_cast
  have r := h _ hi _ hx h0
  omega

end EdenTri.GridFee
#print axioms EdenTri.GridFee.Matches.reading
#print axioms EdenTri.GridFee.take_matches
#print axioms EdenTri.GridFee.Matches.scale
