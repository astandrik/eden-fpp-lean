import Q7SepSupply
import Q7Channels

/-! The charge interface shared by the supplementary left-ray checks
and the analytic three-payment comparison. -/
noncomputable section
namespace EdenQuad.Tri
open GridFee
set_option autoImplicit false

abbrev Six := Fin 6 → ℤ
abbrev Alpha := Row → Pt → ℤ
abbrev Height := ℤ → ℤ

/-- Each price has scale Aλ. The opponent's three heights have scale K.
The floor on the outer component uses the original, untilted decay. -/
def first (alpha : Alpha) (l : Row) (p : Pt) : ℤ :=
  alpha l p * rad l.h.natAbs / K

/-- This optional upper cut only decreases a nonnegative payment. -/
def second (i : Row) (f : Pt → ℤ) (p : Pt) : ℤ :=
  if 53 < p.1 then 0 else via i p f

def six (alpha : Alpha) (tilt : Height) (i j l : Row) (p : Pt) : Six :=
  ![first alpha l p,
    via l p (alpha i),
    via l p (second i (alpha j)),
    via l p (second i (fun v ↦ tilt v.1)),
    via l p (fun v ↦ tilt (v.1-j.h)),
    tilt (p.1-i.h)]

def lookup (alpha : Alpha) (tilt : Height) (i j : Row) (t : ℕ) (z : ℤ) : Six :=
  six alpha tilt i j (gate t z) (pin t z)

def cross (a b : Six) : ℤ :=
  (a 0*b 3 + a 1*b 4 + a 2*b 5) + (a 3*b 0 + a 4*b 1 + a 5*b 2)

def Tests (alpha : Alpha) (tilt : Height) : Prop :=
  ∀ d m n : ℕ, Raw.central d m n →
    ∀ g : Bool, chosen d m n g →
    ∀ t : ℕ, t < 416 → ∀ z : ℤ,
    admiss (GridFee.left d m) (must (GridFee.left d m) (GridFee.right n) (!g)) t z →
    ∀ u : ℕ, u < 416 → ∀ w : ℤ,
    admiss (GridFee.right n) (must (GridFee.right n) (GridFee.left d m) g) u w →
    mass (gate t z) (pin t z) (fun a ↦ mass (gate u w) (pin u w) (entry d m n a)) ≤
      E*K^2 + K * cross
        (lookup alpha tilt (GridFee.left d m) (GridFee.right n) t z)
        (lookup alpha tilt (GridFee.right n) (GridFee.left d m) u w)

def DataOK (alpha : Alpha) (tilt : Height) : Prop :=
  (∀ i p, 0 ≤ alpha i p ∧ alpha i p ≤ K) ∧
  (∀ i p, i.h+13 ≤ p.1 → alpha i p = 0) ∧
  (∀ x, 0 ≤ tilt x ∧ tilt x ≤ K)

end EdenQuad.Tri
#print EdenQuad.Tri.Tests
#print EdenQuad.Tri.DataOK
