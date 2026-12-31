import ChoiceTheorem7
import Shared7
import Velocity7
import Detour7

/-! Integer distances and real observation times for the same process.
The event is chosen before either index. No numerical witness is needed. -/
noncomputable section
namespace V7Front
open Filter MeasureTheory IndependentAxis Real
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 6800000
set_option maxRecDepth 35000

theorem complete :
    ∃! c : ℝ, 0 < c ∧
      c = sInf (Set.range fun n : ℕ ↦
        (∫ w, passage (n+1) w ∂law) / ((n:ℝ)+1)) ∧
      (∀ᵐ w ∂law, StrictMono (fun n ↦ line n w) ∧
        (∀ t : ℝ, (ball w t).Finite) ∧
        Tendsto (fun n : ℕ ↦ line n w/n) atTop (𝓝 c) ∧
        Tendsto (fun n : ℕ ↦ passage n w/n) atTop (𝓝 c) ∧
        Tendsto (fun t : ℝ ↦ (extent (axis w) t : ℝ)/t) atTop (𝓝 (1/c)) ∧
        Tendsto (fun t : ℝ ↦ (extent (front w) t : ℝ)/t) atTop (𝓝 (1/c))) ∧
      (∀ δ : ℝ, 0 < δ → δ ≤ 1 →
        let A := V7Formula.A (log 2/20) δ
        let B := V7Formula.B 1 δ
        Tendsto (fun n : ℕ ↦ A n / n) atTop (𝓝 c) ∧
        Tendsto (fun n : ℕ ↦ B n / n) atTop (𝓝 c) ∧
        Tendsto (fun t : ℝ ↦ (cutoff B t : ℝ)/t) atTop (𝓝 (1/c)) ∧
        Tendsto (fun t : ℝ ↦ (cutoff A t : ℝ)/t) atTop (𝓝 (1/c)) ∧
        ∃ E : Set IndependentAxis.Field, MeasurableSet E ∧ 1-δ ≤ law.real E ∧ ∀ w ∈ E,
          (∀ n : ℕ, 0 < n → A n ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ B n) ∧
          (∀ t : ℝ, 0 ≤ t →
            cutoff B t ≤ extent (axis w) t ∧ extent (axis w) t ≤ extent (front w) t ∧
            extent (front w) t ≤ cutoff A t ∧
            ∀ n : ℕ, (n ∈ axis w t ↔ passage n w ≤ t) ∧
              (n ∈ front w t ↔ line n w ≤ t) ∧
              (n ≤ extent (front w) t ↔ line n w ≤ t))) := by
  obtain ⟨c,⟨_,_,lim,_,_,_,_,_,alln⟩,_⟩ := V7Choice.all_distances
  have same : c = EdenAxis.mu := identify (lim.mono (fun _ h ↦ h.2))
  rw [same] at lim alln
  refine ⟨EdenAxis.mu,⟨EdenDistance.mu_pos,V7Meaning.mean_infimum,?_,?_⟩,?_⟩
  · filter_upwards [strictly,proper,lim,spatial] with w h f l v
    exact ⟨h,f,l.1,l.2,v.2⟩
  · intro δ hd hd1
    obtain ⟨_,an,bn,_⟩ := alln δ hd
    obtain ⟨bt,at',S,hs,ps,h⟩ := without_inputs hd hd1
    refine ⟨an,bn,bt,at',S,hs,ps,?_⟩
    intro w hw
    obtain ⟨k,_,e,g,r⟩ := h w hw
    refine ⟨k,?_⟩
    intro t ht
    obtain ⟨u,v,z⟩ := r t ht
    exact ⟨u,v,z,fun n ↦ ⟨(e t n).1,(e t n).2,((g t ht).2 n).2⟩⟩
  · intro c hc
    exact hc.2.1.trans V7Meaning.mean_infimum.symm

end V7Front
#check V7Front.complete
#print axioms V7Front.complete
