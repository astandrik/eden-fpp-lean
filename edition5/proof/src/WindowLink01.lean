import FluxWindow01
import CachedLine01

/-! Avoid the unused terms on both tails, with equality even before reduction. -/
namespace EdenForty.Packed
set_option autoImplicit false
set_option maxRecDepth 25000

def reducedTarget (d : ℕ) (m : Terms) (j : ℕ) : ℤ := windowTarget X Y d m j

theorem reducedTarget_eq (d : ℕ) (m : Terms) (j : ℕ) :
    reducedTarget d m j = cachedTarget d m j :=
  windowTarget_eq X Y d m j

theorem reducedTarget_correct (d : ℕ) (m : Terms) (hm : spread (-(d : ℤ)) firstTable = m)
    (i : ℕ) : target d i ≡ reducedTarget d m i [ZMOD radix^399] := by
  rw [reducedTarget_eq]
  exact cachedTarget_correct d m hm i

end EdenForty.Packed
#check EdenForty.Packed.reducedTarget_correct
#print axioms EdenForty.Packed.reducedTarget_eq
#print axioms EdenForty.Packed.reducedTarget_correct
