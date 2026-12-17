import FastCore01
import CacheBase01
import CacheSeeds01

/-! A complete, oriented packed line modulo the 399-digit place. -/
namespace EdenForty.Packed
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 16384

def fastLine (d : ℕ) (m : Terms) (a : Atm) : ℤ :=
  assemble (fwd phiSeed) (back phiSeed psiSeed)
    (skew (total firstTable) (-(d : ℤ))) (psi (total m)) (-(d : ℤ)) 0 a

theorem fastLine_correct (d : ℕ) (m : Terms) (hm : spread (-(d : ℤ)) firstTable = m)
    (a : Atm) : lineTarget d a ≡ fastLine d m a [ZMOD radix^399] := by
  have e : right2 (-(d : ℤ)) = m := by rw [right2, firstTable_eq, hm]
  rw [row_formula, e, fastLine, ← firstTable_eq]
  exact assemble_congr _ _ _ _ _ (fwd_correct phiSeed phiSeed_eq)
    (back_correct phiSeed psiSeed phiSeed_eq psiSeed_eq)

theorem diff_congr (x : ℤ) (i : ℕ) {f g : Signal}
    (h : ∀ a, f a ≡ g a [ZMOD period]) :
    diffZ01 x i f ≡ diffZ01 x i g [ZMOD period] := by
  unfold diffZ01 impulseZ01
  split
  · exact ((h _).add (h _)).sub ((h _).add (h _))
  · split <;> exact (h _).sub (h _)

theorem fastTarget_correct (d : ℕ) (m : Terms) (hm : spread (-(d : ℤ)) firstTable = m)
    (i : ℕ) :
    target d i ≡ diffZ01 (-(d : ℤ)-61) i (fastLine d m) [ZMOD radix^399] := by
  rw [target_diff]
  exact diff_congr _ _ (fastLine_correct d m hm)

end EdenForty.Packed
#check EdenForty.Packed.fastLine_correct
#check EdenForty.Packed.fastTarget_correct
#print axioms EdenForty.Packed.fastLine_correct
#print axioms EdenForty.Packed.fastTarget_correct
