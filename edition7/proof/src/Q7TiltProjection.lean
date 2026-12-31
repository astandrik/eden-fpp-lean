import Q7TiltLaw
import Q7TiltMinor
import Q7SepWindow

/-! The three prices on a side are matched in the opposite order to the
    three heights on the other side. Every discarded tail term has a
    nonnegative coefficient. -/
noncomputable section
namespace EdenQuad.Tilt
open Paid Cash GridFee
open Gain (ap compare times charge)
set_option autoImplicit false
set_option maxRecDepth 22000
set_option maxHeartbeats 7000000

def h2 (l i : Row) (a : Atm) := ap l a (fun t ↦ ap i t atHeight)

theorem oriented (i j l r : Row) (a b : Atm) :
    height i a * ap r b (fun x ↦ ap j x (alpha i)) +
    h2 r j b * gainAt l a + ap r b (height i) * ap l a (alpha i) ≤
    Wallet.side G charge i j (some l) (some r) a b := by
  have first (x : Atm) :
      ap j x (fun u ↦ height i a * alpha i u + atHeight u * gainAt l a) +
      ap l a (fun y ↦ height i x * alpha i y) ≤
      ap j x (fun u ↦ charge i a u + charge l u a) +
      ap l a (fun y ↦ charge i x y) :=
    add_le_add (Gain.compare j x fun u ↦ add_le_add (income i a u) (globalStep l u a))
      (Gain.compare l a fun y ↦ income i x y)
  have h := Gain.compare r b
    (f := fun x ↦ ap j x (fun u ↦ height i a * alpha i u + atHeight u * gainAt l a) +
      ap l a (fun y ↦ height i x * alpha i y))
    (g := fun x ↦ ap j x (fun u ↦ charge i a u + charge l u a) +
      ap l a (fun y ↦ charge i x y)) first
  simp only [Gain.add,Gain.mul,times] at h
  simp only [Wallet.side,Wallet.outside,pass,act_add]
  exact h

def Bounded (t : ℤ) (f : ℝ) (c : ℝ) : Prop := 0 ≤ t ∧ (t:ℝ) ≤ f * c

theorem via_any {g : Atm → ℝ} {f : Pt → ℤ} {c : ℝ}
    (h : ∀ q, Bounded (f q) (g (some q)) c) (i : Row) (p : Pt) :
    Bounded (via i p f) (ap i (some p) g) c := by
  constructor
  · exact Int.ediv_nonneg (cost_nonneg _ fun q _ ↦ (h _).1) Kp.le
  apply le_of_mul_le_mul_right _ kpos
  rw [ap_eq,← prob_mul]
  refine (divNat _ _ Kp).trans (weighted ?_)
  intro v _
  have z := h (GridFee.slide (max p.1 i.h) v.2)
  exact ⟨z.2,le_trans (by exact_mod_cast z.1) z.2⟩

theorem cut_any {g : Atm → ℝ} {f : Pt → ℤ} {c : ℝ}
    (h : ∀ q, Bounded (f q) (g (some q)) c) (i : Row) (p : Pt) :
    Bounded (Tri.second i f p) (ap i (some p) g) c := by
  have z := via_any h i p
  unfold Tri.second
  split
  · exact ⟨le_refl _,(Int.cast_le.mpr z.1).trans z.2⟩
  exact z

def unitFee : ℝ := A * Tilt.fee

theorem gain_input (i : Row) (p : Pt) : Bounded (profit i p) (alpha i (some p)) unitFee := by
  have b := profit_bound i p
  exact ⟨b.1,b.2.trans_eq (mul_assoc _ _ _)⟩

theorem cast_pos {a : ℤ} (z : 0 ≤ a) : (0:ℝ) ≤ a := by exact_mod_cast z

theorem first_ok (i : Row) (p : Pt) :
    Bounded (Tri.first profit i p) (gainAt i (some p)) unitFee := by
  have a := gain_input i p
  have b := rad_bound i.h.natAbs
  refine ⟨Int.ediv_nonneg (mul_nonneg a.1 b.1) Kp.le,?_⟩
  apply le_of_mul_le_mul_right _ kpos
  refine (divNat _ _ Kp).trans ?_
  rw [Int.cast_mul]
  have v := mul_le_mul a.2 b.2 (cast_pos b.1) ((cast_pos a.1).trans a.2)
  refine v.trans_eq ?_
  rw [gainAt,Gain.decay]
  ring

theorem product {v w : ℤ} {a b c d : ℝ}
    (left : Bounded v a c) (right : Bounded w b d) :
    (v:ℝ)*w ≤ (d*c)*(b*a) :=
  (mul_le_mul left.2 right.2 (cast_pos right.1)
    ((cast_pos left.1).trans left.2)).trans_eq (by ring)

def pack (i j l : Row) (p : Pt) := Tri.six profit tilt i j l p

theorem row (i j l r : Row) (p q : Pt) :
    (pack i j l p 0:ℝ) * pack j i r q 3 +
    (pack i j l p 1:ℝ) * pack j i r q 4 +
    (pack i j l p 5:ℝ) * pack j i r q 2 ≤
      K * unitFee * Wallet.side G charge i j (some l) (some r) (some p) (some q) := by
  have e0 (a : Pt) : Bounded (tilt a.1) (atHeight (some a)) K := tilt_bound _
  have e1 (a : Pt) : Bounded (tilt (a.1-i.h)) (height i (some a)) K := tilt_bound _
  have a := product (first_ok l p) (via_any (g:=fun t ↦ ap j t atHeight)
    (cut_any e0 j) r q)
  have b := product (via_any (gain_input i) l p) (via_any e1 r q)
  have c := product (via_any (g:=fun t ↦ ap j t (alpha i))
    (cut_any (gain_input i) j) r q) (e1 p)
  have zh := mul_le_mul_of_nonneg_left (oriented i j l r (some p) (some q))
    (show (0:ℝ) ≤ K*unitFee by norm_num [unitFee,K,A,Tilt.fee])
  rw [h2] at zh
  change (Tri.first profit l p:ℝ) * via r q (Tri.second j (fun a ↦ tilt a.1)) +
    (via l p (profit i):ℝ) * via r q (fun a ↦ tilt (a.1-i.h)) +
    (tilt (p.1-i.h):ℝ) * via r q (Tri.second j (profit i)) ≤ _
  linarith only [a,b,c,zh]

theorem payment (i j l r : Row) (p q : Pt) :
    (Tri.cross (pack i j l p) (pack j i r q):ℝ) ≤
      K*A*Tilt.fee*Wallet.six G charge i j (some l) (some r) (some p) (some q) := by
  have a := row i j l r p q
  have b := row j i r l q p
  unfold unitFee at a b
  rw [Tri.cross,Wallet.six]
  push_cast
  linarith only [a,b]
end EdenQuad.Tilt
#print axioms EdenQuad.Tilt.oriented
#print axioms EdenQuad.Tilt.first_ok
#print axioms EdenQuad.Tilt.payment
