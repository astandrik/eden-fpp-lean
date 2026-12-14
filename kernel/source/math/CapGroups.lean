import CapAxis

/-! Local sufficient conditions for the actual time constant. Only one side
of the signed price inequality is needed, with no rank, leader, start map,
flat seed, assumed advance count, or bound on the magnitude of the prices. -/
namespace EdenCap
open EdenUpper OAI.PlanarFPP

variable {σ γ : Type} [Finite σ] [Nonempty σ]

theorem upper_of_rows (sites : σ → Finset Label) (W : σ → ℤ)
    (h : ∀ i, Row sites W i) :
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ≤ 434953314/1000000000 := by
  obtain ⟨p⟩ := plan_of_rows h
  obtain ⟨b⟩ := p.buffer
  obtain ⟨i⟩ := ‹Nonempty σ›
  exact b.upper i

theorem upper_of_groups (sites : σ → Finset Label) (W : σ → ℤ)
    (h : ∀ i, ∃ (s : Finset γ) (r : γ → ℕ) (dest : γ → σ) (adv : γ → Bool),
      GroupRow sites W i s r dest adv) :
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ≤ 434953314/1000000000 := by
  apply upper_of_rows sites W
  intro i
  obtain ⟨_,_,_,_,ok⟩ := h i
  exact ok.row

theorem upper_of_target_groups (sites : σ → Finset Label) (W : σ → ℤ)
    (h : ∀ i, ∃ (s : Finset γ) (r : γ → ℕ) (dest : γ → σ) (adv : γ → Bool)
      (target : γ → Address),
      (1000000000 + ∑ j ∈ s, (r j : ℤ) *
        (W (dest j) - (if adv j then 434953314 else 0) - W i) ≤ 0) ∧
      Function.Injective (fun j : ↥s ↦ target j.val) ∧
      (∀ j ∈ s, ∃ f : Fin (r j) → Slot, Function.Injective f ∧
        (∀ e, (f e).site ∈ sites i) ∧ (∀ e, (f e).target = target j) ∧
        (∀ e, Supplied (sites i) (sites (dest j)) (if adv j then 1 else 0) (f e)))) :
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ≤ 434953314/1000000000 := by
  apply upper_of_groups (γ := γ) sites W
  intro i
  obtain ⟨s,r,dest,adv,target,price,inj,slots⟩ := h i
  exact ⟨s,r,dest,adv,groupRow_of_targets sites W i s r dest adv target price inj slots⟩

end EdenCap
