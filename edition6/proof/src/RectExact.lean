import RectTravel

/-! Exact expected passage time by recursion on the number of vertices to go. -/
open MeasureTheory ProbabilityTheory Set Filter Real OAI.PlanarFPP
open AhlbergHoffman.Strict.Improvement.EntropyTensorization
open EdenTensor EdenRace
open scoped Topology
noncomputable section
namespace EdenRect
set_option autoImplicit false
set_option maxHeartbeats 2700000
set_option maxRecDepth 8192

variable {L : ℕ} {A : Finset Vertex}

theorem expand_in {i : Chord L} (h : A ⊆ nodes L) :
    expand A i ⊆ nodes L := by
  obtain ⟨h1,h2⟩ := in_edges.mp i.property
  exact Finset.insert_subset h1 (Finset.insert_subset h2 h)

theorem expand_sub {i : Chord L} : A ⊆ expand A i :=
  (Finset.subset_insert ..).trans (Finset.subset_insert ..)

theorem expand_strict {i : Chord L} (hi : i ∈ boundaryEdges L A) :
    A.card < (expand A i).card := by
  refine Finset.card_lt_card ⟨expand_sub,?_⟩
  intro he
  rcases active.mp hi with h|h
  · exact h.2 (he (by simp [expand]))
  · exact h.2 (he (by simp [expand]))

theorem active_some (orig : 0 ∈ A) (miss : far L ∉ A) :
    (boundaryEdges L A).Nonempty := by
  obtain ⟨p,hp⟩ := available (L := L) orig
  obtain ⟨e,_,he,_⟩ := EdenRace.Graph.last_exit (full_front miss) hp
  exact ⟨e,he⟩

theorem at_target (hit : far L ∈ A) : expected L A = 0 := by
  have p : (diagram L).route (↑A) ∅ := ⟨far L,hit,.target rfl⟩
  have he (w : Chord L → ℝ) : (diagram L).time (↑A) w = 0 :=
    le_antisymm (by simpa [price] using EdenRace.Graph.time_le w p)
      (EdenRace.Graph.time_nonneg ⟨_,p⟩ w)
  simp [expected,he]

theorem mean_equation (orig : 0 ∈ A) (miss : far L ∉ A) :
    expected L A = (1 + ∑ i ∈ boundaryEdges L A, expected L (expand A i)) /
      (boundaryEdges L A).card := by
  have start := available (L := L) orig
  have next (e : Chord L) : ∃ p, (diagram L).route (↑(expand A e)) p :=
    available (expand_sub orig)
  exact average_step _ (active_some orig miss) ((diagram L).time ↑A)
    (fun e => (diagram L).time (↑(expand A e))) (EdenRace.Graph.time_meas ..)
    (time_int start) (EdenRace.Graph.time_nonneg start)
    (fun e _ => time_int (next e)) (fun e _ => EdenRace.Graph.time_nonneg (next e))
    (fun e he _ ht w hw => EdenRace.Graph.shift_time (full_front miss) start (next e)
      he (expanded he) ht w hw)

theorem cost_correct (n : ℕ) (orig : 0 ∈ A) (sub : A ⊆ nodes L)
    (fuel : (nodes L).card ≤ A.card+n) :
    (cost L n A : ℝ) = expected L A := by
  induction n generalizing A with
  | zero =>
    have eq := Finset.eq_of_subset_of_card_le sub (by simpa using fuel)
    subst A
    simp [cost,at_target (target_mem L)]
  | succ n ih =>
    by_cases hit : far L ∈ A
    · simp [cost,hit,at_target hit]
    rw [cost,if_neg hit,mean_equation orig hit]
    push_cast
    congr 2
    apply Finset.sum_congr rfl
    intro i hi
    have hs := expand_strict hi
    exact ih (expand_sub orig) (expand_in sub) (by omega)

theorem correct (L : ℕ) : (compute L : ℝ) = U L := by
  have e := cost_correct (L := L) (A := {0}) (nodes L).card (by simp)
    (Finset.singleton_subset_iff.mpr (origin_mem L)) (by omega)
  rw [compute,U,mean_equiv,← e]
  push_cast
  rfl

end EdenRect

#check EdenRect.correct
#print axioms EdenRect.mean_equation
#print axioms EdenRect.correct
