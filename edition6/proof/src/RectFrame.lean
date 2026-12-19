import RectCuts

/-! Isometries allowing the first exit to be anywhere on the boundary. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths
open scoped Topology
noncomputable section
namespace EdenRect
set_option autoImplicit false
set_option maxHeartbeats 2400000
set_option maxRecDepth 8192
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

structure Frame where
  center : Vertex
  base : Vertex
  swap : Bool
  neg : Bool

namespace Frame

def sign (s : Bool) (a : ℤ) := if s then -a else a

def loc (r : Frame) (p : Vertex) : Vertex :=
  if r.swap then (r.base.1 + sign r.neg (p.2-r.center.2), r.base.2 + (p.1-r.center.1))
  else (r.base.1 + sign r.neg (p.1-r.center.1), r.base.2 + (p.2-r.center.2))

def turn (r : Frame) (d : Step) : Step :=
  match d with
  | .east => if r.swap then .north else if r.neg then .west else .east
  | .west => if r.swap then .south else if r.neg then .east else .west
  | .north => if r.swap then (if r.neg then .west else .east) else .north
  | .south => if r.swap then (if r.neg then .east else .west) else .south

def lift (r : Frame) (e : Edge) : Edge :=
  let vertical := if r.swap then !e.2 else e.2
  (loc r e.1 - (if r.neg && !vertical then (1,0) else 0), vertical)

theorem origin (r : Frame) : r.loc r.center = r.base := by
  rcases r with ⟨c,z,t,s⟩
  cases t <;> cases s <;> simp [loc,sign]

theorem injective (r : Frame) : Function.Injective r.lift := by
  rintro ⟨⟨x,y⟩,b⟩ ⟨⟨u,v⟩,a⟩ h
  rcases r with ⟨c,z,t,s⟩
  cases t <;> cases s <;> cases b <;> cases a <;>
    simp [lift,loc,sign,Prod.ext_iff] at h ⊢ <;> omega

theorem along (r : Frame) (p : Vertex) (d : Step) :
    r.loc (p+d.delta) = r.loc p + (r.turn d).delta := by
  rcases r with ⟨c,z,t,s⟩
  cases t <;> cases s <;> cases d <;>
    simp [turn,loc,sign,Step.delta,Prod.ext_iff] <;> omega

theorem correct (r : Frame) (p : Vertex) (d : Step) :
    r.lift (d.edge p) = (r.turn d).edge (r.loc p) := by
  rcases r with ⟨c,z,t,s⟩
  cases t <;> cases s <;> cases d <;>
    simp [turn,loc,lift,sign,Step.edge,Prod.ext_iff] <;> omega

theorem stays (r : Frame) {n : ℕ} {p : Vertex}
    (h : Inside n r.center p) : Inside n r.base (r.loc p) := by
  rcases r with ⟨c,z,t,s⟩
  cases t <;> cases s <;> simp [loc,sign,Inside] at h ⊢ <;> omega

theorem send_edge (r : Frame) {n : ℕ} {e : Edge}
    (h : e ∈ square n r.center) : r.lift e ∈ square n r.base := by
  have go (d : Step) (p : Vertex) (ok : d.edge p ∈ square n r.center) :
      r.lift (d.edge p) ∈ square n r.base := by
    obtain ⟨a,b⟩ := (square_step ..).mp ok
    rw [correct,square_step,← along]
    exact ⟨r.stays a,r.stays b⟩
  rcases e with ⟨p,t⟩
  cases t
  · exact go .east p h
  · exact go .north p h

theorem finish (r : Frame) (p : Vertex) (ds : List Step) :
    r.loc (p+displacement ds) = r.loc p + displacement (ds.map r.turn) := by
  induction ds generalizing p with
  | nil => simp
  | cons d ds ih =>
    rw [displacement_cons, ← add_assoc, ih, along, List.map_cons, displacement_cons, add_assoc]

theorem via (r : Frame) (p : Vertex) (ds : List Step) :
    bonds (r.loc p) (ds.map r.turn) = (bonds p ds).map r.lift := by
  induction ds generalizing p with
  | nil => rfl
  | cons d ds ih =>
    rw [List.map_cons,bonds,bonds,List.map_cons,correct,← along,ih]

theorem permitted (r : Frame) {n : ℕ} {q : Vertex} {ds : List Step}
    (h : Allowed (square n r.center) r.center q ds) :
    Allowed (square n r.base) r.base (r.loc q) (ds.map r.turn) := by
  constructor
  · rw [← h.1, finish, origin]
  · intro e he
    rw [← origin r,via] at he
    obtain ⟨f,hf,rfl⟩ := List.mem_map.mp he
    exact send_edge r (h.2 _ hf)

def pull (r : Frame) (w : Sample) : Sample := w ∘ r.lift

theorem payment (r : Frame) (w : Sample) (p : Vertex) (ds : List Step) :
    pathCost (weights w) (r.loc p) (ds.map r.turn) = pathCost (weights (r.pull w)) p ds := by
  induction ds generalizing p with
  | nil => rfl
  | cons d ds ih =>
    rw [List.map_cons,pathCost,pathCost,← along,ih]
    simp only [weights,pull,Function.comp_apply,correct]

theorem preserves (r : Frame) : MeasurePreserving r.pull law law := by
  refine ⟨measurable_pi_lambda _ (fun _ => measurable_pi_apply _), ?_⟩
  have h := exponentialProductLaw_environment
  have hh : ExponentialEnvironment law (fun e w ↦ w (r.lift e)) :=
    ⟨h.probability, fun _ ↦ h.measurable _, h.independent.precomp r.injective, fun _ ↦ h.marginal _⟩
  exact hh.jointLaw

theorem cost_le (r : Frame) {L : ℕ} {p : Vertex} (ok : ∃ ds, Allowed (square L r.center) r.center p ds)
    (w : Sample) : restricted (square L r.base) r.base (r.loc p) w ≤
      restricted (square L r.center) r.center p (r.pull w) := by
  let _ : Nonempty {ds // Allowed (square L r.center) r.center p ds} := nonempty_subtype.mpr ok
  apply le_ciInf
  intro d
  have h := restricted_le_cost (r.permitted d.property) w
  have eq := payment r w r.center d.val
  rw [origin] at eq
  exact h.trans_eq eq

end Frame
end EdenRect
#print axioms EdenRect.Frame.preserves
#print axioms EdenRect.Frame.cost_le
