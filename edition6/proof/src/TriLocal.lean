import TriMachine

/-! Local four-row interface. i,j are the central pair. The optional exterior
rows l,r carry incoming atoms a,b immediately before their insertions. At
a physical end there is no fictional row and the input is blank. -/
noncomputable section
namespace EdenTri
set_option autoImplicit false

def SupportFloor (G : Rule) : Prop :=
  ∀ i : Row, i.m ≤ 2 → ∀ a u, u ∈ G i a → 0 < u.1 → i.h-2 ≤ u.2.1

def Strong (i : Row) (a : Atm) : Prop :=
  i.m = 0 ∨ ∃ p : Pt, a = some p ∧ i.h ≤ p.1 + 2

def Donor (h : ℤ) (l : Option Row) (a : Atm) : Prop :=
  ∃ i : Row, l = some i ∧ i.owns h ∧ Strong i a

def SideOK (i : Row) (l : Option Row) (a : Atm) : Prop :=
  match l with
  | none => a = none
  | some s => s.m ≤ 2 ∧ (Strong s a ∨ i.owns s.h)

structure PairOK (i j : Row) (l r : Option Row) (a b : Atm) : Prop where
  left : i.m ≤ 2
  right : j.m ≤ 2
  lSide : SideOK i l a
  rSide : SideOK j r b
  lNeed : i.m ≠ 0 → j.owns i.h ∨ Donor i.h l a
  rNeed : j.m ≠ 0 → i.owns j.h ∨ Donor j.h r b
  common : i.m ≠ 0 → j.m ≠ 0 → i.h = j.h → Donor i.h l a ∨ Donor j.h r b

structure EdgeOK (i : Row) (l : Option Row) (a : Atm) : Prop where
  bound : i.m ≤ 2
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

end EdenTri
#check EdenTri.PairTests
#check EdenTri.EndTests
#check EdenTri.SupportFloor
