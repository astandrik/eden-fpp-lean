import TrTransmit

/-! Shift one nearest row across the price, twice with exterior arguments
and once at the central pair. A missing exterior gives a full unit. -/
noncomputable section
namespace EdenTri.Cash
open Paid
set_option autoImplicit false
set_option maxHeartbeats 4000000

abbrev W : Two := lookup false

theorem transpose (u v : Weights) (f : Two) :
    act u (fun a ↦ act v (f a)) = act v (fun b ↦ act u (fun a ↦ f a b)) := by
  induction u with
  | nil =>
    have q : act v (fun _ ↦ 0) = 0 := by simp [act]
    simp only [act,List.map_nil,List.sum_nil]
    exact q.symm
  | cons p u ih =>
    have h (g : Atm → ℝ) :
        act (p::u) g = p.1*g (some p.2) + act u g := by simp [act]
    simp only [h,act_add,act_mul,ih]

theorem basic (i j : Row) (a b : Atm) :
    1-2*beta ≤ act (G i b) (W a) + act (G j a) (W b) := by
  unfold W
  linarith only [one i a b,one j b a,(profit true).symm a b]

theorem move (i j : Row) (a b : Atm) :
    act (G j a) (fun x ↦ W x b) ≤ act (G i b) (W a)+2*beta := by
  have eq : act (G j a) (W b) + act (G j a) (fun x ↦ W x b) = 1 := by
    rw [← act_add]
    have l : (fun x ↦ W b x + W x b) = fun _ ↦ (1:ℝ) :=
      funext fun x ↦ (profit false).symm b x
    rw [l,act_const growth]
  linarith only [eq,basic i j a b]

theorem push (i j l r : Row) (a b : Atm) :
    act (G r b) (fun y ↦ act (G l a) (fun x ↦ act (G j y) (W x))) ≤
      triple G i j (some r) b (W a) + 2*beta := by
  have h (y : Atm) :
      act (G l a) (fun x ↦ act (G j y) (W x)) ≤
      act (G j y) (fun z ↦ act (G i z) (W a))+2*beta := by
    rw [transpose _ _ W]
    have t := act_mono (G j y) (growth.positive _ _)
      (f := fun z ↦ act (G l a) (fun x ↦ W x z))
      (g := fun z ↦ act (G i z) (W a)+2*beta) (fun p ↦ move i l a (some p))
    rw [act_add,act_const growth] at t
    exact t
  have t := act_mono (G r b) (growth.positive _ _)
    (f := fun y ↦ act (G l a) (fun x ↦ act (G j y) (W x)))
    (g := fun y ↦ act (G j y) (fun z ↦ act (G i z) (W a))+2*beta) (fun p ↦ h (some p))
  rw [act_add,act_const growth] at t
  exact t

theorem internal (i j l r : Row) (a b : Atm) :
    -(6*beta) ≤ allowance G W i j (some l) (some r) a b := by
  have h (y : Atm) :
      1-2*beta ≤ act (G l a) (fun x ↦ act (G j y) (W x)) +
        act (G l a) (fun x ↦ act (G i x) (W y)) := by
    have c := act_mono (G l a) (growth.positive _ _)
      (f := fun _ ↦ 1-2*beta) (g := fun x ↦ act (G j y) (W x) + act (G i x) (W y))
      (fun p ↦ basic j i (some p) y)
    rw [act_const growth,act_add] at c
    exact c
  have c := act_mono (G r b) (growth.positive _ _)
    (f := fun _ ↦ 1-2*beta)
    (g := fun y ↦ act (G l a) (fun x ↦ act (G j y) (W x)) +
        act (G l a) (fun x ↦ act (G i x) (W y))) (fun p ↦ h (some p))
  rw [act_const growth,act_add,transpose _ _ (fun y x ↦ act (G i x) (W y))] at c
  unfold allowance
  linarith only [c,push i j l r a b,push j i r l b a]

theorem alone (i j : Row) (l : Option Row) (b : Atm) :
    triple G i j l b (W none) = 1 := by
  have h (z : Atm) : act (G i z) (W none) = 1 :=
    (act_congr _ (g := fun _ ↦ 1) (fun _ _ ↦ rfl)).trans (act_const growth _ _ _)
  cases l <;> simp only [triple,pass,h,act_const growth]

theorem pos (i j : Row) (a b : Atm) : 0 ≤ triple G i j none b (W a) := by
  have h (z : Atm) : 0 ≤ act (G i z) (W a) := by
    have q := act_mono (G i z) (growth.positive _ _) (f := fun _ ↦ 0) (g := W a)
      (fun _ ↦ ((profit false).bounds _ _).1)
    rwa [act_const growth] at q
  have q := act_mono (G j b) (growth.positive _ _) (f := fun _ ↦ 0)
    (g := fun z ↦ act (G i z) (W a)) (fun _ ↦ h _)
  rw [act_const growth] at q
  exact q

theorem low (i j : Row) (l r : Option Row) (a b : Atm) (ok : PairOK i j l r a b) :
    -(6*beta) ≤ allowance G W i j l r a b := by
  cases l with
  | none =>
    have h : a = none := ok.lSide
    rw [allowance,h,alone]
    linarith only [pos j i b none,bp]
  | some l =>
    cases r with
    | none =>
      have h : b = none := ok.rSide
      rw [allowance,h,alone]
      linarith only [pos i j a none,bp]
    | some r => exact internal i j l r a b

end EdenTri.Cash
#check EdenTri.Cash.low
#print axioms EdenTri.Cash.low
