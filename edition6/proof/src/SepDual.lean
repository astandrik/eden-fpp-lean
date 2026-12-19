import SepLedger

/-! Two signed coordinate inequalities share a traversal. There are 80 bits per half and two guard bits in each half. -/
noncomputable section
namespace EdenTri.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 30000000

open EdenSix (Tree Cut)
theorem emit_linear (f g : Cut → ℤ) (u : Tree) :
    EdenSix.emit (fun r ↦ f r + 2^80*g r) u =
      EdenSix.emit f u + 2^80*EdenSix.emit g u := by
  induction u with
  | piece => simp only [EdenSix.emit];ring
  | shift k a ih => simp only [EdenSix.emit,ih,Int.shiftLeft_eq];ring
  | branch l k r ih ir => simp only [EdenSix.emit,ih,ir,Int.shiftLeft_eq];ring

theorem Matches.at_point {w b : ℤ} {f : ViewFn} (a : Matches w b f)
    {t : ℕ} {z : ℤ} (ht : t<312) (lo : -54 ≤ z) (hi : z ≤ 53) : |f t z| ≤ b := by
  obtain ⟨v,_,h,k⟩ := a
  rw [← k _ ht _ lo hi]
  exact h _ (by omega) _ ht

def boundField (p : ℤ) (k : ℕ) := field 78 ((p+bias).toNat >>> k)

theorem unpack_pair {x y : ℤ} {f g : ViewFn} (a : Matches x (2^75) f)
    (b : Matches y (2^75) g) (p : ℤ)
    (e : p = x + 2^80*y + (2^77+2^80*2^77)*ones)
    (t : ℕ) (ht : t<312) (z : ℤ) (lo : -54 ≤ z) (hi : z ≤ 53) :
    boundField p 0 t z - 2^77 = f t z ∧ boundField p 80 t z - 2^77 = g t z := by
  have c := (a.add (b.mul (2^80))).add (Matches.uniform (2^77+2^80*2^77))
  rw [← e] at c
  have d := c.reading (by decide +kernel) ht lo hi
  have af := abs_le.mp (a.at_point ht lo hi)
  have bg := abs_le.mp (b.at_point ht lo hi)
  have aux : digit 160 ((p+bias).toNat >>> 80) (addr t z) % 2^78 =
      (digit 160 (p+bias).toNat (addr t z) / 2^80) % 2^78 := by
    simp only [digit,Nat.shiftRight_eq_div_pow]
    rw [Nat.div_div_eq_div_mul,Nat.mul_comm (2^80),← Nat.div_div_eq_div_mul,
      Nat.mod_mod_of_dvd _ (by norm_num)]
    have fix (n : ℕ) : n / 2^80 % 2^78 = n % 2^160 / 2^80 % 2^78 := by omega
    exact fix _
  unfold boundField
  rw [field_eq _ _ _ _ (by decide) ht hi,field_eq _ _ _ _ (by decide) ht hi,aux,
    Nat.shiftRight_zero,Int.natCast_emod,Int.natCast_emod,Int.natCast_ediv,d]
  push_cast
  omega

theorem split_pair {x y : ℤ} {f g : ViewFn} (a : Matches x (2^75) f)
    (b : Matches y (2^75) g) (p : ℤ)
    (e : p = x + 2^80*y + (2^77+2^80*2^77)*ones) :
    Matches (EdenSix.part p 0) (2^79) f ∧ Matches (EdenSix.part p 80) (2^79) g := by
  have bound (k : ℕ) : Matches (EdenSix.part p k) (2^79) (fun t z ↦ boundField p k t z-2^77) :=
    ((take_matches 78 ((p+bias).toNat >>> k) (by decide)).sub (Matches.uniform (2^77))).mono
      (by decide)
  exact ⟨(bound 0).congr fun t ht z hz hi ↦ (unpack_pair a b p e t ht z hz hi).1,
    (bound 80).congr fun t ht z hz hi ↦ (unpack_pair a b p e t ht z hz hi).2⟩

def applied (u : Tree) (d i : ℕ) (t : ℕ) (z : ℤ) :=
  mix (flat d 0 u) t z (fun r ↦ r.col i)

theorem relief_ok {d i : ℕ} {u : Tree} (lt : i < cols d) (safety : EdenSix.guard u = true) :
    Matches (EdenSix.relief u d i) (2^75) (applied u d i) :=
  charges safety (f := fun r ↦ EdenSix.col d r i) _ (fun r ↦ cost_cap d r i lt)
    (fun _ _ _ _ ↦ rfl)

theorem twin_ok {d i : ℕ} {u : Tree} (lt : i+1 < cols d) (safety : EdenSix.guard u = true) :
    Matches (EdenSix.part (EdenSix.chargePair u d i) 0) (2^79) (applied u d i) ∧
    Matches (EdenSix.part (EdenSix.chargePair u d i) 80) (2^79) (applied u d (i+1)) := by
  apply split_pair (relief_ok (by omega) safety) (relief_ok lt safety)
  rw [EdenSix.chargePair,emit_linear]
  rfl

end EdenTri.GridFee
#print axioms EdenTri.GridFee.unpack_pair
#print axioms EdenTri.GridFee.split_pair
#print axioms EdenTri.GridFee.twin_ok
