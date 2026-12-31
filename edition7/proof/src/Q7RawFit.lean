import Q7RawOutput

/-! Interface consumed by the signed price projections.
The list is indexed by the low exterior. A mark on the high exterior
selects the corresponding 69-lane word, starting at height -29. -/
namespace EdenQuad.Raw
set_option autoImplicit false

structure Fitted (d m n : ℕ) (xs : List (Fin 4 → ℕ)) : Prop where
  length : xs.length = 4*(d+69)
  bound : ∀ i, (h : i<xs.length) → ∀ t : Fin 4, xs[i] t < 2^(256*69)
  spec : ∀ i, (h : i<xs.length) → ∀ (t : Fin 4) (k : ℕ), k<69 →
    digit k (xs[i] t) = (atCap d m n (inputX d i) (tag i) t k + 2^95).toNat ∧
    |atCap d m n (inputX d i) (tag i) t k| ≤ 2^95

end EdenQuad.Raw
#check EdenQuad.Raw.Fitted.length
#check EdenQuad.Raw.Fitted.bound
#check EdenQuad.Raw.Fitted.spec
#print axioms EdenQuad.Raw.Fitted.spec
