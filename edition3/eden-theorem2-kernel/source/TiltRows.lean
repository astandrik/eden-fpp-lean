import UpperChart

namespace EdenMoment
open EdenUpper
variable {σ : Type}

/-- Each term is an individual physical arrow. Successor states need not be distinct. -/
def Row (η ρ : ℝ) (sites : σ → Finset Label) (U : σ → ℝ) (i : σ) : Prop :=
  ∃ (m : ℕ) (a : Fin m → Slot) (dest : Fin m → σ) (adv : Fin m → Bool),
    ((∑ e, U (dest e) / (if adv e then ρ else 1)) ≤ ((m : ℝ) - η) * U i) ∧
    (∀ e, (a e).site ∈ sites i) ∧ Function.Injective a ∧
    (∀ e, Supplied (sites i) (sites (dest e)) (if adv e then 1 else 0) (a e))

abbrev State := Fin 13448351 × Fin 8
def seed : State := (⟨13448350,by decide⟩,0)

end EdenMoment
#check EdenMoment.Row
