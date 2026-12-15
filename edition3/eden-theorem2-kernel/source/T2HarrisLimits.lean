import T2HarrisBase

/-! From independent coordinates to increasing events, then continuity from above.
The exhaustion is indexed by finite edge sets and does not require independence
between different truncations. -/
open MeasureTheory ProbabilityTheory Filter Set
open scoped ENNReal Topology

namespace EdenTails.Harris
set_option autoImplicit false
set_option maxHeartbeats 1500000

section Events
variable {A : Type} [Preorder A] [MeasurableSpace A]

theorem test_indicator {s : Set A} (ms : MeasurableSet s) (hs : IsUpperSet s) :
    Test (s.indicator (1 : A → ℝ)) := by
  refine ⟨measurable_const.indicator ms,?_,?_⟩
  · intro x y le
    by_cases h : x ∈ s
    · simp [Set.indicator_of_mem h,Set.indicator_of_mem (hs le h)]
    rw [Set.indicator_of_notMem h]
    exact Set.indicator_nonneg (fun _ _ ↦ zero_le_one) y
  intro x
  by_cases hx : x ∈ s <;> simp [hx]

theorem Associated.events {μ : Measure A} (ha : Associated μ)
    {s t : Set A} (ms : MeasurableSet s) (mt : MeasurableSet t)
    (hs : IsUpperSet s) (ht : IsUpperSet t) :
    μ.real s * μ.real t ≤ μ.real (s ∩ t) := by
  have mul : (fun x ↦ s.indicator (1:A → ℝ) x * t.indicator (1:A → ℝ) x) =
      (s ∩ t).indicator (1:A → ℝ) := by
    funext x
    by_cases a : x ∈ s <;> by_cases b : x ∈ t <;> simp [a,b]
  have h := ha _ _ (test_indicator ms hs) (test_indicator mt ht)
  rw [mul,integral_indicator_one ms,integral_indicator_one mt,
      integral_indicator_one (ms.inter mt)] at h
  exact h
end Events

variable {Ω E : Type} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {X : E → Ω → ℝ}

/-- The product distribution is derived from the independent edge variables. -/
theorem finite_events (mx : ∀ i, Measurable (X i)) (ind : iIndepFun X P)
    (s : Finset E) (U V : Set (s → ℝ)) (mU : MeasurableSet U) (mV : MeasurableSet V)
    (u : IsUpperSet U) (v : IsUpperSet V) :
    let y := fun ω (i : s) ↦ X i.val ω
    P.real (y ⁻¹' U) * P.real (y ⁻¹' V) ≤ P.real (y ⁻¹' U ∩ y ⁻¹' V) := by
  intro y
  have my : Measurable y := measurable_pi_lambda _ (fun i ↦ mx i.val)
  have assoc : Associated (P.map y) := by
    have idx := ind.precomp (g:=fun i : s ↦ i.val) Subtype.val_injective
    have law : P.map y = Measure.pi (fun i : s ↦ P.map (X i.val)) :=
      idx.map_fun_eq_pi_map (fun i ↦ (mx i.val).aemeasurable)
    let : ∀ i : s, IsProbabilityMeasure (P.map (X i.val)) :=
      fun i ↦ Measure.isProbabilityMeasure_map (mx i.val).aemeasurable
    rw [law]
    exact finite_product _
  have h := assoc.events mU mV u v
  simpa only [measureReal_def,Measure.map_apply my mU,Measure.map_apply my mV,
    Measure.map_apply my (mU.inter mV),preimage_inter] using h

/-- Finite approximations may be empty or have zero probability. -/
theorem antitone_real {J : Type} [Preorder J] [Nonempty J]
    [(atTop : Filter J).IsCountablyGenerated] (P : Measure Ω) [IsProbabilityMeasure P]
    {f : J → Set Ω} (mf : ∀ j, MeasurableSet (f j)) (af : Antitone f) :
    Tendsto (fun j ↦ P.real (f j)) atTop (𝓝 (P.real (⋂ j, f j))) := by
  obtain ⟨j⟩ := ‹Nonempty J›
  exact (ENNReal.tendsto_toReal (measure_ne_top P _)).comp
    (tendsto_measure_iInter_atTop (μ:=P) (fun i ↦ (mf i).nullMeasurableSet)
      af ⟨j,measure_ne_top P _⟩)

/-- Independent finite-coordinate Harris bounds survive the decreasing limit. -/
theorem antitone_events [Countable E] {f g : Finset E → Set Ω}
    (mf : ∀ j, MeasurableSet (f j)) (mg : ∀ j, MeasurableSet (g j))
    (af : Antitone f) (ag : Antitone g)
    (step : ∀ j, P.real (f j)*P.real (g j) ≤ P.real (f j ∩ g j)) :
    P.real (⋂ j, f j) * P.real (⋂ j, g j) ≤ P.real ((⋂ j, f j) ∩ ⋂ j, g j) := by
  classical
  have inter : Antitone (fun j ↦ f j ∩ g j) :=
    fun _ _ le ↦ Set.inter_subset_inter (af le) (ag le)
  have last := antitone_real P (fun j ↦ (mf j).inter (mg j)) inter
  rw [Set.iInter_inter_distrib] at last
  exact le_of_tendsto_of_tendsto ((antitone_real P mf af).mul (antitone_real P mg ag))
    last (Eventually.of_forall step)

end EdenTails.Harris

#print axioms EdenTails.Harris.finite_events
#print axioms EdenTails.Harris.antitone_events
