import RectGraph

/-! Finite edge-support routes compute exactly the same distance as walks.
Removing repeats uses nonnegative weights on every configuration. -/
open MeasureTheory ProbabilityTheory Set Filter Real OAI.PlanarFPP
open AhlbergHoffman.Strict.Improvement.EntropyTensorization
open EdenTensor EdenRace
open scoped Topology
noncomputable section
namespace EdenRect
set_option autoImplicit false
set_option maxHeartbeats 2700000
set_option maxRecDepth 8192

open EdenAxis EdenGammaPaths

def project (L : ℕ) : EdenAxis.Sample → Chord L → ℝ :=
  EdenRace.read (fun e : Chord L => e.val)

theorem forward {L : ℕ} {x : Vertex} {ds : List Step}
    (h : Allowed (rect L) x (far L) ds) (w : Sample) :
    ∃ p, (diagram L).Reach p x ∧
      price (project L w) p ≤ pathCost (weights w) x ds := by
  induction ds generalizing x with
  | nil =>
    have hx := h.1
    simp only [displacement_nil,add_zero] at hx
    exact ⟨∅,.target hx,by simp [price,pathCost]⟩
  | cons d ds ih =>
    have ok := h.2 (d.edge x) (by simp [bonds])
    let i : Chord L := ⟨d.edge x,(edges_rect ..).mpr ok⟩
    have ha : (diagram L).arc i x (x+d.delta) :=
      (arc_iff ..).mpr ⟨d,rfl,rfl⟩
    have tail : Allowed (rect L) (x+d.delta) (far L) ds := by
      refine ⟨by rw [add_assoc, ← displacement_cons]; exact h.1,?_⟩
      exact fun e he => h.2 _ (by simp only [bonds,List.mem_cons]; exact .inr he)
    obtain ⟨p,hp,hc⟩ := ih tail
    refine ⟨insert i p,.step (Finset.mem_insert_self _ _) ha (hp.mono (Finset.subset_insert ..)),?_⟩
    rw [pathCost]
    exact (price_insert (project L w) i p).trans (add_le_add le_rfl hc)

theorem travel {L : ℕ} {p : Finset (Chord L)} {x : Vertex} (h : (diagram L).Reach p x) :
    ∃ ds, Allowed (rect L) x (far L) ds ∧
      ∀ e ∈ bonds x ds, e ∈ p.image Subtype.val := by
  induction h with
  | @target v h =>
    exact ⟨[],⟨by simpa using (show v = far L from h), by simp [bonds]⟩,by simp [bonds]⟩
  | @step i v y hi ha _ ih =>
    obtain ⟨d,hd,rfl⟩ := (arc_iff ..).mp ha
    obtain ⟨ds,hs,sub⟩ := ih
    refine ⟨d::ds,⟨by rw [displacement_cons,← add_assoc]; exact hs.1,?_⟩,?_⟩
    · intro e he
      rcases List.mem_cons.mp he with rfl | ht
      · rw [hd]
        exact (edges_rect ..).mp i.property
      · exact hs.2 _ ht
    · intro e he
      rcases List.mem_cons.mp he with rfl | ht
      · exact Finset.mem_image.mpr ⟨i,hi,hd.symm⟩
      · exact sub _ ht

theorem available {L : ℕ} {A : Finset Vertex} (h : 0 ∈ A) :
    ∃ p, (diagram L).route (↑A) p := by
  obtain ⟨p,hp,_⟩ := forward (straight L) (fun _ => 0)
  exact ⟨p,0,h,hp⟩

theorem trip_eq (L : ℕ) (w : Sample) :
    trip L w = (diagram L).time (↑({0} : Finset Vertex)) (project L w) := by
  have avail : ∃ p, (diagram L).route (↑({0} : Finset Vertex)) p :=
    available (Finset.mem_singleton_self _)
  apply le_antisymm
  · apply EdenRace.Graph.le_time avail
    rintro p ⟨v,hv,hr⟩
    simp only [Finset.mem_coe,Finset.mem_singleton] at hv
    subst v
    obtain ⟨ds,hd,sub⟩ := travel hr
    obtain ⟨es,he,hn,partial',_⟩ := simplify_route hd
    have hp : (bonds 0 es).toFinset ⊆ p.image Subtype.val :=
      fun e a => sub e (partial'.subset (List.mem_toFinset.mp a))
    refine (restricted_le_cost he w).trans ?_
    rw [pathCost_finset hn]
    have h := Finset.sum_le_sum_of_subset_of_nonneg (f := weights w) hp
      (fun e _ _ => le_max_left _ _)
    rw [Finset.sum_image Subtype.val_injective.injOn] at h
    exact h
  · let _ : Nonempty {ds // Allowed (rect L) 0 (far L) ds} :=
      nonempty_subtype.mpr (reach L)
    apply le_ciInf
    intro a
    obtain ⟨p,hp,hc⟩ := forward a.property w
    exact (EdenRace.Graph.time_le _ (show (diagram L).route (↑({0} : Finset Vertex)) p from
      ⟨0,Finset.mem_singleton_self _,hp⟩)).trans hc

def expected (L : ℕ) (A : Finset Vertex) :=
  ∫ w, (diagram L).time (↑A) w ∂EdenTensor.law (Chord L)

theorem mean_equiv (L : ℕ) :
    (∫ w, trip L w ∂EdenAxis.law) = expected L {0} := by
  simp_rw [trip_eq]
  exact read_integral (index := fun i : Chord L => i.val)
    Subtype.val_injective (EdenRace.Graph.time_meas ..)

end EdenRect
#print axioms EdenRect.trip_eq
#print axioms EdenRect.mean_equiv
