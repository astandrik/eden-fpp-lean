import Q7LagStep

/-! Prefix minima at the lowest input height allow all lower inputs with
the same stored law, including a blank. -/
namespace EdenQuad.Propagate
open Paid Gain
set_option autoImplicit false
set_option maxRecDepth 40000
set_option maxHeartbeats 12000000
set_option exponentiation.threshold 750000

def Minor (b l : Tape) : Prop :=
  ∀ s : Fin 4, ∀ k : Fin 560,
    slot l k.val s ≤ slot b k.val s ∧ slot l k.val s ≤ 0 ∧
    (0 < k.val → slot l k.val s ≤ slot l (k.val-1) s)

theorem low_slot {b l : Tape} (h : Minor b l) (s : Fin 4)
    {k m : ℕ} (hm : m < 560) (le : k ≤ m) :
    slot l m s ≤ slot b k s := by
  induction m with
  | zero =>
    obtain rfl : k=0 := by omega
    exact (h s ⟨0,hm⟩).1
  | succ m ih =>
    by_cases eq : k=m+1
    · subst k
      exact (h s ⟨m+1,hm⟩).1
    exact ((h s ⟨m+1,hm⟩).2.2 (by dsimp;omega)).trans (ih (by omega) (by omega))

theorem low_point {b l : Tape} (h : Minor b l) (s : Fin 4)
    {x y : ℤ} (hx : -32 ≤ x) (ux : x ≤ 527) (le : y ≤ x) :
    val l (x,s) ≤ val b (y,s) ∧ val l (x,s) ≤ 0 := by
  have m : (x+32).toNat < 560 := by omega
  simp only [val,if_pos (show -32 ≤ x ∧ x ≤ 527 from ⟨hx,ux⟩)]
  have h0 : slot l (x+32).toNat s ≤ 0 := (h s ⟨_,m⟩).2.1
  refine ⟨?_,h0⟩
  split
  · exact low_slot h s m (by omega)
  · exact h0

def TestGrid (t : ℕ) (a b l : Tape) (c : ℤ) : Prop :=
  ∀ u : Msk, ∀ k : Fin 26, ∀ s : Fin 4,
    test t a (if k.val=0 then l else b) c u ((k.val:ℤ)-12,s) = true

structure Step (t : ℕ) (a b : Tape) : Prop where
  first : Safe t a
  second : Safe (t+1) b
  witness : ∃ l c, Safe 60 l ∧ Minor b l ∧ Bound c t ∧ TestGrid t a b l c

inductive Chain : ℕ → ℕ → Tape → Tape → Prop
  | nil (t : ℕ) (a : Tape) : Chain t 0 a a
  | cons {t n : ℕ} {a b c : Tape} : Step t a b → Chain (t+1) n b c →
      Chain t (n+1) a c

def num (a : Tape) (u : Msk) (p : Pt) (j : ℤ) :=
  score01 (table01 u (some p)) (fun q ↦ val a (j + q.1,q.2))

theorem on_grid {t : ℕ} {a b l : Tape} {c : ℤ} (ht : t < 55)
    (sa : Safe t a) (sb : Safe (t+1) b) (sl : Safe 60 l) (bound : Bound c t)
    (h : TestGrid t a b l c)
    (u : Msk) (s : Fin 4) (d j : ℤ) (ld : -12 ≤ d) (hd : d ≤ 13)
    (lj : -16 ≤ j) (hj : j ≤ (radius t:ℤ)+2) :
    num a u (d,s) j ≤ (den01:ℤ) *
      (val (if d = -12 then l else b) (j+d,s) + cut u (d,s) c) := by
  let i : Fin 26 := ⟨(d+12).toNat,by omega⟩
  have e : (i.val:ℤ)-12 = d := by dsimp [i];omega
  have ed : i.val = 0 ↔ d = -12 := by omega
  have k := h u i s
  rw [e,if_congr ed rfl rfl] at k
  let x := if d = -12 then l else b
  have z : ∃ r, Safe r x := by
    unfold x
    split
    · exact ⟨_,sl⟩
    · exact ⟨_,sb⟩
  obtain ⟨r,hr⟩ := z
  have z0 := decoded ht sa hr bound u (d,s) ld hd k (j+16).toNat
    (by unfold limit;omega)
  rw [net,show (((j+16).toNat:ℤ)-16)=j by omega] at z0
  exact sub_nonneg.mp z0

end EdenQuad.Propagate
#print axioms EdenQuad.Propagate.low_point
#print axioms EdenQuad.Propagate.on_grid
