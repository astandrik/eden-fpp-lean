import PaperLower

/-! Local review candidate. The original weights are used directly.
The path recursion and the indexing of the undirected edges are written out
independently of the source definitions. This module does not need AllBlocks. -/
namespace EdenReview
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

abbrev Weights := ((ℤ × ℤ) × Bool) → ℝ

def move : Step → ℤ × ℤ
  | .east => (1, 0)
  | .west => (-1, 0)
  | .north => (0, 1)
  | .south => (0, -1)

def key (p : ℤ × ℤ) : Step → (ℤ × ℤ) × Bool
  | .east => (p, false)
  | .west => (p + (-1, 0), false)
  | .north => (p, true)
  | .south => (p + (0, -1), true)

def cost (w : Weights) (p : ℤ × ℤ) : List Step → ℝ
  | [] => 0
  | d :: ds => w (key p d) + cost w (p + move d) ds

def time (w : Weights) (n : ℕ) : ℝ :=
  sInf {t : ℝ | ∃ ds : List Step, (0 : ℤ × ℤ) + (ds.map move).sum = ((n:ℤ), 0) ∧
    cost w (0 : Vertex) ds = t}

theorem move_eq : move = Step.delta := by
  funext d
  cases d <;> rfl

theorem key_eq (p : ℤ × ℤ) (d : Step) : key p d = d.edge p := by
  cases d <;> rfl

theorem reverse_key (p : ℤ × ℤ) (d : Step) : key (p + move d) d.reverse = key p d := by
  rw [move_eq, key_eq, key_eq, Step.edge_reverse]

theorem same_edge_twice (w : Weights) (p : ℤ × ℤ) (d : Step) :
    cost w p [d,d.reverse] = 2 * w (key p d) := by
  rw [cost, cost, cost, reverse_key, add_zero, two_mul]

theorem cost_eq (w : Weights) (p : ℤ × ℤ) (ds : List Step) :
    cost w p ds = pathCost w p ds := by
  induction ds generalizing p with
  | nil => rfl
  | cons d ds ih => rw [cost, pathCost, ih, key_eq, move_eq]

theorem time_eq (w : Weights) (n : ℕ) :
    time w n = passageTime w (0 : Vertex) ((n:ℤ),0) := by
  simp only [time, passageTime, displacement, move_eq, cost_eq]

theorem explicit_axis (n : ℕ) : n • ((1,0) : Vertex) = ((n:ℤ),0) := by
  ext <;> simp

example : latticeEmbed ((1,0) : Vertex) 0 = 1 ∧ latticeEmbed ((1,0) : Vertex) 1 = 0 := by
  simp [latticeEmbed]

example : Function.Bijective companionEdge :=
  ⟨companionEdge_injective, companionEdge_surjective⟩

theorem edge_law :
    IsProbabilityMeasure (Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1)) ∧
    iIndepFun (fun (e : (ℤ × ℤ) × Bool) (w : Weights) ↦ w e)
      (Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1)) ∧
    ∀ e : (ℤ × ℤ) × Bool, Measure.map (fun w : Weights ↦ w e)
      (Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1)) = expMeasure 1 :=
  ⟨exponentialProductLaw_environment.probability, exponentialProductLaw_environment.independent,
    exponentialProductLaw_environment.marginal⟩

theorem rate_one (e : (ℤ × ℤ) × Bool) (x : ℝ) :
    cdf (Measure.map (fun w : Weights ↦ w e)
      (Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1))) x =
      if 0 ≤ x then 1 - Real.exp (-x) else 0 := by
  rw [edge_law.2.2 e]
  simpa only [one_mul] using cdf_expMeasure_eq (r := 1) (by norm_num) x

theorem unit_mean : (∫ x : ℝ, x ∂expMeasure 1) = 1 := by
  simpa using OAI.CompanionFPP.integral_exponential_pow 1

/-- Positivity is needed before taking the reciprocal of the limiting constant. -/
theorem axial_positive :
    0 < actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) :=
  lt_trans (by norm_num : (0:ℝ) < 384333973715964/1000000000000000) EdenPaper.lower_fine

/-- A direct specialization on any probability space, with the independence
and marginal assumptions exposed individually. No clipped representative is used. -/
theorem iid_limit {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    (w : ((ℤ × ℤ) × Bool) → Ω → ℝ)
    (hp : IsProbabilityMeasure P) (hmeas : ∀ e, Measurable (w e))
    (hind : iIndepFun w P) (hmarg : ∀ e, Measure.map (w e) P = expMeasure 1) :
    ∀ᵐ ω ∂P, (∀ e, 0 < w e ω) ∧
      Tendsto (fun n : ℕ ↦ time (fun e ↦ w e ω) n / (n:ℝ)) atTop
        (𝓝 (actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)))) ∧
      Tendsto (fun n : ℕ ↦ (n:ℝ) / time (fun e ↦ w e ω) n) atTop
        (𝓝 (1 / actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)))) := by
  have law : ExponentialEnvironment P w := ⟨hp,hmeas,hind,hmarg⟩
  filter_upwards [actualSourceTimeConstant_lattice_limits law, law.ae_positive] with ω hw hpos
  have ht : Tendsto (fun n : ℕ ↦ time (fun e ↦ w e ω) n / (n:ℝ)) atTop
      (𝓝 (actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)))) := by
    simpa only [time_eq, explicit_axis] using hw ((1,0) : Vertex)
  refine ⟨hpos, ht, ?_⟩
  simpa only [inv_div, one_div] using ht.inv₀ axial_positive.ne'

theorem raw_limit :
    ∀ᵐ τ ∂Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1),
      (∀ e, 0 < τ e) ∧
      Tendsto (fun n : ℕ ↦ time τ n / (n:ℝ)) atTop
        (𝓝 (actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)))) ∧
      Tendsto (fun n : ℕ ↦ (n:ℝ) / time τ n) atTop
        (𝓝 (1 / actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)))) :=
  iid_limit exponentialProductLaw (fun e (τ : Weights) ↦ τ e)
    edge_law.1 exponentialProductLaw_environment.measurable edge_law.2.1 edge_law.2.2

/-- Uniqueness holds among all real constants, without any interval restriction. -/
theorem any_limit {c : ℝ}
    (h : ∀ᵐ τ ∂Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1),
      Tendsto (fun n : ℕ ↦ time τ n / (n:ℝ)) atTop (𝓝 c)) :
    c = actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) := by
  let _ : IsProbabilityMeasure exponentialProductLaw :=
    exponentialProductLaw_environment.probability
  have hw : ∀ᵐ τ ∂exponentialProductLaw,
      Tendsto (fun n : ℕ ↦ time τ n / (n:ℝ)) atTop (𝓝 c) := h
  obtain ⟨_,hc,_,hμ,_⟩ := (hw.and raw_limit).exists
  exact tendsto_nhds_unique hc hμ

theorem sharp_speed (c : ℝ) (lo : 384333973715964/1000000000000000 < c)
    (hi : c ≤ 434953314/1000000000) :
    1000000000/434953314 ≤ 1/c ∧ 1/c < 1000000000000000/384333973715964 := by
  have hp : 0 < c := by linarith only [lo]
  constructor
  · rw [le_div_iff₀ hp]
    linarith only [hi]
  · rw [div_lt_iff₀ hp]
    linarith only [lo]

end
end EdenReview

#print axioms EdenReview.move_eq
#print axioms EdenReview.key_eq
#print axioms EdenReview.reverse_key
#print axioms EdenReview.same_edge_twice
#print axioms EdenReview.cost_eq
#print axioms EdenReview.time_eq
#print axioms EdenReview.explicit_axis
#print axioms EdenReview.edge_law
#print axioms EdenReview.rate_one
#print axioms EdenReview.unit_mean
#print axioms EdenReview.axial_positive
#print axioms EdenReview.iid_limit
#print axioms EdenReview.raw_limit
#print axioms EdenReview.any_limit
#print axioms EdenReview.sharp_speed
