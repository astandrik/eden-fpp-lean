import Q7GainRound

noncomputable section
namespace EdenQuad
namespace Clip
open Paid

def Anchored (i : Row) (z δ : ℤ) (u : ℕ) : Prop :=
  i.h-38 ≤ z ∧ z ≤ 53 ∧ -12 ≤ δ ∧ δ ≤ 13 ∧ u ≤ 3 ∧ (δ=13 → u=0)

def wall (z δ : ℤ) (u : ℕ) : Option Row := some ⟨z-max δ 0,u⟩

def atom (z δ : ℤ) (s : Fin 4) : Atm := some (z+min δ 0,s)

def PairWindow (ε lam : ℝ) (d : ℤ) (m n : ℕ) : Prop :=
  ∀ (z δ : ℤ) (u : ℕ) (s : Fin 4) (z' δ' : ℤ) (v : ℕ) (t : Fin 4),
    Anchored ⟨-d,m⟩ z δ u → Anchored ⟨0,n⟩ z' δ' v →
    PairOK ⟨-d,m⟩ ⟨0,n⟩ (wall z δ u) (wall z' δ' v) (atom z δ s) (atom z' δ' t) →
    pairValue G join01 edge01 ⟨-d,m⟩ ⟨0,n⟩ (wall z δ u) (wall z' δ' v)
      (atom z δ s) (atom z' δ' t) ≤
      ε + lam * Wallet.six G Gain.charge ⟨-d,m⟩ ⟨0,n⟩ (wall z δ u) (wall z' δ' v)
        (atom z δ s) (atom z' δ' t)

end Clip

namespace GridFee
def Windows : Prop :=
  ∀ (d : ℤ) (m n : ℕ), 0 ≤ d → d ≤ 16 → m ≤ 3 → n ≤ 3 →
    (d=0 → m≤n) → (d=16 → m=0) → Clip.PairWindow eps fee d m n

end GridFee
end EdenQuad
#print EdenQuad.GridFee.Windows
