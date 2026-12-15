import T2HarrisLimits
import AxisBridge

/-! Positive association for the actual countable OAI path families. A finite
set of bonds restricts only the allowed support of a route, not its length.
Every visit to a repeated bond still contributes to the OAI path cost. -/
noncomputable section
namespace EdenTails
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter Set EdenAxis
local instance : IsProbabilityMeasure EdenAxis.law := exponentialProductLaw_environment.probability
set_option maxHeartbeats 2200000
set_option maxRecDepth 8192

namespace Harris
def support (p : Vertex) : List Step → Finset Edge
  | [] => ∅
  | d :: ds => insert (d.edge p) (support (p+d.delta) ds)

theorem cost_mono {w v : Sample} (p : Vertex) (ds : List Step)
    (le : ∀ e ∈ support p ds, w e ≤ v e) :
    pathCost (weights w) p ds ≤ pathCost (weights v) p ds := by
  induction ds generalizing p with
  | nil => exact le_rfl
  | cons d ds ih =>
    rw [support] at le
    rw [pathCost,pathCost]
    exact add_le_add (max_le_max le_rfl (le _ (Finset.mem_insert_self ..)))
      (ih _ fun e h ↦ le e (Finset.mem_insert_of_mem h))

def extend (s : Finset Edge) (u : s → ℝ) (e : Edge) : ℝ :=
  if h : e ∈ s then u ⟨e,h⟩ else 0

def test (F : Set (List Step)) (a : ℝ) (s : Finset Edge) : Set (s → ℝ) :=
  {u | ∀ ds ∈ F, support 0 ds ⊆ s → a ≤ pathCost (weights (extend s u)) 0 ds}

def late (F : Set (List Step)) (a : ℝ) (s : Finset Edge) : Set Sample :=
  {w | ∀ ds ∈ F, support 0 ds ⊆ s → a ≤ pathCost (weights w) 0 ds}

theorem upper (F : Set (List Step)) (a : ℝ) (s : Finset Edge) : IsUpperSet (test F a s) := by
  intro u v le hu ds mem sub
  apply (hu ds mem sub).trans
  apply cost_mono
  intro e he
  rw [extend, extend, dif_pos (sub he), dif_pos (sub he)]
  exact le _

theorem late_meas (F : Set (List Step)) (a : ℝ) (s : Finset Edge) :
    MeasurableSet (late F a s) := by
  simp only [late, Set.ofPred_forall]
  refine MeasurableSet.iInter fun ds ↦ MeasurableSet.iInter fun _ ↦
    MeasurableSet.iInter fun _ ↦ measurableSet_le measurable_const ?_
  exact measurable_pathCost (τ := fun e w ↦ weights w e)
    (fun e ↦ measurable_const.max (measurable_pi_apply e)) _ _

theorem late_extend (F : Set (List Step)) (a : ℝ) (s : Finset Edge) :
    (fun u ↦ extend s u) ⁻¹' late F a s = test F a s := rfl

theorem meas (F : Set (List Step)) (a : ℝ) (s : Finset Edge) :
    MeasurableSet (test F a s) := by
  rw [← late_extend]
  apply (late_meas ..).preimage
  refine measurable_pi_lambda _ fun e ↦ ?_
  by_cases h : e ∈ s
  · simp only [extend, dif_pos h]
    exact measurable_pi_apply _
  · simp only [extend, dif_neg h]
    exact measurable_const

theorem restrict_eq (F : Set (List Step)) (a : ℝ) (s : Finset Edge) :
    (fun (w : Sample) (e : s) ↦ w e.val) ⁻¹' test F a s = late F a s := by
  ext w
  constructor
  · intro h ds mem sub
    apply (h ds mem sub).trans
    apply cost_mono
    intro e he
    simp [extend, sub he]
  · intro h ds mem sub
    apply (h ds mem sub).trans
    apply cost_mono
    intro e he
    simp [extend, sub he]

theorem anti (F : Set (List Step)) (a : ℝ) : Antitone (late F a) :=
  fun _ _ le _ h ds mem sub ↦ h ds mem (sub.trans le)

def allLate (F : Set (List Step)) (a : ℝ) : Set Sample :=
  {w | ∀ ds ∈ F, a ≤ pathCost (weights w) 0 ds}

theorem lim (F : Set (List Step)) (a : ℝ) :
    (⋂ s, late F a s) = allLate F a := by
  ext w
  rw [mem_iInter]
  exact ⟨fun h ds mem ↦ h _ ds mem (le_refl _), fun h _ ds mem _ ↦ h ds mem⟩

theorem associate (F G : Set (List Step)) (a b : ℝ) :
    EdenAxis.law.real (allLate F a) * EdenAxis.law.real (allLate G b) ≤
      EdenAxis.law.real (allLate F a ∩ allLate G b) := by
  rw [← lim, ← lim]
  apply antitone_events (late_meas F a) (late_meas G b) (anti ..) (anti ..)
  intro s
  have h := finite_events exponentialProductLaw_environment.measurable
    exponentialProductLaw_environment.independent s _ _ (meas F a s) (meas G b s)
    (upper ..) (upper ..)
  simpa only [restrict_eq] using h

def routes (q : Vertex) : Set (List Step) := {ds | (0:Vertex) + displacement ds = q}

theorem passage_iff (w : Sample) (a : ℝ) (q : Vertex) :
    a ≤ passageTime (weights w) 0 q ↔ w ∈ allLate (routes q) a := by
  constructor
  · intro h ds mem
    exact h.trans (passageTime_le_cost _ (fun _ ↦ le_max_left ..) _ _ _ mem)
  · intro h
    apply le_csInf (path_costs_nonempty ..)
    rintro z ⟨ds, he, rfl⟩
    exact h ds he

theorem point_eq (n : ℕ) (b : ℝ) :
    {w | b ≤ EdenAxis.point n w} = allLate (routes ((n:ℤ),0)) b := by
  ext w
  simp only [Set.mem_ofPred, EdenAxis.point, axis_scale, passage_iff]

theorem line_eq (n : ℕ) (a : ℝ) :
    {w | a ≤ EdenAxis.line n w} = allLate (⋃ y : ℤ, routes ((n:ℤ),y)) a := by
  ext w
  constructor
  · intro h ds mem
    obtain ⟨y,hy⟩ := Set.mem_iUnion.mp mem
    have le : EdenAxis.line n w ≤ passageTime (weights w) 0 (n,y) := by
      apply ciInf_le
      refine ⟨0, ?_⟩
      rintro _ ⟨_,rfl⟩
      exact passageTime_nonneg _ (fun _ ↦ le_max_left ..) _ _
    exact (passage_iff w a _).mp (le_trans h le) ds hy
  · intro h
    change a ≤ EdenAxis.line n w
    unfold EdenAxis.line
    apply le_ciInf
    intro y
    exact (passage_iff w a _).mpr (fun ds hy ↦ h ds (Set.mem_iUnion.mpr ⟨y,hy⟩))

variable {Ω : Type} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

/-- Subtract one early failure. Apply positive association only to late events. -/
theorem combine {A B C J : Set Ω} (mc : MeasurableSet C)
    (corr : P.real B * P.real C ≤ P.real (B ∩ C))
    (cover : Set.univ ⊆ (A ∪ (B ∪ C)) ∪ J) :
    (1-P.real B)*(1-P.real C)-P.real A ≤ P.real J := by
  have add := measureReal_union_add_inter (μ:=P) (s:=B) mc
  have p : 1 ≤ P.real (A ∪ (B ∪ C)) + P.real J := by
    rw [← probReal_univ (μ:=P)]
    exact (measureReal_mono cover).trans (measureReal_union_le _ _)
  have q : P.real (A ∪ (B ∪ C)) ≤ P.real A + P.real (B ∪ C) := measureReal_union_le _ _
  linarith only [p,q,corr,add]


end Harris

theorem point_measurable (n : ℕ) : Measurable (EdenAxis.point n) :=
  measurable_passageTime (τ := fun e w ↦ weights w e)
    (fun e ↦ measurable_const.max (measurable_pi_apply e)) _ _

theorem late_harris (n : ℕ) (b c : ℝ) :
    EdenAxis.law.real {w | b ≤ line n w} * EdenAxis.law.real {w | c ≤ point n w} ≤
      EdenAxis.law.real ({w | b ≤ line n w} ∩ {w | c ≤ point n w}) := by
  rw [Harris.line_eq, Harris.point_eq]
  exact Harris.associate ..

theorem joint (n : ℕ) (a b c : ℝ) :
    (1-EdenAxis.law.real {w | b ≤ line n w}) * (1-EdenAxis.law.real {w | c ≤ point n w}) -
      EdenAxis.law.real {w | line n w ≤ a} ≤
      EdenAxis.law.real {w | (a ≤ line n w ∧ line n w ≤ b) ∧ (a ≤ point n w ∧ point n w ≤ c)} := by
  apply Harris.combine (measurableSet_le measurable_const (point_measurable n)) (late_harris n b c)
  intro w _
  by_cases ha : line n w ≤ a
  · exact Or.inl (Or.inl ha)
  by_cases hb : b ≤ line n w
  · exact Or.inl (Or.inr (Or.inl hb))
  by_cases hc : c ≤ point n w
  · exact Or.inl (Or.inr (Or.inr hc))
  have aw := le_of_not_ge ha
  exact Or.inr ⟨⟨aw,le_of_not_ge hb⟩,aw.trans (cover n w),le_of_not_ge hc⟩

end EdenTails
end

#check EdenTails.joint
#print axioms EdenTails.Harris.associate
#print axioms EdenTails.late_harris
#print axioms EdenTails.joint
