import Wall40

/-! A finite-mixture interface for a local marked measurement on an open wall.
The four tags have the order minus one, plus one, minus two, plus two. -/
noncomputable section
namespace EdenForty
open Finset
set_option autoImplicit false

abbrev Pt := ℤ × Fin 4
abbrev Atm := Option Pt
abbrev Weights := List (ℝ × Pt)
abbrev Rule := ℤ → Atm → Weights
abbrev Two := Atm → Atm → ℝ
abbrev View := Option (ℤ × Atm)

def ht : Atm → ℝ
  | none => 0
  | some t => t.1

def sq (x : Atm) : ℝ := (max (ht x - 4) 0) ^ 2

def act (w : Weights) (f : Atm → ℝ) : ℝ :=
  (w.map (fun p ↦ p.1 * f (some p.2))).sum

structure Growth (G : Rule) : Prop where
  positive : ∀ i a t, t ∈ G i a → 0 ≤ t.1
  unit : ∀ i a, act (G i a) (fun _ ↦ 1) = 1
  rises : ∀ i (x : Pt), ht (some x) ≤ act (G i (some x)) ht
  floor : ∀ (i : ℤ) a, (i : ℝ) - 2 ≤ act (G i a) ht
  flat : ∀ a, act (G 0 a) sq ≤ sq a + 4

structure Glue (G : Rule) (I : Two) : Prop where
  blank : ∀ a, I none a = ht a
  symm : ∀ a b, I a b = I b a
  step : ∀ i a b, act (G i b) (I a) = act (G i a) (I b)

def inc (G : Rule) (I : Two) (i k : ℤ) (a b : Atm) : ℝ :=
  act (G k b) (I a) - act (G i b) (I a)

structure Accounting (G : Rule) (I J : Two) (E : ℤ → Two) (v : ℝ) : Prop where
  start : ∀ (p : Pt), J none (some p) = 2*v
  stop : ∀ (p : Pt), J (some p) none = 0
  split : ∀ i a b, E i a b + E i b a =
    4 * inc G I i (i+1) a b - 2 * (act (G i b) (J a) - act (G i a) (fun x ↦ J x b))

def part (G : Rule) (I : Two) (E : ℤ → Two) (i j : ℤ) (a b : Atm) : ℝ :=
  act (G j b) (fun t ↦ E i a t + 4 * ∑ k ∈ Ioc i j, inc G I i k a t)

def contact (G : Rule) (I : Two) (E : ℤ → Two) (i j : ℤ) (a b : Atm) : ℝ :=
  part G I E i j a b + part G I E j i b a

def view (G : Rule) (f : Atm → ℝ) : View → ℝ
  | none => f none
  | some t => act (G t.1 t.2) f

structure Local (G : Rule) (I : Two) (E : ℤ → Two) (η : ℝ) : Prop where
  edge : ∀ i x, view G (fun a ↦ E i a none) x ≤ η
  pair : ∀ i j x y,
    view G (fun a ↦ view G (contact G I E i j a) y) x ≤ η

end EdenForty
