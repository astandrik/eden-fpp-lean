import Mathlib.Data.Set.Finite.List
import AxisBridge

/-! Reduction from the infinite lattice to finite path families.
Length cutoffs are deterministic and apply to undirected walks from zero.
Repeated edges, if any, are charged with their same original weights. -/

open OAI OAI.PlanarFPP Filter Set MeasureTheory ProbabilityTheory EdenAxis
open scoped Topology
noncomputable section
namespace EdenAxis

local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability
local instance : Finite Step := by
  let code : Step → Fin 4 := fun d => match d with
    | .east => 0 | .west => 1 | .north => 2 | .south => 3
  apply Finite.of_injective code
  intro d e h
  cases d <;> cases e <;> simp_all [code]

/-- Paths crossing to x=n, optionally restricted to the axis point. -/
def walks (axisOnly : Bool) (n k : ℕ) : Set (List Step) :=
  {ds | ds.length ≤ n+k ∧ (displacement ds).1=n ∧
        (axisOnly = true → (displacement ds).2=0)}

theorem walks_finite (b : Bool) (n k : ℕ) : (walks b n k).Finite := by
  exact (List.finite_length_le Step (n+k)).subset fun _ h => h.1

theorem walks_nonempty (b : Bool) (n k : ℕ) : (walks b n k).Nonempty := by
  refine ⟨horizontal n, ?_⟩
  simp [walks,displacement_horizontal]
  simp [horizontal]

def shortTime (b : Bool) (n k : ℕ) (w : Sample) : ℝ :=
  ⨅ ds : walks b n k, pathCost (weights w) 0 ds.1

theorem short_nonneg (b : Bool) (n k : ℕ) (w : Sample) : 0 ≤ shortTime b n k w := by
  have := (walks_nonempty b n k).to_subtype
  exact le_ciInf fun _ => pathCost_nonneg (fun _ => le_max_left _ _) _ _

theorem short_le (b : Bool) (n k : ℕ) (w : Sample)
    (ds : List Step) (h : ds ∈ walks b n k) :
    shortTime b n k w ≤ pathCost (weights w) 0 ds := by
  unfold shortTime
  exact ciInf_le (f:=fun a : walks b n k => pathCost (weights w) 0 a.1)
    ⟨0, by
      rintro _ ⟨a,rfl⟩
      exact pathCost_nonneg (fun _ => le_max_left _ _) _ _⟩ ⟨ds,h⟩

theorem short_measurable (b : Bool) (n k : ℕ) : Measurable (shortTime b n k) := by
  have : Finite (walks b n k) := (walks_finite b n k).to_subtype
  exact Measurable.iInf (fun ds : walks b n k =>
    measurable_pathCost (τ:=fun e w => weights w e)
      (fun e => measurable_const.max (measurable_pi_apply e)) 0 ds.1)

theorem short_antitone (b : Bool) (n : ℕ) (w : Sample) :
    Antitone (fun k : ℕ => shortTime b n k w) := by
  intro j k hjk
  have := (walks_nonempty b n j).to_subtype
  apply le_ciInf
  intro ds
  exact short_le b n k w ds.1
    ⟨ds.2.1.trans (Nat.add_le_add_left hjk _),ds.2.2⟩

theorem line_le_short (n k : ℕ) (w : Sample) : line n w ≤ shortTime false n k w := by
  have := (walks_nonempty false n k).to_subtype
  apply le_ciInf
  intro ds
  have hb : BddBelow (range fun y : ℤ => passageTime (weights w) 0 (n,y)) :=
    ⟨0,by
      rintro _ ⟨_,rfl⟩
      exact passageTime_nonneg _ (fun _ => le_max_left _ _) _ _⟩
  refine (ciInf_le hb (displacement ds.1).2).trans ?_
  exact passageTime_le_cost _ (fun _ => le_max_left _ _) _ _ ds.1
    (by rw [zero_add]; exact Prod.ext ds.2.2.1 rfl)

theorem short_line_limit (n : ℕ) (w : Sample) :
    Tendsto (fun k : ℕ => shortTime false n k w) atTop (𝓝 (line n w)) := by
  have hb : BddBelow (range fun k => shortTime false n k w) :=
    ⟨0,by rintro _ ⟨_,rfl⟩; exact short_nonneg ..⟩
  have eq : (⨅ k, shortTime false n k w) = line n w := by
    refine le_antisymm ?_ (le_ciInf fun k => line_le_short n k w)
    apply le_ciInf
    intro y
    apply le_csInf (path_costs_nonempty _ _ _)
    rintro _ ⟨ds,hds,rfl⟩
    rw [zero_add] at hds
    exact (ciInf_le hb ds.length).trans (short_le false n ds.length w ds
      ⟨by omega,by rw [hds],by simp⟩)
  rw [← eq]
  exact tendsto_atTop_ciInf (short_antitone false n w) hb

theorem laplace_of_short
    (finite : ∀ n k : ℕ,
      (∫ w, Real.exp (-EdenRational.rate * shortTime false n k w) ∂law) ≤ (59/100:ℝ)^n)
    (n : ℕ) :
    (∫ w, Real.exp (-EdenRational.rate * line n w) ∂law) ≤ (59/100:ℝ)^n := by
  have hx : Tendsto (fun k => ∫ w, Real.exp (-EdenRational.rate * shortTime false n k w) ∂law)
      atTop (𝓝 (∫ w, Real.exp (-EdenRational.rate * line n w) ∂law)) := by
    apply tendsto_integral_of_dominated_convergence (fun _ => 1)
    · exact fun k => (measurable_const.mul (short_measurable false n k)).exp.aestronglyMeasurable
    · exact integrable_const _
    · intro k
      filter_upwards with w
      rw [Real.norm_eq_abs,abs_of_pos (Real.exp_pos _),Real.exp_le_one_iff]
      exact mul_nonpos_of_nonpos_of_nonneg (by norm_num [EdenRational.rate]) (short_nonneg ..)
    · filter_upwards with w
      exact (tendsto_const_nhds.mul (short_line_limit n w)).rexp
  exact le_of_tendsto hx (Eventually.of_forall (finite n))

theorem point_le_short (n k : ℕ) (w : Sample) : point n w ≤ shortTime true n k w := by
  have := (walks_nonempty true n k).to_subtype
  apply le_ciInf
  intro ds
  unfold point
  rw [axis_scale]
  exact passageTime_le_cost _ (fun _ => le_max_left _ _) _ _ ds.1
    (by rw [zero_add]; exact Prod.ext ds.2.2.1 (ds.2.2.2 rfl))

theorem path_integrable (p : Vertex) (ds : List Step) :
    Integrable (fun w : Sample => pathCost (weights w) p ds) law := by
  induction ds generalizing p with
  | nil => exact integrable_const 0
  | cons d ds ih =>
    have h := CompanionFPP.integrable_exponential_pow 1
    simp only [pow_one] at h
    have hu : Integrable (fun w : Sample => w (d.edge p)) law :=
      (measurePreserving_eval_infinitePi (fun _ : Edge => expMeasure 1)
        (d.edge p)).integrable_comp_of_integrable h
    have hw : Integrable (fun w => weights w (d.edge p)) law := by
      apply hu.congr
      filter_upwards [ae_weights] with ω hω
      simp only [hω]
    exact hw.add (ih (p+d.delta))

theorem short_integrable (b : Bool) (n k : ℕ) :
    Integrable (shortTime b n k) law := by
  obtain ⟨ds,hds⟩ := walks_nonempty b n k
  apply (path_integrable 0 ds).mono' (short_measurable b n k).aestronglyMeasurable
  filter_upwards with ω
  rw [Real.norm_eq_abs,abs_of_nonneg (short_nonneg b n k ω)]
  exact short_le b n k ω ds hds

/-- The lower obligation needs all length cutoffs, while the upper one
only needs some sufficiently large cutoff for each finite block comparison. -/
theorem finite_strict_interval
    (early : ∀ n k : ℕ,
      (∫ w, Real.exp (-EdenRational.rate * shortTime false n k w) ∂law) ≤ (59/100:ℝ)^n)
    (overhead : ℝ)
    (late : ∀ n : ℕ, ∃ H : ℝ, ∀ j : ℕ, 0 < j → ∃ k : ℕ,
      (∫ w, shortTime true (j^2*(n+4)) k w ∂law) ≤
        (j:ℝ)^2*(overhead+n*(434953314/1000000000))+H*j) :
    1153/3000 < mu ∧ mu < 87/200 := by
  apply strict_interval (laplace_of_short early) overhead
  intro n
  obtain ⟨H,h⟩ := late n
  refine ⟨H, fun j hj => ?_⟩
  obtain ⟨k,hk⟩ := h j hj
  exact (integral_mono (point_integrable _) (short_integrable ..) fun w => point_le_short _ k w).trans hk

end EdenAxis
end
