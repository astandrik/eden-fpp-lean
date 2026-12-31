import RaceWalk

/-! Reduction of Realization to deterministic finite data. The state type can depend
on the initial profile. There is no assumption about a stochastic process. -/
open OAI.PlanarFPP EdenLower
noncomputable section
namespace EdenRace

variable {ι : Type} [AddCommGroup ι] [Fintype ι]
variable {S F : Type} [Fintype S] [Fintype F] [DecidableEq F] {N n k : ℕ}

/-- A finite cover with the physical exits, auxiliary arrows and matching drift
suffices for the precise Realization in LowerResult. -/
theorem box_realization (u : ι) (H : Starts ι) (size : n+k ≤ N)
    (init : S) (B : S → Set Vertex) (h : S → Profile ι)
    (A : S → Finset (Clock N F)) (next : S → Clock N F → S)
    (start_h : h init = H.val) (origin : ∀ s, 0 ∈ B s)
    (front : ∀ s, ¬(∃ a, (n:ℤ) ≤ h s a) → (boxGraph N n F).Front (B s) (A s))
    (expand : ∀ s, ¬(∃ a, (n:ℤ) ≤ h s a) → ∀ i ∈ A s,
      (boxGraph N n F).Expand (B s) i (B (next s i)))
    (project : ∀ s, ¬(∃ a, (n:ℤ) ≤ h s a) → ∀ f : Profile ι → ℝ,
      (∑ e ∈ A s, (f (h (next s e)) - f (h s))) = wall u (h s) f) :
    Realization u n k H := by
  let m := Fintype.card S
  let a : Fin m ≃ S := (Fintype.equivFin S).symm
  let A' (s : Fin m) := A (a s)
  let next' (s : Fin m) (i : Clock N F) := a.symm (next (a s) i)
  let D := boxGraph N n F
  let Y (s : Fin m) (w : EdenAxis.Sample) := D.time (B (a s)) (read (index N F) w)
  have avail (s : Fin m) : ∃ p, D.route (B (a s)) p := box_route F size (origin _)
  have expand' (s : Fin m) (hs : ¬(∃ b, (n:ℤ) ≤ h (a s) b)) (i) (hi : i ∈ A' s) :
      D.Expand (B (a s)) i (B (a (next' s i))) := by
    simpa only [next',Equiv.apply_symm_apply] using expand (a s) hs i hi
  refine ⟨m,a.symm init,rates A' next',fun j ↦ h (a j),Y,?_,rates_nonneg _ _,?_,?_,?_,?_,?_⟩
  · simp only [Equiv.apply_symm_apply,start_h]
  · exact fun s ↦ (D.time_meas _).comp (read_meas _)
  · exact fun s w ↦ Graph.time_nonneg (avail s) _
  · intro ds hd w
    obtain ⟨_,hp,le⟩ := walk_route F size (origin (a (a.symm init))) ds hd w
    exact (Graph.time_le _ hp).trans le
  · exact Graph.race (index_inj N F) D (fun s ↦ B (a s)) A' next'
      (fun s ↦ ∃ b, (n:ℤ) ≤ h (a s) b) avail (fun s ↦ front (a s)) expand'
  · intro s hs f
    rw [rates_generator]
    simpa only [A',next',Equiv.apply_symm_apply] using project (a s) hs f

end EdenRace
end
