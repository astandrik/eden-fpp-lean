import Q7SepLedger

/-! Two signed coordinate inequalities share a traversal. There are 128 bits per half and two guard bits in each half. -/
noncomputable section
namespace EdenQuad.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 30000000

open EdenSeven (Tree Cut)
theorem emit_linear (f g : Cut → ℤ) (u : Tree) :
    EdenSeven.emit (fun r ↦ f r + 2^128*g r) u =
      EdenSeven.emit f u + 2^128*EdenSeven.emit g u := by
  induction u with
  | piece => simp only [EdenSeven.emit];ring
  | shift k a ih => simp only [EdenSeven.emit,ih,Int.shiftLeft_eq];ring
  | branch l k r ih ir => simp only [EdenSeven.emit,ih,ir,Int.shiftLeft_eq];ring

theorem Matches.at_point {w b : ℤ} {f : ViewFn} (a : Matches w b f)
    {t : ℕ} {z : ℤ} (ht : t<416) (lo : -54 ≤ z) (hi : z ≤ 53) : |f t z| ≤ b := by
  obtain ⟨v,_,h,k⟩ := a
  rw [← k _ ht _ lo hi]
  exact h _ (by omega) _ ht

def boundField (p : ℤ) (k : ℕ) := field 110 ((p+bias).toNat >>> k)

theorem unpack_pair {x y : ℤ} {f g : ViewFn} (a : Matches x (2^107) f)
    (b : Matches y (2^107) g) (p : ℤ)
    (e : p = x + 2^128*y + (2^109+2^128*2^109)*ones)
    (t : ℕ) (ht : t<416) (z : ℤ) (lo : -54 ≤ z) (hi : z ≤ 53) :
    boundField p 0 t z - 2^109 = f t z ∧ boundField p 128 t z - 2^109 = g t z := by
  have c := (a.add (b.mul (2^128))).add (Matches.uniform (2^109+2^128*2^109))
  rw [← e] at c
  have d := c.reading (by decide +kernel) ht lo hi
  have af := abs_le.mp (a.at_point ht lo hi)
  have bg := abs_le.mp (b.at_point ht lo hi)
  have aux : digit 256 ((p+bias).toNat >>> 128) (addr t z) % 2^110 =
      (digit 256 (p+bias).toNat (addr t z) / 2^128) % 2^110 := by
    simp only [digit,Nat.shiftRight_eq_div_pow]
    rw [Nat.div_div_eq_div_mul,Nat.mul_comm (2^128),← Nat.div_div_eq_div_mul,
      Nat.mod_mod_of_dvd _ (by norm_num)]
    have fix (n : ℕ) : n / 2^128 % 2^110 = n % 2^256 / 2^128 % 2^110 := by omega
    exact fix _
  unfold boundField
  rw [field_eq _ _ _ _ (by decide) ht hi,field_eq _ _ _ _ (by decide) ht hi,aux,
    Nat.shiftRight_zero,Int.natCast_emod,Int.natCast_emod,Int.natCast_ediv,d]
  push_cast
  omega

theorem split_pair {x y : ℤ} {f g : ViewFn} (a : Matches x (2^107) f)
    (b : Matches y (2^107) g) (p : ℤ)
    (e : p = x + 2^128*y + (2^109+2^128*2^109)*ones) :
    Matches (EdenSeven.part p 0) (2^111) f ∧ Matches (EdenSeven.part p 128) (2^111) g := by
  have bound (k : ℕ) : Matches (EdenSeven.part p k) (2^111) (fun t z ↦ boundField p k t z-2^109) :=
    ((take_matches 110 ((p+bias).toNat >>> k) (by decide)).sub (Matches.uniform (2^109))).mono
      (by decide)
  exact ⟨(bound 0).congr fun t ht z hz hi ↦ (unpack_pair a b p e t ht z hz hi).1,
    (bound 128).congr fun t ht z hz hi ↦ (unpack_pair a b p e t ht z hz hi).2⟩

def applied (u : Tree) (d i : ℕ) (t : ℕ) (z : ℤ) :=
  mix (flat d 0 u) t z (fun r ↦ r.col i)

theorem relief_ok {d i : ℕ} {u : Tree} (lt : i < cols d) (safety : EdenSeven.guard u = true) :
    Matches (EdenSeven.relief u d i) (2^107) (applied u d i) :=
  charges safety (f := fun r ↦ EdenSeven.col d r i) _ (fun r ↦ cost_cap d r i lt)
    (fun _ _ _ _ ↦ rfl)

theorem twin_ok {d i : ℕ} {u : Tree} (lt : i+1 < cols d) (safety : EdenSeven.guard u = true) :
    Matches (EdenSeven.part (EdenSeven.chargePair u d i) 0) (2^111) (applied u d i) ∧
    Matches (EdenSeven.part (EdenSeven.chargePair u d i) 128) (2^111) (applied u d (i+1)) := by
  apply split_pair (relief_ok (by omega) safety) (relief_ok lt safety)
  rw [EdenSeven.chargePair,emit_linear]
  rfl

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.unpack_pair
#print axioms EdenQuad.GridFee.split_pair
#print axioms EdenQuad.GridFee.twin_ok
