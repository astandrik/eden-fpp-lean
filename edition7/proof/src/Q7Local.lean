import Q7Machine

/-! Local four-row interface. i,j are the central pair. The optional exterior
rows l,r carry incoming atoms a,b immediately before their insertions. At
a physical end there is no fictional row and the input is blank. -/
noncomputable section
namespace EdenQuad
set_option autoImplicit false

def SupportFloor (G : Rule) : Prop :=
  ∀ i : Row, i.m ≤ 3 → ∀ a u, u ∈ G i a → 0 < u.1 → i.h-2 ≤ u.2.1

def Strong (i : Row) (a : Atm) : Prop :=
  i.m = 0 ∨ ∃ p : Pt, a = some p ∧
    (if i.m = 3 then i.h ≤ p.1 + 3 else i.h ≤ p.1 + 2)

def Donor (h : ℤ) (l : Option Row) (a : Atm) : Prop :=
  ∃ i : Row, l = some i ∧ i.owns h ∧ Strong i a

def SideOK (i : Row) (l : Option Row) (a : Atm) : Prop :=
  match l with
  | none => a = none
  | some s => s.m ≤ 3 ∧ (Strong s a ∨ if s.m = 3 then s.h ≤ i.h+1 else i.owns s.h)

def Front (i : Row) : Prop := i.m = 1 ∨ i.m = 2

def Rear (i j : Row) (l : Option Row) : Prop :=
  i.m = 3 → j.h ≤ i.h-2 → ∃ s : Row, l = some s ∧ i.h ≤ s.h+1

structure PairOK (i j : Row) (l r : Option Row) (a b : Atm) : Prop where
  left : i.m ≤ 3
  right : j.m ≤ 3
  lSide : SideOK i l a
  rSide : SideOK j r b
  lNeed : Front i → j.owns i.h ∨ Donor i.h l a
  rNeed : Front j → i.owns j.h ∨ Donor j.h r b
  common : Front i → Front j → i.h = j.h → Donor i.h l a ∨ Donor j.h r b
  lRear : Rear i j l
  rRear : Rear j i r

structure EdgeOK (i : Row) (l : Option Row) (a : Atm) : Prop where
  bound : i.m ≤ 3
  side : SideOK i l a
  need : i.m ≠ 0 → Donor i.h l a

def pass (G : Rule) (l : Option Row) (a : Atm) (φ : Atm → ℝ) : ℝ :=
  match l with
  | none => φ a
  | some s => act (G s a) φ

def edgeValue (G : Rule) (E : Row → Two) (i : Row) (l : Option Row) (a : Atm) : ℝ :=
  pass G l a (fun x ↦ E i x none)

def pairValue (G : Rule) (I : Two) (E : Row → Two)
    (i j : Row) (l r : Option Row) (a b : Atm) : ℝ :=
  pass G l a (fun x ↦ pass G r b (contact G I E i j x))

def triple (G : Rule) (i j : Row) (r : Option Row) (b : Atm) (φ : Atm → ℝ) : ℝ :=
  pass G r b (fun w ↦ act (G j w) (fun z ↦ act (G i z) φ))

def allowance (G : Rule) (W : Two)
    (i j : Row) (l r : Option Row) (a b : Atm) : ℝ :=
  triple G i j r b (W a) + triple G j i l a (W b) - 1

def EndTests (G : Rule) (E : Row → Two) (η : ℝ) : Prop :=
  ∀ i l a, EdgeOK i l a → edgeValue G E i l a ≤ η

def PairTests (G : Rule) (I W : Two) (E : Row → Two) (ε lam : ℝ) : Prop :=
  ∀ i j l r a b, PairOK i j l r a b →
    pairValue G I E i j l r a b ≤ ε + lam * allowance G W i j l r a b

structure Profit (W : Two) : Prop where
  bounds : ∀ a b, 0 ≤ W a b ∧ W a b ≤ 1
  symm : ∀ a b, W a b + W b a = 1

def exterior : Row := ⟨-100,0⟩

structure OuterLaw (G : Rule) (E : Row → Two) : Prop where
  mean : ∀ p : Pt, -2 ≤ p.1 → act (G exterior (some p)) ht = ht (some p)
  zero : ∀ p : Pt, -2 ≤ p.1 → E exterior (some p) none = 0

open scoped Classical in
def outer (T : ℕ) (f : Field) (z : ℤ) : Option Row :=
  if inside T z then some (f z) else none

open scoped Classical in
def RealInput (T : ℕ) (f : Field) (z : ℤ) (a : Atm) : Prop :=
  if inside T z then ∃ p : Pt, a = some p ∧ (f z).h-2 ≤ p.1 else a = none

structure Admissible (T : ℕ) (f : Field) : Prop where
  size : ∀ y, inside T y → (f y).m ≤ 3
  pair : ∀ y, inside T y → inside T (y+1) → ∀ a b,
    RealInput T f (y-2) a → RealInput T f (y+3) b →
    PairOK (f y) (f (y+1)) (outer T f (y-1)) (outer T f (y+2)) a b

end EdenQuad
#check EdenQuad.PairTests
#check EdenQuad.EndTests
#check EdenQuad.SupportFloor
