import Q7Wallet

/-! A signed correction along a word. The envelope A and the prefix test
function N have time index t and fixed reference height h. -/
noncomputable section
namespace EdenQuad.Wallet
set_option autoImplicit false

structure LagLaw (G : Rule) (w q : Charge) (ρ : ℝ)
    (u : ℤ → Atm → ℝ) (A N : ℕ → ℤ → Atm → ℝ) : Prop where
  pos : ∀ i a b, 0 ≤ w i a b
  rho : 0 < ρ
  unit : ∀ h a, 0 ≤ u h a ∧ u h a ≤ 1
  blank : ∀ t h, A t h none = 0
  final : ∀ h a, A 55 h a ≤ 1/10^24
  empty : ∀ i b, q i none b = 0
  init : ∀ i a b, q i a b = u i.h a * A 0 i.h b
  high : ∀ i (l : Row) (x : Pt) b, x.1 < l.h →
    q i (some x) b ≤ (1/50000:ℝ) * w l b (some x)
  first : ∀ h (l : Row) (x : Pt), l.h ≤ x.1 →
    ρ * u h (some x) ≤ act (G l (some x)) (N 0 h)
  move : ∀ t : ℕ, t < 55 → ∀ h (i : Row) a, i.h ≤ h+14+9*(t:ℤ) →
    ρ * N t h a ≤ act (G i a) (N (t+1) h)
  stop : ∀ t : ℕ, t < 55 → ∀ h (j : Row) b, h+14+9*(t:ℤ) < j.h →
    act (G j b) (A t h) = 0
  step : ∀ t : ℕ, t < 55 → ∀ h (j : Row) a b, j.h ≤ h+14+9*(t:ℤ) →
    N t h a * (act (G j b) (A t h) - A (t+1) h b) ≤
      ρ^(t+1) * (1/50000:ℝ) * w j a b

end EdenQuad.Wallet
