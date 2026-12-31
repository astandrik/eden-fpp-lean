import FrontRate7

/-! Cost balls are finite at every finite time on one event of probability one.
In particular a line infimum is a genuine entrance time, even at equality.
The proof works for every nonempty target set, including a set chosen
from the field. -/
noncomputable section
namespace V7Front
open MeasureTheory Filter IndependentAxis OAI.CompanionFPP
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 3600000
set_option maxRecDepth 30000

def ball (w : IndependentAxis.Field) (t : ℝ) : Set Site :=
  {q | EdenWalk.time w q ≤ t}

theorem proper : ∀ᵐ w ∂law, ∀ t : ℝ, (ball w t).Finite := by
  classical
  filter_upwards [bounded_cost_path_lengths, geodesics_exist] with w hb hg
  intro t
  obtain ⟨m,hm⟩ := exists_nat_gt t
  obtain ⟨R,hR⟩ := hb (0,0) m
  let S : Finset (Σ q : Vertex, lattice.Walk (0,0) q) :=
    (Finset.range R).biUnion fun n ↦ startingWalks n (0,0)
  apply (S.image Sigma.fst).finite_toSet.subset
  intro q hq
  obtain ⟨p,hp,eq⟩ := hg (0,0) q
  change pathCost w p = EdenWalk.time w q at eq
  have hl := hR q p hp (eq.trans_le ((show EdenWalk.time w q ≤ t from hq).trans hm.le))
  exact Finset.mem_image.mpr ⟨⟨q,p⟩,Finset.mem_biUnion.mpr
    ⟨p.length,Finset.mem_range.mpr hl,trail_mem_starting p hp.isTrail⟩,rfl⟩

theorem nearest : ∀ᵐ w ∂law, ∀ S : Set Site, S.Nonempty →
    ∃ q ∈ S, ∃ p : graph.Walk (0,0) q, p.IsPath ∧
      cost w p = EdenWalk.time w q ∧ ∀ r ∈ S, cost w p ≤ EdenWalk.time w r := by
  classical
  filter_upwards [proper, geodesics_exist] with w hb hg
  rintro S ⟨z,hz⟩
  let T := ball w (EdenWalk.time w z) ∩ S
  have hf : T.Finite := (hb _).subset Set.inter_subset_left
  have hne : T.Nonempty := ⟨z,le_refl (EdenWalk.time w z),hz⟩
  obtain ⟨q,hq,hmin⟩ := Set.exists_min_image T (EdenWalk.time w) hf hne
  obtain ⟨p,hp,eq⟩ := hg (0,0) q
  have eqc : cost w p = EdenWalk.time w q := (cost_eq w p).trans eq
  refine ⟨q,hq.2,p,hp,eqc,?_⟩
  intro r hr
  refine eqc.trans_le ?_
  by_cases e : EdenWalk.time w r ≤ EdenWalk.time w z
  · exact hmin r ⟨e,hr⟩
  · exact (show EdenWalk.time w q ≤ EdenWalk.time w z from hq.1).trans (le_of_not_ge e)

theorem line_attained : ∀ᵐ w ∂law, ∀ n : ℕ,
    ∃ j : ℤ, ∃ p : graph.Walk (0,0) ((n:ℤ),j), p.IsPath ∧ cost w p = line n w := by
  filter_upwards [nearest] with w hn
  intro n
  obtain ⟨⟨x,j⟩,hx,p,hp,eq,hmin⟩ := hn {q | q.1 = (n:ℤ)} ⟨((n:ℤ),0),rfl⟩
  change x = (n:ℤ) at hx
  subst x
  refine ⟨j,p,hp,?_⟩
  rw [line_eq]
  have hle (y : ℤ) := hmin ((n:ℤ),y) rfl
  exact le_antisymm (le_ciInf hle) ((ciInf_le
    ⟨cost w p,Set.forall_mem_range.mpr hle⟩ j).trans eq.ge)

theorem feasible : ∀ᵐ w ∂law, ∀ t : ℝ, ∀ n : ℕ,
    (n ∈ axis w t ↔ passage n w ≤ t) ∧ (n ∈ front w t ↔ line n w ≤ t) := by
  filter_upwards [IndependentAxis.positive, IndependentAxis.attained, line_attained]
    with w hw ha hf
  intro t n
  refine ⟨⟨?_,?_⟩,⟨price hw,?_⟩⟩
  · rintro ⟨p,hp⟩
    rw [cost_eq] at hp
    rw [passage_eq]
    exact (passageTime_le_pathCost w (fun e ↦ (hw e).le) p).trans hp
  · intro h
    obtain ⟨p,_,eq⟩ := ha n
    exact ⟨p,eq.trans_le h⟩
  · intro h
    obtain ⟨j,p,_,eq⟩ := hf n
    exact ⟨j,p,eq.trans_le h⟩

end V7Front
#check V7Front.feasible
#print axioms V7Front.proper
#print axioms V7Front.nearest
#print axioms V7Front.line_attained
#print axioms V7Front.feasible
