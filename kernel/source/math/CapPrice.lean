import WideFields
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring

/-! Literal one-sided, signed price condition on 640-bit source and successor words. -/
namespace EdenCap

def price (w m : ℕ) : ℕ := (w >>> (320+40*m)) % (2^31)

def PriceOK (w len : ℕ) (groups dst : ℕ → ℕ) (m : ℕ) : Prop :=
  (1000000000 : ℤ) + ∑ j ∈ Finset.range len,
    (WideGeo.rate (groups j) m : ℤ) *
      ((price (dst j) (WideGeo.move (groups j) m) : ℤ) -
        (if WideGeo.adv (groups j) then (434953314 : ℤ) else 0) - (price w m : ℤ)) ≤ 0

end EdenCap
