import UpperPair

/-! Local assumption for a seven-column strip. An arrow may point to an
already known vertex. The next retained set may omit earlier vertices. -/
noncomputable section
namespace EdenStrip
open OAI.PlanarFPP EdenUpper

def inside (k : ℤ) (p : Vertex) : Prop := k ≤ p.1 ∧ p.1 ≤ k+6

def Obeys (k : ℤ) (G : Set Vertex → ℝ) : Prop :=
  ∀ (m : ℕ) (B : Set Vertex) (a : Fin m → Move) (C : Fin m → Set Vertex),
    (∀ i, (a i).src ∈ B) → Function.Injective a → (∀ i, (C i).Nonempty) →
    (∀ i, C i ⊆ insert (a i).dst B) → (∀ i, inside k (a i).src) →
    (∀ i, inside k (a i).dst) → (m : ℝ) * G B ≤ 1 + ∑ i, G (C i)

end EdenStrip
end

#check EdenStrip.Obeys
#print axioms EdenStrip.Obeys
