import PriceCells

/-! The common dyadic bound is in doubled scale. The spread term charges
the largest magnitude possible in each coordinate of the two input boxes. -/

namespace EdenPrice
set_option autoImplicit false

def SpreadBlock (d : ℕ) (C Δ : ℕ → ℕ → ℤ) (h a k b : ℕ) : Prop :=
  let m := placed g01Nodes.mid scaleT (-(d:ℤ)-61) ((h:ℤ)-d-70) a
  let r := placed g01Nodes.rad 0 (-(d:ℤ)-61) ((h:ℤ)-d-70) a
  let n := placed g01Nodes.mid scaleT (-61) ((k:ℤ)-70) b
  let s := placed g01Nodes.rad 0 (-61) ((k:ℤ)-70) b
  envelope (Finset.range (3*(133+d))) (Finset.range 399) C m r n s +
    contact (Finset.range (3*(133+d))) (Finset.range 399) Δ
      (fun i ↦ |m i| + r i) (fun j ↦ |n j| + s j) ≤ 2 * cap d

def padZ01 (d D : ℕ) (A : ℕ → ℕ → ℤ) (i j : ℕ) : ℤ :=
  if i < 3 * (D-d) then 0 else A (i - 3 * (D-d)) j

def InSpread01 (d D : ℕ) (A C Δ : ℕ → ℕ → ℤ) : Prop :=
  ∀ i < 3*(133+D), ∀ j < 399, |2 * padZ01 d D A i j - C i j| ≤ Δ i j

end EdenPrice

#check EdenPrice.SpreadBlock
#check EdenPrice.InSpread01
