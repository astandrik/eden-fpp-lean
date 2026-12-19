import EdenDeferred

/-! Lower wall interface for the three mask lengths 0, 1 and 2. Adjacencies
use integer coordinates y increasing up the open wall. The four hidden
marks are ordered minus one, plus one, minus two, plus two. -/
noncomputable section
namespace EdenTri
open Finset
set_option autoImplicit false
set_option maxHeartbeats 3000000

structure Row where
  h : ℤ
  m : ℕ
  deriving DecidableEq, Repr

def Row.owns (i : Row) (x : ℤ) : Prop :=
  x = i.h ∨ x < i.h - (i.m : ℤ)

instance (i : Row) (x : ℤ) : Decidable (i.owns x) := by
  unfold Row.owns
  infer_instance

def east (i : Row) : Row := ⟨i.h+1, 0⟩

def rise (i : Row) (x : ℤ) : Row :=
  ⟨x, if x ≤ i.h+1 then 0 else if x = i.h+2 then 1 else 2⟩

def frontPay (i j : Row) : ℝ :=
  if i.m = 0 ∨ i.h ≤ j.h+1 then 0
  else if i.m = 2 ∧ j.h+2 < i.h then 2 else 3

def backPay (i j : Row) : ℝ :=
  if i.m = 2 ∧ j.h+2 < i.h then 2 else 0

def vertical (i j : Row) (f : Row → ℝ) : ℝ :=
  (∑ x ∈ Ioc i.h j.h, if j.owns x then f (rise i x) else 0) +
    frontPay i j * f ⟨i.h,0⟩ + backPay i j * f ⟨i.h,1⟩

abbrev Pt := ℤ × Fin 4
abbrev Atm := Option Pt
abbrev Weights := List (ℝ × Pt)
abbrev Rule := Row → Atm → Weights
abbrev Two := Atm → Atm → ℝ
abbrev View := Option (Row × Atm)

def ht : Atm → ℝ
  | none => 0
  | some t => t.1

def act (w : Weights) (f : Atm → ℝ) : ℝ :=
  (w.map (fun p ↦ p.1 * f (some p.2))).sum

def view (G : Rule) (f : Atm → ℝ) : View → ℝ
  | none => f none
  | some t => act (G t.1 t.2) f

def ev (G : Rule) : List Row → (Atm → ℝ) → ℝ
  | [], f => f none
  | i :: h, f => ev G h (fun a ↦ act (G i a) f)

def both (G : Rule) (l r : List Row) (b : Two) : ℝ :=
  ev G l (fun a ↦ ev G r (b a))

def price (G : Rule) (h : List Row) : ℝ := ev G h ht + 2

/-- Unused indices m > 2 can be assigned the row with index 2. -/
structure Growth (G : Rule) : Prop where
  positive : ∀ i a t, t ∈ G i a → 0 ≤ t.1
  unit : ∀ i a, act (G i a) (fun _ ↦ 1) = 1
  rises : ∀ i (x : Pt), ht (some x) ≤ act (G i (some x)) ht
  floor : ∀ (h : ℤ) a, (h : ℝ) - 2 ≤ act (G ⟨h,0⟩ a) ht

structure Glue (G : Rule) (I : Two) : Prop where
  blank : ∀ a, I none a = ht a
  symm : ∀ a b, I a b = I b a
  step : ∀ i a b, act (G i b) (I a) = act (G i a) (I b)

def inc (G : Rule) (I : Two) (i k : Row) (a b : Atm) : ℝ :=
  act (G k b) (I a) - act (G i b) (I a)

structure Accounting (G : Rule) (I J : Two) (E : Row → Two) (v : ℝ) : Prop where
  start : ∀ (p : Pt), J none (some p) = 2*v
  stop : ∀ (p : Pt), J (some p) none = 0
  split : ∀ i a b, E i a b + E i b a =
    4 * inc G I i (east i) a b -
      2 * (act (G i b) (J a) - act (G i a) (fun x ↦ J x b))

def part (G : Rule) (I : Two) (E : Row → Two) (i j : Row) (a b : Atm) : ℝ :=
  act (G j b) (fun t ↦ E i a t + 4 * vertical i j (fun k ↦ inc G I i k a t))

def contact (G : Rule) (I : Two) (E : Row → Two) (i j : Row) (a b : Atm) : ℝ :=
  part G I E i j a b + part G I E j i b a

abbrev Field := ℤ → Row

def seg (f : Field) (start : ℤ) (len : ℕ) :=
  (List.range len).map (fun k ↦ f (start+(k:ℤ)))

def inside (T : ℕ) (y : ℤ) : Prop := -(T:ℤ) ≤ y ∧ y ≤ (T:ℤ)

def neighbour (T : ℕ) (y z : ℤ) : Prop :=
  inside T z ∧ (z=y-1 ∨ z=y+1)

/-- Each nonempty set of marked rows at a common height can point to
a real donor at that height outside the set. -/
def Supported (T : ℕ) (f : Field) : Prop :=
  ∀ (x : ℤ) (a : ℤ → Prop), (∃ y, a y) →
    (∀ y, a y → inside T y ∧ (f y).h = x ∧ (f y).m ≠ 0) →
      ∃ y z, a y ∧ ¬a z ∧ neighbour T y z ∧ (f z).owns x

def Valid (T L : ℕ) (f : Field) : Prop :=
  (∀ y, inside T y →
    0 ≤ (f y).h ∧ (f y).h ≤ (L:ℤ) ∧ (f y).m ≤ 2 ∧
    ((f y).m ≠ 0 → ((f y).m : ℤ) < (f y).h) ∧ ((f y).h = L → (f y).m = 0)) ∧
  Supported T f

def Below (T L : ℕ) (f : Field) : Prop :=
  ∀ y, inside T y → (f y).h < (L:ℤ)

def cut (G : Rule) (I : Two) (E : Row → Two) (T : ℕ) (f : Field) (k : ℕ) :=
  let y := -(T:ℤ)+k
  both G (seg f (-(T:ℤ)) k).reverse (seg f (y+2) (2*T-(k+1)))
    (contact G I E (f y) (f (y+1)))

def Total (G : Rule) (I : Two) (E : Row → Two) (T : ℕ) (f : Field) :=
  ∑ k ∈ range (2*T), cut G I E T f k

def Edges (G : Rule) (E : Row → Two) (η : ℝ) : Prop :=
  ∀ i : Row, i.m ≤ 2 → ∀ x, view G (fun a ↦ E i a none) x ≤ η

end EdenTri
#check EdenTri.Total
#check EdenTri.Valid
