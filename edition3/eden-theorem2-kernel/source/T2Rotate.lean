import AxisBridge

/-! Transform capped passage times from y = ±H to x = H. The edge map
uses the lower endpoint of every southbound bond. Its injectivity suffices
for preservation of the infinite product distribution. -/
noncomputable section
namespace EdenTails
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter Set EdenAxis
local instance : IsProbabilityMeasure EdenAxis.law := exponentialProductLaw_environment.probability
set_option maxHeartbeats 2400000
set_option maxRecDepth 8192

namespace Turn

def row (neg : Bool) (n : ℤ) := if neg then -n else n

def mapV (neg : Bool) (p : Vertex) : Vertex := (row neg p.2, p.1)

def pullEdge (neg : Bool) (e : Edge) : Edge :=
  if e.2 then ((e.1.2,row neg e.1.1),false)
  else ((e.1.2,row neg e.1.1 - if neg then 1 else 0),true)

def spin (neg : Bool) : Step → Step
  | .east => .north
  | .west => .south
  | .north => if neg then .west else .east
  | .south => if neg then .east else .west

theorem pullEdge_injective (neg : Bool) : Function.Injective (pullEdge neg) := by
  rintro ⟨⟨x,y⟩,v⟩ ⟨⟨x',y'⟩,v'⟩ h
  cases neg <;> cases v <;> cases v' <;>
    simp [pullEdge, row, Prod.ext_iff] at h ⊢ <;> omega

theorem shift (neg : Bool) (p : Vertex) (d : Step) :
    mapV neg (p+d.delta) = mapV neg p + (spin neg d).delta := by
  cases neg <;> cases d <;> simp [mapV,row,spin,Step.delta,Prod.ext_iff] <;> omega

theorem correct (neg : Bool) (p : Vertex) (d : Step) :
    pullEdge neg ((spin neg d).edge (mapV neg p)) = d.edge p := by
  cases neg <;> cases d <;> simp [mapV,row,spin,pullEdge,Step.edge,Prod.ext_iff]
  omega

theorem endpoint (neg : Bool) (p : Vertex) (ds : List Step) :
    mapV neg (p + displacement ds) = mapV neg p + displacement (ds.map (spin neg)) := by
  induction ds generalizing p with
  | nil => simp
  | cons d ds ih =>
    rw [displacement_cons,← add_assoc,ih,shift,List.map_cons,displacement_cons,add_assoc]

theorem cost (neg : Bool) (w : Sample) (p : Vertex) (ds : List Step) :
    pathCost (weights (w ∘ pullEdge neg)) (mapV neg p) (ds.map (spin neg)) =
      pathCost (weights w) p ds := by
  induction ds generalizing p with
  | nil => rfl
  | cons d ds ih =>
    rw [List.map_cons,pathCost,pathCost,← shift,ih]
    simp only [weights,Function.comp_apply,correct]

theorem same_law (neg : Bool) :
    Measure.map (fun w : Sample ↦ w ∘ pullEdge neg) EdenAxis.law = EdenAxis.law := by
  have h := exponentialProductLaw_environment
  have hr : ExponentialEnvironment EdenAxis.law (fun e w ↦ w (pullEdge neg e)) :=
    ⟨h.probability,fun _ ↦ h.measurable _,h.independent.precomp (pullEdge_injective neg),
      fun _ ↦ h.marginal _⟩
  exact hr.jointLaw

theorem line_le (neg : Bool) (w : Sample) (n : ℕ) (x : ℤ) :
    line n (w ∘ pullEdge neg) ≤ passageTime (weights w) 0 (x,row neg n) := by
  have first : line n (w ∘ pullEdge neg) ≤
      passageTime (weights (w ∘ pullEdge neg)) 0 (n,x) := by
    apply ciInf_le
    refine ⟨0, ?_⟩
    rintro z ⟨_,rfl⟩
    exact passageTime_nonneg _ (fun _ ↦ le_max_left ..) _ _
  apply first.trans
  apply le_csInf (path_costs_nonempty ..)
  rintro z ⟨ds,endAt,rfl⟩
  have go := endpoint neg 0 ds
  have eq : mapV neg 0 = 0 := by cases neg <;> simp [mapV,row,Prod.ext_iff]
  have final : mapV neg (x,row neg n) = ((n:ℤ),x) := by
    cases neg <;> simp [mapV,row]
  rw [endAt,eq,final] at go
  rw [← cost neg w 0 ds,eq]
  exact passageTime_le_cost _ (fun _ ↦ le_max_left ..) _ _ _ go.symm

theorem row_le (neg : Bool) (n : ℕ) (t : ℝ) :
    EdenAxis.law.real {w | (⨅ x : ℤ, passageTime (weights w) 0 (x,row neg n)) ≤ t} ≤
      EdenAxis.law.real {w | line n w ≤ t} := by
  have hm : Measurable (fun w : Sample ↦ w ∘ pullEdge neg) :=
    measurable_pi_lambda _ fun _ ↦ measurable_pi_apply _
  have probEq : EdenAxis.law.real {w | line n (w ∘ pullEdge neg) ≤ t} =
      EdenAxis.law.real {w | line n w ≤ t} := by
    have e := congrArg (fun m : Measure Sample ↦ m {w | line n w ≤ t}) (same_law neg)
    rw [Measure.map_apply hm (measurableSet_le (line_measurable n) measurable_const)] at e
    exact congrArg ENNReal.toReal e
  refine le_trans ?_ probEq.le
  refine measureReal_mono ?_
  intro w h
  exact le_trans (le_ciInf (line_le neg w n)) h

end Turn
end EdenTails
end

#print axioms EdenTails.Turn.same_law
#print axioms EdenTails.Turn.row_le
