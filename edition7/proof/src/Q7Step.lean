import Q7Expected
import Q7Flat

/-! Eliminate the two hidden signs in the high part of a flat update. -/
noncomputable section
open Finset
namespace EdenQuad
set_option autoImplicit false
set_option maxHeartbeats 4000000

variable {G : Rule} {p : ℤ → ℝ}

theorem act_congr (w : Weights) {f g : Atm → ℝ}
    (h : ∀ u ∈ w, f (some u.2) = g (some u.2)) : act w f = act w g := by
  unfold act
  exact congrArg List.sum (List.map_congr_left fun u hu ↦ by rw [h u hu])

theorem act_sum {α : Type} (w : Weights) (s : Finset α) (f : α → Atm → ℝ) :
    act w (fun a ↦ ∑ k ∈ s, f k a) = ∑ k ∈ s, act w (f k) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    have t := act_mul w 0 ht
    simpa only [sum_empty,zero_mul] using t
  | @insert k s hk ih => simp only [sum_insert hk,act_add,ih]

theorem act_weighted {α : Type} (w : Weights) (s : Finset α) (x : α → ℝ)
    (f : α → Atm → ℝ) :
    act w (fun a ↦ ∑ k ∈ s, x k * f k a) = ∑ k ∈ s, x k * act w (f k) := by
  rw [act_sum w s (fun k a ↦ x k * f k a)]
  exact sum_congr rfl fun k _ ↦ act_mul w (x k) (f k)

def occupiedLevels (w : Weights) : Finset ℤ := (w.map (fun t ↦ t.2.1)).toFinset

theorem level_test (w : Weights) (f : Atm → ℝ) :
    act w f = ∑ x ∈ occupiedLevels w, ∑ s : Fin 4,
      f (some (x,s)) * act w (weight x s) := by
  have eq : act w f = act w (fun a ↦ ∑ x ∈ occupiedLevels w, ∑ s : Fin 4,
      f (some (x,s)) * weight x s a) := by
    refine act_congr _ ?_
    rintro ⟨y,h,s⟩ hy
    have hx : h ∈ occupiedLevels w :=
      List.mem_toFinset.mpr (List.mem_map.mpr ⟨(y,h,s),hy,rfl⟩)
    simp [weight,ite_and,mul_ite,hx]
  rw [eq,act_sum w _ (fun x a ↦ ∑ s : Fin 4, f (some (x,s)) * weight x s a)]
  exact sum_congr rfl fun x _ ↦
    act_weighted w univ (fun s ↦ f (some (x,s))) (weight x)

theorem Flat.free (h : Flat G p) (a : Atm) (t : ℤ) (ht : 9 ≤ t) :
    act (G ground a) (fun b ↦ act (G ground b) (tail t)) =
      act (G ground a) (fun b ↦ ∑ z ∈ stencil, p z * tail (t-z) b) := by
  rw [level_test,level_test (G ground a) (fun b ↦ ∑ z ∈ stencil, p z * tail (t-z) b)]
  refine sum_congr rfl ?_
  intro x _
  have eq (s : Fin 4) :
      (∑ z ∈ stencil, p z * tail (t-z) (some (x,s))) = freeTail p x t := by
    unfold freeTail
    exact sum_congr rfl fun z _ ↦ by simp only [tail,show t-z < x ↔ t < x+z by omega]
  simp_rw [eq]
  by_cases l : x ≤ 3
  · exact sum_congr rfl fun s _ ↦ congrArg (fun u ↦ u * act (G ground a) (weight x s))
      (h.low x t l ht s)
  obtain ⟨w₁,w₂⟩ := h.neutral a x (by omega)
  obtain ⟨p₁,p₂⟩ := h.high x t (by omega) ht
  have all : (Finset.univ : Finset (Fin 4)) = {0,1,2,3} := by decide +kernel
  unfold nextTail at p₁ p₂
  rw [all]
  simp only [sum_insert (by decide : (0 : Fin 4) ∉ ({1,2,3} : Finset _)),
    sum_insert (by decide : (1 : Fin 4) ∉ ({2,3} : Finset _)),
    sum_insert (by decide : (2 : Fin 4) ∉ ({3} : Finset _)),sum_singleton,w₁,w₂]
  linarith only [congrArg (fun v ↦ v * act (G ground a) (weight x 1)) p₁,
    congrArg (fun v ↦ v * act (G ground a) (weight x 3)) p₂]

theorem Flat.steps (h : Flat G p) : FlatSteps G p := by
  refine ⟨h.start,?_⟩
  intro a t ht
  exact (h.free a t ht).trans
    (act_weighted (G ground a) stencil p (fun z ↦ tail (t-z)))

end EdenQuad
#print axioms EdenQuad.Flat.free
#print axioms EdenQuad.Flat.steps
