import Q7Machine

/-! The free scalar walk has finite symmetric increments. Above 3 positive and
negative marks can be paired at the current level. Above 9 the next
distribution then evolves exactly as the scalar walk. -/
noncomputable section
namespace EdenQuad
open Finset
set_option autoImplicit false

def ground : Row := ⟨0,0⟩

def stencil : Finset ℤ := Icc (-9) 9

def variance (p : ℤ → ℝ) : ℝ := ∑ z ∈ stencil, p z * (z:ℝ)^2

def tail (t : ℤ) : Atm → ℝ
  | none => 0
  | some a => if t < a.1 then 1 else 0

def weight (x : ℤ) (r : Fin 4) (a : Atm) : ℝ :=
  if a = some (x,r) then 1 else 0

def freeTail (p : ℤ → ℝ) (x t : ℤ) : ℝ :=
  ∑ z ∈ stencil, p z * (if t < x+z then 1 else 0)

def nextTail (G : Rule) (x : ℤ) (r : Fin 4) (t : ℤ) : ℝ :=
  act (G ground (some (x,r))) (tail t)

structure StencilLaw (p : ℤ → ℝ) : Prop where
  positive : ∀ z ∈ stencil, 0 ≤ p z
  unit : ∑ z ∈ stencil, p z = 1
  symm : ∀ z ∈ stencil, p (-z) = p z

structure Flat (G : Rule) (p : ℤ → ℝ) : Prop where
  start : ∀ t : ℤ, 9 ≤ t → act (G ground none) (tail t) = 0
  neutral : ∀ (a : Atm) (x : ℤ), 4 ≤ x →
    act (G ground a) (weight x 0) = act (G ground a) (weight x 1) ∧
    act (G ground a) (weight x 2) = act (G ground a) (weight x 3)
  low : ∀ x t : ℤ, x ≤ 3 → 9 ≤ t → ∀ r, nextTail G x r t = freeTail p x t
  high : ∀ x t : ℤ, 4 ≤ x → 9 ≤ t →
    nextTail G x 0 t + nextTail G x 1 t = 2 * freeTail p x t ∧
    nextTail G x 2 t + nextTail G x 3 t = 2 * freeTail p x t

structure FlatSteps (G : Rule) (p : ℤ → ℝ) : Prop where
  start : ∀ t : ℤ, 9 ≤ t → act (G ground none) (tail t) = 0
  carry : ∀ (a : Atm) (t : ℤ), 9 ≤ t →
    act (G ground a) (fun b ↦ act (G ground b) (tail t)) =
      ∑ z ∈ stencil, p z * act (G ground a) (tail (t-z))

end EdenQuad
#check EdenQuad.Flat
#check EdenQuad.FlatSteps
