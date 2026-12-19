/-
SPDX-License-Identifier: Apache-2.0
Modified for Eden FPP. Local compatibility port from openai/math at
0a7d702ba75db81ba09de7600adeefcd637588c1 (see src/lean/LICENSE).
OAI/Probability modules combined in dependency order, OAI imports inlined.
Mathlib.Basic.Real.Basic renamed to Mathlib.Data.Real.Basic in this port.
No build scripts from the source distribution are executed.
-/
import Lean.Elab.Tactic.Omega
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Group.Prod
import Mathlib.Algebra.Order.Algebra
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.List
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Analysis.Calculus.ContDiff.Defs
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Analysis.Calculus.FDeriv.Basic
import Mathlib.Analysis.InnerProductSpace.Dual
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.LocallyConvex.WeakSpace
import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Analysis.Normed.Module.DoubleDual
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Subadditive
import Mathlib.Data.Real.Basic
import Mathlib.Combinatorics.SimpleGraph.Paths
import Mathlib.Combinatorics.SimpleGraph.Walk.Operations
import Mathlib.Data.EReal.Operations
import Mathlib.Data.Int.Interval
import Mathlib.Data.Set.Finite.Lemmas
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Function.LpOrder
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.Lebesgue.Markov
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.OuterMeasure.BorelCantelli
import Mathlib.Probability.Distributions.Exponential
import Mathlib.Probability.Independence.Basic
import Mathlib.Probability.Independence.InfinitePi
import Mathlib.Probability.Independence.Integration
import Mathlib.Probability.Moments.MGFAnalytic
import Mathlib.Probability.Moments.Variance
import Mathlib.Probability.ProductMeasure
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Topology.Algebra.InfiniteSum.Order
import Mathlib.Topology.Instances.Int
import Mathlib.Topology.MetricSpace.Bounded

set_option maxHeartbeats 1000000

-- BEGIN OAI/Probability/FirstPassage/Paths.lean






namespace OAI

namespace PlanarFPP

abbrev Vertex := ℤ × ℤ

abbrev Edge := Vertex × Bool

inductive Step where
  | east | west | north | south
  deriving DecidableEq

def Step.delta : Step → Vertex
  | .east => (1, 0)
  | .west => (-1, 0)
  | .north => (0, 1)
  | .south => (0, -1)

def Step.reverse : Step → Step
  | .east => .west
  | .west => .east
  | .north => .south
  | .south => .north

def Step.edge (p : Vertex) : Step → Edge
  | .east => (p, false)
  | .west => (p + (-1, 0), false)
  | .north => (p, true)
  | .south => (p + (0, -1), true)

@[simp] theorem Step.delta_reverse (d : Step) : d.reverse.delta = -d.delta := by
  cases d <;> rfl

@[simp] theorem Step.edge_reverse (p : Vertex) (d : Step) :
    d.reverse.edge (p + d.delta) = d.edge p := by
  cases d <;> simp [Step.reverse, Step.edge, Step.delta, Prod.ext_iff]

def displacement (ds : List Step) : Vertex := (ds.map Step.delta).sum

def pathCost (τ : Edge → ℝ) (p : Vertex) : List Step → ℝ
  | [] => 0
  | d :: ds => τ (d.edge p) + pathCost τ (p + d.delta) ds

@[simp] theorem displacement_nil : displacement [] = 0 := rfl
@[simp] theorem displacement_cons (d : Step) (ds : List Step) :
    displacement (d :: ds) = d.delta + displacement ds := by simp [displacement]
@[simp] theorem displacement_append (ds es : List Step) :
    displacement (ds ++ es) = displacement ds + displacement es := by
  simp [displacement]

theorem pathCost_append (τ : Edge → ℝ) (p : Vertex) (ds es : List Step) :
    pathCost τ p (ds ++ es) =
      pathCost τ p ds + pathCost τ (p + displacement ds) es := by
  induction ds generalizing p with
  | nil => simp [pathCost]
  | cons d ds ih => simp [pathCost, ih, add_assoc]

theorem pathCost_nonneg {τ : Edge → ℝ} (hτ : ∀ e, 0 ≤ τ e)
    (p : Vertex) (ds : List Step) : 0 ≤ pathCost τ p ds := by
  induction ds generalizing p with
  | nil => exact le_refl 0
  | cons d ds ih => exact add_nonneg (hτ _) (ih _)

noncomputable def transverse (b : ℝ) (z : Vertex) : ℝ := z.2 - b * z.1
noncomputable def support (b m a : ℝ) (z : Vertex) : ℝ := m * z.1 + a * transverse b z
noncomputable def defect (τ : Edge → ℝ) (b m a : ℝ) (p : Vertex) (ds : List Step) : ℝ :=
  pathCost τ p ds - support b m a (displacement ds)

@[simp] theorem transverse_add (b : ℝ) (z w : Vertex) :
    transverse b (z + w) = transverse b z + transverse b w := by
  simp [transverse]; ring
@[simp] theorem support_add (b m a : ℝ) (z w : Vertex) :
    support b m a (z + w) = support b m a z + support b m a w := by
  simp [support]; ring

theorem defect_append (τ : Edge → ℝ) (b m a : ℝ) (p : Vertex) (ds es : List Step) :
    defect τ b m a p (ds ++ es) =
      defect τ b m a p ds + defect τ b m a (p + displacement ds) es := by
  simp [defect, pathCost_append]; ring

theorem minimum_defect (τ : Edge → ℝ) (b m am ap : ℝ) (ha : am ≤ ap)
    (p : Vertex) (ds : List Step) :
    min (defect τ b m ap p ds) (defect τ b m am p ds) =
      defect τ b m ((am + ap) / 2) p ds -
        ((ap - am) / 2) * |transverse b (displacement ds)| := by
  unfold defect support
  by_cases hr : 0 ≤ transverse b (displacement ds)
  · rw [abs_of_nonneg hr, min_eq_left]
    · ring
    · nlinarith [mul_nonneg (sub_nonneg.mpr ha) hr]
  · have hr' : transverse b (displacement ds) ≤ 0 := le_of_not_ge hr
    rw [abs_of_nonpos hr', min_eq_right]
    · ring
    · nlinarith [mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr ha) hr']

theorem transverse_chunk_witness (τ : Edge → ℝ) (b m am ap η s : ℝ)
    (ha : am ≤ ap) (hs : 0 < s) (hη : 0 < η)
    (hgap : 4 * η ≤ (ap - am) / 2) (p : Vertex) (ds : List Step)
    (hfull : s ≤ |transverse b (displacement ds)|)
    (hcheap : defect τ b m ((am + ap) / 2) p ds < η * s) :
    defect τ b m ap p ds < -η * s ∨ defect τ b m am p ds < -η * s := by
  have hm := minimum_defect τ b m am ap ha p ds
  have hg : 0 ≤ (ap - am) / 2 := by linarith
  have hprod := mul_le_mul_of_nonneg_left hfull hg
  have hprod' := mul_le_mul_of_nonneg_right hgap (le_of_lt hs)
  have : min (defect τ b m ap p ds) (defect τ b m am p ds) < -η * s := by
    nlinarith [mul_pos hη hs]
  exact min_lt_iff.mp this

end PlanarFPP

end OAI


-- BEGIN OAI/Probability/FirstPassage/Target.lean







namespace OAI

namespace PlanarFPP
open MeasureTheory ProbabilityTheory Filter
open scoped Topology

abbrev Plane := EuclideanSpace ℝ (Fin 2)

noncomputable def latticeFloor (v : Plane) : Vertex := (⌊v 0⌋, ⌊v 1⌋)

noncomputable def passageTime (τ : Edge → ℝ) (p q : Vertex) : ℝ :=
  sInf {t | ∃ ds : List Step, p + displacement ds = q ∧ pathCost τ p ds = t}

structure TimeConstantNorm (μ : Plane → ℝ) : Prop where
  nonneg : ∀ v, 0 ≤ μ v
  zero_iff : ∀ v, μ v = 0 ↔ v = 0
  triangle : ∀ v w, μ (v + w) ≤ μ v + μ w
  homogeneous : ∀ (a : ℝ) v, μ (a • v) = |a| * μ v

structure ExponentialEnvironment {Ω : Type*} [MeasurableSpace Ω]
    (P : Measure Ω) (τ : Edge → Ω → ℝ) : Prop where
  probability : IsProbabilityMeasure P
  measurable : ∀ e, Measurable (τ e)
  independent : iIndepFun τ P
  marginal : ∀ e, Measure.map (τ e) P = expMeasure 1

def IsTimeConstant {Ω : Type*} [MeasurableSpace Ω]
    (P : Measure Ω) (τ : Edge → Ω → ℝ) (μ : Plane → ℝ) : Prop :=
  ∀ v : Plane, ∀ᵐ ω ∂P,
    Tendsto (fun t : ℝ => passageTime (fun e => τ e ω) (0, 0)
      (latticeFloor (t • v)) / t) atTop (𝓝 (μ v))

def DifferentiableAwayFromOrigin (μ : Plane → ℝ) : Prop :=
  ∀ v : Plane, v ≠ 0 → ∃ ℓ : Plane →L[ℝ] ℝ, HasFDerivAt μ ℓ v

def UniqueNormalizedSupports (μ : Plane → ℝ) : Prop :=
  ∀ v : Plane, μ v = 1 → ∃! ℓ : Plane →L[ℝ] ℝ,
    ℓ v = 1 ∧ ∀ w, ℓ w ≤ μ w

def C1UnitSphere (μ : Plane → ℝ) : Prop :=
  ∀ v : Plane, μ v = 1 → ∃ U : Set Plane, IsOpen U ∧ v ∈ U ∧
    ∃ g : Plane → ℝ, ContDiffOn ℝ 1 g U ∧
      (∀ w ∈ U, μ w = 1 ↔ g w = 0) ∧
      ∀ w ∈ U, g w = 0 → ∃ ℓ : Plane →L[ℝ] ℝ,
        HasFDerivAt g ℓ w ∧ ℓ ≠ 0

def MainDifferentiabilityTarget : Prop :=
  ∀ (Ω : Type) [MeasurableSpace Ω] (P : Measure Ω) (τ : Edge → Ω → ℝ)
    (μ : Plane → ℝ),
    ExponentialEnvironment P τ → TimeConstantNorm μ → IsTimeConstant P τ μ →
      DifferentiableAwayFromOrigin μ ∧ UniqueNormalizedSupports μ ∧ C1UnitSphere μ

end PlanarFPP

end OAI


-- BEGIN OAI/Probability/FirstPassage/PassageTime.lean


namespace OAI

namespace PlanarFPP

def horizontal (n : ℤ) : List Step :=
  if 0 ≤ n then List.replicate n.toNat Step.east
  else List.replicate (-n).toNat Step.west

def vertical (n : ℤ) : List Step :=
  if 0 ≤ n then List.replicate n.toNat Step.north
  else List.replicate (-n).toNat Step.south

theorem displacement_horizontal (n : ℤ) : displacement (horizontal n) = (n, 0) := by
  by_cases hn : 0 ≤ n
  · simp [horizontal, hn, displacement, Step.delta,
      Int.toNat_of_nonneg hn]
  · have hn' : 0 ≤ -n := by omega
    simp [horizontal, hn, displacement, Step.delta,
      Int.toNat_of_nonneg hn']

theorem displacement_vertical (n : ℤ) : displacement (vertical n) = (0, n) := by
  by_cases hn : 0 ≤ n
  · simp [vertical, hn, displacement, Step.delta,
      Int.toNat_of_nonneg hn]
  · have hn' : 0 ≤ -n := by omega
    simp [vertical, hn, displacement, Step.delta,
      Int.toNat_of_nonneg hn']

theorem exists_path (p q : Vertex) : ∃ ds, p + displacement ds = q := by
  refine ⟨horizontal (q.1 - p.1) ++ vertical (q.2 - p.2), ?_⟩
  rw [displacement_append, displacement_horizontal, displacement_vertical]
  ext <;> simp

theorem path_costs_nonempty (τ : Edge → ℝ) (p q : Vertex) :
    {t | ∃ ds : List Step, p + displacement ds = q ∧ pathCost τ p ds = t}.Nonempty := by
  obtain ⟨ds, hds⟩ := exists_path p q
  exact ⟨pathCost τ p ds, ds, hds, rfl⟩

theorem path_costs_bddBelow (τ : Edge → ℝ) (hτ : ∀ e, 0 ≤ τ e) (p q : Vertex) :
    BddBelow {t | ∃ ds : List Step, p + displacement ds = q ∧ pathCost τ p ds = t} := by
  refine ⟨0, ?_⟩
  rintro t ⟨ds, _, rfl⟩
  exact pathCost_nonneg hτ p ds

theorem passageTime_nonneg (τ : Edge → ℝ) (hτ : ∀ e, 0 ≤ τ e) (p q : Vertex) :
    0 ≤ passageTime τ p q := by
  apply le_csInf (path_costs_nonempty τ p q)
  rintro t ⟨ds, _, rfl⟩
  exact pathCost_nonneg hτ p ds

theorem passageTime_le_cost (τ : Edge → ℝ) (hτ : ∀ e, 0 ≤ τ e)
    (p q : Vertex) (ds : List Step) (hend : p + displacement ds = q) :
    passageTime τ p q ≤ pathCost τ p ds :=
  csInf_le (path_costs_bddBelow τ hτ p q) ⟨ds, hend, rfl⟩

theorem passageTime_self (τ : Edge → ℝ) (hτ : ∀ e, 0 ≤ τ e) (p : Vertex) :
    passageTime τ p p = 0 := by
  apply le_antisymm _ (passageTime_nonneg τ hτ p p)
  exact passageTime_le_cost τ hτ p p [] (by simp)

theorem exists_near_optimal_path (τ : Edge → ℝ) (p q : Vertex)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ ds : List Step, p + displacement ds = q ∧
      pathCost τ p ds < passageTime τ p q + ε := by
  obtain ⟨t, ⟨ds, hend, hcost⟩, ht⟩ :=
    exists_lt_of_csInf_lt (path_costs_nonempty τ p q)
      (show sInf {t | ∃ ds : List Step, p + displacement ds = q ∧ pathCost τ p ds = t}
        < passageTime τ p q + ε by change passageTime τ p q < _; linarith)
  exact ⟨ds, hend, by simpa [hcost] using ht⟩

theorem passageTime_triangle (τ : Edge → ℝ) (hτ : ∀ e, 0 ≤ τ e) (p q r : Vertex) :
    passageTime τ p r ≤ passageTime τ p q + passageTime τ q r := by
  apply le_of_forall_pos_lt_add
  intro ε hε
  obtain ⟨ds, hd, hdc⟩ := exists_near_optimal_path τ p q (ε / 2) (by linarith)
  obtain ⟨es, he, hec⟩ := exists_near_optimal_path τ q r (ε / 2) (by linarith)
  have hfinish : p + displacement (ds ++ es) = r := by
    rw [displacement_append, ← add_assoc, hd, he]
  have hc := passageTime_le_cost τ hτ p r (ds ++ es) hfinish
  rw [pathCost_append, hd] at hc
  linarith

end PlanarFPP

end OAI


-- BEGIN OAI/Probability/FirstPassage/ProbabilityFoundations.lean



namespace OAI

namespace PlanarFPP
open MeasureTheory ProbabilityTheory Set Filter

instance : Countable Step := by
  let code : Step → ℕ := fun d => match d with
    | .east => 0 | .west => 1 | .north => 2 | .south => 3
  have hi : Function.Injective code := by
    intro d e h
    cases d <;> cases e <;> simp_all [code]
  exact hi.countable

noncomputable instance rateOneProbability : IsProbabilityMeasure (expMeasure 1) :=
  isProbabilityMeasure_expMeasure (by norm_num)

noncomputable def exponentialProductLaw : Measure (Edge → ℝ) :=
  Measure.infinitePi (fun _ : Edge => expMeasure 1)

theorem exponentialProductLaw_environment :
    ExponentialEnvironment exponentialProductLaw (fun e ω => ω e) where
  probability := inferInstanceAs
    (IsProbabilityMeasure (Measure.infinitePi (fun _ : Edge => expMeasure 1)))
  measurable := measurable_pi_apply
  independent := iIndepFun_infinitePi (X := fun _ (x : ℝ) => x) (fun _ => measurable_id)
  marginal := Measure.infinitePi_map_eval _

theorem rateOne_ae_positive : ∀ᵐ x ∂expMeasure 1, 0 < x := by
  have hc : (expMeasure 1 (Iic 0)).toReal = 0 := by
    rw [← measureReal_def, ← cdf_eq_real]
    simp [cdf_expMeasure_eq (r := 1) (by norm_num)]
  have hz : expMeasure 1 (Iic 0) = 0 :=
    (ENNReal.toReal_eq_toReal_iff' (measure_ne_top _ _) ENNReal.zero_ne_top).mp
      (by simpa using hc)
  simpa only [ae_iff, not_lt, Iic] using hz

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {τ : Edge → Ω → ℝ}

theorem ExponentialEnvironment.ae_positive (h : ExponentialEnvironment P τ) :
    ∀ᵐ ω ∂P, ∀ e, 0 < τ e ω := by
  rw [ae_all_iff]
  intro e
  have hp : ∀ᵐ x ∂Measure.map (τ e) P, 0 < x := by
    rw [h.marginal e]
    exact rateOne_ae_positive
  exact (ae_map_iff (h.measurable e).aemeasurable measurableSet_Ioi).mp hp

theorem measurable_pathCost (hτ : ∀ e, Measurable (τ e))
    (p : Vertex) (ds : List Step) :
    Measurable (fun ω => pathCost (fun e => τ e ω) p ds) := by
  induction ds generalizing p with
  | nil => exact measurable_const
  | cons d ds ih => exact (hτ _).add (ih _)

theorem measurable_passageTime (hτ : ∀ e, Measurable (τ e)) (p q : Vertex) :
    Measurable (fun ω => passageTime (fun e => τ e ω) p q) := by
  have hm := Measurable.sInf (Set.to_countable {ds : List Step |
    p + displacement ds = q}) (fun ds _ => measurable_pathCost hτ p ds)
  convert hm using 1
  funext ω
  unfold passageTime
  congr 1

theorem measurableSet_strict_path_event (hτ : ∀ e, Measurable (τ e))
    (family : Vertex → List Step → Prop) (bound : Vertex → List Step → ℝ) :
    MeasurableSet {ω | ∃ p ds, family p ds ∧
      pathCost (fun e => τ e ω) p ds < bound p ds} := by
  simp only [ofPred_exists]
  apply MeasurableSet.iUnion
  intro p
  apply MeasurableSet.iUnion
  intro ds
  by_cases hf : family p ds
  · simpa only [hf, true_and] using
      measurableSet_lt (measurable_pathCost hτ p ds) measurable_const
  · simp [hf]

theorem measurableSet_bounded_path_event (hτ : ∀ e, Measurable (τ e))
    (family : Vertex → List Step → Prop) (bound : Vertex → List Step → ℝ) :
    MeasurableSet {ω | ∃ p ds, family p ds ∧
      pathCost (fun e => τ e ω) p ds ≤ bound p ds} := by
  simp only [ofPred_exists]
  apply MeasurableSet.iUnion
  intro p
  apply MeasurableSet.iUnion
  intro ds
  by_cases hf : family p ds
  · simpa only [hf, true_and] using
      measurableSet_le (measurable_pathCost hτ p ds) measurable_const
  · simp [hf]

end PlanarFPP

end OAI


-- BEGIN OAI/Probability/FirstPassage/Translation.lean


namespace OAI

namespace PlanarFPP
open MeasureTheory ProbabilityTheory Set

def shiftEdge (a : Vertex) (e : Edge) : Edge := (a+e.1,e.2)

theorem shiftEdge_injective (a : Vertex) : Function.Injective (shiftEdge a) := by
  intro e f h
  simpa [shiftEdge, Prod.ext_iff] using h

theorem step_edge_translate (a p : Vertex) (d : Step) :
    d.edge (a+p) = shiftEdge a (d.edge p) := by
  cases d <;> simp [Step.edge, shiftEdge, add_assoc]

theorem pathCost_translate (w : Edge → ℝ) (a p : Vertex) (ds : List Step) :
    pathCost (fun e => w (shiftEdge a e)) p ds = pathCost w (a+p) ds := by
  induction ds generalizing p with
  | nil => rfl
  | cons d ds ih => simp [pathCost, step_edge_translate, ih, add_assoc]

theorem passageTime_translate (w : Edge → ℝ) (a p q : Vertex) :
    passageTime (fun e => w (shiftEdge a e)) p q = passageTime w (a+p) (a+q) := by
  unfold passageTime
  congr 1
  ext t
  simp only [mem_ofPred_eq, pathCost_translate, add_assoc, add_left_cancel_iff]

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {τ : Edge → Ω → ℝ}

theorem ExponentialEnvironment.translate (h : ExponentialEnvironment P τ) (a : Vertex) :
    ExponentialEnvironment P (fun e => τ (shiftEdge a e)) where
  probability := h.probability
  measurable := fun _ => h.measurable _
  independent := h.independent.precomp (shiftEdge_injective a)
  marginal := fun _ => h.marginal _

theorem ExponentialEnvironment.jointLaw (h : ExponentialEnvironment P τ) :
    Measure.map (fun ω e => τ e ω) P = exponentialProductLaw := by
  rw [h.independent.map_fun_eq_infinitePi_map h.measurable]
  simp only [h.marginal, exponentialProductLaw]

theorem translated_event_probability (h : ExponentialEnvironment P τ) (a : Vertex)
    (A : Set (Edge → ℝ)) (hA : MeasurableSet A) :
    P {ω | (fun e => τ (shiftEdge a e) ω) ∈ A} =
      P {ω | (fun e => τ e ω) ∈ A} := by
  have h1 := (h.translate a).jointLaw
  have h2 := h.jointLaw
  have he := congrArg (fun Q : Measure (Edge → ℝ) => Q A) (h1.trans h2.symm)
  rw [Measure.map_apply (measurable_pi_iff.mpr (fun e => h.measurable _)) hA,
    Measure.map_apply (measurable_pi_iff.mpr h.measurable) hA] at he
  exact he

end PlanarFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/Paths.lean





namespace OAI

namespace CompanionFPP

variable {V : Type*} {G : SimpleGraph V}

abbrev Weights (G : SimpleGraph V) := G.edgeSet → ℝ

def edgeCost (w : Weights G) {x y : V} (h : G.Adj x y) : ℝ :=
  w ⟨s(x, y), h⟩

@[simp] theorem edgeCost_symm (w : Weights G) {x y : V} (h : G.Adj x y) :
    edgeCost w h.symm = edgeCost w h := by
  simp only [edgeCost, Sym2.eq_swap]

def pathCost (w : Weights G) {x y : V} : G.Walk x y → ℝ
  | .nil => 0
  | .cons h p => edgeCost w h + pathCost w p

@[simp] theorem pathCost_nil (w : Weights G) (x : V) :
    pathCost w (SimpleGraph.Walk.nil : G.Walk x x) = 0 := rfl

@[simp] theorem pathCost_cons (w : Weights G) {x y z : V}
    (h : G.Adj x y) (p : G.Walk y z) :
    pathCost w (.cons h p) = edgeCost w h + pathCost w p := rfl

@[simp] theorem pathCost_append (w : Weights G) {x y z : V}
    (p : G.Walk x y) (q : G.Walk y z) :
    pathCost w (p.append q) = pathCost w p + pathCost w q := by
  induction p with
  | nil => simp
  | cons h p ih => simp [ih, add_assoc]

theorem pathCost_nonneg (w : Weights G) (hw : ∀ e, 0 ≤ w e)
    {x y : V} (p : G.Walk x y) : 0 ≤ pathCost w p := by
  induction p with
  | nil => exact le_refl 0
  | cons h p ih => exact add_nonneg (hw _) ih

noncomputable def passageTime (w : Weights G) (x y : V) : ℝ :=
  sInf (Set.range (fun p : G.Walk x y => pathCost w p))

theorem passageTime_le_pathCost (w : Weights G) (hw : ∀ e, 0 ≤ w e)
    {x y : V} (p : G.Walk x y) : passageTime w x y ≤ pathCost w p := by
  apply csInf_le
  · exact ⟨0, by rintro _ ⟨q, rfl⟩; exact pathCost_nonneg w hw q⟩
  · exact ⟨p, rfl⟩

@[simp] theorem pathCost_reverse (w : Weights G) {x y : V} (p : G.Walk x y) :
    pathCost w p.reverse = pathCost w p := by
  induction p with
  | nil => simp
  | cons h p ih =>
    simp [SimpleGraph.Walk.reverse_cons, ih, edgeCost, Sym2.eq_swap, add_comm]

theorem passageTime_nonneg (w : Weights G) (hw : ∀ e, 0 ≤ w e)
    {x y : V} (hp : Nonempty (G.Walk x y)) : 0 ≤ passageTime w x y := by
  obtain ⟨p⟩ := hp
  apply le_csInf (s := Set.range (fun p : G.Walk x y => pathCost w p)) ⟨_, ⟨p, rfl⟩⟩
  rintro _ ⟨q, rfl⟩
  exact pathCost_nonneg w hw q

@[simp] theorem passageTime_self (w : Weights G) (hw : ∀ e, 0 ≤ w e) (x : V) :
    passageTime w x x = 0 := by
  apply le_antisymm
  · simpa using passageTime_le_pathCost w hw (SimpleGraph.Walk.nil : G.Walk x x)
  · exact passageTime_nonneg w hw ⟨.nil⟩

theorem passageTime_symm (w : Weights G) (x y : V) :
    passageTime w x y = passageTime w y x := by
  unfold passageTime
  congr 1
  ext t
  constructor <;> rintro ⟨p, rfl⟩ <;> exact ⟨p.reverse, pathCost_reverse w p⟩

theorem passageTime_triangle (w : Weights G) (hw : ∀ e, 0 ≤ w e)
    {x y z : V} (hxy : Nonempty (G.Walk x y)) (hyz : Nonempty (G.Walk y z)) :
    passageTime w x z ≤ passageTime w x y + passageTime w y z := by
  obtain ⟨p₀⟩ := hxy
  obtain ⟨q₀⟩ := hyz
  suffices h : passageTime w x z - passageTime w x y ≤ passageTime w y z by linarith
  apply le_csInf (s := Set.range (fun q : G.Walk y z => pathCost w q)) ⟨_, ⟨q₀, rfl⟩⟩
  rintro _ ⟨q, rfl⟩
  suffices h : passageTime w x z - pathCost w q ≤ passageTime w x y by linarith
  apply le_csInf (s := Set.range (fun p : G.Walk x y => pathCost w p)) ⟨_, ⟨p₀, rfl⟩⟩
  rintro _ ⟨p, rfl⟩
  have h := passageTime_le_pathCost w hw (p.append q)
  rw [pathCost_append] at h
  linarith

structure Calibration (w : Weights G) where
  B : V → V → ℝ
  additive : ∀ x y z, B x z = B x y + B y z
  edge_le : ∀ {x y}, (h : G.Adj x y) → B x y ≤ edgeCost w h

namespace Calibration
variable {w : Weights G} (b : Calibration w)

@[simp] theorem self (x : V) : b.B x x = 0 := by
  have h := b.additive x x x
  linarith

@[simp] theorem reverse (x y : V) : b.B y x = -b.B x y := by
  have h := b.additive x y x
  rw [b.self] at h
  linarith

theorem le_pathCost {x y : V} (p : G.Walk x y) : b.B x y ≤ pathCost w p := by
  induction p with
  | nil => simp
  | @cons x y z h p ih =>
    rw [pathCost_cons, b.additive x y z]
    exact add_le_add (b.edge_le h) ih

def defect {x y : V} (p : G.Walk x y) := pathCost w p - b.B x y

theorem defect_nonneg {x y : V} (p : G.Walk x y) : 0 ≤ b.defect p :=
  sub_nonneg.mpr (b.le_pathCost p)

theorem defect_append {x y z : V} (p : G.Walk x y) (q : G.Walk y z) :
    b.defect (p.append q) = b.defect p + b.defect q := by
  simp only [defect, pathCost_append, b.additive x y z]
  ring

theorem defect_subpath_le {a x y z : V} (p : G.Walk a x)
    (q : G.Walk x y) (r : G.Walk y z) :
    b.defect q ≤ b.defect ((p.append q).append r) := by
  rw [b.defect_append, b.defect_append]
  have := b.defect_nonneg p
  have := b.defect_nonneg r
  linarith

theorem defect_eq_centered (o : V) (h : V → ℝ) {x y : V} (p : G.Walk x y) :
    b.defect p = (pathCost w p - (h y - h x)) -
      (b.B o y - h y) + (b.B o x - h x) := by
  have := b.additive o x y
  unfold defect
  linarith

end Calibration

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/Model.lean









namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory Filter Topology

abbrev Vertex := ℤ × ℤ
abbrev Plane := ℝ × ℝ

def lattice : SimpleGraph Vertex where
  Adj x y := |x.1 - y.1| + |x.2 - y.2| = 1
  symm := ⟨by intros x y h; simpa only [abs_sub_comm] using h⟩
  loopless := ⟨by intro x; simp⟩

abbrev Edge := lattice.edgeSet
abbrev Environment := Weights lattice

noncomputable instance expOneProbability : IsProbabilityMeasure (expMeasure 1) :=
  isProbabilityMeasure_expMeasure (by norm_num)

noncomputable def environmentLaw : Measure Environment :=
  Measure.infinitePi (fun _ : Edge => expMeasure 1)

def embed (x : Vertex) : Plane := ((x.1 : ℝ), (x.2 : ℝ))

def scaleVertex (n : ℕ) (x : Vertex) : Vertex := ((n : ℤ) * x.1, (n : ℤ) * x.2)

structure TimeNorm where
  seminorm : Seminorm ℝ Plane
  definite : ∀ x, seminorm x = 0 → x = 0

def HasTimeConstant (μ : TimeNorm) : Prop :=
  ∀ᵐ ω ∂environmentLaw, ∀ x : Vertex,
    Tendsto (fun n : ℕ => passageTime ω (0, 0) (scaleVertex n x) / (n : ℝ))
      atTop (𝓝 (μ.seminorm (embed x)))

def StrictlyConvexUnitSphere (μ : TimeNorm) : Prop :=
  ∀ x y : Plane, μ.seminorm x = 1 → μ.seminorm y = 1 → x ≠ y →
    ∀ t : ℝ, 0 < t → t < 1 → μ.seminorm ((1 - t) • x + t • y) < 1

def StrictlyConvexLimitShape (μ : TimeNorm) : Prop :=
  ∀ x y : Plane, x ∈ frontier {z | μ.seminorm z ≤ 1} →
    y ∈ frontier {z | μ.seminorm z ≤ 1} → x ≠ y →
    ∀ t : ℝ, 0 < t → t < 1 → μ.seminorm ((1 - t) • x + t • y) < 1

def MainTarget : Prop := (∃ μ : TimeNorm, HasTimeConstant μ) ∧
  ∀ μ : TimeNorm, HasTimeConstant μ → StrictlyConvexLimitShape μ

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/Environment.lean



namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory Set

noncomputable instance environmentProbability : IsProbabilityMeasure environmentLaw :=
  inferInstanceAs (IsProbabilityMeasure (Measure.infinitePi (fun _ : Edge => expMeasure 1)))

theorem edge_marginal (e : Edge) :
    Measure.map (fun ω : Environment => ω e) environmentLaw = expMeasure 1 :=
  Measure.infinitePi_map_eval _ e

theorem independent_edge_weights : iIndepFun (fun e (ω : Environment) => ω e) environmentLaw :=
  iIndepFun_infinitePi (X := fun _ (x : ℝ) => x) (fun _ => measurable_id)

theorem exponential_positive : ∀ᵐ x ∂expMeasure 1, 0 < x := by
  have hc : (expMeasure 1 (Iic 0)).toReal = 0 := by
    rw [← measureReal_def, ← cdf_eq_real]
    simp [cdf_expMeasure_eq (r := 1) (by norm_num)]
  have hz : expMeasure 1 (Iic 0) = 0 :=
    (ENNReal.toReal_eq_toReal_iff' (measure_ne_top _ _) ENNReal.zero_ne_top).mp
      (by simpa using hc)
  simpa only [ae_iff, not_lt, Iic] using hz

theorem all_edge_weights_positive : ∀ᵐ ω ∂environmentLaw, ∀ e, 0 < ω e := by
  rw [ae_all_iff]
  intro e
  exact (measurePreserving_eval_infinitePi (fun _ : Edge => expMeasure 1) e).quasiMeasurePreserving.ae exponential_positive

theorem all_path_costs_nonnegative :
    ∀ᵐ ω ∂environmentLaw, ∀ x y (p : lattice.Walk x y), 0 ≤ pathCost ω p := by
  filter_upwards [all_edge_weights_positive] with ω hω
  intro x y p
  exact pathCost_nonneg ω (fun e => (hω e).le) p

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/FirstPassage/CompanionModel.lean




namespace OAI

namespace PlanarFPP
open MeasureTheory ProbabilityTheory Set

lemma companion_adj_step (p : Vertex) (d : Step) :
    CompanionFPP.lattice.Adj p (p+d.delta) := by
  cases d <;> simp [CompanionFPP.lattice, Step.delta]

lemma companion_adj_iff (p q : Vertex) :
    CompanionFPP.lattice.Adj p q ↔ ∃ d : Step, q=p+d.delta := by
  constructor
  · intro h
    change |p.1-q.1|+|p.2-q.2|=1 at h
    have hor : (q.1=p.1+1 ∧ q.2=p.2) ∨ (q.1=p.1-1 ∧ q.2=p.2) ∨
        (q.1=p.1 ∧ q.2=p.2+1) ∨ (q.1=p.1 ∧ q.2=p.2-1) := by
      simp only [abs_eq_max_neg] at h
      omega
    rcases hor with h | h | h | h
    · exact ⟨.east, by ext <;> simp_all [Step.delta,sub_eq_add_neg]⟩
    · exact ⟨.west, by ext <;> simp_all [Step.delta,sub_eq_add_neg]⟩
    · exact ⟨.north, by ext <;> simp_all [Step.delta,sub_eq_add_neg]⟩
    · exact ⟨.south, by ext <;> simp_all [Step.delta,sub_eq_add_neg]⟩
  · rintro ⟨d,rfl⟩
    exact companion_adj_step p d

def companionEdge (e : Edge) : CompanionFPP.Edge :=
  if e.2 = true then ⟨s(e.1,e.1+Step.north.delta), companion_adj_step _ _⟩
  else ⟨s(e.1,e.1+Step.east.delta), companion_adj_step _ _⟩

lemma companionEdge_step (p : Vertex) (d : Step) :
    companionEdge (d.edge p) = ⟨s(p,p+d.delta),companion_adj_step p d⟩ := by
  apply Subtype.ext
  cases d <;> simp [companionEdge,Step.edge,Step.delta,Prod.ext_iff]

lemma companionEdge_injective : Function.Injective companionEdge := by
  rintro ⟨⟨px,py⟩,b⟩ ⟨⟨qx,qy⟩,c⟩ h
  have he := congrArg Subtype.val h
  cases b <;> cases c <;>
    simp [companionEdge,Step.delta,Prod.ext_iff] at he ⊢ <;>
    rcases he with h | h <;> omega

lemma companionEdge_surjective : Function.Surjective companionEdge := by
  rintro ⟨e,he⟩
  induction e using Sym2.inductionOn with
  | hf p q =>
    obtain ⟨d,rfl⟩ := (companion_adj_iff p q).mp he
    exact ⟨d.edge p,companionEdge_step p d⟩

noncomputable def companionEdgeEquiv : Edge ≃ CompanionFPP.Edge :=
  Equiv.ofBijective companionEdge ⟨companionEdge_injective,companionEdge_surjective⟩

noncomputable def companionWeights (w : Edge → ℝ) : CompanionFPP.Environment :=
  fun e => w (companionEdgeEquiv.symm e)

@[simp] lemma companionWeights_edge (w : Edge → ℝ) (e : Edge) :
    companionWeights w (companionEdge e)=w e := by
  change w (companionEdgeEquiv.symm (companionEdgeEquiv e))=w e
  rw [companionEdgeEquiv.symm_apply_apply]

@[simp] lemma companion_pathCost_copy (w : CompanionFPP.Environment)
    {p q p' q' : Vertex} (walk : CompanionFPP.lattice.Walk p q) (hp : p=p') (hq : q=q') :
    CompanionFPP.pathCost w (walk.copy hp hq) = CompanionFPP.pathCost w walk := by
  subst p'; subst q'; rfl

lemma steps_companion_walk (w : Edge → ℝ) (p : Vertex) (ds : List Step) :
    ∃ walk : CompanionFPP.lattice.Walk p (p+displacement ds),
      CompanionFPP.pathCost (companionWeights w) walk = pathCost w p ds := by
  induction ds generalizing p with
  | nil =>
    refine ⟨(SimpleGraph.Walk.nil : CompanionFPP.lattice.Walk p p).copy rfl (by simp),?_⟩
    rw [companion_pathCost_copy]
    rfl
  | cons d ds ih =>
    obtain ⟨walk,hw⟩ := ih (p+d.delta)
    have he : (p+d.delta)+displacement ds = p+displacement (d::ds) := by
      simp [add_assoc]
    refine ⟨(SimpleGraph.Walk.cons (companion_adj_step p d) walk).copy rfl he,?_⟩
    simp only [companion_pathCost_copy, CompanionFPP.pathCost_cons, CompanionFPP.edgeCost, pathCost, hw]
    rw [← companionEdge_step,companionWeights_edge]

lemma companion_walk_steps (w : Edge → ℝ) {p q : Vertex}
    (walk : CompanionFPP.lattice.Walk p q) :
    ∃ ds : List Step, p+displacement ds=q ∧ pathCost w p ds =
      CompanionFPP.pathCost (companionWeights w) walk := by
  induction walk with
  | nil => exact ⟨[],by simp,rfl⟩
  | @cons p u q hadj walk ih =>
    obtain ⟨d,rfl⟩ := (companion_adj_iff p u).mp hadj
    obtain ⟨ds,he,hc⟩ := ih
    refine ⟨d::ds,by simpa [add_assoc] using he,?_⟩
    simp only [pathCost,CompanionFPP.pathCost_cons,CompanionFPP.edgeCost,hc]
    rw [← companionEdge_step,companionWeights_edge]

theorem companion_passageTime_eq (w : Edge → ℝ) (p q : Vertex) :
    CompanionFPP.passageTime (companionWeights w) p q = passageTime w p q := by
  unfold CompanionFPP.passageTime passageTime
  congr 1
  ext t
  constructor
  · rintro ⟨walk,rfl⟩
    obtain ⟨ds,he,hc⟩ := companion_walk_steps w walk
    exact ⟨ds,he,hc⟩
  · rintro ⟨ds,he,rfl⟩
    obtain ⟨walk,hw⟩ := steps_companion_walk w p ds
    subst q
    exact ⟨walk,hw⟩

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {τ : Edge → Ω → ℝ}

theorem ExponentialEnvironment.companionLaw (h : ExponentialEnvironment P τ) :
    Measure.map (fun ω => companionWeights (fun e => τ e ω)) P =
      CompanionFPP.environmentLaw := by
  have hi := h.independent.precomp companionEdgeEquiv.symm.injective
  unfold companionWeights
  rw [hi.map_fun_eq_infinitePi_map (fun _ => h.measurable _)]
  simp only [h.marginal,CompanionFPP.environmentLaw]

lemma measurable_companionWeights (hτ : ∀ e, Measurable (τ e)) :
    Measurable (fun ω => companionWeights (fun e => τ e ω)) :=
  measurable_pi_iff.mpr (fun _ => hτ _)

end PlanarFPP

end OAI


-- BEGIN OAI/Probability/FirstPassage/PositiveMoment.lean



namespace OAI

namespace PlanarFPP
open MeasureTheory ProbabilityTheory Real Finset
open scoped ENNReal

lemma positive_weighted_density (x : ℝ) :
    exponentialPDF 1 x * ENNReal.ofReal (exp (x / 2)) =
      ENNReal.ofReal (2 : ℝ) * exponentialPDF (1 / 2) x := by
  by_cases hx : 0 ≤ x
  · rw [exponentialPDF_of_nonneg hx, exponentialPDF_of_nonneg hx]
    rw [← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by norm_num)]
    congr 1
    simp only [one_mul]
    calc
      exp (-x) * exp (x / 2) = exp (-(1 / 2 * x)) := by
        rw [← exp_add]
        congr 1
        ring
      _ = 2 * (1 / 2 * exp (-(1 / 2 * x))) := by ring
  · rw [exponentialPDF_of_neg (lt_of_not_ge hx),
      exponentialPDF_of_neg (lt_of_not_ge hx)]
    simp

theorem exponential_moment_half :
    (∫⁻ x, ENNReal.ofReal (exp (x / 2)) ∂expMeasure 1) = 2 := by
  change (∫⁻ x, ENNReal.ofReal (exp (x / 2)) ∂volume.withDensity (exponentialPDF 1)) = _
  rw [lintegral_withDensity_eq_lintegral_mul volume (by
    unfold exponentialPDF; fun_prop) (by fun_prop)]
  simp only [Pi.mul_apply, positive_weighted_density]
  rw [lintegral_const_mul _ (by unfold exponentialPDF; fun_prop),
    lintegral_exponentialPDF_eq_one (by norm_num : (0 : ℝ) < 1 / 2), mul_one]
  norm_num

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {τ : Edge → Ω → ℝ}

theorem edge_set_positive_moment (h : ExponentialEnvironment P τ) (s : Finset Edge) :
    (∫⁻ ω : Ω, ∏ e ∈ s, ENNReal.ofReal (exp (τ e ω / 2)) ∂P) =
      2 ^ s.card := by
  have hind : iIndepFun (fun e (ω : Ω) => ENNReal.ofReal (exp (τ e ω / 2))) P :=
    h.independent.comp (fun _ (x : ℝ) => ENNReal.ofReal (exp (x / 2)))
      (by intro i; fun_prop)
  rw [lintegral_prod_eq_prod_lintegral_of_indepFun s _ hind (fun i => ((h.measurable i).div_const 2).exp.ennreal_ofReal)]
  have he : ∀ e : Edge, (∫⁻ ω : Ω, ENNReal.ofReal (exp (τ e ω / 2))
      ∂P) = 2 := by
    intro e
    rw [← lintegral_map (by fun_prop : Measurable (fun x : ℝ =>
      ENNReal.ofReal (exp (x / 2)))) (h.measurable e), h.marginal]
    exact exponential_moment_half
  simp only [he, prod_const]

omit [MeasurableSpace Ω] in
lemma positive_exp_sum (τ : Edge → Ω → ℝ) (s : Finset Edge) (ω : Ω) :
    ENNReal.ofReal (exp ((∑ e ∈ s, τ e ω) / 2)) =
      ∏ e ∈ s, ENNReal.ofReal (exp (τ e ω / 2)) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert e s he ih =>
    rw [sum_insert he, prod_insert he, add_div, exp_add,
      ENNReal.ofReal_mul (exp_pos _).le, ih]

theorem costly_edge_set_probability (h : ExponentialEnvironment P τ) (s : Finset Edge) (t : ℝ) :
    P {ω : Ω | t ≤ ∑ e ∈ s, τ e ω} ≤
      2 ^ s.card / ENNReal.ofReal (exp (t / 2)) := by
  have hm := meas_ge_le_lintegral_div (μ := P)
    (f := fun ω : Ω => ENNReal.ofReal (exp ((∑ e ∈ s, τ e ω) / 2)))
    (((s.measurable_sum (fun i _ => h.measurable i)).div_const 2).exp.ennreal_ofReal.aemeasurable) (ε := ENNReal.ofReal (exp (t / 2)))
    (by positivity) ENNReal.ofReal_ne_top
  have hs : {ω : Ω | ENNReal.ofReal (exp (t / 2)) ≤
      ENNReal.ofReal (exp ((∑ e ∈ s, τ e ω) / 2))} =
      {ω : Ω | t ≤ ∑ e ∈ s, τ e ω} := by
    ext ω
    simp only [Set.mem_ofPred_eq, ENNReal.ofReal_le_ofReal_iff (exp_pos _).le,
      exp_le_exp]
    constructor <;> intro h <;> linarith
  rw [hs] at hm
  simp_rw [positive_exp_sum] at hm
  rw [edge_set_positive_moment h] at hm
  exact hm

end PlanarFPP

end OAI


-- BEGIN OAI/Probability/FirstPassage/Reversal.lean


namespace OAI

namespace PlanarFPP

def reverseSteps (ds : List Step) : List Step := ds.reverse.map Step.reverse

@[simp] theorem reverseSteps_nil : reverseSteps [] = [] := rfl
@[simp] theorem reverseSteps_cons (d : Step) (ds : List Step) :
    reverseSteps (d :: ds) = reverseSteps ds ++ [d.reverse] := by
  simp [reverseSteps]

@[simp] theorem displacement_reverseSteps (ds : List Step) :
    displacement (reverseSteps ds) = -displacement ds := by
  induction ds with
  | nil => simp
  | cons d ds ih => simp [ih, add_comm]

theorem pathCost_reverse (τ : Edge → ℝ) (p : Vertex) (ds : List Step) :
    pathCost τ (p + displacement ds) (reverseSteps ds) = pathCost τ p ds := by
  induction ds generalizing p with
  | nil => simp [pathCost]
  | cons d ds ih =>
    rw [reverseSteps_cons, displacement_cons, pathCost_append]
    have ha : p + (d.delta + displacement ds) = (p + d.delta) + displacement ds :=
      (add_assoc _ _ _).symm
    rw [ha, ih, displacement_reverseSteps]
    have hb : p + d.delta + displacement ds + -displacement ds = p + d.delta := by
      simp [add_assoc]
    rw [hb]
    simp [pathCost, Step.edge_reverse, add_comm]

theorem passageTime_symm (τ : Edge → ℝ) (hτ : ∀ e, 0 ≤ τ e) (p q : Vertex) :
    passageTime τ p q = passageTime τ q p := by
  have hle : ∀ p q, passageTime τ p q ≤ passageTime τ q p := by
    intro p q
    apply le_csInf (path_costs_nonempty τ q p)
    rintro t ⟨ds, hend, rfl⟩
    have hfinish : p + displacement (reverseSteps ds) = q := by
      rw [displacement_reverseSteps, ← hend]
      simp [add_assoc]
    have hc := passageTime_le_cost τ hτ p q (reverseSteps ds) hfinish
    rw [← hend, pathCost_reverse] at hc
    simpa only [hend] using hc
  exact le_antisymm (hle p q) (hle q p)

end PlanarFPP

end OAI


-- BEGIN OAI/Probability/FirstPassage/CoordinateTails.lean



namespace OAI

namespace PlanarFPP
open MeasureTheory ProbabilityTheory Finset
open scoped ENNReal

def straightEdge (p : Vertex) (d : Step) (i : ℕ) : Edge :=
  d.edge (p + (i : ℤ) • d.delta)

theorem straightEdge_injective (p : Vertex) (d : Step) :
    Function.Injective (straightEdge p d) := by
  intro i j h
  cases d <;> simp [straightEdge, Step.edge, Step.delta, Prod.ext_iff] at h <;> omega

theorem straightEdge_succ (p : Vertex) (d : Step) (i : ℕ) :
    straightEdge p d (i + 1) = straightEdge (p + d.delta) d i := by
  unfold straightEdge
  congr 1
  simp [Nat.cast_add, add_smul, add_comm, add_assoc]

theorem pathCost_replicate (w : Edge → ℝ) (p : Vertex) (d : Step) (n : ℕ) :
    pathCost w p (List.replicate n d) =
      ∑ i ∈ range n, w (straightEdge p d i) := by
  induction n generalizing p with
  | zero => simp [pathCost]
  | succ n ih =>
    rw [List.replicate_succ, pathCost, ih, sum_range_succ']
    simp [straightEdge, Nat.cast_add, add_smul, add_assoc, add_comm]

theorem pathCost_replicate_edgeSet (w : Edge → ℝ) (p : Vertex) (d : Step) (n : ℕ) :
    pathCost w p (List.replicate n d) =
      ∑ e ∈ (range n).image (straightEdge p d), w e := by
  rw [sum_image (fun i _ j _ hij => straightEdge_injective p d hij)]
  exact pathCost_replicate w p d n

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {τ : Edge → Ω → ℝ}

theorem costly_straight_probability (h : ExponentialEnvironment P τ)
    (p : Vertex) (d : Step) (n : ℕ) (t : ℝ) :
    P {ω | t ≤ pathCost (fun e => τ e ω) p (List.replicate n d)} ≤
      2 ^ n / ENNReal.ofReal (Real.exp (t / 2)) := by
  simp only [pathCost_replicate_edgeSet]
  have ht := costly_edge_set_probability h ((range n).image (straightEdge p d)) t
  simpa only [card_image_of_injective _ (straightEdge_injective p d), card_range] using ht

theorem costly_straight_probability_real (h : ExponentialEnvironment P τ)
    (p : Vertex) (d : Step) (n : ℕ) (t : ℝ) :
    P.real {ω | t ≤ pathCost (fun e => τ e ω) p (List.replicate n d)} ≤
      (2 : ℝ) ^ n * Real.exp (-t / 2) := by
  have hr := ENNReal.toReal_mono (show (2 : ℝ≥0∞)^n /
      ENNReal.ofReal (Real.exp (t/2)) ≠ ⊤ from
      ENNReal.div_ne_top (by simp) (by positivity))
    (costly_straight_probability h p d n t)
  simp only [ENNReal.toReal_div, ENNReal.toReal_pow,
    ENNReal.toReal_ofReal (Real.exp_pos _).le, ENNReal.toReal_ofNat] at hr
  change P.real _ ≤ _ at hr
  rw [show -t / 2 = -(t / 2) by ring, Real.exp_neg]
  simpa only [div_eq_mul_inv] using hr

theorem costly_straight_excess_probability_real (h : ExponentialEnvironment P τ)
    (p : Vertex) (d : Step) (n : ℕ) (t : ℝ) :
    P.real {ω | 4 * (n : ℝ) + t ≤
      pathCost (fun e => τ e ω) p (List.replicate n d)} ≤ Real.exp (-t / 2) := by
  refine (costly_straight_probability_real h p d n (4 * n + t)).trans ?_
  have htwo : (2 : ℝ) ≤ Real.exp 2 := by
    have := Real.add_one_le_exp (2 : ℝ)
    linarith
  have hp : (2 : ℝ)^n ≤ Real.exp (2 * (n : ℝ)) := by
    rw [mul_comm (2 : ℝ), Real.exp_nat_mul]
    exact pow_le_pow_left₀ (by norm_num) htwo n
  calc
    (2 : ℝ)^n * Real.exp (-(4 * n + t) / 2) ≤
        Real.exp (2 * (n : ℝ)) * Real.exp (-(4 * n + t) / 2) :=
      mul_le_mul_of_nonneg_right hp (Real.exp_pos _).le
    _ = Real.exp (-t / 2) := by rw [← Real.exp_add]; congr 1; ring

def coordinatePath (p q : Vertex) : List Step :=
  horizontal (q.1 - p.1) ++ vertical (q.2 - p.2)

def latticeDistance (p q : Vertex) : ℕ :=
  (q.1 - p.1).natAbs + (q.2 - p.2).natAbs

theorem coordinatePath_endpoint (p q : Vertex) : p + displacement (coordinatePath p q) = q := by
  simp [coordinatePath, displacement_horizontal, displacement_vertical, Prod.ext_iff]

theorem costly_horizontal_excess_probability_real (h : ExponentialEnvironment P τ)
    (p : Vertex) (a : ℤ) (t : ℝ) :
    P.real {ω | 4 * (a.natAbs : ℝ) + t ≤
      pathCost (fun e => τ e ω) p (horizontal a)} ≤ Real.exp (-t / 2) := by
  by_cases ha : 0 ≤ a
  · have he : a.toNat = a.natAbs := by omega
    simpa only [horizontal, if_pos ha, he] using
      costly_straight_excess_probability_real h p Step.east a.toNat t
  · have he : (-a).toNat = a.natAbs := by omega
    simpa only [horizontal, if_neg ha, he] using
      costly_straight_excess_probability_real h p Step.west (-a).toNat t

theorem costly_vertical_excess_probability_real (h : ExponentialEnvironment P τ)
    (p : Vertex) (a : ℤ) (t : ℝ) :
    P.real {ω | 4 * (a.natAbs : ℝ) + t ≤
      pathCost (fun e => τ e ω) p (vertical a)} ≤ Real.exp (-t / 2) := by
  by_cases ha : 0 ≤ a
  · have he : a.toNat = a.natAbs := by omega
    simpa only [vertical, if_pos ha, he] using
      costly_straight_excess_probability_real h p Step.north a.toNat t
  · have he : (-a).toNat = a.natAbs := by omega
    simpa only [vertical, if_neg ha, he] using
      costly_straight_excess_probability_real h p Step.south (-a).toNat t

theorem costly_coordinatePath_probability_real (h : ExponentialEnvironment P τ)
    (p q : Vertex) (t : ℝ) :
    P.real {ω | 4 * (latticeDistance p q : ℝ) + t ≤
      pathCost (fun e => τ e ω) p (coordinatePath p q)} ≤ 2 * Real.exp (-t / 4) := by
  let _ := h.probability
  let A := {ω | 4 * ((q.1-p.1).natAbs : ℝ) + t/2 ≤
    pathCost (fun e => τ e ω) p (horizontal (q.1-p.1))}
  let B := {ω | 4 * ((q.2-p.2).natAbs : ℝ) + t/2 ≤
    pathCost (fun e => τ e ω) (p + displacement (horizontal (q.1-p.1)))
      (vertical (q.2-p.2))}
  have hs : {ω | 4 * (latticeDistance p q : ℝ) + t ≤
      pathCost (fun e => τ e ω) p (coordinatePath p q)} ⊆ A ∪ B := by
    intro ω hω
    change _ ∨ _
    by_contra hn
    push Not at hn
    simp only [Set.mem_ofPred_eq, coordinatePath, pathCost_append, latticeDistance, Nat.cast_add] at hω
    simp only [A, B, Set.mem_ofPred_eq, not_le] at hn
    linarith
  refine (measureReal_mono hs).trans ((measureReal_union_le A B).trans ?_)
  have ha := costly_horizontal_excess_probability_real h p (q.1-p.1) (t/2)
  have hb := costly_vertical_excess_probability_real h
    (p + displacement (horizontal (q.1-p.1))) (q.2-p.2) (t/2)
  change P.real A + P.real B ≤ _
  change P.real A ≤ _ at ha
  change P.real B ≤ _ at hb
  have he : -(t / 2) / 2 = -t / 4 := by ring
  rw [he] at ha hb
  linarith

end PlanarFPP

end OAI


-- BEGIN OAI/Probability/FirstPassage/SpatialModulus.lean




namespace OAI

namespace PlanarFPP
open MeasureTheory ProbabilityTheory Finset Filter Set
open scoped ENNReal Topology

noncomputable def latticeBox (n : ℕ) : Finset Vertex :=
  (Finset.Icc (-(n : ℤ)) n) ×ˢ (Finset.Icc (-(n : ℤ)) n)

theorem latticeBox_card (n : ℕ) : (latticeBox n).card = (2*n+1)^2 := by
  have hi : (Finset.Icc (-(n : ℤ)) n).card = 2*n+1 := by
    rw [Int.card_Icc]
    omega
  simp [latticeBox, hi, pow_two]

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {τ : Edge → Ω → ℝ}

def badConnections (τ : Edge → Ω → ℝ) (ε : ℝ) (n : ℕ) : Set Ω :=
  ⋃ pq ∈ (latticeBox n) ×ˢ (latticeBox n),
    {ω | 4 * (latticeDistance pq.1 pq.2 : ℝ) + ε * n ≤
      pathCost (fun e => τ e ω) pq.1 (coordinatePath pq.1 pq.2)}

theorem badConnections_probability (h : ExponentialEnvironment P τ) (ε : ℝ) (n : ℕ) :
    P.real (badConnections τ ε n) ≤
      (2*(n : ℝ)+1)^4 * (2 * Real.exp (-ε * n / 4)) := by
  let _ := h.probability
  refine (measureReal_biUnion_finset_le _ _).trans ?_
  calc
    _ ≤ ∑ _pq ∈ (latticeBox n) ×ˢ (latticeBox n),
        2 * Real.exp (-(ε * n) / 4) :=
      sum_le_sum (fun pq _ => costly_coordinatePath_probability_real h pq.1 pq.2 (ε*n))
    _ = _ := by simp [latticeBox_card]; ring

theorem summable_box_connection_bound {ε : ℝ} (hε : 0 < ε) :
    Summable (fun n : ℕ => (2*(n : ℝ)+1)^4 * (2 * Real.exp (-ε*n/4))) := by
  have hs (k : ℕ) := Real.summable_pow_mul_exp_neg_nat_mul k
    (show 0 < ε/4 by linarith)
  have ht := (((((hs 4).mul_left 32).add ((hs 3).mul_left 64)).add
    ((hs 2).mul_left 48)).add ((hs 1).mul_left 16)).add ((hs 0).mul_left 2)
  apply ht.congr
  intro n
  simp only [pow_one, pow_zero]
  have he : -(ε/4)*(n : ℝ) = -ε*n/4 := by ring
  rw [he]
  ring

theorem ae_eventually_coordinate_connections (h : ExponentialEnvironment P τ)
    {ε : ℝ} (hε : 0 < ε) :
    ∀ᵐ ω ∂P, ∀ᶠ n : ℕ in atTop, ∀ p ∈ latticeBox n, ∀ q ∈ latticeBox n,
      pathCost (fun e => τ e ω) p (coordinatePath p q) <
        4 * (latticeDistance p q : ℝ) + ε * n := by
  let _ := h.probability
  have hs : Summable (fun n => P.real (badConnections τ ε n)) :=
    (summable_box_connection_bound hε).of_nonneg_of_le
      (fun _ => measureReal_nonneg) (badConnections_probability h ε)
  have ht : (∑' n, P (badConnections τ ε n)) ≠ ⊤ := by
    simpa only [measureReal_def, ENNReal.ofReal_toReal (measure_ne_top _ _)] using
      hs.tsum_ofReal_ne_top
  filter_upwards [ae_eventually_notMem ht] with ω hω
  filter_upwards [hω] with n hn
  intro p hp q hq
  by_contra hc
  apply hn
  exact mem_iUnion₂.mpr ⟨(p,q), mem_product.mpr ⟨hp,hq⟩, le_of_not_gt hc⟩

theorem ae_eventually_passageTime_connections (h : ExponentialEnvironment P τ)
    {ε : ℝ} (hε : 0 < ε) :
    ∀ᵐ ω ∂P, ∀ᶠ n : ℕ in atTop, ∀ p ∈ latticeBox n, ∀ q ∈ latticeBox n,
      passageTime (fun e => τ e ω) p q <
        4 * (latticeDistance p q : ℝ) + ε * n := by
  filter_upwards [h.ae_positive, ae_eventually_coordinate_connections h hε] with ω hp hc
  filter_upwards [hc] with n hn
  intro p hp' q hq'
  exact (passageTime_le_cost _ (fun e => (hp e).le) p q
    (coordinatePath p q) (coordinatePath_endpoint p q)).trans_lt (hn p hp' q hq')

end PlanarFPP

end OAI


-- BEGIN OAI/Probability/FirstPassage/LatticeGeometry.lean




namespace OAI

namespace PlanarFPP
open MeasureTheory Filter Set
open scoped Topology

noncomputable def latticeEmbed (z : Vertex) : Plane :=
  WithLp.toLp 2 ![(z.1 : ℝ), (z.2 : ℝ)]

@[simp] theorem latticeEmbed_zero : latticeEmbed 0 = 0 := by ext i; fin_cases i <;> simp [latticeEmbed]
@[simp] theorem latticeFloor_embed (z : Vertex) : latticeFloor (latticeEmbed z) = z := by
  simp [latticeFloor, latticeEmbed]

@[simp] theorem latticeEmbed_sub (z w : Vertex) :
    latticeEmbed (z-w) = latticeEmbed z - latticeEmbed w := by
  ext i
  fin_cases i <;> simp [latticeEmbed]

theorem plane_coordinate_le_norm (v : Plane) (i : Fin 2) : |v i| ≤ ‖v‖ :=
  PiLp.norm_apply_le v i

theorem plane_norm_le_coordinates (v : Plane) : ‖v‖ ≤ |v 0| + |v 1| := by
  let x : Plane := PiLp.single 2 0 (v 0)
  let y : Plane := PiLp.single 2 1 (v 1)
  have hv : v = x+y := by
    ext i
    fin_cases i <;> simp [x,y]
  have hx : ‖x‖ = |v 0| := by simp [x]
  have hy : ‖y‖ = |v 1| := by simp [y]
  calc
    ‖v‖ = ‖x+y‖ := congrArg norm hv
    _ ≤ ‖x‖ + ‖y‖ := norm_add_le x y
    _ = _ := by rw [hx,hy]

theorem latticeDistance_le_norm (p q : Vertex) :
    (latticeDistance p q : ℝ) ≤ 2 * ‖latticeEmbed q - latticeEmbed p‖ := by
  have h0 := plane_coordinate_le_norm (latticeEmbed q - latticeEmbed p) 0
  have h1 := plane_coordinate_le_norm (latticeEmbed q - latticeEmbed p) 1
  have hc (a : ℤ) : (a.natAbs : ℝ) = |(a : ℝ)| := by
    rw [Nat.cast_natAbs, Int.cast_abs]
  simp only [latticeDistance, Nat.cast_add, hc, Int.cast_sub]
  simpa only [latticeEmbed, PiLp.sub_apply, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_fin_one, two_mul] using add_le_add h0 h1

theorem latticeFloor_error (v : Plane) : ‖latticeEmbed (latticeFloor v) - v‖ ≤ 2 := by
  have hi (i : Fin 2) : |(latticeEmbed (latticeFloor v) - v) i| ≤ 1 := by
    have hle := Int.floor_le (v i)
    have hlt := Int.lt_floor_add_one (v i)
    have he : (latticeEmbed (latticeFloor v) - v) i = (⌊v i⌋ : ℝ) - v i := by
      fin_cases i <;> rfl
    rw [he, abs_of_nonpos (by linarith)]
    linarith
  exact (plane_norm_le_coordinates _).trans (by linarith [hi 0, hi 1])

theorem latticeFloor_mem_box {v : Plane} {n : ℕ} (hv : ‖v‖ ≤ 2) (hn : 1 ≤ n) :
    latticeFloor ((n : ℝ) • v) ∈ latticeBox (3*n) := by
  have hi (i : Fin 2) : -(3*(n : ℤ)) ≤ ⌊(n : ℝ)*v i⌋ ∧
      ⌊(n : ℝ)*v i⌋ ≤ 3*(n : ℤ) := by
    have ha := (plane_coordinate_le_norm v i).trans hv
    have hb := abs_le.mp ha
    have hl := Int.floor_le ((n : ℝ)*v i)
    have hu := Int.lt_floor_add_one ((n : ℝ)*v i)
    constructor
    · have : -(3*(n : ℝ)) ≤ (⌊(n : ℝ)*v i⌋ : ℝ) := by
        have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn
        nlinarith
      exact_mod_cast this
    · have : (⌊(n : ℝ)*v i⌋ : ℝ) ≤ 3*(n : ℝ) := by nlinarith
      exact_mod_cast this
  simpa only [latticeBox, Finset.mem_product, Finset.mem_Icc, latticeFloor,
    PiLp.smul_apply, smul_eq_mul, Nat.cast_mul, Nat.cast_ofNat] using And.intro (hi 0) (hi 1)

theorem latticeDistance_floor_le (v w : Plane) (n : ℕ) :
    (latticeDistance (latticeFloor ((n : ℝ) • v))
      (latticeFloor ((n : ℝ) • w)) : ℝ) ≤ 2 * (n : ℝ) * ‖w-v‖ + 8 := by
  have hd := latticeDistance_le_norm (latticeFloor ((n : ℝ) • v))
    (latticeFloor ((n : ℝ) • w))
  have he : latticeEmbed (latticeFloor ((n : ℝ) • w)) -
      latticeEmbed (latticeFloor ((n : ℝ) • v)) =
      (latticeEmbed (latticeFloor ((n : ℝ) • w)) - (n : ℝ) • w) +
      (n : ℝ) • (w-v) -
      (latticeEmbed (latticeFloor ((n : ℝ) • v)) - (n : ℝ) • v) := by
    rw [smul_sub]; abel
  have hb : ‖latticeEmbed (latticeFloor ((n : ℝ) • w)) -
      latticeEmbed (latticeFloor ((n : ℝ) • v))‖ ≤
      ‖latticeEmbed (latticeFloor ((n : ℝ) • w)) - (n : ℝ) • w‖ +
      ‖(n : ℝ) • (w-v)‖ +
      ‖latticeEmbed (latticeFloor ((n : ℝ) • v)) - (n : ℝ) • v‖ := by
    rw [he]
    exact (norm_sub_le _ _).trans (add_le_add (norm_add_le _ _) le_rfl)
  rw [norm_smul, Real.norm_natCast] at hb
  nlinarith [latticeFloor_error ((n : ℝ) • v), latticeFloor_error ((n : ℝ) • w)]

theorem timeConstantNorm_lipschitz_bound (μ : Plane → ℝ) (hμ : TimeConstantNorm μ) :
    ∃ B : ℝ, 0 < B ∧ ∀ v w, |μ v - μ w| ≤ B * ‖v-w‖ := by
  let e0 : Plane := PiLp.single 2 0 1
  let e1 : Plane := PiLp.single 2 1 1
  let B := μ e0 + μ e1 + 1
  have hB : 0 < B := by dsimp [B]; linarith [hμ.nonneg e0, hμ.nonneg e1]
  have hu (v : Plane) : μ v ≤ B * ‖v‖ := by
    have he : v = v 0 • e0 + v 1 • e1 := by
      ext i; fin_cases i <;> simp [e0, e1]
    have ht := hμ.triangle (v 0 • e0) (v 1 • e1)
    rw [← he, hμ.homogeneous, hμ.homogeneous] at ht
    have h0 := mul_le_mul_of_nonneg_right (plane_coordinate_le_norm v 0) (hμ.nonneg e0)
    have h1 := mul_le_mul_of_nonneg_right (plane_coordinate_le_norm v 1) (hμ.nonneg e1)
    dsimp [B]
    nlinarith [norm_nonneg v]
  refine ⟨B, hB, ?_⟩
  intro v w
  apply abs_le.mpr
  have h1 := hμ.triangle (v-w) w
  have h2 := hμ.triangle (w-v) v
  simp only [sub_add_cancel] at h1 h2
  have hu1 := hu (v-w)
  have hu2 := hu (w-v)
  rw [norm_sub_rev] at hu2
  constructor <;> linarith

end PlanarFPP

end OAI


-- BEGIN OAI/Probability/FirstPassage/FiniteNet.lean


namespace OAI

namespace PlanarFPP
open Filter Set Metric
open scoped Topology

theorem uniform_on_unit_ball_of_dense_limits
    (F : ℕ → Plane → ℝ) (μ : Plane → ℝ) (u : ℕ → Plane) (hu : DenseRange u)
    (B : ℝ) (hB : 0 < B) (hμ : ∀ v w, |μ v-μ w| ≤ B * ‖v-w‖)
    (hpoint : ∀ i, Tendsto (fun n => F n (u i)) atTop (𝓝 (μ (u i))))
    (hmod : ∀ ε > 0, ∀ᶠ n in atTop, ∀ v w, ‖v‖ ≤ 2 → ‖w‖ ≤ 2 →
      |F n v-F n w| ≤ 8 * ‖v-w‖ + ε) :
    ∀ ε > 0, ∀ᶠ n in atTop, ∀ v, ‖v‖ ≤ 1 → |F n v-μ v| < ε := by
  intro ε hε
  let δ := min (1/2 : ℝ) (ε / (4*(8+B)))
  have hδ : 0 < δ := lt_min (by norm_num) (div_pos hε (by linarith))
  have hδ1 : δ ≤ 1/2 := min_le_left _ _
  have hδe : (8+B)*δ ≤ ε/4 := by
    have ht := min_le_right (1/2 : ℝ) (ε/(4*(8+B)))
    dsimp [δ]
    have hmul := (le_div_iff₀ (by linarith : 0 < 4*(8+B))).mp ht
    nlinarith
  have hcover : closedBall (0 : Plane) 1 ⊆ ⋃ i, ball (u i) δ := by
    intro v _
    obtain ⟨i, hi⟩ := hu.exists_dist_lt v hδ
    exact mem_iUnion.mpr ⟨i, hi⟩
  obtain ⟨s, hs⟩ := (isCompact_closedBall (0 : Plane) 1).elim_finite_subcover
    (fun i => ball (u i) δ) (fun _ => isOpen_ball) hcover
  have hp : ∀ᶠ n in atTop, ∀ i ∈ s, |F n (u i)-μ (u i)| < ε/2 := by
    rw [eventually_all_finset]
    intro i _
    simpa only [Real.dist_eq] using
      (Metric.tendsto_nhds.mp (hpoint i) (ε/2) (by linarith))
  filter_upwards [hp, hmod (ε/4) (by linarith)] with n hn hm
  intro v hv
  obtain ⟨i, hi, hvi⟩ := mem_iUnion₂.mp (hs (by simpa using hv))
  have hd : ‖v-u i‖ < δ := hvi
  have hui : ‖u i‖ ≤ 2 := by
    have ht := norm_sub_le (u i) v
    have ht' := norm_add_le (u i-v) v
    rw [sub_add_cancel] at ht'
    rw [norm_sub_rev] at ht'
    linarith
  have hm' := hm v (u i) (by linarith) hui
  have hμ' := hμ (u i) v
  rw [norm_sub_rev] at hμ'
  have hp' := hn i hi
  have htri : |F n v-μ v| ≤ |F n v-F n (u i)| +
      |F n (u i)-μ (u i)| + |μ (u i)-μ v| := by
    calc
      _ = |(F n v-F n (u i)) + (F n (u i)-μ (u i)) + (μ (u i)-μ v)| := by
        congr 1; ring
      _ ≤ _ := (abs_add_le _ _).trans (add_le_add (abs_add_le _ _) le_rfl)
  have hh := mul_lt_mul_of_pos_left hd (show 0 < 8+B by linarith)
  linarith

end PlanarFPP

end OAI


-- BEGIN OAI/Probability/FirstPassage/UniformShape.lean


namespace OAI

namespace PlanarFPP
open MeasureTheory ProbabilityTheory Filter Set
open scoped Topology

noncomputable def rescaledPassage (w : Edge → ℝ) (n : ℕ) (v : Plane) : ℝ :=
  passageTime w 0 (latticeFloor ((n : ℝ) • v)) / n

theorem passageTime_origin_difference_le (w : Edge → ℝ) (hw : ∀ e, 0 ≤ w e)
    (p q : Vertex) : |passageTime w 0 p-passageTime w 0 q| ≤ passageTime w p q := by
  have h1 := passageTime_triangle w hw 0 q p
  have h2 := passageTime_triangle w hw 0 p q
  rw [passageTime_symm w hw q p] at h1
  exact abs_le.mpr ⟨by linarith, by linarith⟩

theorem rescaledPassage_modulus (w : Edge → ℝ) (hw : ∀ e, 0 ≤ w e)
    (hc : ∀ k : ℕ, ∀ᶠ n : ℕ in atTop, ∀ p ∈ latticeBox n, ∀ q ∈ latticeBox n,
      passageTime w p q < 4 * (latticeDistance p q : ℝ) + (1 / (k+1 : ℝ)) * n) :
    ∀ ε > 0, ∀ᶠ n in atTop, ∀ v u, ‖v‖ ≤ 2 → ‖u‖ ≤ 2 →
      |rescaledPassage w n v-rescaledPassage w n u| ≤ 8 * ‖v-u‖ + ε := by
  intro ε hε
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt (show 0 < ε/6 by linarith)
  have hthree : Tendsto (fun n : ℕ => 3*n) atTop atTop := by
    apply tendsto_atTop.mpr
    intro b
    filter_upwards [eventually_ge_atTop b] with n hn
    omega
  have hlarge : ∀ᶠ n : ℕ in atTop, 64/ε < (n : ℝ) :=
    tendsto_natCast_atTop_atTop.eventually (eventually_gt_atTop (64/ε))
  filter_upwards [hthree.eventually (hc k), eventually_ge_atTop 1, hlarge] with n hn hn1 hnlarge
  intro v u hv hu
  have hnpos : (0 : ℝ) < n := by exact_mod_cast (show 0 < n by omega)
  have hscale : 64 < (n : ℝ)*ε := (div_lt_iff₀ hε).mp hnlarge
  have hconn := hn (latticeFloor ((n : ℝ) • v)) (latticeFloor_mem_box hv hn1)
    (latticeFloor ((n : ℝ) • u)) (latticeFloor_mem_box hu hn1)
  have hd := latticeDistance_floor_le v u n
  rw [norm_sub_rev] at hd
  have hdiff := passageTime_origin_difference_le w hw (latticeFloor ((n : ℝ) • v))
    (latticeFloor ((n : ℝ) • u))
  simp only [Nat.cast_mul, Nat.cast_ofNat] at hconn
  unfold rescaledPassage
  rw [← sub_div, abs_div, abs_of_pos hnpos]
  apply (div_le_iff₀ hnpos).mpr
  have hk' := mul_lt_mul_of_pos_right hk hnpos
  nlinarith

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {τ : Edge → Ω → ℝ}

theorem ae_rescaledPassage_modulus (h : ExponentialEnvironment P τ) :
    ∀ᵐ ω ∂P, ∀ ε > 0, ∀ᶠ n in atTop, ∀ v u, ‖v‖ ≤ 2 → ‖u‖ ≤ 2 →
      |rescaledPassage (fun e => τ e ω) n v-rescaledPassage (fun e => τ e ω) n u| ≤
        8 * ‖v-u‖ + ε := by
  have hc : ∀ᵐ ω ∂P, ∀ k : ℕ, ∀ᶠ n : ℕ in atTop,
      ∀ p ∈ latticeBox n, ∀ q ∈ latticeBox n,
      passageTime (fun e => τ e ω) p q <
        4 * (latticeDistance p q : ℝ) + (1 / (k+1 : ℝ)) * n := by
    rw [ae_all_iff]
    intro k
    exact ae_eventually_passageTime_connections h (by positivity)
  filter_upwards [h.ae_positive, hc] with ω hp hm
  exact rescaledPassage_modulus _ (fun e => (hp e).le) hm

theorem ae_uniform_rescaledPassage (h : ExponentialEnvironment P τ)
    (μ : Plane → ℝ) (hμ : TimeConstantNorm μ) (ht : IsTimeConstant P τ μ) :
    ∀ᵐ ω ∂P, ∀ ε > 0, ∀ᶠ n : ℕ in atTop, ∀ v, ‖v‖ ≤ 1 →
      |rescaledPassage (fun e => τ e ω) n v-μ v| < ε := by
  obtain ⟨u, hu⟩ := TopologicalSpace.exists_dense_seq Plane
  obtain ⟨B, hB, hBlip⟩ := timeConstantNorm_lipschitz_bound μ hμ
  have hp : ∀ᵐ ω ∂P, ∀ i : ℕ,
      Tendsto (fun n : ℕ => rescaledPassage (fun e => τ e ω) n (u i))
        atTop (𝓝 (μ (u i))) := by
    rw [ae_all_iff]
    intro i
    filter_upwards [ht (u i)] with ω hω
    exact hω.comp tendsto_natCast_atTop_atTop
  filter_upwards [hp, ae_rescaledPassage_modulus h] with ω hp hm
  exact uniform_on_unit_ball_of_dense_limits _ μ u hu B hB hBlip hp hm

theorem rescaledPassage_lattice_error (w : Edge → ℝ) (μ : Plane → ℝ)
    (hμ : TimeConstantNorm μ) (n : ℕ) (hn : 0 < (n : ℝ)) (z : Vertex) :
    |rescaledPassage w n ((1/(n : ℝ)) • latticeEmbed z) -
      μ ((1/(n : ℝ)) • latticeEmbed z)| =
      |passageTime w 0 z-μ (latticeEmbed z)|/(n : ℝ) := by
  have he : (n : ℝ) • ((1/(n : ℝ)) • latticeEmbed z) = latticeEmbed z := by
    rw [smul_smul, mul_one_div_cancel hn.ne', one_smul]
  rw [rescaledPassage, he, latticeFloor_embed, hμ.homogeneous,
    abs_of_pos (one_div_pos.mpr hn)]
  rw [show (1/(n : ℝ))*μ (latticeEmbed z) = μ (latticeEmbed z)/(n : ℝ) by ring,
    ← sub_div, abs_div, abs_of_pos hn]

theorem uniform_rescaled_ball_bound (w : Edge → ℝ) (μ : Plane → ℝ)
    (hμ : TimeConstantNorm μ)
    (hu : ∀ ε > 0, ∀ᶠ n : ℕ in atTop, ∀ v, ‖v‖ ≤ 1 →
      |rescaledPassage w n v-μ v| < ε)
    (C : ℕ) (hC : 0 < C) (ε : ℝ) (hε : 0 < ε) :
    ∀ᶠ n : ℕ in atTop, ∀ z : Vertex, ‖latticeEmbed z‖ ≤ (C : ℝ)*n →
      |passageTime w 0 z-μ (latticeEmbed z)| ≤ ε*n := by
  have hCpos : (0 : ℝ) < C := by exact_mod_cast hC
  have hmul : Tendsto (fun n : ℕ => C*n) atTop atTop := by
    apply tendsto_atTop.mpr
    intro b
    filter_upwards [eventually_ge_atTop b] with n hn
    exact hn.trans (Nat.le_mul_of_pos_left n hC)
  filter_upwards [hmul.eventually (hu (ε/C) (div_pos hε hCpos)),
    eventually_ge_atTop 1] with n hn hn1
  intro z hz
  have hnpos : (0 : ℝ) < C*n := mul_pos hCpos (by exact_mod_cast (show 0 < n by omega))
  have hcn : (0 : ℝ) < (C*n : ℕ) := by simpa using hnpos
  have hv : ‖(1/((C*n : ℕ) : ℝ)) • latticeEmbed z‖ ≤ 1 := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos (one_div_pos.mpr hcn)]
    have hz' : ‖latticeEmbed z‖ ≤ ((C*n : ℕ) : ℝ) := by simpa using hz
    simpa only [one_div, div_eq_mul_inv, one_mul, mul_one, mul_comm] using (div_le_one hcn).mpr hz'
  have he := hn _ hv
  rw [rescaledPassage_lattice_error w μ hμ (C*n) hcn z] at he
  have ht := (div_lt_iff₀ hcn).mp he
  have hid : ε/(C : ℝ)*((C*n : ℕ) : ℝ) = ε*n := by
    push_cast
    field_simp
  rw [hid] at ht
  exact ht.le

def UniformShape (w : Edge → ℝ) (μ : Plane → ℝ) : Prop :=
  ∀ ε > 0, ∃ R : ℝ, 0 < R ∧ ∀ z : Vertex, R ≤ ‖latticeEmbed z‖ →
    |passageTime w 0 z-μ (latticeEmbed z)| ≤ ε * ‖latticeEmbed z‖

theorem uniformShape_of_uniform_rescaled (w : Edge → ℝ) (μ : Plane → ℝ)
    (hμ : TimeConstantNorm μ)
    (hu : ∀ ε > 0, ∀ᶠ n : ℕ in atTop, ∀ v, ‖v‖ ≤ 1 →
      |rescaledPassage w n v-μ v| < ε) : UniformShape w μ := by
  intro ε hε
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hu (ε/2) (by linarith))
  refine ⟨max 1 (N : ℝ), lt_of_lt_of_le (by norm_num) (le_max_left _ _), ?_⟩
  intro z hz
  let r := ‖latticeEmbed z‖
  let n : ℕ := ⌈r⌉₊
  have hr : 1 ≤ r := (le_max_left _ _).trans hz
  have hnr : r ≤ (n : ℝ) := Nat.le_ceil r
  have hnupper : (n : ℝ) < r+1 := Nat.ceil_lt_add_one (by dsimp [r]; positivity)
  have hnN : N ≤ n := by
    exact_mod_cast ((le_max_right 1 (N : ℝ)).trans hz).trans hnr
  have hnpos : (0 : ℝ) < n := by linarith
  let v : Plane := (1/(n : ℝ)) • latticeEmbed z
  have hnv : (n : ℝ) • v = latticeEmbed z := by
    dsimp [v]
    rw [smul_smul, mul_one_div_cancel hnpos.ne', one_smul]
  have hv : ‖v‖ ≤ 1 := by
    dsimp [v]
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos (one_div_pos.mpr hnpos)]
    simpa only [r, one_div, div_eq_mul_inv, one_mul, mul_comm] using (div_le_one hnpos).mpr hnr
  have ht := hN n hnN v hv
  have hm : μ (latticeEmbed z) = (n : ℝ) * μ v := by
    rw [← hnv, hμ.homogeneous, abs_of_pos hnpos]
  have hmdiv : μ v = μ (latticeEmbed z)/(n : ℝ) := by
    rw [hm, mul_div_cancel_left₀ _ hnpos.ne']
  simp only [rescaledPassage, hnv, latticeFloor_embed] at ht
  rw [hmdiv, ← sub_div, abs_div, abs_of_pos hnpos] at ht
  have hb := (div_lt_iff₀ hnpos).mp ht
  have hnr2 : (n : ℝ) ≤ 2*r := by linarith
  have he := mul_le_mul_of_nonneg_left hnr2 (show 0 ≤ ε/2 by linarith)
  change |passageTime w 0 z-μ (latticeEmbed z)| ≤ ε*r
  linarith

theorem exponential_uniform_shape (h : ExponentialEnvironment P τ)
    (μ : Plane → ℝ) (hμ : TimeConstantNorm μ) (ht : IsTimeConstant P τ μ) :
    ∀ᵐ ω ∂P, UniformShape (fun e => τ e ω) μ := by
  filter_upwards [ae_uniform_rescaledPassage h μ hμ ht] with ω hω
  exact uniformShape_of_uniform_rescaled _ μ hμ hω

end PlanarFPP

end OAI


-- BEGIN OAI/Probability/FirstPassage/RealScaleConnections.lean



namespace OAI

namespace PlanarFPP
open MeasureTheory Filter Set
open scoped Topology

lemma latticeEmbed_norm_le_of_box (p : Vertex) (n : ℕ) (hp : p ∈ latticeBox n) :
    ‖latticeEmbed p‖ ≤ 2*(n : ℝ) := by
  have h := Finset.mem_product.mp hp
  have h₁ := Finset.mem_Icc.mp h.1
  have h₂ := Finset.mem_Icc.mp h.2
  have h₁' : |(p.1 : ℝ)| ≤ n := by exact_mod_cast (abs_le.mpr h₁)
  have h₂' : |(p.2 : ℝ)| ≤ n := by exact_mod_cast (abs_le.mpr h₂)
  exact (plane_norm_le_coordinates _).trans (by simpa [latticeEmbed,two_mul] using add_le_add h₁' h₂')

lemma lattice_mem_box_of_norm (p : Vertex) (n : ℕ) (hp : ‖latticeEmbed p‖ ≤ n) :
    p ∈ latticeBox n := by
  have hi (i : Fin 2) := (plane_coordinate_le_norm (latticeEmbed p) i).trans hp
  have h₁ : |p.1| ≤ (n : ℤ) := by exact_mod_cast (show |(p.1 : ℝ)| ≤ n from hi 0)
  have h₂ : |p.2| ≤ (n : ℤ) := by exact_mod_cast (show |(p.2 : ℝ)| ≤ n from hi 1)
  exact Finset.mem_product.mpr ⟨Finset.mem_Icc.mpr (abs_le.mp h₁),Finset.mem_Icc.mpr (abs_le.mp h₂)⟩

theorem real_scale_connections (w : Edge → ℝ) (hw : ∀ e, 0 ≤ w e)
    (hc : ∀ k : ℕ, ∀ᶠ n : ℕ in atTop, ∀ p ∈ latticeBox n, ∀ q ∈ latticeBox n,
      passageTime w p q < 4*(latticeDistance p q : ℝ)+(1/(k+1 : ℝ))*n)
    (C : ℝ) (hC : 0 < C) (ε : ℝ) (hε : 0 < ε) :
    ∀ᶠ t : ℝ in atTop, ∀ p q : Vertex,
      ‖latticeEmbed p‖ ≤ C*t → ‖latticeEmbed q‖ ≤ C*t →
      |passageTime w 0 p/t-passageTime w 0 q/t| ≤
        4*(latticeDistance p q : ℝ)/t+ε := by
  obtain ⟨k,hk⟩ := exists_nat_one_div_lt (div_pos hε (show 0 < C+1 by linarith))
  obtain ⟨N,hN⟩ := eventually_atTop.mp (hc k)
  filter_upwards [eventually_ge_atTop (max 1 ((N : ℝ)/C))] with t ht
  have ht1 : 1 ≤ t := (le_max_left _ _).trans ht
  have ht0 : 0 < t := by linarith
  let n : ℕ := ⌈C*t⌉₊
  have htn : C*t ≤ (n : ℝ) := Nat.le_ceil _
  have hnu : (n : ℝ) ≤ (C+1)*t := by
    have he := Nat.ceil_lt_add_one (show 0 ≤ C*t by positivity)
    dsimp [n]
    nlinarith
  have hnN : N ≤ n := by
    have hh := (div_le_iff₀ hC).mp ((le_max_right _ _).trans ht)
    have hh' : (N : ℝ) ≤ (n : ℝ) := by nlinarith
    exact_mod_cast hh'
  intro p q hp hq
  have hp' := lattice_mem_box_of_norm p n (hp.trans htn)
  have hq' := lattice_mem_box_of_norm q n (hq.trans htn)
  have hdiff := passageTime_origin_difference_le w hw p q
  have hconn := hN n hnN p hp' q hq'
  have he : (1/(k+1 : ℝ))*(n : ℝ) ≤ ε*t := by
    have ha := mul_le_mul_of_nonneg_left hnu (show 0 ≤ 1/(k+1 : ℝ) by positivity)
    have hb := (lt_div_iff₀ (show 0 < C+1 by linarith)).mp hk
    nlinarith
  rw [← sub_div,abs_div,abs_of_pos ht0]
  apply (div_le_iff₀ ht0).mpr
  rw [add_mul,div_mul_cancel₀ _ ht0.ne']
  linarith

lemma floor_real_ratio_tendsto (M : ℝ) (hM : 0 < M) :
    Tendsto (fun t : ℝ => (⌊t/M⌋₊ : ℝ)/t) atTop (𝓝 (1/M)) := by
  simpa [div_eq_mul_inv,mul_comm] using
    (tendsto_nat_floor_mul_div_atTop (inv_nonneg.mpr hM.le))

noncomputable def scaledLatticePoint (t : ℝ) (p : Vertex) : Plane :=
  (1/t) • latticeEmbed p

lemma scaledLatticePoint_norm (t : ℝ) (ht : 0 < t) (p : Vertex) :
    ‖scaledLatticePoint t p‖ = ‖latticeEmbed p‖/t := by
  rw [scaledLatticePoint,norm_smul,Real.norm_eq_abs,abs_of_pos (one_div_pos.mpr ht)]
  ring

lemma scaledLatticePoint_sub_norm (t : ℝ) (ht : 0 < t) (p q : Vertex) :
    ‖scaledLatticePoint t p-scaledLatticePoint t q‖ = ‖latticeEmbed p-latticeEmbed q‖/t := by
  rw [scaledLatticePoint,scaledLatticePoint,← smul_sub,norm_smul,Real.norm_eq_abs,
    abs_of_pos (one_div_pos.mpr ht)]
  ring

lemma scaled_floor_error (t : ℝ) (ht : 0 < t) (v : Plane) :
    ‖scaledLatticePoint t (latticeFloor (t • v))-v‖ ≤ 2/t := by
  have he : scaledLatticePoint t (latticeFloor (t • v))-v =
      (1/t) • (latticeEmbed (latticeFloor (t • v))-t • v) := by
    rw [smul_sub,smul_smul,one_div_mul_cancel ht.ne',one_smul]
    rfl
  rw [he,norm_smul,Real.norm_eq_abs,abs_of_pos (one_div_pos.mpr ht)]
  simpa only [one_div,div_eq_mul_inv,one_mul,mul_one,mul_comm] using
    mul_le_mul_of_nonneg_left (latticeFloor_error (t • v)) (le_of_lt (one_div_pos.mpr ht))

lemma scaled_floor_tendsto (v : Plane) :
    Tendsto (fun t : ℝ => scaledLatticePoint t (latticeFloor (t • v))) atTop (𝓝 v) := by
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  filter_upwards [eventually_gt_atTop (max 0 (2/ε))] with t ht
  have ht0 : 0 < t := (le_max_left _ _).trans_lt ht
  rw [dist_eq_norm]
  exact (scaled_floor_error t ht0 v).trans_lt ((div_lt_iff₀ ht0).mpr
    (by have hh := (div_lt_iff₀ hε).mp ((le_max_right _ _).trans_lt ht); nlinarith))

lemma latticeEmbed_nsmul (n : ℕ) (z : Vertex) :
    latticeEmbed (n • z) = (n : ℝ) • latticeEmbed z := by
  ext i
  fin_cases i <;> simp [latticeEmbed,nsmul_eq_mul]

lemma scaled_lattice_ray_tendsto (z : Vertex) (M : ℝ) (hM : 0 < M) :
    Tendsto (fun t : ℝ => scaledLatticePoint t (⌊t/M⌋₊ • z)) atTop
      (𝓝 ((1/M) • latticeEmbed z)) := by
  have h := (floor_real_ratio_tendsto M hM).smul_const (latticeEmbed z)
  simpa only [scaledLatticePoint,latticeEmbed_nsmul,smul_smul,one_div,div_eq_mul_inv,one_mul,mul_one,mul_comm] using h

theorem real_scale_connections_normalized (w : Edge → ℝ) (hw : ∀ e, 0 ≤ w e)
    (hc : ∀ k : ℕ, ∀ᶠ n : ℕ in atTop, ∀ p ∈ latticeBox n, ∀ q ∈ latticeBox n,
      passageTime w p q < 4*(latticeDistance p q : ℝ)+(1/(k+1 : ℝ))*n)
    (C : ℝ) (hC : 0 < C) (ε : ℝ) (hε : 0 < ε) :
    ∀ᶠ t : ℝ in atTop, ∀ p q : Vertex,
      ‖scaledLatticePoint t p‖ ≤ C → ‖scaledLatticePoint t q‖ ≤ C →
      |passageTime w 0 p/t-passageTime w 0 q/t| ≤
        8*‖scaledLatticePoint t p-scaledLatticePoint t q‖+ε := by
  filter_upwards [real_scale_connections w hw hc C hC ε hε,
    eventually_gt_atTop (0 : ℝ)] with t ht ht0
  intro p q hp hq
  rw [scaledLatticePoint_norm t ht0] at hp hq
  have he := ht p q ((div_le_iff₀ ht0).mp hp) ((div_le_iff₀ ht0).mp hq)
  have hd := latticeDistance_le_norm p q
  rw [norm_sub_rev] at hd
  rw [scaledLatticePoint_sub_norm t ht0]
  apply he.trans
  have hh := (div_le_div_of_nonneg_right hd ht0.le)
  simp only [mul_div_assoc] at hh ⊢
  linarith

end PlanarFPP

end OAI


-- BEGIN OAI/Probability/FirstPassage/LatticeLimitExtension.lean


namespace OAI

namespace PlanarFPP
open MeasureTheory Filter Set
open scoped Topology

lemma passageTime_real_lattice_ray_tendsto (w : Edge → ℝ) (μ : Plane → ℝ)
    (hμ : TimeConstantNorm μ)
    (hray : ∀ z : Vertex, Tendsto (fun n : ℕ => passageTime w 0 (n • z)/n)
      atTop (𝓝 (μ (latticeEmbed z)))) (z : Vertex) (M : ℝ) (hM : 0 < M) :
    Tendsto (fun t : ℝ => passageTime w 0 (⌊t/M⌋₊ • z)/t) atTop
      (𝓝 (μ ((1/M) • latticeEmbed z))) := by
  have hn : Tendsto (fun t : ℝ => ⌊t/M⌋₊) atTop atTop :=
    tendsto_nat_floor_atTop.comp (tendsto_id.atTop_div_const hM)
  have hh := ((hray z).comp hn).mul (floor_real_ratio_tendsto M hM)
  have he : (fun t : ℝ => passageTime w 0 (⌊t/M⌋₊ • z)/t) =ᶠ[atTop]
      (fun t : ℝ => (passageTime w 0 (⌊t/M⌋₊ • z)/(⌊t/M⌋₊ : ℝ))*((⌊t/M⌋₊ : ℝ)/t)) := by
    filter_upwards [hn.eventually (eventually_ge_atTop 1)] with t ht
    have hn0 : (⌊t/M⌋₊ : ℝ) ≠ 0 := by exact_mod_cast (show ⌊t/M⌋₊ ≠ 0 by omega)
    field_simp
  rw [hμ.homogeneous,abs_of_pos (one_div_pos.mpr hM),mul_comm]
  exact hh.congr' he.symm

theorem real_direction_limits_of_lattice_limits (w : Edge → ℝ)
    (hw : ∀ e, 0 ≤ w e) (μ : Plane → ℝ) (hμ : TimeConstantNorm μ)
    (hray : ∀ z : Vertex, Tendsto (fun n : ℕ => passageTime w 0 (n • z)/n)
      atTop (𝓝 (μ (latticeEmbed z))))
    (hc : ∀ k : ℕ, ∀ᶠ n : ℕ in atTop, ∀ p ∈ latticeBox n, ∀ q ∈ latticeBox n,
      passageTime w p q < 4*(latticeDistance p q : ℝ)+(1/(k+1 : ℝ))*n) :
    ∀ v : Plane, Tendsto (fun t : ℝ => passageTime w 0 (latticeFloor (t • v))/t)
      atTop (𝓝 (μ v)) := by
  obtain ⟨B,hB,hLip⟩ := timeConstantNorm_lipschitz_bound μ hμ
  intro v
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  let δ := min (1/2 : ℝ) (ε/(8*(B+8)))
  have hδ : 0 < δ := lt_min (by norm_num) (div_pos hε (by linarith))
  have hδ1 : δ ≤ 1/2 := min_le_left _ _
  have hδe : (B+8)*δ ≤ ε/8 := by
    have hh := (le_div_iff₀ (show 0 < 8*(B+8) by linarith)).mp (min_le_right (1/2 : ℝ) (ε/(8*(B+8))))
    dsimp [δ]
    nlinarith
  obtain ⟨M,hM⟩ := exists_nat_gt (max 1 (2/δ))
  have hM0 : (0 : ℝ) < M := (lt_of_lt_of_le (by norm_num) (le_max_left _ _)).trans hM
  let z := latticeFloor ((M : ℝ) • v)
  let u := (1/(M : ℝ)) • latticeEmbed z
  have huv : ‖u-v‖ < δ := by
    apply (scaled_floor_error M hM0 v).trans_lt
    apply (div_lt_iff₀ hM0).mpr
    have hh := (div_lt_iff₀ hδ).mp ((le_max_right _ _).trans_lt hM)
    nlinarith
  have hμuv := hLip u v
  let C := ‖v‖+2
  have hC : 0 < C := by dsimp [C]; positivity
  have huC : ‖u‖ < C := by
    have hh := norm_add_le (u-v) v
    rw [sub_add_cancel] at hh
    dsimp [C]
    linarith
  have hp := scaled_floor_tendsto v
  have hq := scaled_lattice_ray_tendsto z M hM0
  have hpC : ∀ᶠ t : ℝ in atTop, ‖scaledLatticePoint t (latticeFloor (t • v))‖ ≤ C :=
    (hp.norm.eventually (gt_mem_nhds (show ‖v‖ < C by dsimp [C]; linarith))).mono (fun _ h => h.le)
  have hqC : ∀ᶠ t : ℝ in atTop, ‖scaledLatticePoint t (⌊t/(M : ℝ)⌋₊ • z)‖ ≤ C :=
    (hq.norm.eventually (gt_mem_nhds huC)).mono (fun _ h => h.le)
  have hpq : ∀ᶠ t : ℝ in atTop,
      ‖scaledLatticePoint t (latticeFloor (t • v))-
        scaledLatticePoint t (⌊t/(M : ℝ)⌋₊ • z)‖ < 2*δ := by
    have hh : ‖v-u‖ < 2*δ := by rw [norm_sub_rev]; linarith
    exact (hp.sub hq).norm.eventually (gt_mem_nhds hh)
  have hcost : ∀ᶠ t : ℝ in atTop,
      |passageTime w 0 (⌊t/(M : ℝ)⌋₊ • z)/t-μ u| < ε/4 := by
    simpa only [Real.dist_eq] using Metric.tendsto_nhds.mp
      (passageTime_real_lattice_ray_tendsto w μ hμ hray z M hM0) (ε/4) (by linarith)
  filter_upwards [hpC,hqC,hpq,hcost,
    real_scale_connections_normalized w hw hc C hC (ε/4) (by linarith)] with t hpC hqC hpq hcost ht
  have he := ht _ _ hpC hqC
  have htri : |passageTime w 0 (latticeFloor (t • v))/t-μ v| ≤
      |passageTime w 0 (latticeFloor (t • v))/t-passageTime w 0 (⌊t/(M : ℝ)⌋₊ • z)/t|+
      |passageTime w 0 (⌊t/(M : ℝ)⌋₊ • z)/t-μ u|+|μ u-μ v| := by
    calc
      _ = |(passageTime w 0 (latticeFloor (t • v))/t-passageTime w 0 (⌊t/(M : ℝ)⌋₊ • z)/t)+
        (passageTime w 0 (⌊t/(M : ℝ)⌋₊ • z)/t-μ u)+(μ u-μ v)| := by congr 1; ring
      _ ≤ _ := (abs_add_le _ _).trans (add_le_add (abs_add_le _ _) le_rfl)
  rw [Real.dist_eq]
  have hmul := mul_lt_mul_of_pos_left huv hB
  nlinarith

end PlanarFPP

end OAI


-- BEGIN OAI/Probability/FirstPassage/TimeConstantObligation.lean


namespace OAI

namespace PlanarFPP
open MeasureTheory Filter
open scoped Topology

def TimeConstantExistenceTarget : Prop :=
  ∀ (Ω : Type) [MeasurableSpace Ω] (P : Measure Ω) (τ : Edge → Ω → ℝ),
    ExponentialEnvironment P τ → ∃ μ : Plane → ℝ,
      TimeConstantNorm μ ∧ IsTimeConstant P τ μ

def FullMainDifferentiabilityTarget : Prop :=
  ∀ (Ω : Type) [MeasurableSpace Ω] (P : Measure Ω) (τ : Edge → Ω → ℝ),
    ExponentialEnvironment P τ → ∃ μ : Plane → ℝ,
      TimeConstantNorm μ ∧ IsTimeConstant P τ μ ∧
      DifferentiableAwayFromOrigin μ ∧ UniqueNormalizedSupports μ ∧ C1UnitSphere μ

theorem isTimeConstant_unique {Ω : Type*} [MeasurableSpace Ω]
    {P : Measure Ω} {τ : Edge → Ω → ℝ} (h : ExponentialEnvironment P τ)
    {μ ν : Plane → ℝ} (hμ : IsTimeConstant P τ μ) (hν : IsTimeConstant P τ ν) : μ=ν := by
  let _ := h.probability
  funext v
  obtain ⟨ω,hω⟩ := ((hμ v).and (hν v)).exists
  exact tendsto_nhds_unique hω.1 hω.2

end PlanarFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/ExponentialMoment.lean




namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory Real Finset
open scoped ENNReal

lemma weighted_exponential_density (x : ℝ) :
    exponentialPDF 1 x * ENNReal.ofReal (exp (-5 * x)) =
      ENNReal.ofReal (1 / 6 : ℝ) * exponentialPDF 6 x := by
  by_cases hx : 0 ≤ x
  · rw [exponentialPDF_of_nonneg hx, exponentialPDF_of_nonneg hx]
    rw [← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by norm_num)]
    congr 1
    simp only [one_mul]
    calc
      exp (-x) * exp (-5 * x) = exp (-(6 * x)) := by
        rw [← exp_add]
        congr 1
        ring
      _ = (1 / 6 : ℝ) * (6 * exp (-(6 * x))) := by ring
  · rw [exponentialPDF_of_neg (lt_of_not_ge hx),
      exponentialPDF_of_neg (lt_of_not_ge hx)]
    simp

theorem exponential_laplace_five :
    (∫⁻ x, ENNReal.ofReal (exp (-5 * x)) ∂expMeasure 1) = ENNReal.ofReal (1 / 6 : ℝ) := by
  change (∫⁻ x, ENNReal.ofReal (exp (-5 * x)) ∂volume.withDensity (exponentialPDF 1)) = _
  rw [lintegral_withDensity_eq_lintegral_mul volume (by
    unfold exponentialPDF; fun_prop) (by fun_prop)]
  simp only [Pi.mul_apply, weighted_exponential_density]
  rw [lintegral_const_mul _ (by unfold exponentialPDF; fun_prop),
    lintegral_exponentialPDF_eq_one (by norm_num : (0 : ℝ) < 6), mul_one]

theorem edge_set_laplace (s : Finset Edge) :
    (∫⁻ ω : Environment, ∏ e ∈ s, ENNReal.ofReal (exp (-5 * ω e)) ∂environmentLaw) =
      ENNReal.ofReal (1 / 6 : ℝ) ^ s.card := by
  have hind : iIndepFun (fun e (ω : Environment) => ENNReal.ofReal (exp (-5 * ω e)))
      environmentLaw := iIndepFun_infinitePi (X := fun _ (x : ℝ) =>
        ENNReal.ofReal (exp (-5 * x))) (by intro i; fun_prop)
  rw [lintegral_prod_eq_prod_lintegral_of_indepFun s _ hind (by intro i; fun_prop)]
  have he : ∀ e : Edge, (∫⁻ ω : Environment, ENNReal.ofReal (exp (-5 * ω e))
      ∂environmentLaw) = ENNReal.ofReal (1 / 6 : ℝ) := by
    intro e
    rw [← lintegral_map (by fun_prop : Measurable (fun x : ℝ =>
      ENNReal.ofReal (exp (-5 * x)))) (measurable_pi_apply e), edge_marginal]
    exact exponential_laplace_five
  simp only [he, prod_const]

lemma edge_set_exp_sum (s : Finset Edge) (ω : Environment) :
    ENNReal.ofReal (exp (-5 * ∑ e ∈ s, ω e)) =
      ∏ e ∈ s, ENNReal.ofReal (exp (-5 * ω e)) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert e s he ih =>
    rw [sum_insert he, prod_insert he, mul_add, exp_add,
      ENNReal.ofReal_mul (exp_pos _).le, ih]

theorem edge_set_sum_laplace (s : Finset Edge) :
    (∫⁻ ω : Environment, ENNReal.ofReal (exp (-5 * ∑ e ∈ s, ω e)) ∂environmentLaw) =
      ENNReal.ofReal (1 / 6 : ℝ) ^ s.card := by
  simp_rw [edge_set_exp_sum]
  exact edge_set_laplace s

theorem cheap_edge_set_probability (s : Finset Edge) (t : ℝ) :
    environmentLaw {ω : Environment | (∑ e ∈ s, ω e) ≤ t} ≤
      ENNReal.ofReal (1 / 6 : ℝ) ^ s.card / ENNReal.ofReal (exp (-5 * t)) := by
  have hm := meas_ge_le_lintegral_div (μ := environmentLaw)
    (f := fun ω : Environment => ENNReal.ofReal (exp (-5 * ∑ e ∈ s, ω e)))
    (by fun_prop) (ε := ENNReal.ofReal (exp (-5 * t)))
    (by positivity) ENNReal.ofReal_ne_top
  have hs : {ω : Environment | ENNReal.ofReal (exp (-5 * t)) ≤
      ENNReal.ofReal (exp (-5 * ∑ e ∈ s, ω e))} =
      {ω : Environment | (∑ e ∈ s, ω e) ≤ t} := by
    ext ω
    simp only [Set.mem_ofPred_eq, ENNReal.ofReal_le_ofReal_iff (exp_pos _).le,
      exp_le_exp]
    constructor <;> intro h <;> linarith
  rw [hs, edge_set_sum_laplace] at hm
  exact hm

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/CheapPath.lean



namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory Real Finset
open scoped ENNReal

variable {V : Type*} {G : SimpleGraph V}

def pathEdges {x y : V} : G.Walk x y → List G.edgeSet
  | .nil => []
  | .cons h p => ⟨s(_, _), h⟩ :: pathEdges p

lemma pathEdges_val {x y : V} (p : G.Walk x y) :
    (pathEdges p).map Subtype.val = p.edges := by
  induction p with
  | nil => rfl
  | cons h p ih => simp [pathEdges, ih]

lemma pathEdges_length {x y : V} (p : G.Walk x y) :
    (pathEdges p).length = p.length := by
  induction p with
  | nil => rfl
  | cons h p ih => simp [pathEdges, ih]

lemma pathEdges_nodup {x y : V} {p : G.Walk x y} (hp : p.IsTrail) :
    (pathEdges p).Nodup := by
  apply List.Nodup.of_map (f := Subtype.val)
  rw [pathEdges_val]
  exact hp.edges_nodup

lemma pathCost_eq_edgeList_sum (ω : Weights G) {x y : V} (p : G.Walk x y) :
    pathCost ω p = ((pathEdges p).map ω).sum := by
  induction p with
  | nil => rfl
  | cons h p ih => simp [pathEdges, pathCost, edgeCost, ih]

theorem cheap_trail_probability {x y : Vertex} (p : lattice.Walk x y) (hp : p.IsTrail)
    (t : ℝ) : environmentLaw {ω : Environment | pathCost ω p ≤ t} ≤
      ENNReal.ofReal (1 / 6 : ℝ) ^ p.length / ENNReal.ofReal (exp (-5 * t)) := by
  classical
  have hn := pathEdges_nodup hp
  have hc : (pathEdges p).toFinset.card = p.length := by
    rw [List.toFinset_card_of_nodup hn, pathEdges_length]
  have he : ∀ ω : Environment, (∑ e ∈ (pathEdges p).toFinset, ω e) = pathCost ω p := by
    intro ω
    rw [pathCost_eq_edgeList_sum]
    exact List.sum_toFinset _ hn
  have h := cheap_edge_set_probability (pathEdges p).toFinset t
  simpa only [he, hc] using h

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/PositiveMoment.lean


namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory Real Finset
open scoped ENNReal

lemma positive_weighted_density (x : ℝ) :
    exponentialPDF 1 x * ENNReal.ofReal (exp (x / 2)) =
      ENNReal.ofReal (2 : ℝ) * exponentialPDF (1 / 2) x := by
  by_cases hx : 0 ≤ x
  · rw [exponentialPDF_of_nonneg hx, exponentialPDF_of_nonneg hx]
    rw [← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by norm_num)]
    congr 1
    simp only [one_mul]
    calc
      exp (-x) * exp (x / 2) = exp (-(1 / 2 * x)) := by
        rw [← exp_add]
        congr 1
        ring
      _ = 2 * (1 / 2 * exp (-(1 / 2 * x))) := by ring
  · rw [exponentialPDF_of_neg (lt_of_not_ge hx),
      exponentialPDF_of_neg (lt_of_not_ge hx)]
    simp

theorem exponential_moment_half :
    (∫⁻ x, ENNReal.ofReal (exp (x / 2)) ∂expMeasure 1) = 2 := by
  change (∫⁻ x, ENNReal.ofReal (exp (x / 2)) ∂volume.withDensity (exponentialPDF 1)) = _
  rw [lintegral_withDensity_eq_lintegral_mul volume (by
    unfold exponentialPDF; fun_prop) (by fun_prop)]
  simp only [Pi.mul_apply, positive_weighted_density]
  rw [lintegral_const_mul _ (by unfold exponentialPDF; fun_prop),
    lintegral_exponentialPDF_eq_one (by norm_num : (0 : ℝ) < 1 / 2), mul_one]
  norm_num

theorem edge_set_positive_moment (s : Finset Edge) :
    (∫⁻ ω : Environment, ∏ e ∈ s, ENNReal.ofReal (exp (ω e / 2)) ∂environmentLaw) =
      2 ^ s.card := by
  have hind : iIndepFun (fun e (ω : Environment) => ENNReal.ofReal (exp (ω e / 2)))
      environmentLaw := iIndepFun_infinitePi (X := fun _ (x : ℝ) =>
        ENNReal.ofReal (exp (x / 2))) (by intro i; fun_prop)
  rw [lintegral_prod_eq_prod_lintegral_of_indepFun s _ hind (by intro i; fun_prop)]
  have he : ∀ e : Edge, (∫⁻ ω : Environment, ENNReal.ofReal (exp (ω e / 2))
      ∂environmentLaw) = 2 := by
    intro e
    rw [← lintegral_map (by fun_prop : Measurable (fun x : ℝ =>
      ENNReal.ofReal (exp (x / 2)))) (measurable_pi_apply e), edge_marginal]
    exact exponential_moment_half
  simp only [he, prod_const]

lemma positive_exp_sum (s : Finset Edge) (ω : Environment) :
    ENNReal.ofReal (exp ((∑ e ∈ s, ω e) / 2)) =
      ∏ e ∈ s, ENNReal.ofReal (exp (ω e / 2)) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert e s he ih =>
    rw [sum_insert he, prod_insert he, add_div, exp_add,
      ENNReal.ofReal_mul (exp_pos _).le, ih]

theorem costly_edge_set_probability (s : Finset Edge) (t : ℝ) :
    environmentLaw {ω : Environment | t ≤ ∑ e ∈ s, ω e} ≤
      2 ^ s.card / ENNReal.ofReal (exp (t / 2)) := by
  have hm := meas_ge_le_lintegral_div (μ := environmentLaw)
    (f := fun ω : Environment => ENNReal.ofReal (exp ((∑ e ∈ s, ω e) / 2)))
    (by fun_prop) (ε := ENNReal.ofReal (exp (t / 2)))
    (by positivity) ENNReal.ofReal_ne_top
  have hs : {ω : Environment | ENNReal.ofReal (exp (t / 2)) ≤
      ENNReal.ofReal (exp ((∑ e ∈ s, ω e) / 2))} =
      {ω : Environment | t ≤ ∑ e ∈ s, ω e} := by
    ext ω
    simp only [Set.mem_ofPred_eq, ENNReal.ofReal_le_ofReal_iff (exp_pos _).le,
      exp_le_exp]
    constructor <;> intro h <;> linarith
  rw [hs] at hm
  simp_rw [positive_exp_sum] at hm
  rw [edge_set_positive_moment] at hm
  exact hm

theorem costly_trail_probability {x y : Vertex} (p : lattice.Walk x y)
    (hp : p.IsTrail) (t : ℝ) :
    environmentLaw.real {ω : Environment | t ≤ pathCost ω p} ≤
      (2 : ℝ)^p.length * exp (-t / 2) := by
  classical
  have hn := pathEdges_nodup hp
  have hc : (pathEdges p).toFinset.card = p.length := by
    rw [List.toFinset_card_of_nodup hn, pathEdges_length]
  have he : ∀ ω : Environment, (∑ e ∈ (pathEdges p).toFinset, ω e) = pathCost ω p := by
    intro ω
    rw [pathCost_eq_edgeList_sum]
    exact List.sum_toFinset _ hn
  have h := costly_edge_set_probability (pathEdges p).toFinset t
  simp only [he, hc] at h
  have hr := ENNReal.toReal_mono (show (2 : ℝ≥0∞)^p.length /
      ENNReal.ofReal (exp (t/2)) ≠ ⊤ from
      ENNReal.div_ne_top (by simp) (by positivity)) h
  simp only [ENNReal.toReal_div, ENNReal.toReal_pow,
    ENNReal.toReal_ofReal (exp_pos _).le, ENNReal.toReal_ofNat] at hr
  change environmentLaw.real _ ≤ _ at hr
  rw [show -t / 2 = -(t / 2) by ring, exp_neg]
  simpa only [div_eq_mul_inv] using hr

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/Lattice.lean



namespace OAI

namespace CompanionFPP

private theorem horizontal_nat (a b : ℤ) (n : ℕ) :
    Nonempty (lattice.Walk (a, b) (a + (n : ℤ), b)) := by
  induction n with
  | zero => simpa using (show Nonempty (lattice.Walk (a,b) (a,b)) from ⟨.nil⟩)
  | succ n ih =>
    obtain ⟨p⟩ := ih
    have h : lattice.Adj (a + (n : ℤ), b) (a + ((n+1 : ℕ) : ℤ), b) := by
      change |a + (n : ℤ) - (a + ((n+1 : ℕ) : ℤ))| + |b - b| = 1
      simp
    exact ⟨p.concat h⟩

private theorem vertical_nat (a b : ℤ) (n : ℕ) :
    Nonempty (lattice.Walk (a, b) (a, b + (n : ℤ))) := by
  induction n with
  | zero => simpa using (show Nonempty (lattice.Walk (a,b) (a,b)) from ⟨.nil⟩)
  | succ n ih =>
    obtain ⟨p⟩ := ih
    have h : lattice.Adj (a, b + (n : ℤ)) (a, b + ((n+1 : ℕ) : ℤ)) := by
      change |a - a| + |b + (n : ℤ) - (b + ((n+1 : ℕ) : ℤ))| = 1
      simp
    exact ⟨p.concat h⟩

theorem horizontal_walk (a c b : ℤ) : Nonempty (lattice.Walk (a,b) (c,b)) := by
  by_cases h : a ≤ c
  · have he : a + ((c-a).toNat : ℤ) = c := by omega
    simpa only [he] using horizontal_nat a b (c-a).toNat
  · have he : c + ((a-c).toNat : ℤ) = a := by omega
    have hp : Nonempty (lattice.Walk (c,b) (a,b)) := by
      simpa only [he] using horizontal_nat c b (a-c).toNat
    obtain ⟨p⟩ := hp
    exact ⟨p.reverse⟩

theorem vertical_walk (a b c : ℤ) : Nonempty (lattice.Walk (a,b) (a,c)) := by
  by_cases h : b ≤ c
  · have he : b + ((c-b).toNat : ℤ) = c := by omega
    simpa only [he] using vertical_nat a b (c-b).toNat
  · have he : c + ((b-c).toNat : ℤ) = b := by omega
    have hp : Nonempty (lattice.Walk (a,c) (a,b)) := by
      simpa only [he] using vertical_nat a c (b-c).toNat
    obtain ⟨p⟩ := hp
    exact ⟨p.reverse⟩

theorem lattice_walk (x y : Vertex) : Nonempty (lattice.Walk x y) := by
  obtain ⟨p⟩ := horizontal_walk x.1 y.1 x.2
  obtain ⟨q⟩ := vertical_walk y.1 x.2 y.2
  exact ⟨p.append q⟩

theorem passageTime_properties : ∀ᵐ ω ∂environmentLaw,
    (∀ x y, 0 ≤ passageTime ω x y) ∧
    (∀ x, passageTime ω x x = 0) ∧
    (∀ x y, passageTime ω x y = passageTime ω y x) ∧
    (∀ x y z, passageTime ω x z ≤ passageTime ω x y + passageTime ω y z) := by
  filter_upwards [all_edge_weights_positive] with ω hω
  have hn : ∀ e, 0 ≤ ω e := fun e => (hω e).le
  exact ⟨fun x y => passageTime_nonneg ω hn (lattice_walk x y),
    passageTime_self ω hn, passageTime_symm ω,
    fun x y z => passageTime_triangle ω hn (lattice_walk x y) (lattice_walk y z)⟩

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/PathCounting.lean



namespace OAI

namespace CompanionFPP
open Finset

private def neighbors (x : Vertex) : Finset Vertex :=
  {(x.1 + 1, x.2), (x.1 - 1, x.2), (x.1, x.2 + 1), (x.1, x.2 - 1)}

private theorem mem_neighbors {x y : Vertex} : y ∈ neighbors x ↔ lattice.Adj x y := by
  rcases x with ⟨a,b⟩
  rcases y with ⟨c,d⟩
  change (c,d) ∈ neighbors (a,b) ↔ |a-c| + |b-d| = 1
  simp only [neighbors, mem_insert, mem_singleton, Prod.mk.injEq]
  rcases le_total 0 (a-c) with ha | ha <;>
    rcases le_total 0 (b-d) with hb | hb
  all_goals simp only [abs_of_nonneg, abs_of_nonpos, ha, hb]
  all_goals omega

private theorem card_neighbors (x : Vertex) : (neighbors x).card = 4 := by
  have h₁ : (x.1 + 1, x.2) ≠ (x.1 - 1, x.2) := by intro h; have := congrArg Prod.fst h; omega
  have h₂ : (x.1 + 1, x.2) ≠ (x.1, x.2 + 1) := by intro h; have := congrArg Prod.fst h; omega
  have h₃ : (x.1 + 1, x.2) ≠ (x.1, x.2 - 1) := by intro h; have := congrArg Prod.fst h; omega
  have h₄ : (x.1 - 1, x.2) ≠ (x.1, x.2 + 1) := by intro h; have := congrArg Prod.fst h; omega
  have h₅ : (x.1 - 1, x.2) ≠ (x.1, x.2 - 1) := by intro h; have := congrArg Prod.fst h; omega
  have h₆ : (x.1, x.2 + 1) ≠ (x.1, x.2 - 1) := by intro h; have := congrArg Prod.snd h; omega
  simp [neighbors, h₁,h₂,h₃,h₄,h₅,h₆]

private theorem card_neighbors_erase {prev x : Vertex} (h : lattice.Adj x prev) :
    ((neighbors x).erase prev).card = 3 := by
  rw [card_erase_of_mem (mem_neighbors.mpr h), card_neighbors]

noncomputable def avoidingWalks (n : ℕ) (prev x : Vertex) :
    Finset (Σ y : Vertex, lattice.Walk x y) := by
  classical
  exact match n with
  | 0 => {⟨x, .nil⟩}
  | n+1 => ((neighbors x).erase prev).attach.biUnion fun v =>
      (avoidingWalks n x v).image fun q =>
        ⟨q.1, .cons (mem_neighbors.mp (mem_of_mem_erase v.property)) q.2⟩

theorem card_avoidingWalks (n : ℕ) {prev x : Vertex} (h : lattice.Adj x prev) :
    (avoidingWalks n prev x).card ≤ 3^n := by
  classical
  induction n generalizing prev x with
  | zero => simp [avoidingWalks]
  | succ n ih =>
    calc
      _ ≤ ∑ v ∈ ((neighbors x).erase prev).attach,
          ((avoidingWalks n x v).image (fun q =>
            (⟨q.1, .cons (mem_neighbors.mp (mem_of_mem_erase v.property)) q.2⟩ :
              Σ y : Vertex, lattice.Walk x y))).card := card_biUnion_le
      _ ≤ ∑ _v ∈ ((neighbors x).erase prev).attach, 3^n := by
        apply sum_le_sum
        intro v hv
        exact card_image_le.trans (ih (mem_neighbors.mp (mem_of_mem_erase v.property)).symm)
      _ = 3^(n+1) := by
        simp [card_neighbors_erase h, pow_succ, Nat.mul_comm]

theorem trail_mem_avoiding {prev x y : Vertex} (p : lattice.Walk x y)
    (hp : p.IsTrail) (hne : s(prev,x) ∉ p.edges) :
    (⟨y,p⟩ : Σ y : Vertex, lattice.Walk x y) ∈ avoidingWalks p.length prev x := by
  classical
  induction p generalizing prev with
  | nil => simp [avoidingWalks]
  | @cons x v y h p ih =>
    have ht : p.IsTrail := hp.of_cons
    have hnot : s(x,v) ∉ p.edges := (List.nodup_cons.mp hp.edges_nodup).1
    have hvne : v ≠ prev := by
      intro heq
      subst v
      apply hne
      simp [SimpleGraph.Walk.edges_cons, Sym2.eq_swap]
    have hv : v ∈ (neighbors x).erase prev := mem_erase.mpr ⟨hvne, mem_neighbors.mpr h⟩
    simp only [SimpleGraph.Walk.length_cons, avoidingWalks, mem_biUnion]
    refine ⟨⟨v,hv⟩, mem_attach _ _, ?_⟩
    exact mem_image.mpr ⟨⟨y,p⟩, ih ht hnot, rfl⟩

noncomputable def startingWalks (n : ℕ) (x : Vertex) :
    Finset (Σ y : Vertex, lattice.Walk x y) := by
  classical
  exact match n with
  | 0 => {⟨x, .nil⟩}
  | n+1 => (neighbors x).attach.biUnion fun v =>
      (avoidingWalks n x v).image fun q =>
        ⟨q.1, .cons (mem_neighbors.mp v.property) q.2⟩

theorem card_startingWalks (n : ℕ) (x : Vertex) :
    (startingWalks (n+1) x).card ≤ 4 * 3^n := by
  classical
  calc
    _ ≤ ∑ v ∈ (neighbors x).attach,
        ((avoidingWalks n x v).image (fun q =>
          (⟨q.1, .cons (mem_neighbors.mp v.property) q.2⟩ :
            Σ y : Vertex, lattice.Walk x y))).card := card_biUnion_le
    _ ≤ ∑ _v ∈ (neighbors x).attach, 3^n := by
      apply sum_le_sum
      intro v hv
      exact card_image_le.trans (card_avoidingWalks n (mem_neighbors.mp v.property).symm)
    _ = 4 * 3^n := by simp [card_neighbors]

theorem trail_mem_starting {x y : Vertex} (p : lattice.Walk x y) (hp : p.IsTrail) :
    (⟨y,p⟩ : Σ y : Vertex, lattice.Walk x y) ∈ startingWalks p.length x := by
  classical
  cases p with
  | nil => simp [startingWalks]
  | @cons x v y h p =>
    have hnot : s(x,v) ∉ p.edges := (List.nodup_cons.mp hp.edges_nodup).1
    simp only [SimpleGraph.Walk.length_cons, startingWalks, mem_biUnion]
    refine ⟨⟨v,mem_neighbors.mpr h⟩, mem_attach _ _, ?_⟩
    exact mem_image.mpr ⟨⟨y,p⟩, trail_mem_avoiding p hp.of_cons hnot, rfl⟩

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/UniformCheapPaths.lean


namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory Real Finset
open scoped ENNReal

private noncomputable def candidateTrails (n : ℕ) (x : Vertex) :
    Finset (Σ y : Vertex, lattice.Walk x y) := by
  classical
  exact (startingWalks n x).filter fun q => q.2.IsTrail ∧ q.2.length = n

theorem cheap_fixed_length (n : ℕ) (x : Vertex) (t : ℝ) :
    environmentLaw {ω : Environment | ∃ y, ∃ (p : lattice.Walk x y),
      p.IsTrail ∧ p.length = n+1 ∧ pathCost ω p ≤ t} ≤
    ((4 * 3^n : ℕ) : ℝ≥0∞) *
      (ENNReal.ofReal (1 / 6 : ℝ) ^ (n+1) / ENNReal.ofReal (exp (-5 * t))) := by
  classical
  let S := candidateTrails (n+1) x
  have hs (q : Σ y : Vertex, lattice.Walk x y) (hq : q ∈ S) :
      q.2.IsTrail ∧ q.2.length = n+1 := (mem_filter.mp hq).2
  have hcard : S.card ≤ 4 * 3^n := (card_filter_le _ _).trans (card_startingWalks n x)
  calc
    _ ≤ environmentLaw (⋃ q ∈ S, {ω : Environment | pathCost ω q.2 ≤ t}) := by
      apply measure_mono
      rintro ω ⟨y,p,hp,hl,hcost⟩
      have hmem : (⟨y,p⟩ : Σ y : Vertex, lattice.Walk x y) ∈ S := by
        apply mem_filter.mpr
        exact ⟨hl ▸ trail_mem_starting p hp, hp, hl⟩
      exact Set.mem_iUnion.mpr ⟨⟨y,p⟩, Set.mem_iUnion.mpr ⟨hmem,hcost⟩⟩
    _ ≤ ∑ q ∈ S, environmentLaw {ω : Environment | pathCost ω q.2 ≤ t} :=
      measure_biUnion_finset_le _ _
    _ ≤ ∑ _q ∈ S, (ENNReal.ofReal (1 / 6 : ℝ) ^ (n+1) /
        ENNReal.ofReal (exp (-5 * t))) := by
      apply sum_le_sum
      intro q hq
      simpa only [(hs q hq).2] using cheap_trail_probability q.2 (hs q hq).1 t
    _ = (S.card : ℝ≥0∞) * (ENNReal.ofReal (1 / 6 : ℝ) ^ (n+1) /
        ENNReal.ofReal (exp (-5 * t))) := by simp
    _ ≤ _ := by gcongr

theorem cheap_long_trail_one_start (n : ℕ) (x : Vertex) (t : ℝ) :
    environmentLaw {ω : Environment | ∃ y, ∃ (p : lattice.Walk x y),
      p.IsTrail ∧ n+1 ≤ p.length ∧ pathCost ω p ≤ t} ≤
    ((4 * 3^n : ℕ) : ℝ≥0∞) *
      (ENNReal.ofReal (1 / 6 : ℝ) ^ (n+1) / ENNReal.ofReal (exp (-5 * t))) := by
  apply le_trans _ (cheap_fixed_length n x t)
  apply measure_mono_ae
  filter_upwards [all_edge_weights_positive] with ω hω
  rintro ⟨y,p,hp,hl,hcost⟩
  have he := p.append_take_drop_eq (n+1)
  have ht : (p.take (n+1)).IsTrail :=
    SimpleGraph.Walk.IsTrail.of_append_left (q := p.drop (n+1)) (by simpa only [he] using hp)
  have hlen : (p.take (n+1)).length = n+1 := by
    rw [SimpleGraph.Walk.take_length, inf_eq_left.mpr hl]
  have hcost' : pathCost ω (p.take (n+1)) ≤ pathCost ω p := by
    have hn := pathCost_nonneg ω (fun e => (hω e).le) (p.drop (n+1))
    have hc := congrArg (pathCost ω) he
    rw [pathCost_append] at hc
    linarith
  exact ⟨_, p.take (n+1), ht, hlen, hcost'.trans hcost⟩

theorem no_long_cheap_trails (V : Finset Vertex) (n : ℕ) (t : ℝ) :
    environmentLaw {ω : Environment | ∃ x ∈ V, ∃ y, ∃ (p : lattice.Walk x y),
      p.IsTrail ∧ n+1 ≤ p.length ∧ pathCost ω p ≤ t} ≤
    (V.card : ℝ≥0∞) * (((4 * 3^n : ℕ) : ℝ≥0∞) *
      (ENNReal.ofReal (1 / 6 : ℝ) ^ (n+1) / ENNReal.ofReal (exp (-5 * t)))) := by
  calc
    _ = environmentLaw (⋃ x ∈ V, {ω : Environment | ∃ y, ∃ (p : lattice.Walk x y),
        p.IsTrail ∧ n+1 ≤ p.length ∧ pathCost ω p ≤ t}) := by
      congr 1
      ext ω
      simp
    _ ≤ ∑ x ∈ V, environmentLaw {ω : Environment | ∃ y, ∃ (p : lattice.Walk x y),
        p.IsTrail ∧ n+1 ≤ p.length ∧ pathCost ω p ≤ t} := measure_biUnion_finset_le _ _
    _ ≤ ∑ _x ∈ V, (((4 * 3^n : ℕ) : ℝ≥0∞) *
        (ENNReal.ofReal (1 / 6 : ℝ) ^ (n+1) / ENNReal.ofReal (exp (-5 * t)))) :=
      sum_le_sum (fun x _ => cheap_long_trail_one_start n x t)
    _ = _ := by simp

private lemma count_laplace_identity (n : ℕ) (t : ℝ) :
    ((4 * 3^n : ℕ) : ℝ) * ((1 / 6 : ℝ)^(n+1) / exp (-5 * t)) =
      (4 / 3 : ℝ) * exp (5*t) * (1 / 2 : ℝ)^(n+1) := by
  have hpow : (3 : ℝ)^n * (1 / 6 : ℝ)^n = (1 / 2 : ℝ)^n := by
    rw [← mul_pow]
    norm_num
  simp only [Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat]
  rw [neg_mul, exp_neg, div_eq_mul_inv, inv_inv]
  rw [pow_succ, pow_succ]
  calc
    _ = (4 * (3^n * (1 / 6 : ℝ)^n) * (1 / 6)) * exp (5*t) := by ring
    _ = _ := by rw [hpow]; ring

theorem no_long_cheap_paths (V : Finset Vertex) (R : ℕ) (hR : 1 ≤ R)
    (t : ℝ) (_ht : 0 ≤ t) :
    environmentLaw.real {ω : Environment | ∃ x ∈ V, ∃ y, ∃ (p : lattice.Walk x y),
      p.IsPath ∧ R ≤ p.length ∧ pathCost ω p ≤ t} ≤
      (8 / 3 : ℝ) * V.card * exp (5*t) * (1 / 2 : ℝ)^R := by
  cases R with
  | zero => omega
  | succ n =>
    have h := (measure_mono (μ := environmentLaw) (show
        {ω : Environment | ∃ x ∈ V, ∃ y, ∃ (p : lattice.Walk x y),
          p.IsPath ∧ n+1 ≤ p.length ∧ pathCost ω p ≤ t} ⊆
        {ω : Environment | ∃ x ∈ V, ∃ y, ∃ (p : lattice.Walk x y),
          p.IsTrail ∧ n+1 ≤ p.length ∧ pathCost ω p ≤ t} from by
          rintro ω ⟨x,hx,y,p,hp,hl,hc⟩
          exact ⟨x,hx,y,p,hp.isTrail,hl,hc⟩)).trans (no_long_cheap_trails V n t)
    have hne : ENNReal.ofReal (exp (-5*t)) ≠ 0 := by positivity
    have hfin : (V.card : ℝ≥0∞) * (((4 * 3^n : ℕ) : ℝ≥0∞) *
        (ENNReal.ofReal (1 / 6 : ℝ)^(n+1) / ENNReal.ofReal (exp (-5*t)))) ≠ ⊤ :=
      ENNReal.mul_ne_top (ENNReal.natCast_ne_top _) (ENNReal.mul_ne_top (ENNReal.natCast_ne_top _)
        (ENNReal.div_ne_top (by simp) hne))
    have hr := ENNReal.toReal_mono hfin h
    simp only [ENNReal.toReal_mul, ENNReal.toReal_div, ENNReal.toReal_pow,
      ENNReal.toReal_natCast, ENNReal.toReal_ofReal (by norm_num : (0 : ℝ) ≤ 1 / 6),
      ENNReal.toReal_ofReal (exp_pos _).le] at hr
    rw [count_laplace_identity] at hr
    change environmentLaw.real _ ≤ _ at hr
    apply hr.trans
    have hn : (0 : ℝ) ≤ (V.card : ℝ) * exp (5*t) * (1 / 2 : ℝ)^(n+1) := by positivity
    nlinarith

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/BoundedCost.lean



namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory Real Filter Topology

theorem unbounded_cheap_paths_null (x : Vertex) (m : ℕ) :
    environmentLaw {ω : Environment | ∀ R : ℕ, ∃ y, ∃ (p : lattice.Walk x y),
      p.IsPath ∧ R ≤ p.length ∧ pathCost ω p ≤ (m : ℝ)} = 0 := by
  let E := {ω : Environment | ∀ R : ℕ, ∃ y, ∃ (p : lattice.Walk x y),
      p.IsPath ∧ R ≤ p.length ∧ pathCost ω p ≤ (m : ℝ)}
  have hb (n : ℕ) : environmentLaw.real E ≤
      (8 / 3 : ℝ) * exp (5 * (m : ℝ)) * (1 / 2 : ℝ)^(n+1) := by
    have hsub : E ⊆ {ω : Environment | ∃ z ∈ ({x} : Finset Vertex), ∃ y,
        ∃ (p : lattice.Walk z y), p.IsPath ∧ n+1 ≤ p.length ∧ pathCost ω p ≤ (m : ℝ)} := by
      intro ω hω
      obtain ⟨y,p,hp,hl,hc⟩ := hω (n+1)
      exact ⟨x, by simp, y,p,hp,hl,hc⟩
    have hle := ENNReal.toReal_mono (measure_ne_top environmentLaw _) (measure_mono (μ := environmentLaw) hsub)
    have h := no_long_cheap_paths ({x} : Finset Vertex) (n+1) (by omega) m (by positivity)
    exact hle.trans (by simpa [measureReal_def] using h)
  have ht : Tendsto (fun n : ℕ =>
      (8 / 3 : ℝ) * exp (5 * (m : ℝ)) * (1 / 2 : ℝ)^(n+1)) atTop (𝓝 0) := by
    have hp := (tendsto_pow_atTop_nhds_zero_of_lt_one
      (by norm_num : (0 : ℝ) ≤ 1/2) (by norm_num : (1/2 : ℝ) < 1)).mul_const (1/2 : ℝ)
    simpa only [← pow_succ, zero_mul, mul_zero] using hp.const_mul ((8/3 : ℝ) * exp (5*(m:ℝ)))
  have hz : environmentLaw.real E = 0 :=
    le_antisymm (ge_of_tendsto ht (Eventually.of_forall hb)) ENNReal.toReal_nonneg
  apply (ENNReal.toReal_eq_toReal_iff' (measure_ne_top _ _) ENNReal.zero_ne_top).mp
  simpa [measureReal_def, E] using hz

theorem bounded_cost_path_lengths : ∀ᵐ ω ∂environmentLaw, ∀ x : Vertex, ∀ m : ℕ,
    ∃ R : ℕ, ∀ y, ∀ p : lattice.Walk x y,
      p.IsPath → pathCost ω p ≤ (m : ℝ) → p.length < R := by
  rw [ae_all_iff]
  intro x
  rw [ae_all_iff]
  intro m
  have ha : ∀ᵐ ω ∂environmentLaw, ¬ (∀ R : ℕ, ∃ y, ∃ (p : lattice.Walk x y),
      p.IsPath ∧ R ≤ p.length ∧ pathCost ω p ≤ (m : ℝ)) := by
    simpa only [ae_iff, not_not] using unbounded_cheap_paths_null x m
  filter_upwards [ha] with ω hω
  obtain ⟨R,hR⟩ := not_forall.mp hω
  refine ⟨R, ?_⟩
  intro y p hp hc
  by_contra hlen
  exact hR ⟨y,p,hp, Nat.le_of_not_gt hlen,hc⟩

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/Geodesic.lean




namespace OAI

namespace CompanionFPP
open MeasureTheory Finset

variable {V : Type*} {G : SimpleGraph V}

lemma pathCost_eq_darts_sum (w : Weights G) {x y : V} (p : G.Walk x y) :
    pathCost w p = (p.darts.map (fun d => edgeCost w d.adj)).sum := by
  induction p with
  | nil => rfl
  | cons h p ih => simp [ih, edgeCost]

theorem bypass_cost_le [DecidableEq V] (w : Weights G) (hw : ∀ e, 0 ≤ w e)
    {x y : V} (p : G.Walk x y) : pathCost w p.bypass ≤ pathCost w p := by
  rw [pathCost_eq_darts_sum, pathCost_eq_darts_sum]
  apply (p.darts_bypass_sublist_darts.map (fun d => edgeCost w d.adj)).sum_le_sum
  intro a ha
  obtain ⟨d,hd,rfl⟩ := List.mem_map.mp ha
  exact hw _

theorem exists_geodesic_of_bounded_cost (ω : Environment) (hw : ∀ e, 0 ≤ ω e)
    (x y : Vertex)
    (hbound : ∀ m : ℕ, ∃ R : ℕ, ∀ z, ∀ p : lattice.Walk x z,
      p.IsPath → pathCost ω p ≤ (m : ℝ) → p.length < R) :
    ∃ p : lattice.Walk x y, p.IsPath ∧ pathCost ω p = passageTime ω x y := by
  classical
  obtain ⟨q⟩ := lattice_walk x y
  obtain ⟨m,hm⟩ := exists_nat_gt (pathCost ω q)
  obtain ⟨R,hR⟩ := hbound m
  let S : Finset (Σ z : Vertex, lattice.Walk x z) :=
    (range R).biUnion fun n => startingWalks n x
  let C : Set ℝ := {c | ∃ p : lattice.Walk x y,
    p.IsPath ∧ pathCost ω p ≤ (m : ℝ) ∧ c = pathCost ω p}
  have hC : C.Finite := by
    apply (S.image (fun q => pathCost ω q.2)).finite_toSet.subset
    rintro c ⟨p,hp,hpm,rfl⟩
    apply mem_image.mpr
    refine ⟨⟨y,p⟩, ?_, rfl⟩
    exact mem_biUnion.mpr ⟨p.length, mem_range.mpr (hR y p hp hpm), trail_mem_starting p hp.isTrail⟩
  have hne : C.Nonempty :=
    ⟨pathCost ω q.bypass, q.bypass, q.bypass_isPath, (bypass_cost_le ω hw q).trans hm.le, rfl⟩
  obtain ⟨c,hc,hmin⟩ := Set.exists_min_image C id hC hne
  obtain ⟨p,hp,hpm,rfl⟩ := hc
  have hleast : ∀ r : lattice.Walk x y, pathCost ω p ≤ pathCost ω r := by
    intro r
    by_cases hr : pathCost ω r ≤ (m : ℝ)
    · have hc' : pathCost ω r.bypass ∈ C :=
        ⟨r.bypass, r.bypass_isPath, (bypass_cost_le ω hw r).trans hr, rfl⟩
      exact (hmin _ hc').trans (bypass_cost_le ω hw r)
    · exact hpm.trans (le_of_lt (lt_of_not_ge hr))
  refine ⟨p,hp,le_antisymm ?_ (passageTime_le_pathCost ω hw p)⟩
  apply le_csInf (s := Set.range (fun r : lattice.Walk x y => pathCost ω r)) ⟨_, ⟨p,rfl⟩⟩
  rintro _ ⟨r,rfl⟩
  exact hleast r

theorem geodesics_exist : ∀ᵐ ω ∂environmentLaw, ∀ x y : Vertex,
    ∃ p : lattice.Walk x y, p.IsPath ∧ pathCost ω p = passageTime ω x y := by
  filter_upwards [all_edge_weights_positive, bounded_cost_path_lengths] with ω hw hb
  intro x y
  exact exists_geodesic_of_bounded_cost ω (fun e => (hw e).le) x y (hb x)

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/CoordinatePath.lean


namespace OAI

namespace CompanionFPP

private theorem horizontal_length (a b : ℤ) (n : ℕ) :
    ∃ p : lattice.Walk (a, b) (a + (n : ℤ), b), p.length = n := by
  induction n with
  | zero => simp
  | succ n ih =>
    obtain ⟨p,hp⟩ := ih
    have h : lattice.Adj (a + (n : ℤ), b) (a + ((n+1 : ℕ) : ℤ), b) := by
      change |a + (n : ℤ) - (a + ((n+1 : ℕ) : ℤ))| + |b - b| = 1
      simp
    exact ⟨p.concat h, by simp [hp]⟩

private theorem vertical_length (a b : ℤ) (n : ℕ) :
    ∃ p : lattice.Walk (a, b) (a, b + (n : ℤ)), p.length = n := by
  induction n with
  | zero => simp
  | succ n ih =>
    obtain ⟨p,hp⟩ := ih
    have h : lattice.Adj (a, b + (n : ℤ)) (a, b + ((n+1 : ℕ) : ℤ)) := by
      change |a - a| + |b + (n : ℤ) - (b + ((n+1 : ℕ) : ℤ))| = 1
      simp
    exact ⟨p.concat h, by simp [hp]⟩

theorem horizontal_coordinate_length (a c b : ℤ) :
    ∃ p : lattice.Walk (a,b) (c,b), p.length = (c-a).natAbs := by
  by_cases h : a ≤ c
  · have he : a + ((c-a).toNat : ℤ) = c := by omega
    have hn : (c-a).toNat = (c-a).natAbs := by omega
    have hh := horizontal_length a b (c-a).toNat
    rw [he] at hh
    simpa only [hn] using hh
  · have he : c + ((a-c).toNat : ℤ) = a := by omega
    obtain ⟨p,hp⟩ := horizontal_length c b (a-c).toNat
    have hn : (a-c).toNat = (c-a).natAbs := by omega
    have hq : ∃ p : lattice.Walk (c,b) (a,b), p.length = (c-a).natAbs := by
      have hh : ∃ p : lattice.Walk (c,b) (c + ((a-c).toNat : ℤ),b),
          p.length = (a-c).toNat := ⟨p,hp⟩
      rw [he] at hh
      simpa only [hn] using hh
    obtain ⟨q,hq⟩ := hq
    exact ⟨q.reverse, by simpa using hq⟩

theorem vertical_coordinate_length (a b c : ℤ) :
    ∃ p : lattice.Walk (a,b) (a,c), p.length = (c-b).natAbs := by
  by_cases h : b ≤ c
  · have he : b + ((c-b).toNat : ℤ) = c := by omega
    have hn : (c-b).toNat = (c-b).natAbs := by omega
    have hh := vertical_length a b (c-b).toNat
    rw [he] at hh
    simpa only [hn] using hh
  · have he : c + ((b-c).toNat : ℤ) = b := by omega
    have hn : (b-c).toNat = (c-b).natAbs := by omega
    have hq : ∃ p : lattice.Walk (a,c) (a,b), p.length = (c-b).natAbs := by
      have hh := vertical_length a c (b-c).toNat
      rw [he] at hh
      simpa only [hn] using hh
    obtain ⟨q,hq⟩ := hq
    exact ⟨q.reverse, by simpa using hq⟩

def latticeDistance (x y : Vertex) : ℕ := (y.1-x.1).natAbs + (y.2-x.2).natAbs

theorem coordinate_path (x y : Vertex) :
    ∃ p : lattice.Walk x y, p.IsPath ∧ p.length ≤ latticeDistance x y := by
  classical
  obtain ⟨p,hp⟩ := horizontal_coordinate_length x.1 y.1 x.2
  obtain ⟨q,hq⟩ := vertical_coordinate_length y.1 x.2 y.2
  refine ⟨(p.append q).bypass, (p.append q).bypass_isPath, ?_⟩
  exact (p.append q).length_bypass_le_length.trans (by simp [hp, hq, latticeDistance])

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/GeodesicSimple.lean


namespace OAI

namespace CompanionFPP

private lemma sublist_length_of_cost {α : Type*} (f : α → ℝ)
    {l₁ l₂ : List α} (h : l₁.Sublist l₂) (hpos : ∀ a ∈ l₂, 0 < f a)
    (hcost : (l₂.map f).sum ≤ (l₁.map f).sum) : l₂.length ≤ l₁.length := by
  induction h with
  | slnil => simp
  | @cons l₁ l₂ a h ih =>
    have hnonneg : ∀ b ∈ l₂, 0 ≤ f b := fun b hb => (hpos b (by simp [hb])).le
    have hle := (h.map f).sum_le_sum (by
      intro b hb
      obtain ⟨c,hc,rfl⟩ := List.mem_map.mp hb
      exact hnonneg c hc)
    have ha := hpos a (by simp)
    simp only [List.map_cons, List.sum_cons] at hcost
    linarith
  | @cons_cons l₁ l₂ a h ih =>
    have ht : ∀ b ∈ l₂, 0 < f b := fun b hb => hpos b (by simp [hb])
    have hs : (l₂.map f).sum ≤ (l₁.map f).sum := by
      simpa only [List.map_cons, List.sum_cons, add_le_add_iff_left] using hcost
    simpa using ih ht hs

theorem minimizing_walk_isPath (ω : Environment) (hω : ∀ e, 0 < ω e)
    {x y : Vertex} (p : lattice.Walk x y)
    (hp : pathCost ω p = passageTime ω x y) : p.IsPath := by
  classical
  have hcost : pathCost ω p ≤ pathCost ω p.bypass := by
    rw [hp]
    exact passageTime_le_pathCost ω (fun e => (hω e).le) p.bypass
  rw [pathCost_eq_darts_sum, pathCost_eq_darts_sum] at hcost
  have hl := sublist_length_of_cost (fun d : lattice.Dart => edgeCost ω d.adj)
    p.darts_bypass_sublist_darts (by intro d _; exact hω _) hcost
  have he := p.bypass_eq_self_of_length_le_length_bypass (by simpa using hl)
  rw [← he]
  exact p.bypass_isPath

theorem all_minimizing_walks_simple : ∀ᵐ ω ∂environmentLaw, ∀ x y : Vertex,
    ∀ p : lattice.Walk x y, pathCost ω p = passageTime ω x y → p.IsPath := by
  filter_upwards [all_edge_weights_positive] with ω hω
  exact fun _ _ p hp => minimizing_walk_isPath ω hω p hp

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/GeodesicTail.lean




namespace OAI

namespace CompanionFPP
open MeasureTheory Real

theorem geodesic_tail_split (x y : Vertex) (R : ℕ) (hR : 1 ≤ R)
    (t : ℝ) (ht : 0 ≤ t) :
    environmentLaw.real {ω : Environment | ∃ p : lattice.Walk x y,
      p.IsPath ∧ pathCost ω p = passageTime ω x y ∧ R ≤ p.length} ≤
    (2 : ℝ)^(latticeDistance x y) * exp (-t/2) +
      (8/3 : ℝ) * exp (5*t) * (1/2 : ℝ)^R := by
  classical
  obtain ⟨q,hq,hlen⟩ := coordinate_path x y
  let A := {ω : Environment | t ≤ pathCost ω q}
  let B := {ω : Environment | ∃ a ∈ ({x} : Finset Vertex), ∃ b,
    ∃ p : lattice.Walk a b, p.IsPath ∧ R ≤ p.length ∧ pathCost ω p ≤ t}
  have hsub : environmentLaw {ω : Environment | ∃ p : lattice.Walk x y,
      p.IsPath ∧ pathCost ω p = passageTime ω x y ∧ R ≤ p.length} ≤
      environmentLaw (A ∪ B) := by
    apply measure_mono_ae
    filter_upwards [all_edge_weights_positive] with ω hω
    rintro ⟨p,hp,hcost,hl⟩
    by_cases ha : t ≤ pathCost ω q
    · exact Or.inl ha
    · right
      refine ⟨x, Finset.mem_singleton_self x, y, p, hp, hl, ?_⟩
      rw [hcost]
      exact (passageTime_le_pathCost ω (fun e => (hω e).le) q).trans
        (le_of_lt (lt_of_not_ge ha))
  have hsub' := ENNReal.toReal_mono (measure_ne_top _ _) hsub
  change environmentLaw.real _ ≤ environmentLaw.real (A ∪ B) at hsub'
  have ha : environmentLaw.real A ≤ (2 : ℝ)^latticeDistance x y * exp (-t/2) := by
    apply (costly_trail_probability q hq.isTrail t).trans
    gcongr
    norm_num
  have hb : environmentLaw.real B ≤ (8/3 : ℝ) * exp (5*t) * (1/2 : ℝ)^R := by
    simpa only [Finset.card_singleton, Nat.cast_one, mul_one] using
      no_long_cheap_paths {x} R hR t ht
  exact hsub'.trans ((measureReal_union_le A B).trans (add_le_add ha hb))

private lemma tail_numerics (l R : ℕ) (hl : 40*l ≤ R) :
    (2 : ℝ)^l * exp (-((log 2)*R/10)/2) +
      (8/3 : ℝ) * exp (5*((log 2)*R/10)) * (1/2 : ℝ)^R ≤
      (11/3 : ℝ) * exp (-(log 2 / 40) * R) := by
  have hlog : 0 < log (2 : ℝ) := log_pos (by norm_num)
  have hl' : 40*(l : ℝ) ≤ R := by exact_mod_cast hl
  have hR : 0 ≤ (R : ℝ) := Nat.cast_nonneg _
  have hp (n : ℕ) : (2 : ℝ)^n = exp ((n : ℝ)*log 2) := by
    rw [exp_nat_mul, exp_log (by norm_num : (0 : ℝ) < 2)]
  have hm (n : ℕ) : (1/2 : ℝ)^n = exp (-((n : ℝ)*log 2)) := by
    rw [exp_neg, ← hp]
    simp [one_div]
  rw [hp, hm]
  have h₁ : exp ((l : ℝ)*log 2) * exp (-((log 2)*R/10)/2) ≤
      exp (-(log 2/40)*R) := by
    rw [← exp_add, exp_le_exp]
    nlinarith
  have h₂ : exp (5*((log 2)*R/10)) * exp (-((R : ℝ)*log 2)) ≤
      exp (-(log 2/40)*R) := by
    rw [← exp_add, exp_le_exp]
    nlinarith
  nlinarith

theorem simple_geodesic_length_tail (x y : Vertex) (R : ℕ) (hR : 1 ≤ R)
    (hscale : 40*latticeDistance x y ≤ R) :
    environmentLaw.real {ω : Environment | ∃ p : lattice.Walk x y,
      p.IsPath ∧ pathCost ω p = passageTime ω x y ∧ R ≤ p.length} ≤
      (11/3 : ℝ) * exp (-(log 2 / 40) * R) := by
  exact (geodesic_tail_split x y R hR ((log 2)*R/10) (by positivity)).trans
    (tail_numerics (latticeDistance x y) R hscale)

theorem geodesic_length_tail (x y : Vertex) (R : ℕ) (hR : 1 ≤ R)
    (hscale : 40*latticeDistance x y ≤ R) :
    environmentLaw.real {ω : Environment | ∃ p : lattice.Walk x y,
      pathCost ω p = passageTime ω x y ∧ R ≤ p.length} ≤
      (11/3 : ℝ) * exp (-(log 2 / 40) * R) := by
  have hsub : environmentLaw {ω : Environment | ∃ p : lattice.Walk x y,
      pathCost ω p = passageTime ω x y ∧ R ≤ p.length} ≤
      environmentLaw {ω : Environment | ∃ p : lattice.Walk x y,
        p.IsPath ∧ pathCost ω p = passageTime ω x y ∧ R ≤ p.length} := by
    apply measure_mono_ae
    filter_upwards [all_minimizing_walks_simple] with ω hω
    rintro ⟨p,hp,hl⟩
    exact ⟨p,hω x y p hp,hp,hl⟩
  exact (ENNReal.toReal_mono (measure_ne_top _ _) hsub).trans
    (simple_geodesic_length_tail x y R hR hscale)

theorem geodesic_length_tail_source : ∃ c C : ℝ, 0 < c ∧ 0 < C ∧
    ∀ z : Vertex, z ≠ (0,0) → ∀ R : ℕ,
      40 * (z.1.natAbs + z.2.natAbs) ≤ R →
      environmentLaw.real {ω : Environment | ∃ p : lattice.Walk (0,0) z,
        pathCost ω p = passageTime ω (0,0) z ∧ R ≤ p.length} ≤
        C * exp (-c * R) := by
  refine ⟨log 2 / 40, 11/3, by positivity, by norm_num, ?_⟩
  intro z hz R hR
  have hl : 0 < z.1.natAbs + z.2.natAbs := by
    by_contra h
    have he : z.1 = 0 ∧ z.2 = 0 := by
      have hn : z.1.natAbs = 0 ∧ z.2.natAbs = 0 := by omega
      simpa only [Int.natAbs_eq_zero] using hn
    exact hz (Prod.ext he.1 he.2)
  exact geodesic_length_tail (0,0) z R (by omega) (by
    simpa only [latticeDistance, sub_zero] using hR)

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/PassageRegularity.lean



namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory Real
open scoped ENNReal

@[fun_prop] theorem measurable_pathCost {x y : Vertex} (p : lattice.Walk x y) :
    Measurable (fun ω : Environment => pathCost ω p) := by
  induction p with
  | nil => exact measurable_const
  | cons h p ih => exact (measurable_pi_apply _).add ih

instance countable_lattice_walk (x y : Vertex) : Countable (lattice.Walk x y) :=
  Function.Injective.countable (f := fun p : lattice.Walk x y => p.support)
    (fun _ _ h => SimpleGraph.Walk.ext_support h)

@[fun_prop] theorem measurable_passageTime (x y : Vertex) :
    Measurable (fun ω : Environment => passageTime ω x y) := by
  exact Measurable.iInf (fun p : lattice.Walk x y => measurable_pathCost p)

theorem trail_positive_moment {x y : Vertex} (p : lattice.Walk x y) (hp : p.IsTrail) :
    (∫⁻ ω : Environment, ENNReal.ofReal (exp (pathCost ω p / 2)) ∂environmentLaw) =
      2 ^ p.length := by
  classical
  have hn := pathEdges_nodup hp
  have hc : (pathEdges p).toFinset.card = p.length := by
    rw [List.toFinset_card_of_nodup hn, pathEdges_length]
  have he : ∀ ω : Environment, (∑ e ∈ (pathEdges p).toFinset, ω e) = pathCost ω p := by
    intro ω
    rw [pathCost_eq_edgeList_sum]
    exact List.sum_toFinset _ hn
  have h := edge_set_positive_moment (pathEdges p).toFinset
  simp_rw [← positive_exp_sum, he, hc] at h
  exact h

theorem passageTime_positive_moment (x y : Vertex) :
    (∫⁻ ω : Environment, ENNReal.ofReal (exp (passageTime ω x y / 2)) ∂environmentLaw) ≤
      2 ^ latticeDistance x y := by
  obtain ⟨p,hp,hl⟩ := coordinate_path x y
  calc
    _ ≤ ∫⁻ ω : Environment, ENNReal.ofReal (exp (pathCost ω p / 2)) ∂environmentLaw := by
      apply lintegral_mono_ae
      filter_upwards [all_edge_weights_positive] with ω hω
      apply ENNReal.ofReal_le_ofReal
      apply exp_le_exp.mpr
      exact div_le_div_of_nonneg_right (passageTime_le_pathCost ω (fun e => (hω e).le) p)
        (by norm_num)
    _ = 2 ^ p.length := trail_positive_moment p hp.isTrail
    _ ≤ _ := by gcongr; norm_num

theorem integrable_exp_passageTime (x y : Vertex) :
    Integrable (fun ω : Environment => exp (passageTime ω x y / 2)) environmentLaw := by
  apply (lintegral_ofReal_ne_top_iff_integrable (by fun_prop)
    (by filter_upwards [] with ω; positivity)).mp
  exact ne_of_lt ((passageTime_positive_moment x y).trans_lt (by finiteness))

theorem integrable_passageTime (x y : Vertex) :
    Integrable (fun ω : Environment => passageTime ω x y) environmentLaw := by
  apply ((integrable_exp_passageTime x y).const_mul 2).mono'
    (measurable_passageTime x y).aestronglyMeasurable
  filter_upwards [all_edge_weights_positive] with ω hω
  have hn := passageTime_nonneg ω (fun e => (hω e).le) (lattice_walk x y)
  rw [Real.norm_eq_abs, abs_of_nonneg hn]
  have he := add_one_le_exp (passageTime ω x y / 2)
  linarith

theorem passageTime_upper_tail (x y : Vertex) (t : ℝ) :
    environmentLaw.real {ω : Environment | t ≤ passageTime ω x y} ≤
      (2 : ℝ)^latticeDistance x y * exp (-t/2) := by
  obtain ⟨p,hp,hl⟩ := coordinate_path x y
  have hsub : environmentLaw {ω : Environment | t ≤ passageTime ω x y} ≤
      environmentLaw {ω : Environment | t ≤ pathCost ω p} := by
    apply measure_mono_ae
    filter_upwards [all_edge_weights_positive] with ω hω
    intro ht
    exact ht.trans (passageTime_le_pathCost ω (fun e => (hω e).le) p)
  apply (ENNReal.toReal_mono (measure_ne_top _ _) hsub).trans
  apply (costly_trail_probability p hp.isTrail t).trans
  gcongr
  norm_num

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/Stationarity.lean


namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory

def latticeTranslation (a : Vertex) : lattice ≃g lattice where
  toEquiv := Equiv.addLeft a
  map_rel_iff' := by
    intro x y
    change |(a.1+x.1)-(a.1+y.1)| + |(a.2+x.2)-(a.2+y.2)| = 1 ↔
      |x.1-y.1| + |x.2-y.2| = 1
    simp only [add_sub_add_left_eq_sub]

@[simp] lemma latticeTranslation_apply (a x : Vertex) : latticeTranslation a x = a+x := rfl

def environmentTranslation (a : Vertex) (ω : Environment) : Environment :=
  fun e => ω ((latticeTranslation a).mapEdgeSet e)

@[fun_prop] theorem measurable_environmentTranslation (a : Vertex) :
    Measurable (environmentTranslation a) := by
  unfold environmentTranslation
  fun_prop

theorem environmentTranslation_preserving (a : Vertex) :
    MeasurePreserving (environmentTranslation a) environmentLaw environmentLaw := by
  refine ⟨measurable_environmentTranslation a, ?_⟩
  have h := Measure.infinitePi_map_piCongrLeft (fun _ : Edge => expMeasure 1)
    (latticeTranslation a).mapEdgeSet.symm
  have he : (MeasurableEquiv.piCongrLeft (fun _ : Edge => ℝ)
      (latticeTranslation a).mapEdgeSet.symm : Environment → Environment) =
      environmentTranslation a := by
    funext ω e
    simp [MeasurableEquiv.coe_piCongrLeft, Equiv.piCongrLeft_apply, environmentTranslation]
  rw [he] at h
  exact h

lemma pathCost_map_translation (a : Vertex) (ω : Environment) {x y : Vertex}
    (p : lattice.Walk x y) :
    pathCost ω (p.map (latticeTranslation a).toHom) =
      pathCost (environmentTranslation a ω) p := by
  induction p with
  | nil => rfl
  | cons h p ih =>
    simp only [SimpleGraph.Walk.map_cons, pathCost_cons, ih]
    rfl

lemma walk_map_iso_surjective {V W : Type*} {G : SimpleGraph V} {H : SimpleGraph W}
    (f : G ≃g H) (x y : V) :
    Function.Surjective (fun p : G.Walk x y => p.map f.toHom) := by
  intro q
  let p := (q.map f.symm.toHom).copy (f.symm_apply_apply x) (f.symm_apply_apply y)
  refine ⟨p, ?_⟩
  apply SimpleGraph.Walk.ext_support
  simp only [p, SimpleGraph.Walk.support_map, SimpleGraph.Walk.support_copy, List.map_map]
  have he : (⇑f.toHom ∘ ⇑f.symm.toHom) = id := by
    funext v
    exact f.apply_symm_apply v
  simp only [he, List.map_id_fun, id_eq]

theorem passageTime_translation (a : Vertex) (ω : Environment) (x y : Vertex) :
    passageTime ω (a+x) (a+y) = passageTime (environmentTranslation a ω) x y := by
  unfold passageTime
  congr 1
  ext c
  constructor
  · rintro ⟨q,rfl⟩
    obtain ⟨p,rfl⟩ := walk_map_iso_surjective (latticeTranslation a) x y q
    exact ⟨p,(pathCost_map_translation a ω p).symm⟩
  · rintro ⟨p,rfl⟩
    exact ⟨p.map (latticeTranslation a).toHom, pathCost_map_translation a ω p⟩

theorem mean_passageTime_translation (a x y : Vertex) :
    (∫ ω : Environment, passageTime ω (a+x) (a+y) ∂environmentLaw) =
      ∫ ω : Environment, passageTime ω x y ∂environmentLaw := by
  simp_rw [passageTime_translation]
  have hm := integral_map (μ := environmentLaw) (measurable_environmentTranslation a).aemeasurable
    (measurable_passageTime x y).aestronglyMeasurable
  rw [(environmentTranslation_preserving a).map_eq] at hm
  exact hm.symm

theorem mean_passageTime_subadditive (x y : Vertex) :
    (∫ ω : Environment, passageTime ω 0 (x+y) ∂environmentLaw) ≤
      (∫ ω : Environment, passageTime ω 0 x ∂environmentLaw) +
      (∫ ω : Environment, passageTime ω 0 y ∂environmentLaw) := by
  have hb := integral_mono_ae (integrable_passageTime 0 (x+y))
    ((integrable_passageTime 0 x).add (integrable_passageTime x (x+y)))
    (by
      filter_upwards [passageTime_properties] with ω hω
      exact hω.2.2.2 0 x (x+y))
  simp only [Pi.add_apply] at hb
  rw [integral_add (integrable_passageTime 0 x) (integrable_passageTime x (x+y))] at hb
  have ht := mean_passageTime_translation x 0 y
  simp only [add_zero] at ht
  rw [ht] at hb
  exact hb

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/MeanTimeConstant.lean



namespace OAI

namespace CompanionFPP
open MeasureTheory Filter Topology

noncomputable def meanPassageSequence (x : Vertex) (n : ℕ) : ℝ :=
  ∫ ω : Environment, passageTime ω 0 (scaleVertex n x) ∂environmentLaw

lemma scaleVertex_add (m n : ℕ) (x : Vertex) :
    scaleVertex (m+n) x = scaleVertex m x + scaleVertex n x := by
  ext <;> simp [scaleVertex, add_mul]

lemma meanPassageSequence_nonneg (x : Vertex) (n : ℕ) :
    0 ≤ meanPassageSequence x n := by
  apply integral_nonneg_of_ae
  filter_upwards [passageTime_properties] with ω hω
  exact hω.1 _ _

theorem meanPassageSequence_subadditive (x : Vertex) :
    Subadditive (meanPassageSequence x) := by
  intro m n
  unfold meanPassageSequence
  rw [scaleVertex_add]
  exact mean_passageTime_subadditive (scaleVertex m x) (scaleVertex n x)

lemma meanPassageSequence_bddBelow (x : Vertex) :
    BddBelow (Set.range (fun n : ℕ => meanPassageSequence x n / n)) := by
  refine ⟨0, ?_⟩
  rintro r ⟨n,rfl⟩
  exact div_nonneg (meanPassageSequence_nonneg x n) (Nat.cast_nonneg _)

noncomputable def directionalMeanConstant (x : Vertex) : ℝ :=
  (meanPassageSequence_subadditive x).lim

theorem meanPassageSequence_tendsto (x : Vertex) :
    Tendsto (fun n : ℕ => meanPassageSequence x n / n) atTop (𝓝 (directionalMeanConstant x)) :=
  (meanPassageSequence_subadditive x).tendsto_lim (meanPassageSequence_bddBelow x)

theorem directionalMeanConstant_nonneg (x : Vertex) : 0 ≤ directionalMeanConstant x :=
  ge_of_tendsto (meanPassageSequence_tendsto x) (Filter.Eventually.of_forall
    (fun n => div_nonneg (meanPassageSequence_nonneg x n) (Nat.cast_nonneg _)))

theorem directionalMeanConstant_le_mean (x : Vertex) :
    directionalMeanConstant x ≤ ∫ ω : Environment, passageTime ω 0 x ∂environmentLaw := by
  have h := (meanPassageSequence_subadditive x).lim_le_div
    (meanPassageSequence_bddBelow x) (n := 1) (by norm_num)
  simpa [meanPassageSequence, directionalMeanConstant, scaleVertex] using h

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/LocalPassage.lean


namespace OAI

namespace CompanionFPP
open MeasureTheory Finset Real

noncomputable def localCandidates (x : Vertex) (R : ℕ) :
    Finset (Σ y : Vertex, lattice.Walk x y) := by
  classical
  exact ((range R).biUnion fun n => startingWalks n x).filter
    fun q => q.2.IsPath ∧ q.2.length < R

lemma mem_localCandidates {x y : Vertex} {R : ℕ} (p : lattice.Walk x y)
    (hp : p.IsPath) (hl : p.length < R) :
    (⟨y,p⟩ : Σ y : Vertex, lattice.Walk x y) ∈ localCandidates x R := by
  classical
  apply mem_filter.mpr
  exact ⟨mem_biUnion.mpr ⟨p.length, mem_range.mpr hl, trail_mem_starting p hp.isTrail⟩,
    hp, hl⟩

noncomputable def localEdges (x : Vertex) (R : ℕ) : Finset Edge := by
  classical
  exact (localCandidates x R).biUnion fun q => (pathEdges q.2).toFinset

lemma pathCost_eq_of_agree (ω ω' : Environment) {x y : Vertex} (p : lattice.Walk x y)
    (h : ∀ e ∈ pathEdges p, ω e = ω' e) : pathCost ω p = pathCost ω' p := by
  rw [pathCost_eq_edgeList_sum, pathCost_eq_edgeList_sum]
  congr 1
  exact List.map_congr_left h

lemma local_pathCost_eq (ω ω' : Environment) {x y : Vertex} {R : ℕ}
    (h : ∀ e ∈ localEdges x R, ω e = ω' e)
    (p : lattice.Walk x y) (hp : p.IsPath) (hl : p.length < R) :
    pathCost ω p = pathCost ω' p := by
  classical
  apply pathCost_eq_of_agree
  intro e he
  apply h e
  exact mem_biUnion.mpr ⟨⟨y,p⟩, mem_localCandidates p hp hl, List.mem_toFinset.mpr he⟩

noncomputable def localPassageTime (ω : Environment) (x y : Vertex) (R : ℕ) : ℝ :=
  sInf {c : ℝ | ∃ p : lattice.Walk x y, p.IsPath ∧ p.length < R ∧ c = pathCost ω p}

lemma local_costs_finite (ω : Environment) (x y : Vertex) (R : ℕ) :
    {c : ℝ | ∃ p : lattice.Walk x y, p.IsPath ∧ p.length < R ∧ c = pathCost ω p}.Finite := by
  classical
  apply ((localCandidates x R).image (fun q => pathCost ω q.2)).finite_toSet.subset
  rintro c ⟨p,hp,hl,rfl⟩
  exact mem_image.mpr ⟨⟨y,p⟩, mem_localCandidates p hp hl, rfl⟩

@[fun_prop] theorem measurable_localPassageTime (x y : Vertex) (R : ℕ) :
    Measurable (fun ω : Environment => localPassageTime ω x y R) := by
  have he : (fun ω : Environment => localPassageTime ω x y R) =
      (fun ω : Environment => ⨅ p : {p : lattice.Walk x y // p.IsPath ∧ p.length < R},
        pathCost ω p.1) := by
    funext ω
    unfold localPassageTime iInf
    congr 1
    ext c
    constructor
    · rintro ⟨p,hp,hl,rfl⟩
      exact ⟨⟨p,hp,hl⟩,rfl⟩
    · rintro ⟨⟨p,hp,hl⟩,rfl⟩
      exact ⟨p,hp,hl,rfl⟩
  rw [he]
  exact Measurable.iInf (fun p => measurable_pathCost p.1)

theorem localPassageTime_eq_of_agree (ω ω' : Environment) (x y : Vertex) (R : ℕ)
    (h : ∀ e ∈ localEdges x R, ω e = ω' e) :
    localPassageTime ω x y R = localPassageTime ω' x y R := by
  unfold localPassageTime
  congr 1
  ext c
  constructor <;> rintro ⟨p,hp,hl,rfl⟩
  · exact ⟨p,hp,hl,local_pathCost_eq ω ω' h p hp hl⟩
  · exact ⟨p,hp,hl,(local_pathCost_eq ω ω' h p hp hl).symm⟩

theorem local_geodesic_exists (ω : Environment) (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) :
    ∃ p : lattice.Walk x y, p.IsPath ∧ p.length < R ∧
      pathCost ω p = localPassageTime ω x y R := by
  let C := {c : ℝ | ∃ p : lattice.Walk x y, p.IsPath ∧ p.length < R ∧ c = pathCost ω p}
  have hC : C.Finite := local_costs_finite ω x y R
  obtain ⟨q,hq,hl⟩ := coordinate_path x y
  have hne : C.Nonempty := ⟨pathCost ω q,q,hq,hl.trans_lt hR,rfl⟩
  obtain ⟨c,hc,hm⟩ := Set.exists_min_image C id hC hne
  obtain ⟨p,hp,hl,rfl⟩ := hc
  refine ⟨p,hp,hl,le_antisymm ?_ ?_⟩
  · exact le_csInf hne (fun c hc => hm c hc)
  · exact csInf_le hC.bddBelow ⟨p,hp,hl,rfl⟩

theorem localPassageTime_eq_of_short_geodesic (ω : Environment) (hω : ∀ e, 0 ≤ ω e)
    {x y : Vertex} {R : ℕ} (p : lattice.Walk x y) (hp : p.IsPath)
    (hl : p.length < R) (hc : pathCost ω p = passageTime ω x y) :
    localPassageTime ω x y R = passageTime ω x y := by
  apply le_antisymm
  · rw [← hc]
    exact csInf_le (local_costs_finite ω x y R).bddBelow ⟨p,hp,hl,rfl⟩
  · apply le_csInf (s := {c : ℝ | ∃ q : lattice.Walk x y,
        q.IsPath ∧ q.length < R ∧ c = pathCost ω q}) ⟨pathCost ω p,p,hp,hl,rfl⟩
    rintro c ⟨q,_,_,rfl⟩
    exact passageTime_le_pathCost ω hω q

theorem localPassageTime_failure_probability (x y : Vertex) (R : ℕ) (hR : 1 ≤ R)
    (hscale : 40*latticeDistance x y ≤ R) :
    environmentLaw.real {ω : Environment | localPassageTime ω x y R ≠ passageTime ω x y} ≤
      (11/3 : ℝ) * exp (-(log 2/40)*R) := by
  have hsub : environmentLaw {ω : Environment | localPassageTime ω x y R ≠ passageTime ω x y} ≤
      environmentLaw {ω : Environment | ∃ p : lattice.Walk x y,
        pathCost ω p = passageTime ω x y ∧ R ≤ p.length} := by
    apply measure_mono_ae
    filter_upwards [all_edge_weights_positive, geodesics_exist] with ω hω hg
    intro hne
    obtain ⟨p,hp,hc⟩ := hg x y
    refine ⟨p,hc, ?_⟩
    by_contra hl
    exact hne (localPassageTime_eq_of_short_geodesic ω (fun e => (hω e).le)
      p hp (lt_of_not_ge hl) hc)
  exact (ENNReal.toReal_mono (measure_ne_top _ _) hsub).trans
    (geodesic_length_tail x y R hR hscale)

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/LocalizationMean.lean


namespace OAI

namespace CompanionFPP
open MeasureTheory Real

lemma integrable_trail_exp {x y : Vertex} (p : lattice.Walk x y) (hp : p.IsTrail) :
    Integrable (fun ω : Environment => exp (pathCost ω p / 2)) environmentLaw := by
  apply (lintegral_ofReal_ne_top_iff_integrable (by fun_prop)
    (by filter_upwards [] with ω; positivity)).mp
  rw [trail_positive_moment p hp]
  finiteness

lemma integral_trail_exp {x y : Vertex} (p : lattice.Walk x y) (hp : p.IsTrail) :
    (∫ ω : Environment, exp (pathCost ω p / 2) ∂environmentLaw) = (2 : ℝ)^p.length := by
  rw [integral_eq_lintegral_of_nonneg_ae (by filter_upwards [] with ω; positivity)
    (by fun_prop), trail_positive_moment p hp]
  simp

lemma integrable_trail_cost {x y : Vertex} (p : lattice.Walk x y) (hp : p.IsTrail) :
    Integrable (fun ω : Environment => pathCost ω p) environmentLaw := by
  apply ((integrable_trail_exp p hp).const_mul 2).mono' (by fun_prop)
  filter_upwards [all_edge_weights_positive] with ω hω
  rw [Real.norm_eq_abs, abs_of_nonneg (pathCost_nonneg ω (fun e => (hω e).le) p)]
  have he := add_one_le_exp (pathCost ω p / 2)
  linarith

lemma localPassageTime_le_pathCost (ω : Environment) {x y : Vertex} {R : ℕ}
    (p : lattice.Walk x y) (hp : p.IsPath) (hl : p.length < R) :
    localPassageTime ω x y R ≤ pathCost ω p :=
  csInf_le (local_costs_finite ω x y R).bddBelow ⟨p,hp,hl,rfl⟩

lemma passageTime_le_localPassageTime (ω : Environment) (hω : ∀ e, 0 ≤ ω e)
    (x y : Vertex) (R : ℕ) (hR : latticeDistance x y < R) :
    passageTime ω x y ≤ localPassageTime ω x y R := by
  obtain ⟨p,_,_,hp⟩ := local_geodesic_exists ω x y R hR
  rw [← hp]
  exact passageTime_le_pathCost ω hω p

theorem integrable_localPassageTime (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) :
    Integrable (fun ω : Environment => localPassageTime ω x y R) environmentLaw := by
  obtain ⟨p,hp,hl⟩ := coordinate_path x y
  apply (integrable_trail_cost p hp.isTrail).mono' (by fun_prop)
  filter_upwards [all_edge_weights_positive] with ω hω
  have ht := passageTime_nonneg ω (fun e => (hω e).le) (lattice_walk x y)
  have hn := passageTime_le_localPassageTime ω (fun e => (hω e).le) x y R hR
  rw [Real.norm_eq_abs, abs_of_nonneg (ht.trans hn)]
  exact localPassageTime_le_pathCost ω p hp (hl.trans_lt hR)

private lemma rare_cost_pointwise (S u : ℝ) (hu : 0 ≤ u) (P : Prop) [Decidable P] :
    (if P then S else 0) ≤ (if P then u else 0) + 4*exp (-u/4)*exp (S/2) := by
  by_cases hP : P
  · simp only [if_pos hP]
    by_cases hs : S ≤ u
    · have : 0 ≤ 4*exp (-u/4)*exp (S/2) := by positivity
      linarith
    · have he := add_one_le_exp (S/4)
      have he' : exp (S/4) ≤ exp (-u/4 + S/2) := by
        rw [exp_le_exp]
        linarith
      rw [mul_assoc, ← exp_add]
      linarith
  · simp only [if_neg hP, zero_add]
    positivity

theorem rare_cost_integral {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    [IsFiniteMeasure μ] (S : Ω → ℝ) (hS : Integrable S μ)
    (he : Integrable (fun ω => exp (S ω / 2)) μ) (F : Set Ω) (hF : MeasurableSet F)
    (u : ℝ) (hu : 0 ≤ u) :
    (∫ ω, F.indicator S ω ∂μ) ≤
      u * μ.real F + 4*exp (-u/4) * (∫ ω, exp (S ω/2) ∂μ) := by
  classical
  have hbound := integral_mono_ae (hS.indicator hF)
    (((integrable_const u).indicator hF).add (he.const_mul (4*exp (-u/4))))
    (Filter.Eventually.of_forall (fun ω => rare_cost_pointwise (S ω) u hu (ω ∈ F)))
  simp only [Pi.add_apply] at hbound
  rw [integral_add ((integrable_const u).indicator hF) (he.const_mul (4*exp (-u/4))),
    integral_const_mul, integral_indicator_const u hF] at hbound
  simpa [smul_eq_mul, mul_comm] using hbound

theorem localPassageTime_mean_error (x y : Vertex) (R : ℕ) (hR : 1 ≤ R)
    (hscale : 40*latticeDistance x y ≤ R) :
    (∫ ω : Environment, localPassageTime ω x y R - passageTime ω x y ∂environmentLaw) ≤
      (R : ℝ) * ((11/3 : ℝ)*exp (-(log 2/40)*R)) +
        4*exp (-(R : ℝ)/4)*(2 : ℝ)^latticeDistance x y := by
  classical
  have hd : latticeDistance x y < R := by omega
  obtain ⟨p,hp,hl⟩ := coordinate_path x y
  let F := {ω : Environment | localPassageTime ω x y R ≠ passageTime ω x y}
  have hF : MeasurableSet F := (measurableSet_eq_fun (measurable_localPassageTime x y R)
    (measurable_passageTime x y)).compl
  have hcost := integrable_trail_cost p hp.isTrail
  have hb : (∫ ω : Environment, localPassageTime ω x y R - passageTime ω x y ∂environmentLaw) ≤
      ∫ ω, F.indicator (fun ω => pathCost ω p) ω ∂environmentLaw := by
    apply integral_mono_ae ((integrable_localPassageTime x y R hd).sub (integrable_passageTime x y))
      (hcost.indicator hF)
    filter_upwards [all_edge_weights_positive] with ω hω
    simp only [Pi.sub_apply]
    by_cases hf : ω ∈ F
    · rw [Set.indicator_of_mem hf]
      have h₁ := localPassageTime_le_pathCost ω p hp (hl.trans_lt hd)
      have h₂ := passageTime_nonneg ω (fun e => (hω e).le) (lattice_walk x y)
      linarith
    · rw [Set.indicator_of_notMem hf]
      have heq : localPassageTime ω x y R = passageTime ω x y := not_not.mp hf
      rw [heq, sub_self]
  apply hb.trans
  have hm := rare_cost_integral environmentLaw (fun ω => pathCost ω p) hcost
    (integrable_trail_exp p hp.isTrail) F hF (R : ℝ) (by positivity)
  rw [integral_trail_exp p hp.isTrail] at hm
  apply hm.trans
  apply add_le_add
  · exact mul_le_mul_of_nonneg_left (localPassageTime_failure_probability x y R hR hscale)
      (Nat.cast_nonneg _)
  · gcongr
    norm_num

theorem localPassageTime_mean_error_exponential (x y : Vertex) (R : ℕ) (hR : 1 ≤ R)
    (hscale : 40*latticeDistance x y ≤ R) :
    (∫ ω : Environment, localPassageTime ω x y R - passageTime ω x y ∂environmentLaw) ≤
      ((11/3 : ℝ)*R + 4) * exp (-(log 2/40)*R) := by
  apply (localPassageTime_mean_error x y R hR hscale).trans
  have hn : 0 ≤ (R : ℝ) := Nat.cast_nonneg _
  have hl : 40*(latticeDistance x y : ℝ) ≤ R := by exact_mod_cast hscale
  have hlog : log (2 : ℝ) ≤ 1 := by
    have := log_le_sub_one_of_pos (by norm_num : (0 : ℝ) < 2)
    linarith
  have hpow : (2 : ℝ)^latticeDistance x y =
      exp ((latticeDistance x y : ℝ)*log 2) := by
    rw [exp_nat_mul, exp_log (by norm_num : (0 : ℝ) < 2)]
  have hb : exp (-(R : ℝ)/4) * (2 : ℝ)^latticeDistance x y ≤
      exp (-(log 2/40)*R) := by
    rw [hpow, ← exp_add, exp_le_exp]
    have hd : 0 ≤ (latticeDistance x y : ℝ) := Nat.cast_nonneg _
    nlinarith
  nlinarith

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/NaturalMoment.lean


namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory Real

lemma exponential_nat_moment_density (n : ℕ) (x : ℝ) :
    exponentialPDF 1 x * ENNReal.ofReal (x^n) =
      ENNReal.ofReal (n.factorial : ℝ) * gammaPDF (n+1) 1 x := by
  by_cases hx : 0 ≤ x
  · rw [exponentialPDF_of_nonneg hx, gammaPDF_of_nonneg hx,
      ← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by positivity)]
    congr 1
    simp only [one_mul, one_rpow, add_sub_cancel_right]
    rw [Real.rpow_natCast]
    rw [Real.Gamma_nat_eq_factorial]
    have hf : (n.factorial : ℝ) ≠ 0 := by positivity
    field_simp
  · rw [exponentialPDF_of_neg (lt_of_not_ge hx), gammaPDF_of_neg (lt_of_not_ge hx)]
    simp

theorem exponential_nat_lmoment (n : ℕ) :
    (∫⁻ x, ENNReal.ofReal (x^n) ∂expMeasure 1) = n.factorial := by
  change (∫⁻ x, ENNReal.ofReal (x^n) ∂volume.withDensity (exponentialPDF 1)) = _
  rw [lintegral_withDensity_eq_lintegral_mul volume (by unfold exponentialPDF; fun_prop)
    (by fun_prop)]
  simp only [Pi.mul_apply, exponential_nat_moment_density]
  rw [lintegral_const_mul _ (by unfold gammaPDF; fun_prop),
    lintegral_gammaPDF_eq_one (by positivity) (by norm_num), mul_one]
  simp

theorem integrable_exponential_pow (n : ℕ) :
    Integrable (fun x : ℝ => x^n) (expMeasure 1) := by
  apply (lintegral_ofReal_ne_top_iff_integrable (by fun_prop)
    (by filter_upwards [exponential_positive] with x hx; positivity)).mp
  rw [exponential_nat_lmoment]
  finiteness

theorem integral_exponential_pow (n : ℕ) :
    (∫ x : ℝ, x^n ∂expMeasure 1) = n.factorial := by
  rw [integral_eq_lintegral_of_nonneg_ae
    (by filter_upwards [exponential_positive] with x hx; positivity) (by fun_prop),
    exponential_nat_lmoment]
  simp

lemma integrable_edge_weight (e : Edge) :
    Integrable (fun ω : Environment => ω e) environmentLaw := by
  have h := (integrable_exponential_pow 1)
  simp only [pow_one] at h
  exact (measurePreserving_eval_infinitePi (fun _ : Edge => expMeasure 1) e).integrable_comp_of_integrable h

lemma integral_edge_weight (e : Edge) :
    (∫ ω : Environment, ω e ∂environmentLaw) = 1 := by
  have h := integral_map (μ := environmentLaw) (measurable_pi_apply e).aemeasurable
    (f := fun x : ℝ => x) (by fun_prop)
  rw [edge_marginal] at h
  have h1 : (∫ x : ℝ, x ∂expMeasure 1) = 1 := by
    simpa using integral_exponential_pow 1
  exact h.symm.trans h1

theorem integral_pathCost {x y : Vertex} (p : lattice.Walk x y) :
    Integrable (fun ω : Environment => pathCost ω p) environmentLaw ∧
      (∫ ω : Environment, pathCost ω p ∂environmentLaw) = p.length := by
  induction p with
  | nil => simp [pathCost_nil]
  | cons h p ih =>
    have he := integrable_edge_weight (⟨s(_, _), h⟩ : Edge)
    constructor
    · exact he.add ih.1
    · rw [show (fun ω : Environment => pathCost ω (.cons h p)) =
        (fun ω => ω (⟨s(_, _), h⟩ : Edge) + pathCost ω p) from rfl,
        integral_add he ih.1, integral_edge_weight, ih.2]
      simp only [SimpleGraph.Walk.length_cons, Nat.cast_add, Nat.cast_one]
      ring

theorem mean_passageTime_le_distance (x y : Vertex) :
    (∫ ω : Environment, passageTime ω x y ∂environmentLaw) ≤ latticeDistance x y := by
  obtain ⟨p,hp,hl⟩ := coordinate_path x y
  have h := integral_mono_ae (integrable_passageTime x y) (integral_pathCost p).1
    (by filter_upwards [all_edge_weights_positive] with ω hω
        exact passageTime_le_pathCost ω (fun e => (hω e).le) p)
  rw [(integral_pathCost p).2] at h
  exact h.trans (by exact_mod_cast hl)

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/MetricCalibration.lean



namespace OAI

namespace CompanionFPP
open MeasureTheory Real Finset Filter Topology

noncomputable def targetCocycle (z : Vertex) (ω : Environment) (x y : Vertex) : ℝ :=
  passageTime ω x z - passageTime ω y z

@[fun_prop] theorem measurable_targetCocycle (z x y : Vertex) :
    Measurable (fun ω : Environment => targetCocycle z ω x y) :=
  (measurable_passageTime x z).sub (measurable_passageTime y z)

theorem integrable_targetCocycle (z x y : Vertex) :
    Integrable (fun ω : Environment => targetCocycle z ω x y) environmentLaw :=
  (integrable_passageTime x z).sub (integrable_passageTime y z)

theorem targetCocycle_add (z : Vertex) (ω : Environment) (x y w : Vertex) :
    targetCocycle z ω x w = targetCocycle z ω x y + targetCocycle z ω y w := by
  unfold targetCocycle
  ring

theorem targetCocycle_dominated : ∀ᵐ ω ∂environmentLaw, ∀ z x y : Vertex,
    |targetCocycle z ω x y| ≤ passageTime ω x y := by
  filter_upwards [passageTime_properties] with ω hω
  intro z x y
  apply abs_le.mpr
  have h₁ := hω.2.2.2 x y z
  have h₂ := hω.2.2.2 y x z
  rw [hω.2.2.1 y x] at h₂
  unfold targetCocycle
  constructor <;> linarith

theorem targetCocycle_translation (a z x y : Vertex) (ω : Environment) :
    targetCocycle (a+z) ω (a+x) (a+y) =
      targetCocycle z (environmentTranslation a ω) x y := by
  simp only [targetCocycle, passageTime_translation]

noncomputable def averagedTargetCocycle (d : Vertex) (N : ℕ)
    (ω : Environment) (x y : Vertex) : ℝ :=
  (∑ k ∈ range N, targetCocycle (scaleVertex (k+1) d) ω x y) / N

theorem averagedTargetCocycle_add (d : Vertex) (N : ℕ) (ω : Environment) (x y z : Vertex) :
    averagedTargetCocycle d N ω x z =
      averagedTargetCocycle d N ω x y + averagedTargetCocycle d N ω y z := by
  simp only [averagedTargetCocycle, targetCocycle, sum_sub_distrib]
  ring

theorem integrable_averagedTargetCocycle (d x y : Vertex) (N : ℕ) :
    Integrable (fun ω : Environment => averagedTargetCocycle d N ω x y) environmentLaw := by
  exact (integrable_finsetSum _ (fun k _ => integrable_targetCocycle _ _ _)).div_const _

theorem averagedTargetCocycle_dominated (d : Vertex) (N : ℕ) (hN : 1 ≤ N) :
    ∀ᵐ ω ∂environmentLaw, ∀ x y : Vertex,
      |averagedTargetCocycle d N ω x y| ≤ passageTime ω x y := by
  filter_upwards [targetCocycle_dominated] with ω hω
  intro x y
  unfold averagedTargetCocycle
  rw [abs_div, show |(N : ℝ)| = (N : ℝ) from abs_of_nonneg (Nat.cast_nonneg N)]
  apply (div_le_div_of_nonneg_right (abs_sum_le_sum_abs _ _) (Nat.cast_nonneg N)).trans
  have hs : (∑ k ∈ range N, |targetCocycle (scaleVertex (k+1) d) ω x y|) ≤
      (N : ℝ)*passageTime ω x y := by
    simpa using sum_le_sum (s := range N) (fun k _ => hω (scaleVertex (k+1) d) x y)
  apply (div_le_div_of_nonneg_right hs (Nat.cast_nonneg N)).trans
  have hn : (N : ℝ) ≠ 0 := by exact_mod_cast (show N ≠ 0 by omega)
  exact le_of_eq (mul_div_cancel_left₀ _ hn)

lemma integral_targetCocycle_step (d : Vertex) (k : ℕ) :
    (∫ ω : Environment, targetCocycle (scaleVertex (k+1) d) ω 0 d ∂environmentLaw) =
      meanPassageSequence d (k+1) - meanPassageSequence d k := by
  rw [show (fun ω : Environment => targetCocycle (scaleVertex (k+1) d) ω 0 d) =
    (fun ω => passageTime ω 0 (scaleVertex (k+1) d) -
      passageTime ω d (scaleVertex (k+1) d)) from rfl,
    integral_sub (integrable_passageTime _ _) (integrable_passageTime _ _)]
  have ht := mean_passageTime_translation d 0 (scaleVertex k d)
  have he : scaleVertex (k+1) d = d + scaleVertex k d := by
    rw [scaleVertex_add]
    simp [scaleVertex, add_comm]
  simp only [add_zero] at ht
  rw [he, ht]
  simp only [meanPassageSequence, he]

theorem integral_averagedTargetCocycle (d : Vertex) (N : ℕ) :
    (∫ ω : Environment, averagedTargetCocycle d N ω 0 d ∂environmentLaw) =
      meanPassageSequence d N / N := by
  unfold averagedTargetCocycle
  rw [integral_div, integral_finsetSum _ (fun k _ => integrable_targetCocycle _ _ _)]
  simp_rw [integral_targetCocycle_step]
  rw [sum_range_sub]
  have hz : meanPassageSequence d 0 = 0 := by
    unfold meanPassageSequence
    apply integral_eq_zero_of_ae
    filter_upwards [passageTime_properties] with ω hω
    have hs : scaleVertex 0 d = (0 : Vertex) := by ext <;> simp [scaleVertex]
    rw [hs]
    exact hω.2.1 0
  rw [hz, sub_zero]

theorem mean_averagedTargetCocycle_tendsto (d : Vertex) :
    Tendsto (fun N : ℕ => ∫ ω : Environment, averagedTargetCocycle d N ω 0 d ∂environmentLaw)
      atTop (𝓝 (directionalMeanConstant d)) := by
  simp_rw [integral_averagedTargetCocycle]
  exact meanPassageSequence_tendsto d

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/CalibrationShift.lean


namespace OAI

namespace CompanionFPP
open MeasureTheory Real Finset Filter Topology

lemma scaleVertex_succ (k : ℕ) (d : Vertex) :
    scaleVertex (k+1) d = d + scaleVertex k d := by
  rw [scaleVertex_add]
  simp [scaleVertex, add_comm]

theorem averagedTargetCocycle_shift_identity (d x y : Vertex) (N : ℕ) (ω : Environment) :
    averagedTargetCocycle d N (environmentTranslation d ω) x y -
      averagedTargetCocycle d N ω (d+x) (d+y) =
        (targetCocycle (scaleVertex (N+1) d) ω (d+x) (d+y) -
          targetCocycle d ω (d+x) (d+y)) / N := by
  unfold averagedTargetCocycle
  rw [← sub_div, ← sum_sub_distrib]
  have he : ∀ k : ℕ,
      targetCocycle (scaleVertex (k+1) d) (environmentTranslation d ω) x y =
        targetCocycle (scaleVertex (k+1+1) d) ω (d+x) (d+y) := by
    intro k
    rw [scaleVertex_succ (k+1), targetCocycle_translation]
  simp_rw [he]
  rw [sum_range_sub (fun k : ℕ => targetCocycle (scaleVertex (k+1) d) ω (d+x) (d+y)) N]
  simp [scaleVertex]

theorem averagedTargetCocycle_shift_bound (d x y : Vertex) (N : ℕ) :
    ∀ᵐ ω ∂environmentLaw,
      |averagedTargetCocycle d N (environmentTranslation d ω) x y -
        averagedTargetCocycle d N ω (d+x) (d+y)| ≤
          2 * passageTime ω (d+x) (d+y) / N := by
  filter_upwards [targetCocycle_dominated] with ω hω
  rw [averagedTargetCocycle_shift_identity, abs_div,
    show |(N : ℝ)| = (N : ℝ) from abs_of_nonneg (Nat.cast_nonneg N)]
  apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg N)
  have h := abs_sub_le (targetCocycle (scaleVertex (N+1) d) ω (d+x) (d+y)) 0
    (targetCocycle d ω (d+x) (d+y))
  simp only [sub_zero, zero_sub, abs_neg] at h
  have h₁ := hω (scaleVertex (N+1) d) (d+x) (d+y)
  have h₂ := hω d (d+x) (d+y)
  linarith

theorem averagedTargetCocycle_shift_integral (d x y : Vertex) (N : ℕ) :
    (∫ ω : Environment,
      |averagedTargetCocycle d N (environmentTranslation d ω) x y -
        averagedTargetCocycle d N ω (d+x) (d+y)| ∂environmentLaw) ≤
      2 * (latticeDistance x y : ℝ) / N := by
  have hi := ((environmentTranslation_preserving d).integrable_comp_of_integrable
    (integrable_averagedTargetCocycle d x y N)).sub
    (integrable_averagedTargetCocycle d (d+x) (d+y) N)
  apply (integral_mono_ae hi.abs
    (((integrable_passageTime (d+x) (d+y)).const_mul 2).div_const N)
    (averagedTargetCocycle_shift_bound d x y N)).trans
  rw [integral_div, integral_const_mul, mean_passageTime_translation]
  apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg N)
  exact mul_le_mul_of_nonneg_left (mean_passageTime_le_distance x y) (by norm_num)

theorem averagedTargetCocycle_shift_tendsto (d x y : Vertex) :
    Tendsto (fun N : ℕ => ∫ ω : Environment,
      |averagedTargetCocycle d N (environmentTranslation d ω) x y -
        averagedTargetCocycle d N ω (d+x) (d+y)| ∂environmentLaw) atTop (𝓝 0) := by
  exact squeeze_zero (fun _ => integral_nonneg (fun _ => abs_nonneg _))
    (averagedTargetCocycle_shift_integral d x y)
    (tendsto_const_div_atTop_nhds_zero_nat (2*(latticeDistance x y : ℝ)))

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/EdgeInfluence.lean



namespace OAI

namespace CompanionFPP
open Finset

lemma trailCost_eq_sum (ω : Environment) {x y : Vertex} (p : lattice.Walk x y)
    (hp : p.IsTrail) : pathCost ω p = ∑ e ∈ (pathEdges p).toFinset, ω e := by
  classical
  rw [pathCost_eq_edgeList_sum]
  exact (List.sum_toFinset _ (pathEdges_nodup hp)).symm

theorem trailCost_one_edge_change (ω ω' : Environment) (e : Edge)
    (h : ∀ f, f ≠ e → ω' f = ω f) {x y : Vertex}
    (p : lattice.Walk x y) (hp : p.IsTrail) :
    pathCost ω' p - pathCost ω p =
      if e ∈ pathEdges p then ω' e - ω e else 0 := by
  classical
  rw [trailCost_eq_sum ω' p hp, trailCost_eq_sum ω p hp, ← sum_sub_distrib]
  by_cases he : e ∈ pathEdges p
  · rw [if_pos he]
    apply sum_eq_single_of_mem e (List.mem_toFinset.mpr he)
    intro f _ hfe
    rw [h f hfe, sub_self]
  · rw [if_neg he]
    apply sum_eq_zero
    intro f hf
    have hfe : f ≠ e := by
      intro hfe
      exact he (hfe ▸ List.mem_toFinset.mp hf)
    rw [h f hfe, sub_self]

theorem localPassageTime_one_edge_upper (ω ω' : Environment) (e : Edge)
    (h : ∀ f, f ≠ e → ω' f = ω f) {x y : Vertex} {R : ℕ}
    (p : lattice.Walk x y) (hp : p.IsPath) (hl : p.length < R)
    (hm : pathCost ω p = localPassageTime ω x y R) :
    localPassageTime ω' x y R - localPassageTime ω x y R ≤
      if e ∈ pathEdges p then ω' e - ω e else 0 := by
  classical
  have hc : localPassageTime ω' x y R ≤ pathCost ω' p :=
    csInf_le (local_costs_finite ω' x y R).bddBelow ⟨p,hp,hl,rfl⟩
  rw [← trailCost_one_edge_change ω ω' e h p hp.isTrail, ← hm]
  linarith

theorem localPassageTime_one_edge_bound (ω ω' : Environment) (e : Edge)
    (h : ∀ f, f ≠ e → ω' f = ω f) (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) :
    localPassageTime ω' x y R - localPassageTime ω x y R ≤ max (ω' e - ω e) 0 := by
  obtain ⟨p,hp,hl,hm⟩ := local_geodesic_exists ω x y R hR
  apply (localPassageTime_one_edge_upper ω ω' e h p hp hl hm).trans
  split_ifs
  · exact le_max_left _ _
  · exact le_max_right _ _

theorem localPassageTime_one_edge_lipschitz (ω ω' : Environment) (e : Edge)
    (h : ∀ f, f ≠ e → ω' f = ω f) (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) :
    |localPassageTime ω' x y R - localPassageTime ω x y R| ≤ |ω' e - ω e| := by
  have h₁ := localPassageTime_one_edge_bound ω ω' e h x y R hR
  have h₂ := localPassageTime_one_edge_bound ω' ω e (fun f hf => (h f hf).symm) x y R hR
  have ha : max (ω' e - ω e) 0 ≤ |ω' e - ω e| := max_le (le_abs_self _) (abs_nonneg _)
  have hb : max (ω e - ω' e) 0 ≤ |ω' e - ω e| := by
    rw [abs_sub_comm]
    exact max_le (le_abs_self _) (abs_nonneg _)
  exact abs_le.mpr ⟨by linarith, h₁.trans ha⟩

theorem local_pathCost_change_squared (ω ω' : Environment) {x y : Vertex} {R : ℕ}
    (p : lattice.Walk x y) (hp : p.IsPath) (hl : p.length < R) :
    (pathCost ω' p - pathCost ω p)^2 ≤
      (R : ℝ) * ∑ e ∈ localEdges x R, (ω' e - ω e)^2 := by
  classical
  let s := (pathEdges p).toFinset
  have hc : s.card = p.length := by
    rw [List.toFinset_card_of_nodup (pathEdges_nodup hp.isTrail), pathEdges_length]
  have hsub : s ⊆ localEdges x R := by
    intro e he
    exact mem_biUnion.mpr ⟨⟨y,p⟩,mem_localCandidates p hp hl,he⟩
  have hsum : (∑ e ∈ s, (ω' e-ω e)^2) ≤ ∑ e ∈ localEdges x R, (ω' e-ω e)^2 :=
    sum_le_sum_of_subset_of_nonneg hsub (fun _ _ _ => sq_nonneg _)
  have hcs := sum_mul_sq_le_sq_mul_sq s (fun _ => (1 : ℝ)) (fun e => ω' e-ω e)
  simp only [one_mul, one_pow, sum_const, nsmul_eq_mul, mul_one, hc] at hcs
  rw [trailCost_eq_sum ω' p hp.isTrail, trailCost_eq_sum ω p hp.isTrail, ← sum_sub_distrib]
  apply hcs.trans
  gcongr

private lemma localPassageTime_change_squared_of_le (ω ω' : Environment)
    (x y : Vertex) (R : ℕ) (hR : latticeDistance x y < R)
    (hle : localPassageTime ω x y R ≤ localPassageTime ω' x y R) :
    (localPassageTime ω' x y R - localPassageTime ω x y R)^2 ≤
      (R : ℝ) * ∑ e ∈ localEdges x R, (ω' e - ω e)^2 := by
  obtain ⟨p,hp,hl,hm⟩ := local_geodesic_exists ω x y R hR
  have hc : localPassageTime ω' x y R ≤ pathCost ω' p :=
    csInf_le (local_costs_finite ω' x y R).bddBelow ⟨p,hp,hl,rfl⟩
  have hs := local_pathCost_change_squared ω ω' p hp hl
  rw [hm] at hs
  nlinarith

theorem localPassageTime_change_squared (ω ω' : Environment)
    (x y : Vertex) (R : ℕ) (hR : latticeDistance x y < R) :
    (localPassageTime ω' x y R - localPassageTime ω x y R)^2 ≤
      (R : ℝ) * ∑ e ∈ localEdges x R, (ω' e - ω e)^2 := by
  rcases le_total (localPassageTime ω x y R) (localPassageTime ω' x y R) with h | h
  · exact localPassageTime_change_squared_of_le ω ω' x y R hR h
  · simpa only [sub_sq_comm] using localPassageTime_change_squared_of_le ω' ω x y R hR h

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/SecondMoment.lean





namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory Finset

lemma integrable_edge_square (e : Edge) :
    Integrable (fun ω : Environment => (ω e)^2) environmentLaw :=
  (measurePreserving_eval_infinitePi (fun _ : Edge => expMeasure 1) e).integrable_comp_of_integrable
    (integrable_exponential_pow 2)

lemma integral_edge_square (e : Edge) :
    (∫ ω : Environment, (ω e)^2 ∂environmentLaw) = 2 := by
  have hm := integral_map (μ := environmentLaw) (measurable_pi_apply e).aemeasurable
    (f := fun x : ℝ => x^2) (by fun_prop)
  rw [edge_marginal] at hm
  have h : (∫ x : ℝ, x^2 ∂expMeasure 1) = 2 := by simpa using integral_exponential_pow 2
  exact hm.symm.trans h

lemma edge_memLp_two (e : Edge) : MemLp (fun ω : Environment => ω e) 2 environmentLaw :=
  (memLp_two_iff_integrable_sq (measurable_pi_apply e).aestronglyMeasurable).mpr (integrable_edge_square e)

lemma integrable_edge_mul (e f : Edge) :
    Integrable (fun ω : Environment => ω e * ω f) environmentLaw :=
  (edge_memLp_two e).integrable_mul (edge_memLp_two f)

lemma integral_edge_mul (e f : Edge) :
    (∫ ω : Environment, ω e * ω f ∂environmentLaw) = 1 + if e = f then 1 else 0 := by
  classical
  by_cases he : e = f
  · subst f
    norm_num [← pow_two, integral_edge_square]
  · have h := (independent_edge_weights.indepFun he).integral_mul_eq_mul_integral
      (measurable_pi_apply e).aestronglyMeasurable (measurable_pi_apply f).aestronglyMeasurable
    simpa [Pi.mul_apply, integral_edge_weight, he] using h

theorem pathCost_memLp_two {x y : Vertex} (p : lattice.Walk x y) :
    MemLp (fun ω : Environment => pathCost ω p) 2 environmentLaw := by
  induction p with
  | nil => exact memLp_const 0
  | cons h p ih => exact (edge_memLp_two (⟨s(_,_),h⟩ : Edge)).add ih

theorem trailCost_second_moment {x y : Vertex} (p : lattice.Walk x y) (hp : p.IsTrail) :
    (∫ ω : Environment, (pathCost ω p)^2 ∂environmentLaw) =
      (p.length : ℝ) * (p.length+1) := by
  classical
  let s := (pathEdges p).toFinset
  have hc : s.card = p.length := by
    rw [List.toFinset_card_of_nodup (pathEdges_nodup hp), pathEdges_length]
  simp_rw [trailCost_eq_sum _ p hp, pow_two, sum_mul_sum]
  rw [integral_finsetSum _ (fun e _ => integrable_finsetSum _ (fun f _ => integrable_edge_mul e f))]
  simp_rw [integral_finsetSum _ (fun f _ => integrable_edge_mul _ f), integral_edge_mul]
  have he : ∀ e ∈ s, (∑ f ∈ s, (1 + if e = f then (1 : ℝ) else 0)) = s.card+1 := by
    intro e he
    simp [sum_add_distrib, he]
  change (∑ e ∈ s, ∑ f ∈ s, (1 + if e = f then (1 : ℝ) else 0)) = _
  rw [sum_congr rfl he, sum_const, nsmul_eq_mul, hc]

theorem passageTime_memLp_two (x y : Vertex) :
    MemLp (fun ω : Environment => passageTime ω x y) 2 environmentLaw := by
  obtain ⟨p,_,_⟩ := coordinate_path x y
  apply (pathCost_memLp_two p).mono' (by fun_prop)
  filter_upwards [all_edge_weights_positive] with ω hω
  rw [Real.norm_eq_abs, abs_of_nonneg (passageTime_nonneg ω (fun e => (hω e).le) (lattice_walk x y))]
  exact passageTime_le_pathCost ω (fun e => (hω e).le) p

theorem passageTime_second_moment (x y : Vertex) :
    (∫ ω : Environment, (passageTime ω x y)^2 ∂environmentLaw) ≤
      (latticeDistance x y : ℝ)*(latticeDistance x y+1) := by
  obtain ⟨p,hp,hl⟩ := coordinate_path x y
  apply (integral_mono_ae (passageTime_memLp_two x y).integrable_sq
    (pathCost_memLp_two p).integrable_sq (by
      filter_upwards [all_edge_weights_positive] with ω hω
      have hn := passageTime_nonneg ω (fun e => (hω e).le) (lattice_walk x y)
      have hb := passageTime_le_pathCost ω (fun e => (hω e).le) p
      nlinarith)).trans
  rw [trailCost_second_moment p hp.isTrail]
  gcongr

theorem targetCocycle_second_moment (z x y : Vertex) :
    (∫ ω : Environment, (targetCocycle z ω x y)^2 ∂environmentLaw) ≤
      (latticeDistance x y : ℝ)*(latticeDistance x y+1) := by
  have hi : MemLp (fun ω : Environment => targetCocycle z ω x y) 2 environmentLaw :=
    (passageTime_memLp_two x z).sub (passageTime_memLp_two y z)
  apply (integral_mono_ae hi.integrable_sq (passageTime_memLp_two x y).integrable_sq (by
    filter_upwards [targetCocycle_dominated] with ω hω
    have hb := hω z x y
    have hsq := pow_le_pow_left₀ (abs_nonneg _) hb 2
    simpa only [sq_abs] using hsq)).trans
    (passageTime_second_moment x y)

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/RectangleCalibration.lean



namespace OAI

namespace CompanionFPP
open MeasureTheory Real Finset Filter Topology

noncomputable def rectangleTargetCocycle (z a b : Vertex) (N M : ℕ)
    (ω : Environment) (x y : Vertex) : ℝ :=
  (∑ i ∈ range N, ∑ j ∈ range M,
    targetCocycle (z+scaleVertex i a+scaleVertex j b) ω x y) / ((N : ℝ)*M)

@[fun_prop] lemma measurable_rectangleTargetCocycle (z a b x y : Vertex) (N M : ℕ) :
    Measurable (fun ω => rectangleTargetCocycle z a b N M ω x y) := by
  unfold rectangleTargetCocycle
  fun_prop

lemma integrable_rectangleTargetCocycle (z a b x y : Vertex) (N M : ℕ) :
    Integrable (fun ω => rectangleTargetCocycle z a b N M ω x y) environmentLaw :=
  (integrable_finsetSum _ (fun _i _ => integrable_finsetSum _
    (fun _j _ => integrable_targetCocycle _ _ _))).div_const _

theorem rectangleTargetCocycle_add (z a b : Vertex) (N M : ℕ)
    (ω : Environment) (x y w : Vertex) :
    rectangleTargetCocycle z a b N M ω x w =
      rectangleTargetCocycle z a b N M ω x y + rectangleTargetCocycle z a b N M ω y w := by
  unfold rectangleTargetCocycle
  simp only [targetCocycle, sum_sub_distrib]
  ring

lemma rectangleTargetCocycle_swap (z a b : Vertex) (N M : ℕ)
    (ω : Environment) (x y : Vertex) :
    rectangleTargetCocycle z a b N M ω x y = rectangleTargetCocycle z b a M N ω x y := by
  unfold rectangleTargetCocycle
  rw [sum_comm, mul_comm (N : ℝ)]
  congr 1
  apply sum_congr rfl
  intro j _
  apply sum_congr rfl
  intro i _
  rw [show z+scaleVertex i a+scaleVertex j b = z+scaleVertex j b+scaleVertex i a by abel]

theorem rectangleTargetCocycle_dominated (z a b : Vertex) (N M : ℕ)
    (hN : 1 ≤ N) (hM : 1 ≤ M) :
    ∀ᵐ ω ∂environmentLaw, ∀ x y,
      |rectangleTargetCocycle z a b N M ω x y| ≤ passageTime ω x y := by
  filter_upwards [targetCocycle_dominated] with ω hω
  intro x y
  unfold rectangleTargetCocycle
  rw [abs_div, abs_of_nonneg (by positivity : 0 ≤ (N : ℝ)*M)]
  have hb : |∑ i ∈ range N, ∑ j ∈ range M,
      targetCocycle (z+scaleVertex i a+scaleVertex j b) ω x y| ≤
      (N : ℝ)*M*passageTime ω x y := by
    apply (abs_sum_le_sum_abs _ _).trans
    calc
      _ ≤ ∑ i ∈ range N, ∑ j ∈ range M, passageTime ω x y := by
        apply sum_le_sum
        intro i _
        exact (abs_sum_le_sum_abs _ _).trans (sum_le_sum (fun j _ => hω _ x y))
      _ = _ := by simp; ring
  have hp : 0 < (N : ℝ)*M := mul_pos (by exact_mod_cast hN) (by exact_mod_cast hM)
  exact (div_le_iff₀ hp).mpr (by simpa only [mul_comm (passageTime ω x y)] using hb)

theorem rectangleTargetCocycle_shift_identity (z a b : Vertex) (N M : ℕ)
    (ω : Environment) (x y : Vertex) :
    rectangleTargetCocycle z a b N M (environmentTranslation a ω) x y -
      rectangleTargetCocycle z a b N M ω (a+x) (a+y) =
    (∑ j ∈ range M,
      (targetCocycle (z+scaleVertex N a+scaleVertex j b) ω (a+x) (a+y) -
       targetCocycle (z+scaleVertex j b) ω (a+x) (a+y))) / ((N : ℝ)*M) := by
  unfold rectangleTargetCocycle
  rw [← sub_div, ← sum_sub_distrib]
  have he : ∀ i j : ℕ,
      targetCocycle (z+scaleVertex i a+scaleVertex j b) (environmentTranslation a ω) x y =
      targetCocycle (z+scaleVertex (i+1) a+scaleVertex j b) ω (a+x) (a+y) := by
    intro i j
    rw [← targetCocycle_translation]
    congr 1
    rw [scaleVertex_succ]
    abel
  simp only [he, ← sum_sub_distrib]
  rw [sum_comm]
  have htel (j : ℕ) := sum_range_sub
    (fun i : ℕ => targetCocycle (z+scaleVertex i a+scaleVertex j b) ω (a+x) (a+y)) N
  simp_rw [htel]
  have hz : scaleVertex 0 a = (0 : Vertex) := by ext <;> simp [scaleVertex]
  simp only [hz, add_zero]

theorem rectangleTargetCocycle_shift_bound (z a b : Vertex) (N M : ℕ)
    (hN : 1 ≤ N) (hM : 1 ≤ M) (x y : Vertex) :
    ∀ᵐ ω ∂environmentLaw,
      |rectangleTargetCocycle z a b N M (environmentTranslation a ω) x y -
        rectangleTargetCocycle z a b N M ω (a+x) (a+y)| ≤
      2*passageTime ω (a+x) (a+y)/N := by
  filter_upwards [targetCocycle_dominated] with ω hω
  rw [rectangleTargetCocycle_shift_identity, abs_div,
    abs_of_nonneg (by positivity : 0 ≤ (N : ℝ)*M)]
  have hb : |∑ j ∈ range M,
      (targetCocycle (z+scaleVertex N a+scaleVertex j b) ω (a+x) (a+y) -
       targetCocycle (z+scaleVertex j b) ω (a+x) (a+y))| ≤
      (M : ℝ)*(2*passageTime ω (a+x) (a+y)) := by
    apply (abs_sum_le_sum_abs _ _).trans
    calc
      _ ≤ ∑ j ∈ range M, 2*passageTime ω (a+x) (a+y) := by
        apply sum_le_sum
        intro j _
        apply (abs_sub _ _).trans
        linarith [hω (z+scaleVertex N a+scaleVertex j b) (a+x) (a+y),
          hω (z+scaleVertex j b) (a+x) (a+y)]
      _ = _ := by simp
  apply (div_le_div_of_nonneg_right hb (by positivity)).trans_eq
  have hn : (N : ℝ) ≠ 0 := by exact_mod_cast (show N ≠ 0 by omega)
  have hm : (M : ℝ) ≠ 0 := by exact_mod_cast (show M ≠ 0 by omega)
  field_simp

theorem rectangleTargetCocycle_shift_integral (z a b x y : Vertex) (N M : ℕ)
    (hN : 1 ≤ N) (hM : 1 ≤ M) :
    (∫ ω, |rectangleTargetCocycle z a b N M (environmentTranslation a ω) x y -
      rectangleTargetCocycle z a b N M ω (a+x) (a+y)| ∂environmentLaw) ≤
      2*(latticeDistance x y : ℝ)/N := by
  have hi := ((environmentTranslation_preserving a).integrable_comp_of_integrable
    (integrable_rectangleTargetCocycle z a b x y N M)).sub
    (integrable_rectangleTargetCocycle z a b (a+x) (a+y) N M)
  apply (integral_mono_ae hi.abs
    (((integrable_passageTime (a+x) (a+y)).const_mul 2).div_const N)
    (rectangleTargetCocycle_shift_bound z a b N M hN hM x y)).trans
  rw [integral_div, integral_const_mul, mean_passageTime_translation]
  apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg N)
  exact mul_le_mul_of_nonneg_left (mean_passageTime_le_distance x y) (by norm_num)

theorem rectangleTargetCocycle_second_shift_integral (z a b x y : Vertex) (N M : ℕ)
    (hN : 1 ≤ N) (hM : 1 ≤ M) :
    (∫ ω, |rectangleTargetCocycle z a b N M (environmentTranslation b ω) x y -
      rectangleTargetCocycle z a b N M ω (b+x) (b+y)| ∂environmentLaw) ≤
      2*(latticeDistance x y : ℝ)/M := by
  simp_rw [rectangleTargetCocycle_swap z a b N M]
  exact rectangleTargetCocycle_shift_integral z b a x y M N hM hN

theorem rectangleTargetCocycle_memLp_two (z a b x y : Vertex) (N M : ℕ)
    (hN : 1 ≤ N) (hM : 1 ≤ M) :
    MemLp (fun ω => rectangleTargetCocycle z a b N M ω x y) 2 environmentLaw := by
  apply (passageTime_memLp_two x y).mono' (by fun_prop)
  filter_upwards [rectangleTargetCocycle_dominated z a b N M hN hM] with ω hω
  simpa only [Real.norm_eq_abs] using hω x y

theorem rectangleTargetCocycle_second_moment (z a b x y : Vertex) (N M : ℕ)
    (hN : 1 ≤ N) (hM : 1 ≤ M) :
    (∫ ω, (rectangleTargetCocycle z a b N M ω x y)^2 ∂environmentLaw) ≤
      (latticeDistance x y : ℝ)*(latticeDistance x y+1) := by
  apply (integral_mono_ae (rectangleTargetCocycle_memLp_two z a b x y N M hN hM).integrable_sq
    (passageTime_memLp_two x y).integrable_sq (by
      filter_upwards [rectangleTargetCocycle_dominated z a b N M hN hM] with ω hω
      have h := pow_le_pow_left₀ (abs_nonneg _) (hω x y) 2
      simpa only [sq_abs] using h)).trans (passageTime_second_moment x y)

theorem rectangleTargetCocycle_shift_tendsto (z : ℕ → Vertex) (a b x y : Vertex) :
    Tendsto (fun n : ℕ => ∫ ω,
      |rectangleTargetCocycle (z n) a b n n (environmentTranslation a ω) x y -
        rectangleTargetCocycle (z n) a b n n ω (a+x) (a+y)| ∂environmentLaw)
      atTop (𝓝 0) := by
  apply squeeze_zero (fun _ => integral_nonneg (fun _ => abs_nonneg _))
    (fun n => ?_) (tendsto_const_div_atTop_nhds_zero_nat (2*(latticeDistance x y : ℝ)))
  by_cases hn : n = 0
  · subst n
    simp [rectangleTargetCocycle]
  · exact rectangleTargetCocycle_shift_integral (z n) a b x y n n (by omega) (by omega)

theorem rectangleTargetCocycle_second_shift_tendsto (z : ℕ → Vertex) (a b x y : Vertex) :
    Tendsto (fun n : ℕ => ∫ ω,
      |rectangleTargetCocycle (z n) a b n n (environmentTranslation b ω) x y -
        rectangleTargetCocycle (z n) a b n n ω (b+x) (b+y)| ∂environmentLaw)
      atTop (𝓝 0) := by
  simp_rw [rectangleTargetCocycle_swap (z _) a b]
  exact rectangleTargetCocycle_shift_tendsto z b a x y

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/ProductVariance.lean






namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory

variable {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
  {μ : Measure α} {ν : Measure β} [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]

lemma square_integral_le_integral_square {f : α → ℝ} (hf : MemLp f 2 μ) :
    (∫ x, f x ∂μ)^2 ≤ ∫ x, (f x)^2 ∂μ := by
  have h := variance_nonneg f μ
  rw [variance_eq_sub hf] at h
  simp only [Pi.pow_apply] at h
  linarith

theorem integral_independent_square_difference {f : α → ℝ} (hf : MemLp f 2 μ) :
    (∫ z : α × α, (f z.1-f z.2)^2 ∂μ.prod μ) = 2 * variance f μ := by
  have h₁ : MemLp (fun z : α × α => f z.1) 2 (μ.prod μ) :=
    hf.comp_measurePreserving measurePreserving_fst
  have h₂ : MemLp (fun z : α × α => f z.2) 2 (μ.prod μ) :=
    hf.comp_measurePreserving measurePreserving_snd
  simp only [sub_sq, mul_assoc]
  rw [integral_add (f := fun z : α × α => f z.1^2 - 2*(f z.1*f z.2)) (g := fun z => f z.2^2) (h₁.integrable_sq.sub ((h₁.integrable_mul h₂).const_mul 2)) h₂.integrable_sq,
    integral_sub (f := fun z : α × α => f z.1^2) (g := fun z => 2*(f z.1*f z.2)) h₁.integrable_sq ((h₁.integrable_mul h₂).const_mul 2)]
  simp only [integral_const_mul]
  rw [integral_prod_mul, integral_fun_fst (f := fun x => (f x)^2), integral_fun_snd (f := fun x => (f x)^2), variance_eq_sub hf]
  simp only [Pi.pow_apply]
  simp
  ring

lemma bounded_memLp_two {f : α → ℝ} (hf : Measurable f) (C : ℝ)
    (hC : ∀ x, |f x| ≤ C) : MemLp f 2 μ :=
  MemLp.of_bound hf.aestronglyMeasurable C (.of_forall (by simpa only [Real.norm_eq_abs] using hC))

lemma abs_integral_le_bound {f : α → ℝ} (C : ℝ) (hC : ∀ x, |f x| ≤ C) (_h0 : 0 ≤ C) :
    |∫ x, f x ∂μ| ≤ C := by
  simpa using
    norm_integral_le_of_norm_le_const (μ := μ) (f := f) (.of_forall (by simpa only [Real.norm_eq_abs] using hC))

theorem product_variance_decomposition {f : α × β → ℝ} (hf : Measurable f)
    {C : ℝ} (hC0 : 0 ≤ C) (hC : ∀ z, |f z| ≤ C) :
    variance f (μ.prod ν) =
      (∫ x, variance (fun y => f (x,y)) ν ∂μ) +
        variance (fun x => ∫ y, f (x,y) ∂ν) μ := by
  let g := fun x => ∫ y, f (x,y) ∂ν
  have hfm := bounded_memLp_two (μ := μ.prod ν) hf C hC
  have hsm : ∀ x, MemLp (fun y => f (x,y)) 2 ν := fun x =>
    bounded_memLp_two (hf.comp (measurable_const.prodMk measurable_id)) C (fun y => hC (x,y))
  have hgm : Measurable g := hf.stronglyMeasurable.integral_prod_right'.measurable
  have hgb : ∀ x, |g x| ≤ C := fun x => abs_integral_le_bound C (fun y => hC (x,y)) hC0
  have hg := bounded_memLp_two (μ := μ) hgm C hgb
  have hv : (fun x => variance (fun y => f (x,y)) ν) =
      fun x => (∫ y, (f (x,y))^2 ∂ν) - (g x)^2 := by
    funext x
    exact variance_eq_sub (hsm x)
  rw [hv, integral_sub hfm.integrable_sq.integral_prod_left hg.integrable_sq,
    variance_eq_sub hfm, variance_eq_sub hg]
  have hi := integral_prod f (hfm.integrable (by norm_num))
  have hi2 := integral_prod (fun z => (f z)^2) hfm.integrable_sq
  change _ = _ - _ + (_ - _)
  simp only [Pi.pow_apply]
  rw [hi, hi2]
  dsimp [g]
  ring

theorem variance_integral_le_integral_variance {f : α × β → ℝ} (hf : Measurable f)
    {C : ℝ} (hC0 : 0 ≤ C) (hC : ∀ z, |f z| ≤ C) :
    variance (fun x => ∫ y, f (x,y) ∂ν) μ ≤
      ∫ y, variance (fun x => f (x,y)) μ ∂ν := by
  let g := fun x => ∫ y, f (x,y) ∂ν
  let h := fun y => ∫ x, f (x,y) ∂μ
  have hfm := bounded_memLp_two (μ := μ.prod ν) hf C hC
  have hgm : Measurable g := hf.stronglyMeasurable.integral_prod_right'.measurable
  have hhm : Measurable h := hf.stronglyMeasurable.integral_prod_left'.measurable
  have hgb : ∀ x, |g x| ≤ C := fun x => abs_integral_le_bound C (fun y => hC (x,y)) hC0
  have hhb : ∀ y, |h y| ≤ C := fun y => abs_integral_le_bound C (fun x => hC (x,y)) hC0
  have hg := bounded_memLp_two (μ := μ) hgm C hgb
  have hh := bounded_memLp_two (μ := ν) hhm C hhb
  let D := fun z : α × β => f z - h z.2
  have hDm : Measurable D := hf.sub (hhm.comp measurable_snd)
  have hDb : ∀ z, |D z| ≤ 2*C := by
    intro z
    exact (abs_sub _ _).trans (by linarith [hC z, hhb z.2])
  have hD := bounded_memLp_two (μ := μ.prod ν) hDm (2*C) hDb
  have hmean : (∫ y, h y ∂ν) = ∫ x, g x ∂μ :=
    (integral_integral_swap (f := fun x y => f (x,y)) (hfm.integrable (by norm_num))).symm
  have he : ∀ x, (∫ y, D (x,y) ∂ν) = g x - ∫ z, g z ∂μ := by
    intro x
    dsimp [D]
    rw [integral_sub (f := fun y => f (x,y)) (g := h) ((bounded_memLp_two (hf.comp (measurable_const.prodMk measurable_id))
      C (fun y => hC (x,y))).integrable (by norm_num)) (hh.integrable (by norm_num)), hmean]
  have hp : ∀ x, (g x - ∫ z, g z ∂μ)^2 ≤ ∫ y, (D (x,y))^2 ∂ν := by
    intro x
    rw [← he x]
    exact square_integral_le_integral_square
      (bounded_memLp_two (hDm.comp (measurable_const.prodMk measurable_id)) (2*C)
        (fun y => hDb (x,y)))
  rw [variance_eq_integral hgm.aemeasurable]
  apply (integral_mono (hg.sub (memLp_const _)).integrable_sq
    hD.integrable_sq.integral_prod_left hp).trans_eq
  rw [integral_integral_swap (f := fun x y => (D (x,y))^2) hD.integrable_sq]
  apply integral_congr_ae
  exact .of_forall (fun y => (variance_eq_integral
    (hf.comp (measurable_id.prodMk measurable_const)).aemeasurable).symm)

theorem product_variance_le {f : α × β → ℝ} (hf : Measurable f)
    {C : ℝ} (hC0 : 0 ≤ C) (hC : ∀ z, |f z| ≤ C) :
    variance f (μ.prod ν) ≤
      (∫ x, variance (fun y => f (x,y)) ν ∂μ) +
      (∫ y, variance (fun x => f (x,y)) μ ∂ν) := by
  rw [product_variance_decomposition (μ := μ) (ν := ν) hf hC0 hC]
  exact add_le_add le_rfl (variance_integral_le_integral_variance (μ := μ) (ν := ν) hf hC0 hC)

lemma measurable_section_variance {f : α × β → ℝ} (hf : Measurable f)
    {C : ℝ} (hC : ∀ z, |f z| ≤ C) :
    Measurable (fun x => variance (fun y => f (x,y)) ν) := by
  have he : (fun x => variance (fun y => f (x,y)) ν) =
      fun x => (∫ y, (f (x,y))^2 ∂ν) - (∫ y, f (x,y) ∂ν)^2 := by
    funext x
    exact variance_eq_sub (bounded_memLp_two
      (hf.comp (measurable_const.prodMk measurable_id)) C (fun y => hC (x,y)))
  rw [he]
  exact (hf.pow_const 2).stronglyMeasurable.integral_prod_right'.measurable.sub
    (hf.stronglyMeasurable.integral_prod_right'.measurable.pow_const 2)

lemma variance_le_bound_square {f : α → ℝ} (hf : Measurable f)
    {C : ℝ} (_hC0 : 0 ≤ C) (hC : ∀ x, |f x| ≤ C) : variance f μ ≤ C^2 := by
  have hm := bounded_memLp_two (μ := μ) hf C hC
  apply (variance_le_expectation_sq hf.aestronglyMeasurable).trans
  have h := integral_mono hm.integrable_sq (integrable_const (C^2))
    (fun x => show (f x)^2 ≤ C^2 by nlinarith [hC x, abs_le.mp (hC x)])
  simpa using h

lemma integrable_section_variance {f : α × β → ℝ} (hf : Measurable f)
    {C : ℝ} (hC0 : 0 ≤ C) (hC : ∀ z, |f z| ≤ C) :
    Integrable (fun x => variance (fun y => f (x,y)) ν) μ := by
  apply (bounded_memLp_two (measurable_section_variance hf hC) (C^2) ?_).integrable
    (by norm_num)
  intro x
  rw [abs_of_nonneg (variance_nonneg _ _)]
  exact variance_le_bound_square (hf.comp (measurable_const.prodMk measurable_id))
    hC0 (fun y => hC (x,y))

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/FiniteVariance.lean



namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory Finset

variable {α : Type*} [MeasurableSpace α] (μ : Measure α) [IsProbabilityMeasure μ]

lemma measurable_finCons (n : ℕ) :
    Measurable (fun z : α × (Fin n → α) => (Fin.cons z.1 z.2 : Fin (n+1) → α)) := by
  apply measurable_pi_iff.mpr
  intro i
  refine Fin.cases ?_ (fun j => ?_) i
  · simpa using (measurable_fst : Measurable (Prod.fst : α × (Fin n → α) → α))
  · simpa only [Function.comp_def, Fin.cons_succ] using (measurable_pi_apply j).comp (measurable_snd :
      Measurable (Prod.snd : α × (Fin n → α) → (Fin n → α)))

lemma finCons_preserving (n : ℕ) :
    MeasurePreserving (fun z : α × (Fin n → α) => Fin.cons z.1 z.2)
      (μ.prod (Measure.pi (fun _ : Fin n => μ)))
      (Measure.pi (fun _ : Fin (n+1) => μ)) := by
  simpa only [MeasurableEquiv.piFinSuccAbove_symm_apply, Fin.insertNthEquiv,
    Fin.insertNth_zero, Fin.zero_succAbove, Equiv.coe_fn_mk, cast_eq] using
    (measurePreserving_piFinSuccAbove (fun _ : Fin (n+1) => μ) 0).symm

lemma integral_finCons {n : ℕ} {f : (Fin (n+1) → α) → ℝ}
    (hf : Measurable f) {C : ℝ} (hC : ∀ v, |f v| ≤ C) :
    (∫ v, f v ∂Measure.pi (fun _ : Fin (n+1) => μ)) =
      ∫ a, ∫ w, f (Fin.cons a w) ∂Measure.pi (fun _ : Fin n => μ) ∂μ := by
  have he := integral_map (finCons_preserving μ n).aemeasurable hf.aestronglyMeasurable
  rw [(finCons_preserving μ n).map_eq] at he
  rw [he]
  exact integral_prod _ ((bounded_memLp_two (hf.comp (measurable_finCons n))
    C (fun z => hC (Fin.cons z.1 z.2))).integrable (by norm_num))

noncomputable def coordinateVariance {ι : Type*} [DecidableEq ι]
    (f : (ι → α) → ℝ) (i : ι) (v : ι → α) : ℝ :=
  variance (fun u => f (Function.update v i u)) μ

lemma measurable_coordinateVariance {ι : Type*} [Fintype ι] [DecidableEq ι]
    {f : (ι → α) → ℝ} (hf : Measurable f) {C : ℝ} (hC : ∀ v, |f v| ≤ C) (i : ι) :
    Measurable (coordinateVariance μ f i) := by
  apply measurable_section_variance (C := C) (f := fun z => f (Function.update z.1 i z.2))
  · exact hf.comp (by fun_prop)
  · exact fun z => hC _

lemma coordinateVariance_bound {ι : Type*} [Fintype ι] [DecidableEq ι]
    {f : (ι → α) → ℝ} (hf : Measurable f) {C : ℝ} (hC0 : 0 ≤ C)
    (hC : ∀ v, |f v| ≤ C) (i : ι) (v : ι → α) :
    |coordinateVariance μ f i v| ≤ C^2 := by
  rw [coordinateVariance, abs_of_nonneg (variance_nonneg _ _)]
  exact variance_le_bound_square (hf.comp (by fun_prop)) hC0 (fun _ => hC _)

lemma integrable_coordinateVariance {ι : Type*} [Fintype ι] [DecidableEq ι]
    {f : (ι → α) → ℝ} (hf : Measurable f) {C : ℝ} (hC0 : 0 ≤ C)
    (hC : ∀ v, |f v| ≤ C) (i : ι) :
    Integrable (coordinateVariance μ f i) (Measure.pi (fun _ : ι => μ)) :=
  (bounded_memLp_two (measurable_coordinateVariance μ hf hC i) (C^2)
    (coordinateVariance_bound μ hf hC0 hC i)).integrable (by norm_num)

omit [IsProbabilityMeasure μ] in
lemma coordinateVariance_cons_zero {n : ℕ} (f : (Fin (n+1) → α) → ℝ)
    (a : α) (w : Fin n → α) :
    coordinateVariance μ f 0 (Fin.cons a w) = variance (fun u => f (Fin.cons u w)) μ := by
  simp only [coordinateVariance, Fin.update_cons_zero]

omit [IsProbabilityMeasure μ] in
lemma coordinateVariance_cons_succ {n : ℕ} (f : (Fin (n+1) → α) → ℝ)
    (i : Fin n) (a : α) (w : Fin n → α) :
    coordinateVariance μ f i.succ (Fin.cons a w) =
      coordinateVariance μ (fun v => f (Fin.cons a v)) i w := by
  simp only [coordinateVariance, ← Fin.cons_update]

lemma integral_coordinateVariance_zero {n : ℕ} {f : (Fin (n+1) → α) → ℝ}
    (hf : Measurable f) {C : ℝ} (hC0 : 0 ≤ C) (hC : ∀ v, |f v| ≤ C) :
    (∫ v, coordinateVariance μ f 0 v ∂Measure.pi (fun _ : Fin (n+1) => μ)) =
      ∫ w, variance (fun u => f (Fin.cons u w)) μ ∂Measure.pi (fun _ : Fin n => μ) := by
  rw [integral_finCons μ (measurable_coordinateVariance μ hf hC 0)
    (coordinateVariance_bound μ hf hC0 hC 0)]
  simp [coordinateVariance_cons_zero]

lemma integral_coordinateVariance_succ {n : ℕ} {f : (Fin (n+1) → α) → ℝ}
    (hf : Measurable f) {C : ℝ} (hC0 : 0 ≤ C) (hC : ∀ v, |f v| ≤ C) (i : Fin n) :
    (∫ v, coordinateVariance μ f i.succ v ∂Measure.pi (fun _ : Fin (n+1) => μ)) =
      ∫ a, ∫ w, coordinateVariance μ (fun v => f (Fin.cons a v)) i w
        ∂Measure.pi (fun _ : Fin n => μ) ∂μ := by
  rw [integral_finCons μ (measurable_coordinateVariance μ hf hC i.succ)
    (coordinateVariance_bound μ hf hC0 hC i.succ)]
  simp only [coordinateVariance_cons_succ]

theorem variance_fin_le_sum_coordinateVariance (n : ℕ)
    {f : (Fin n → α) → ℝ} (hf : Measurable f)
    {C : ℝ} (hC0 : 0 ≤ C) (hC : ∀ v, |f v| ≤ C) :
    variance f (Measure.pi (fun _ : Fin n => μ)) ≤
      ∑ i : Fin n, ∫ v, coordinateVariance μ f i v ∂Measure.pi (fun _ : Fin n => μ) := by
  induction n with
  | zero =>
    have he : f = fun _ => f (fun i => Fin.elim0 i) := by
      funext v
      congr 1
      funext i
      exact Fin.elim0 i
    rw [he]
    simp [variance_eq_integral measurable_const.aemeasurable]
  | succ n ih =>
    let F := fun z : α × (Fin n → α) => f (Fin.cons z.1 z.2)
    have hFm : Measurable F := hf.comp (measurable_finCons n)
    have hFb : ∀ z, |F z| ≤ C := fun z => hC _
    have he : variance f (Measure.pi (fun _ : Fin (n+1) => μ)) =
        variance F (μ.prod (Measure.pi (fun _ : Fin n => μ))) := by
      rw [← (finCons_preserving μ n).map_eq,
        variance_map hf.aemeasurable (finCons_preserving μ n).aemeasurable]
      rfl
    rw [he]
    have hv := product_variance_le (μ := μ) (ν := Measure.pi (fun _ : Fin n => μ))
      hFm hC0 hFb
    apply hv.trans
    have hI : ∀ i : Fin n, Integrable (fun a => ∫ w,
        coordinateVariance μ (fun v => f (Fin.cons a v)) i w
        ∂Measure.pi (fun _ : Fin n => μ)) μ := by
      intro i
      have hm := (measurable_coordinateVariance μ hf hC i.succ).comp (measurable_finCons n)
      have hb := fun z : α × (Fin n → α) =>
        coordinateVariance_bound μ hf hC0 hC i.succ (Fin.cons z.1 z.2)
      have hi := (bounded_memLp_two (μ := μ.prod (Measure.pi (fun _ : Fin n => μ)))
        hm (C^2) hb).integrable (by norm_num)
      simpa only [Function.comp_def, coordinateVariance_cons_succ] using hi.integral_prod_left
    have hstep := integral_mono (integrable_section_variance hFm hC0 hFb)
      (integrable_finsetSum Finset.univ (fun i _ => hI i)) (fun a =>
        ih (hf.comp ((measurable_finCons n).comp (measurable_const.prodMk measurable_id)))
          (fun v => hC (Fin.cons a v)))
    rw [integral_finsetSum _ (fun i _ => hI i)] at hstep
    rw [Fin.sum_univ_succ, integral_coordinateVariance_zero μ hf hC0 hC]
    simp_rw [integral_coordinateVariance_succ μ hf hC0 hC]
    dsimp [F] at hstep ⊢
    linarith

lemma reindex_preserving {ι κ : Type*} [Fintype ι] [Fintype κ] (e : κ ≃ ι) :
    MeasurePreserving (fun v : κ → α => fun i => v (e.symm i))
      (Measure.pi (fun _ : κ => μ)) (Measure.pi (fun _ : ι => μ)) := by
  convert measurePreserving_piCongrLeft (fun _ : ι => μ) e using 1
  funext v i
  simp [MeasurableEquiv.coe_piCongrLeft, Equiv.piCongrLeft_apply]

omit [IsProbabilityMeasure μ] in
lemma coordinateVariance_reindex {ι κ : Type*} [Fintype ι] [Fintype κ]
    [DecidableEq ι] [DecidableEq κ] (e : κ ≃ ι) (f : (ι → α) → ℝ) (j : κ) (v : κ → α) :
    coordinateVariance μ (fun w => f (fun i => w (e.symm i))) j v =
      coordinateVariance μ f (e j) (fun i => v (e.symm i)) := by
  unfold coordinateVariance
  congr 1
  funext u
  dsimp only
  congr 1
  funext i
  by_cases hi : i = e j
  · subst i
    simp
  · have hj : e.symm i ≠ j := by
      intro h
      apply hi
      simpa using congrArg e h
    simp [Function.update_of_ne hi, Function.update_of_ne hj]

theorem variance_pi_le_sum_coordinateVariance {ι : Type*} [Fintype ι] [DecidableEq ι]
    {f : (ι → α) → ℝ} (hf : Measurable f)
    {C : ℝ} (hC0 : 0 ≤ C) (hC : ∀ v, |f v| ≤ C) :
    variance f (Measure.pi (fun _ : ι => μ)) ≤
      ∑ i : ι, ∫ v, coordinateVariance μ f i v ∂Measure.pi (fun _ : ι => μ) := by
  let e : Fin (Fintype.card ι) ≃ ι := (Fintype.equivFin ι).symm
  have hmp := reindex_preserving μ e
  have hg := hf.comp hmp.measurable
  have ht := variance_fin_le_sum_coordinateVariance μ (Fintype.card ι) hg hC0
    (fun w => hC (fun i => w (e.symm i)))
  simp only [Function.comp_def] at ht
  rw [hmp.variance_fun_comp hf.aemeasurable] at ht
  simp only [coordinateVariance_reindex] at ht
  have he : ∀ j : Fin (Fintype.card ι),
      (∫ w, coordinateVariance μ f (e j) (fun i => w (e.symm i))
        ∂Measure.pi (fun _ : Fin (Fintype.card ι) => μ)) =
      ∫ v, coordinateVariance μ f (e j) v ∂Measure.pi (fun _ : ι => μ) := by
    intro j
    have h := integral_map hmp.aemeasurable
      (measurable_coordinateVariance μ hf hC (e j)).aestronglyMeasurable
    rw [hmp.map_eq] at h
    exact h.symm
  simp_rw [he] at ht
  rwa [e.sum_comp (fun i => ∫ v, coordinateVariance μ f i v ∂Measure.pi (fun _ : ι => μ))] at ht

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/BoundedEfronStein.lean


namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory Finset
open scoped ENNReal

variable {ι α : Type*} [Fintype ι] [DecidableEq ι] [MeasurableSpace α]
  (μ : Measure α) [IsProbabilityMeasure μ]

lemma variance_le_integral_square_sub {f : α → ℝ} (hf : Measurable f) (c : ℝ) :
    variance f μ ≤ ∫ u, (f u-c)^2 ∂μ := by
  have h := variance_le_expectation_sq (μ := μ) (hf.sub_const c).aestronglyMeasurable
  rw [variance_sub_const hf.aestronglyMeasurable c] at h
  exact h

theorem bounded_efron_stein {f : (ι → α) → ℝ} (hf : Measurable f)
    {C : ℝ} (hC0 : 0 ≤ C) (hC : ∀ v, |f v| ≤ C) :
    variance f (Measure.pi (fun _ : ι => μ)) ≤
      ∑ i : ι, ∫ z : (ι → α) × (ι → α),
        (f (Function.update z.1 i (z.2 i)) - f z.1)^2
        ∂(Measure.pi (fun _ : ι => μ)).prod (Measure.pi (fun _ : ι => μ)) := by
  apply (variance_pi_le_sum_coordinateVariance μ hf hC0 hC).trans
  apply sum_le_sum
  intro i _
  let G := fun z : (ι → α) × (ι → α) => (f (Function.update z.1 i (z.2 i))-f z.1)^2
  have hGm : Measurable G := by dsimp [G]; fun_prop
  have hGb : ∀ z, |G z| ≤ (2*C)^2 := by
    intro z
    have hb : |f (Function.update z.1 i (z.2 i))-f z.1| ≤ 2*C :=
      (abs_sub _ _).trans (by linarith [hC (Function.update z.1 i (z.2 i)), hC z.1])
    dsimp [G]
    rw [abs_of_nonneg (sq_nonneg _)]
    nlinarith [abs_le.mp hb]
  have hGi := (bounded_memLp_two (μ := (Measure.pi (fun _ : ι => μ)).prod
      (Measure.pi (fun _ : ι => μ))) hGm ((2*C)^2) hGb).integrable (by norm_num)
  rw [integral_prod _ hGi]
  apply integral_mono (integrable_coordinateVariance μ hf hC0 hC i) hGi.integral_prod_left
  intro v
  have he : (∫ w : ι → α, G (v,w) ∂Measure.pi (fun _ : ι => μ)) =
      ∫ u, (f (Function.update v i u)-f v)^2 ∂μ := by
    exact integral_comp_eval (μ := fun _ : ι => μ) (i := i)
      (f := fun u => (f (Function.update v i u)-f v)^2)
      (show Measurable (fun u => (f (Function.update v i u)-f v)^2) from by fun_prop).aestronglyMeasurable
  change coordinateVariance μ f i v ≤ ∫ w, G (v,w) ∂Measure.pi (fun _ : ι => μ)
  rw [he]
  exact variance_le_integral_square_sub μ (hf.comp (by fun_prop)) (f v)

theorem bounded_centered_square_lintegral {f : (ι → α) → ℝ} (hf : Measurable f)
    {C : ℝ} (hC0 : 0 ≤ C) (hC : ∀ v, |f v| ≤ C) :
    (∫⁻ v : ι → α, ENNReal.ofReal ((f v - ∫ w, f w ∂Measure.pi (fun _ : ι => μ))^2)
      ∂Measure.pi (fun _ : ι => μ)) ≤
      ∑ i : ι, ∫⁻ z : (ι → α) × (ι → α),
        ENNReal.ofReal ((f (Function.update z.1 i (z.2 i))-f z.1)^2)
        ∂(Measure.pi (fun _ : ι => μ)).prod (Measure.pi (fun _ : ι => μ)) := by
  have hv := ENNReal.ofReal_le_ofReal (bounded_efron_stein μ hf hC0 hC)
  rw [variance_eq_integral hf.aemeasurable] at hv
  have hm := bounded_memLp_two (μ := Measure.pi (fun _ : ι => μ)) hf C hC
  rw [ofReal_integral_eq_lintegral_ofReal (f := fun v => (f v - ∫ w, f w ∂Measure.pi (fun _ : ι => μ))^2) (hm.sub (memLp_const _)).integrable_sq
    (by filter_upwards [] with v; positivity)] at hv
  rw [ENNReal.ofReal_sum_of_nonneg (fun i _ => integral_nonneg (fun z => sq_nonneg _))] at hv
  apply hv.trans
  apply sum_le_sum
  intro i _
  have hm : MemLp (fun z : (ι → α) × (ι → α) =>
      f (Function.update z.1 i (z.2 i))-f z.1) 2
      ((Measure.pi (fun _ : ι => μ)).prod (Measure.pi (fun _ : ι => μ))) := by
    apply bounded_memLp_two (by fun_prop) (2*C)
    intro z
    exact (abs_sub _ _).trans (by linarith [hC (Function.update z.1 i (z.2 i)), hC z.1])
  rw [ofReal_integral_eq_lintegral_ofReal hm.integrable_sq
    (by filter_upwards [] with z; positivity)]

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/EfronStein.lean



namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory Finset Filter Topology
open scoped ENNReal

def clipReal (n : ℕ) (a : ℝ) : ℝ := max (-(n : ℝ)) (min a n)

@[fun_prop] lemma measurable_clipReal (n : ℕ) : Measurable (clipReal n) := by
  unfold clipReal
  fun_prop

lemma clipReal_bound (n : ℕ) (a : ℝ) : |clipReal n a| ≤ n := by
  apply abs_le.mpr
  constructor
  · exact le_max_left _ _
  · exact max_le (by have := Nat.cast_nonneg (α := ℝ) n; linarith) (min_le_right _ _)

lemma clipReal_lipschitz (n : ℕ) (a b : ℝ) : |clipReal n a-clipReal n b| ≤ |a-b| := by
  have h₁ := abs_max_sub_max_le_max (-(n : ℝ)) (min a n) (-(n : ℝ)) (min b n)
  have h₂ := abs_min_sub_min_le_max a (n : ℝ) b n
  simp only [sub_self, abs_zero, max_eq_right (abs_nonneg (min a (n : ℝ)-min b n))] at h₁
  simp only [sub_self, abs_zero, max_eq_left (abs_nonneg (a-b))] at h₂
  exact h₁.trans h₂

lemma clipReal_abs_le (n : ℕ) (a : ℝ) : |clipReal n a| ≤ |a| := by
  have h := clipReal_lipschitz n a 0
  have he : clipReal n 0 = 0 := by simp [clipReal]
  simpa only [he, sub_zero] using h

lemma clipReal_tendsto (a : ℝ) : Tendsto (fun n => clipReal n a) atTop (𝓝 a) := by
  obtain ⟨N,hN⟩ := exists_nat_ge |a|
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_ge_atTop N] with n hn
  have hna : |a| ≤ (n : ℝ) := hN.trans (by exact_mod_cast hn)
  have ha := abs_le.mp hna
  simp [clipReal, min_eq_left ha.2, max_eq_right ha.1]

theorem centered_square_lintegral_le_resampling {ι α : Type*} [Fintype ι] [DecidableEq ι]
    [MeasurableSpace α] (μ : Measure α) [IsProbabilityMeasure μ]
    {f : (ι → α) → ℝ} (hf : Measurable f)
    (hfi : Integrable f (Measure.pi (fun _ : ι => μ))) :
    (∫⁻ v : ι → α, ENNReal.ofReal ((f v - ∫ w, f w ∂Measure.pi (fun _ : ι => μ))^2)
      ∂Measure.pi (fun _ : ι => μ)) ≤
      ∑ i : ι, ∫⁻ z : (ι → α) × (ι → α),
        ENNReal.ofReal ((f (Function.update z.1 i (z.2 i))-f z.1)^2)
        ∂(Measure.pi (fun _ : ι => μ)).prod (Measure.pi (fun _ : ι => μ)) := by
  let P := Measure.pi (fun _ : ι => μ)
  let F := fun n v => clipReal n (f v)
  have hFm : ∀ n, Measurable (F n) := fun n => (measurable_clipReal n).comp hf
  have hmean : Tendsto (fun n => ∫ v, F n v ∂P) atTop (𝓝 (∫ v, f v ∂P)) := by
    apply tendsto_integral_of_dominated_convergence (fun v => |f v|)
      (fun n => (hFm n).aestronglyMeasurable) hfi.abs
    · intro n
      exact .of_forall (fun v => by simpa only [Real.norm_eq_abs] using clipReal_abs_le n (f v))
    · exact .of_forall (fun v => clipReal_tendsto (f v))
  let H := fun n v => ENNReal.ofReal ((F n v - ∫ w, F n w ∂P)^2)
  have hHm : ∀ n, Measurable (H n) := by intro n; dsimp [H]; fun_prop
  have hlim : ∀ v, Tendsto (fun n => H n v) atTop
      (𝓝 (ENNReal.ofReal ((f v - ∫ w, f w ∂P)^2))) := by
    intro v
    exact ENNReal.continuous_ofReal.continuousAt.tendsto.comp
      (((clipReal_tendsto (f v)).sub hmean).pow 2)
  let E := ∑ i : ι, ∫⁻ z : (ι → α) × (ι → α),
    ENNReal.ofReal ((f (Function.update z.1 i (z.2 i))-f z.1)^2) ∂P.prod P
  have hbound : ∀ n, (∫⁻ v, H n v ∂P) ≤ E := by
    intro n
    apply (bounded_centered_square_lintegral μ (hFm n) (Nat.cast_nonneg n)
      (fun v => clipReal_bound n (f v))).trans
    apply sum_le_sum
    intro i _
    apply lintegral_mono
    intro z
    apply ENNReal.ofReal_le_ofReal
    have h := clipReal_lipschitz n (f (Function.update z.1 i (z.2 i))) (f z.1)
    have hs := pow_le_pow_left₀ (abs_nonneg _) h 2
    simpa only [sq_abs] using hs
  change (∫⁻ v, ENNReal.ofReal ((f v - ∫ w, f w ∂P)^2) ∂P) ≤ E
  calc
    _ = ∫⁻ v, liminf (fun n => H n v) atTop ∂P :=
      lintegral_congr (fun v => (hlim v).liminf_eq.symm)
    _ ≤ liminf (fun n => ∫⁻ v, H n v ∂P) atTop := lintegral_liminf_le hHm
    _ ≤ E := by
      apply (liminf_le_liminf (.of_forall hbound)).trans_eq
      simp

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/FiniteProduct.lean



namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory Real Finset

abbrev LocalCoordinates (x : Vertex) (R : ℕ) := (e : ↥(localEdges x R)) → ℝ

noncomputable def extendLocalCoordinates (x : Vertex) (R : ℕ)
    (v : LocalCoordinates x R) : Environment := by
  classical
  exact fun e => if he : e ∈ localEdges x R then v ⟨e,he⟩ else 0

@[simp] lemma extendLocalCoordinates_apply (x : Vertex) (R : ℕ)
    (v : LocalCoordinates x R) (e : ↥(localEdges x R)) :
    extendLocalCoordinates x R v e = v e := by
  classical
  simp [extendLocalCoordinates, e.property]

@[fun_prop] lemma measurable_extendLocalCoordinates (x : Vertex) (R : ℕ) :
    Measurable (extendLocalCoordinates x R) := by
  classical
  apply measurable_pi_iff.mpr
  intro e
  by_cases he : e ∈ localEdges x R
  · simpa [extendLocalCoordinates, he] using (measurable_pi_apply (⟨e,he⟩ : ↥(localEdges x R)))
  · simp [extendLocalCoordinates, he]

noncomputable def finitePassageTime (x y : Vertex) (R : ℕ)
    (v : LocalCoordinates x R) : ℝ := localPassageTime (extendLocalCoordinates x R v) x y R

@[fun_prop] lemma measurable_finitePassageTime (x y : Vertex) (R : ℕ) :
    Measurable (finitePassageTime x y R) :=
  (measurable_localPassageTime x y R).comp (measurable_extendLocalCoordinates x R)

theorem finitePassageTime_restrict (x y : Vertex) (R : ℕ) (ω : Environment) :
    finitePassageTime x y R ((localEdges x R).restrict ω) = localPassageTime ω x y R := by
  apply localPassageTime_eq_of_agree
  intro e he
  exact extendLocalCoordinates_apply x R _ ⟨e,he⟩

theorem finitePassageTime_law (x y : Vertex) (R : ℕ) :
    Measure.map (localPassageTime · x y R) environmentLaw =
      Measure.map (finitePassageTime x y R)
        (Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)) := by
  rw [← Measure.infinitePi_map_restrict (fun _ : Edge => expMeasure 1),
    Measure.map_map (measurable_finitePassageTime x y R) (measurable_restrict _)]
  congr 1
  funext ω
  exact (finitePassageTime_restrict x y R ω).symm

theorem finitePassageTime_change_squared (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) (v w : LocalCoordinates x R) :
    (finitePassageTime x y R v - finitePassageTime x y R w)^2 ≤
      (R : ℝ) * ∑ e : ↥(localEdges x R), (v e - w e)^2 := by
  have h := localPassageTime_change_squared (extendLocalCoordinates x R w)
    (extendLocalCoordinates x R v) x y R hR
  rw [← Finset.sum_attach (localEdges x R)] at h
  simpa only [finitePassageTime, extendLocalCoordinates_apply, Finset.attach_eq_univ] using h

theorem finitePassageTime_lipschitz (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) :
    LipschitzWith ⟨sqrt R, sqrt_nonneg _⟩
      (fun v : EuclideanSpace ℝ ↥(localEdges x R) => finitePassageTime x y R v) := by
  apply LipschitzWith.of_dist_le_mul
  intro v w
  rw [Real.dist_eq]
  have h := finitePassageTime_change_squared x y R hR v w
  have hd : dist v w ^ 2 = ∑ e : ↥(localEdges x R), (v e-w e)^2 := by
    rw [dist_eq_norm, EuclideanSpace.norm_sq_eq]
    simp [Real.norm_eq_abs, sq_abs]
  rw [← hd] at h
  have hs := sq_sqrt (show 0 ≤ (R : ℝ) by positivity)
  change _ ≤ sqrt R * dist v w
  nlinarith [sq_abs (finitePassageTime x y R v-finitePassageTime x y R w),
    abs_nonneg (finitePassageTime x y R v-finitePassageTime x y R w),
    mul_nonneg (sqrt_nonneg (R : ℝ)) (dist_nonneg (x := v) (y := w))]

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/ResamplingMoment.lean



namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory Real Finset
open scoped ENNReal

noncomputable def upwardResampling (ω : Environment) (x y : Vertex) (R : ℕ)
    (e : Edge) (u : ℝ) : ℝ := by
  classical
  exact max (localPassageTime (Function.update ω e u) x y R -
    localPassageTime ω x y R) 0

@[fun_prop] lemma measurable_upwardResampling (ω : Environment) (x y : Vertex)
    (R : ℕ) (e : Edge) : Measurable (upwardResampling ω x y R e) := by
  classical
  unfold upwardResampling
  fun_prop

lemma upwardResampling_le (ω : Environment) (hω : ∀ e, 0 ≤ ω e)
    {x y : Vertex} {R : ℕ} (p : lattice.Walk x y) (hp : p.IsPath)
    (hl : p.length < R) (hm : pathCost ω p = localPassageTime ω x y R)
    (e : Edge) (u : ℝ) (hu : 0 ≤ u) :
    upwardResampling ω x y R e u ≤ if e ∈ pathEdges p then u else 0 := by
  classical
  have h := localPassageTime_one_edge_upper ω (Function.update ω e u) e
    (fun f hf => Function.update_of_ne hf _ _) p hp hl hm
  simp only [Function.update_self] at h
  unfold upwardResampling
  apply max_le
  · split_ifs at h ⊢ with he
    · linarith [hω e]
    · exact h
  · split_ifs <;> positivity

theorem upwardResampling_lmoment_le (ω : Environment) (hω : ∀ e, 0 ≤ ω e)
    {x y : Vertex} {R : ℕ} (p : lattice.Walk x y) (hp : p.IsPath)
    (hl : p.length < R) (hm : pathCost ω p = localPassageTime ω x y R)
    (e : Edge) (k : ℕ) (hk : 1 ≤ k) :
    (∫⁻ u, ENNReal.ofReal ((upwardResampling ω x y R e u)^k) ∂expMeasure 1) ≤
      if e ∈ pathEdges p then (k.factorial : ℝ≥0∞) else 0 := by
  classical
  by_cases he : e ∈ pathEdges p
  · rw [if_pos he, ← exponential_nat_lmoment k]
    apply lintegral_mono_ae
    filter_upwards [exponential_positive] with u hu
    apply ENNReal.ofReal_le_ofReal
    apply pow_le_pow_left₀ (by unfold upwardResampling; positivity)
    simpa [he] using upwardResampling_le ω hω p hp hl hm e u hu.le
  · rw [if_neg he]
    apply le_of_eq
    rw [← lintegral_zero (μ := expMeasure 1)]
    apply lintegral_congr_ae
    filter_upwards [exponential_positive] with u hu
    have hb := upwardResampling_le ω hω p hp hl hm e u hu.le
    simp only [if_neg he] at hb
    have hn : 0 ≤ upwardResampling ω x y R e u := by unfold upwardResampling; positivity
    rw [le_antisymm hb hn, zero_pow (by omega), ENNReal.ofReal_zero]

theorem sum_upwardResampling_lmoment (ω : Environment) (hω : ∀ e, 0 ≤ ω e)
    (x y : Vertex) (R : ℕ) (hR : latticeDistance x y < R)
    (k : ℕ) (hk : 1 ≤ k) :
    (∑ e ∈ localEdges x R,
      ∫⁻ u, ENNReal.ofReal ((upwardResampling ω x y R e u)^k) ∂expMeasure 1) ≤
      (k.factorial : ℝ≥0∞) * R := by
  classical
  obtain ⟨p,hp,hl,hm⟩ := local_geodesic_exists ω x y R hR
  have hsub : (pathEdges p).toFinset ⊆ localEdges x R := by
    intro e he
    exact mem_biUnion.mpr ⟨⟨y,p⟩,mem_localCandidates p hp hl,he⟩
  calc
    _ ≤ ∑ e ∈ localEdges x R, if e ∈ pathEdges p then (k.factorial : ℝ≥0∞) else 0 :=
      sum_le_sum (fun e _ => upwardResampling_lmoment_le ω hω p hp hl hm e k hk)
    _ = ∑ e ∈ (pathEdges p).toFinset, (k.factorial : ℝ≥0∞) := by
      rw [← sum_filter]
      congr 1
      ext e
      simp only [mem_filter, List.mem_toFinset]
      exact and_iff_right_of_imp (fun he => hsub (List.mem_toFinset.mpr he))
    _ = (p.length : ℝ≥0∞) * k.factorial := by
      rw [sum_const, nsmul_eq_mul, List.toFinset_card_of_nodup (pathEdges_nodup hp.isTrail),
        pathEdges_length]
    _ ≤ (k.factorial : ℝ≥0∞) * R := by
      rw [mul_comm]
      gcongr

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/ResamplingSymmetry.lean


namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory
open scoped ENNReal

variable {ι α : Type*} [Fintype ι] [DecidableEq ι] [MeasurableSpace α]
  (μ : Measure α) [IsProbabilityMeasure μ]

noncomputable def exchangeCoordinate (i : ι) (z : (ι → α) × (ι → α)) :
    (ι → α) × (ι → α) :=
  (Function.update z.1 i (z.2 i), Function.update z.2 i (z.1 i))

lemma exchangeCoordinate_preserving (i : ι) :
    MeasurePreserving (exchangeCoordinate i)
      ((Measure.pi (fun _ : ι => μ)).prod (Measure.pi (fun _ : ι => μ)))
      ((Measure.pi (fun _ : ι => μ)).prod (Measure.pi (fun _ : ι => μ))) := by
  have hA := measurePreserving_arrowProdEquivProdArrow α α ι (fun _ : ι => μ) (fun _ : ι => μ)
  let s := fun j : ι => if j = i then (Prod.swap : α × α → α × α) else id
  have hs : ∀ j, MeasurePreserving (s j) (μ.prod μ) (μ.prod μ) := by
    intro j
    by_cases hj : j = i
    · simpa [s, hj] using (Measure.measurePreserving_swap (μ := μ) (ν := μ))
    · simpa [s, hj] using (MeasurePreserving.id (μ.prod μ))
  have hp := measurePreserving_pi (fun _ : ι => μ.prod μ) (fun _ : ι => μ.prod μ) hs
  have h := hA.comp (hp.comp hA.symm)
  convert h using 1
  funext z
  apply Prod.ext <;> funext j <;>
    by_cases hj : j = i <;>
    simp [exchangeCoordinate, Function.comp_def, s, hj,
      MeasurableEquiv.arrowProdEquivProdArrow, Equiv.arrowProdEquivProdArrow]

omit [Fintype ι] [MeasurableSpace α] in
lemma exchangeCoordinate_first (i : ι) (z : (ι → α) × (ι → α)) :
    (exchangeCoordinate i z).1 = Function.update z.1 i (z.2 i) := rfl

omit [Fintype ι] [MeasurableSpace α] in
lemma exchangeCoordinate_resample (i : ι) (z : (ι → α) × (ι → α)) :
    Function.update (exchangeCoordinate i z).1 i ((exchangeCoordinate i z).2 i) = z.1 := by
  simp [exchangeCoordinate]

theorem resampling_positive_negative_lintegral (f : (ι → α) → ℝ) (hf : Measurable f)
    (i : ι) (k : ℕ) :
    (∫⁻ z : (ι → α) × (ι → α),
      ENNReal.ofReal ((max (f (Function.update z.1 i (z.2 i)) - f z.1) 0)^k)
      ∂(Measure.pi (fun _ : ι => μ)).prod (Measure.pi (fun _ : ι => μ))) =
    (∫⁻ z : (ι → α) × (ι → α),
      ENNReal.ofReal ((max (f z.1 - f (Function.update z.1 i (z.2 i))) 0)^k)
      ∂(Measure.pi (fun _ : ι => μ)).prod (Measure.pi (fun _ : ι => μ))) := by
  let H := fun z : (ι → α) × (ι → α) =>
    ENNReal.ofReal ((max (f (Function.update z.1 i (z.2 i)) - f z.1) 0)^k)
  have hH : Measurable H := by dsimp [H]; fun_prop
  have he := lintegral_map (μ := (Measure.pi (fun _ : ι => μ)).prod (Measure.pi (fun _ : ι => μ))) hH (exchangeCoordinate_preserving μ i).measurable
  rw [(exchangeCoordinate_preserving μ i).map_eq] at he
  rw [he]
  apply lintegral_congr
  intro z
  dsimp [H]
  rw [exchangeCoordinate_resample, exchangeCoordinate_first]

lemma abs_sub_pow_split (a b : ℝ) (k : ℕ) (hk : 1 ≤ k) :
    |a-b|^k = (max (a-b) 0)^k + (max (b-a) 0)^k := by
  rcases le_total b a with h | h
  · rw [abs_of_nonneg (sub_nonneg.mpr h), max_eq_left (sub_nonneg.mpr h),
      max_eq_right (sub_nonpos.mpr h), zero_pow (by omega), add_zero]
  · rw [abs_of_nonpos (sub_nonpos.mpr h), max_eq_right (sub_nonpos.mpr h),
      max_eq_left (sub_nonneg.mpr h), zero_pow (by omega), zero_add, neg_sub]

theorem resampling_absolute_lintegral (f : (ι → α) → ℝ) (hf : Measurable f)
    (i : ι) (k : ℕ) (hk : 1 ≤ k) :
    (∫⁻ z : (ι → α) × (ι → α),
      ENNReal.ofReal (|f (Function.update z.1 i (z.2 i)) - f z.1|^k)
      ∂(Measure.pi (fun _ : ι => μ)).prod (Measure.pi (fun _ : ι => μ))) =
    2 * (∫⁻ z : (ι → α) × (ι → α),
      ENNReal.ofReal ((max (f (Function.update z.1 i (z.2 i)) - f z.1) 0)^k)
      ∂(Measure.pi (fun _ : ι => μ)).prod (Measure.pi (fun _ : ι => μ))) := by
  have he (a b : ℝ) : ENNReal.ofReal (|a-b|^k) =
      ENNReal.ofReal ((max (a-b) 0)^k) + ENNReal.ofReal ((max (b-a) 0)^k) := by
    rw [abs_sub_pow_split a b k hk, ENNReal.ofReal_add (by positivity) (by positivity)]
  simp_rw [he]
  rw [lintegral_add_left (by fun_prop),
    ← resampling_positive_negative_lintegral μ f hf i k, two_mul]

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/FiniteResampling.lean




namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory Real Finset
open scoped ENNReal

lemma extendLocalCoordinates_update (x : Vertex) (R : ℕ)
    (v : LocalCoordinates x R) (e : ↥(localEdges x R)) (u : ℝ) :
    extendLocalCoordinates x R (Function.update v e u) =
      Function.update (extendLocalCoordinates x R v) e.val u := by
  classical
  funext f
  by_cases hf : f = e.val
  · subst f
    simp [extendLocalCoordinates, e.property]
  · by_cases hm : f ∈ localEdges x R
    · have hne : (⟨f,hm⟩ : ↥(localEdges x R)) ≠ e := by
        intro h
        exact hf (congrArg Subtype.val h)
      simp [extendLocalCoordinates, hm, Function.update_of_ne hf, Function.update_of_ne hne]
    · simp [extendLocalCoordinates, hm, Function.update_of_ne hf]

lemma finite_upward_moment_sum (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) (v : LocalCoordinates x R) (hv : ∀ e, 0 ≤ v e)
    (k : ℕ) (hk : 1 ≤ k) :
    (∑ e : ↥(localEdges x R), ∫⁻ u,
      ENNReal.ofReal ((max (finitePassageTime x y R (Function.update v e u) -
        finitePassageTime x y R v) 0)^k) ∂expMeasure 1) ≤ (k.factorial : ℝ≥0∞)*R := by
  classical
  have hn : ∀ e, 0 ≤ extendLocalCoordinates x R v e := by
    intro e
    unfold extendLocalCoordinates
    split_ifs with he
    · exact hv ⟨e,he⟩
    · exact le_rfl
  have h := sum_upwardResampling_lmoment (extendLocalCoordinates x R v) hn x y R hR k hk
  rw [← sum_attach (localEdges x R)] at h
  simpa only [attach_eq_univ, finitePassageTime, extendLocalCoordinates_update, upwardResampling]
    using h

lemma finite_coordinates_nonnegative (x : Vertex) (R : ℕ) :
    ∀ᵐ v ∂Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1), ∀ e, 0 ≤ v e := by
  rw [ae_all_iff]
  intro e
  exact ((measurePreserving_eval (fun _ : ↥(localEdges x R) => expMeasure 1) e).quasiMeasurePreserving.ae
    exponential_positive).mono (fun _ h => h.le)

theorem finite_positive_resampling_lmoment (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) (k : ℕ) (hk : 1 ≤ k) :
    (∑ e : ↥(localEdges x R), ∫⁻ z : LocalCoordinates x R × LocalCoordinates x R,
      ENNReal.ofReal ((max (finitePassageTime x y R (Function.update z.1 e (z.2 e)) -
        finitePassageTime x y R z.1) 0)^k)
      ∂(Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)).prod
        (Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1))) ≤
      (k.factorial : ℝ≥0∞)*R := by
  classical
  let μ := Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)
  have he : ∀ e : ↥(localEdges x R),
      (∫⁻ z : LocalCoordinates x R × LocalCoordinates x R,
        ENNReal.ofReal ((max (finitePassageTime x y R (Function.update z.1 e (z.2 e)) -
          finitePassageTime x y R z.1) 0)^k) ∂μ.prod μ) =
      ∫⁻ v, ∫⁻ u, ENNReal.ofReal ((max
        (finitePassageTime x y R (Function.update v e u) - finitePassageTime x y R v) 0)^k)
        ∂expMeasure 1 ∂μ := by
    intro e
    rw [lintegral_prod _ (by fun_prop)]
    apply lintegral_congr
    intro v
    have hm := lintegral_map (μ := μ)
      (show Measurable (fun u : ℝ => ENNReal.ofReal ((max
        (finitePassageTime x y R (Function.update v e u) - finitePassageTime x y R v) 0)^k))
          from by fun_prop) (measurable_pi_apply e)
    rw [(measurePreserving_eval (fun _ : ↥(localEdges x R) => expMeasure 1) e).map_eq] at hm
    exact hm.symm
  change (∑ e, ∫⁻ z : LocalCoordinates x R × LocalCoordinates x R,
    ENNReal.ofReal ((max (finitePassageTime x y R (Function.update z.1 e (z.2 e)) -
      finitePassageTime x y R z.1) 0)^k) ∂μ.prod μ) ≤ _
  simp_rw [he]
  rw [← lintegral_finsetSum _ (fun e _ => by fun_prop)]
  calc
    _ ≤ ∫⁻ _ : LocalCoordinates x R, (k.factorial : ℝ≥0∞)*R ∂μ := by
      apply lintegral_mono_ae
      filter_upwards [finite_coordinates_nonnegative x R] with v hv
      exact finite_upward_moment_sum x y R hR v hv k hk
    _ = _ := by simp [μ]

theorem finite_absolute_resampling_lmoment (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) (k : ℕ) (hk : 1 ≤ k) :
    (∑ e : ↥(localEdges x R), ∫⁻ z : LocalCoordinates x R × LocalCoordinates x R,
      ENNReal.ofReal (|finitePassageTime x y R (Function.update z.1 e (z.2 e)) -
        finitePassageTime x y R z.1|^k)
      ∂(Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)).prod
        (Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1))) ≤
      2 * (k.factorial : ℝ≥0∞)*R := by
  classical
  simp_rw [resampling_absolute_lintegral (expMeasure 1) (finitePassageTime x y R)
    (measurable_finitePassageTime x y R) _ k hk, ← mul_sum]
  calc
    _ ≤ 2*((k.factorial : ℝ≥0∞)*R) := by
      gcongr
      exact finite_positive_resampling_lmoment x y R hR k hk
    _ = _ := (mul_assoc _ _ _).symm

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/PassageVariance.lean




namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory Real Finset
open scoped ENNReal

lemma integrable_finitePassageTime (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) :
    Integrable (finitePassageTime x y R)
      (Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)) := by
  have h₁ := integrable_map_measure (μ := environmentLaw) (g := (id : ℝ → ℝ))
    aestronglyMeasurable_id (measurable_localPassageTime x y R).aemeasurable
  have h₂ := integrable_map_measure (μ := Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)) (g := (id : ℝ → ℝ))
    aestronglyMeasurable_id (measurable_finitePassageTime x y R).aemeasurable
  rw [finitePassageTime_law] at h₁
  exact h₂.mp (h₁.mpr (integrable_localPassageTime x y R hR))

theorem finitePassageTime_centered_lmoment (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) :
    (∫⁻ v : LocalCoordinates x R, ENNReal.ofReal
      ((finitePassageTime x y R v - ∫ w, finitePassageTime x y R w
        ∂Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1))^2)
      ∂Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)) ≤ 4*(R : ℝ≥0∞) := by
  classical
  apply (centered_square_lintegral_le_resampling (expMeasure 1)
    (measurable_finitePassageTime x y R) (integrable_finitePassageTime x y R hR)).trans
  have h := finite_absolute_resampling_lmoment x y R hR 2 (by omega)
  norm_num [sq_abs] at h
  exact h

lemma finitePassageTime_mean (x y : Vertex) (R : ℕ) :
    (∫ v, finitePassageTime x y R v
      ∂Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)) =
    ∫ ω, localPassageTime ω x y R ∂environmentLaw := by
  have h₁ := integral_map (μ := environmentLaw)
    (measurable_localPassageTime x y R).aemeasurable (f := (id : ℝ → ℝ)) aestronglyMeasurable_id
  have h₂ := integral_map (μ := Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1))
    (measurable_finitePassageTime x y R).aemeasurable (f := (id : ℝ → ℝ)) aestronglyMeasurable_id
  rw [finitePassageTime_law] at h₁
  exact h₂.symm.trans h₁

theorem localPassageTime_centered_lmoment (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) :
    (∫⁻ ω : Environment, ENNReal.ofReal
      ((localPassageTime ω x y R - ∫ η, localPassageTime η x y R ∂environmentLaw)^2)
      ∂environmentLaw) ≤ 4*(R : ℝ≥0∞) := by
  let g := fun a : ℝ => ENNReal.ofReal
    ((a - ∫ η, localPassageTime η x y R ∂environmentLaw)^2)
  have hg : Measurable g := by dsimp [g]; fun_prop
  have h₁ := lintegral_map (μ := environmentLaw) hg (measurable_localPassageTime x y R)
  have h₂ := lintegral_map
    (μ := Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)) hg
    (measurable_finitePassageTime x y R)
  rw [finitePassageTime_law] at h₁
  have he := h₁.symm.trans h₂
  change (∫⁻ ω, g (localPassageTime ω x y R) ∂environmentLaw) ≤ _
  rw [he]
  dsimp [g]
  rw [← finitePassageTime_mean]
  exact finitePassageTime_centered_lmoment x y R hR

lemma centered_square_markov {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    (f : Ω → ℝ) (hf : Measurable f) (s : ℝ) (hs : 0 < s) :
    μ {v | s ≤ |f v - ∫ w, f w ∂μ|} ≤
      (∫⁻ v, ENNReal.ofReal ((f v - ∫ w, f w ∂μ)^2) ∂μ) / ENNReal.ofReal (s^2) := by
  have hm := meas_ge_le_lintegral_div (μ := μ)
    (f := fun v => ENNReal.ofReal ((f v - ∫ w, f w ∂μ)^2))
    (by fun_prop) (ε := ENNReal.ofReal (s^2)) (by positivity) ENNReal.ofReal_ne_top
  apply (measure_mono (show {v | s ≤ |f v - ∫ w, f w ∂μ|} ⊆
      {v | ENNReal.ofReal (s^2) ≤ ENNReal.ofReal ((f v - ∫ w, f w ∂μ)^2)} from ?_)).trans hm
  intro v hv
  apply ENNReal.ofReal_le_ofReal
  have h := pow_le_pow_left₀ hs.le hv 2
  simpa only [sq_abs] using h

lemma sqrt_scale_ratio (R : ℕ) (hR : 0 < R) (t : ℝ) :
    (4*(R : ℝ≥0∞)) / ENNReal.ofReal ((t*sqrt R)^2) = 4/ENNReal.ofReal (t^2) := by
  rw [mul_pow, sq_sqrt (Nat.cast_nonneg R), ENNReal.ofReal_mul (sq_nonneg t),
    ENNReal.ofReal_natCast]
  exact ENNReal.mul_div_mul_right _ _ (by exact_mod_cast hR.ne') (by finiteness)

theorem finitePassageTime_centered_sqrt_tail (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) (t : ℝ) (ht : 0 < t) :
    (Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1))
      {v | t*sqrt R ≤ |finitePassageTime x y R v - ∫ w, finitePassageTime x y R w
        ∂Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)|} ≤
      4/ENNReal.ofReal (t^2) := by
  have hpos : 0 < R := lt_of_le_of_lt (Nat.zero_le _) hR
  have hs : 0 < t*sqrt R := mul_pos ht (sqrt_pos.mpr (by exact_mod_cast hpos))
  apply (centered_square_markov _ _ (measurable_finitePassageTime x y R) _ hs).trans
  calc
    _ ≤ (4*(R : ℝ≥0∞))/ENNReal.ofReal ((t*sqrt R)^2) := by
      gcongr
      exact finitePassageTime_centered_lmoment x y R hR
    _ = _ := sqrt_scale_ratio R hpos t

theorem localPassageTime_centered_sqrt_tail (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) (t : ℝ) (ht : 0 < t) :
    environmentLaw {ω | t*sqrt R ≤ |localPassageTime ω x y R -
      ∫ η, localPassageTime η x y R ∂environmentLaw|} ≤ 4/ENNReal.ofReal (t^2) := by
  have hpos : 0 < R := lt_of_le_of_lt (Nat.zero_le _) hR
  have hs : 0 < t*sqrt R := mul_pos ht (sqrt_pos.mpr (by exact_mod_cast hpos))
  apply (centered_square_markov _ _ (measurable_localPassageTime x y R) _ hs).trans
  calc
    _ ≤ (4*(R : ℝ≥0∞))/ENNReal.ofReal ((t*sqrt R)^2) := by
      gcongr
      exact localPassageTime_centered_lmoment x y R hR
    _ = _ := sqrt_scale_ratio R hpos t

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/ExponentialIncrement.lean



namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory Real
open scoped ENNReal

lemma exponential_weighted_density (a x : ℝ) (ha : a < 1) :
    exponentialPDF 1 x * ENNReal.ofReal (exp (a*x)) =
      ENNReal.ofReal (1/(1-a)) * exponentialPDF (1-a) x := by
  by_cases hx : 0 ≤ x
  · rw [exponentialPDF_of_nonneg hx, exponentialPDF_of_nonneg hx,
      ← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (by positivity)]
    congr 1
    simp only [one_mul]
    rw [← exp_add]
    have he : -x + a*x = -((1-a)*x) := by ring
    rw [he]
    field_simp [show 1-a ≠ 0 by linarith]
  · rw [exponentialPDF_of_neg (lt_of_not_ge hx),
      exponentialPDF_of_neg (lt_of_not_ge hx)]
    simp

theorem exponential_lmoment (a : ℝ) (ha : a < 1) :
    (∫⁻ x, ENNReal.ofReal (exp (a*x)) ∂expMeasure 1) = ENNReal.ofReal (1/(1-a)) := by
  change (∫⁻ x, ENNReal.ofReal (exp (a*x)) ∂volume.withDensity (exponentialPDF 1)) = _
  rw [lintegral_withDensity_eq_lintegral_mul volume (by unfold exponentialPDF; fun_prop)
    (by fun_prop)]
  simp only [Pi.mul_apply, exponential_weighted_density a _ ha]
  rw [lintegral_const_mul _ (by unfold exponentialPDF; fun_prop),
    lintegral_exponentialPDF_eq_one (by linarith : 0 < 1-a), mul_one]

lemma integrable_exponential (a : ℝ) (ha : a < 1) :
    Integrable (fun x => exp (a*x)) (expMeasure 1) := by
  apply (lintegral_ofReal_ne_top_iff_integrable (by fun_prop)
    (by filter_upwards [] with x; positivity)).mp
  rw [exponential_lmoment a ha]
  exact ENNReal.ofReal_ne_top

theorem integral_exponential (a : ℝ) (ha : a < 1) :
    (∫ x, exp (a*x) ∂expMeasure 1) = 1/(1-a) := by
  rw [integral_eq_lintegral_of_nonneg_ae
    (by filter_upwards [] with x; positivity) (by fun_prop), exponential_lmoment a ha,
    ENNReal.toReal_ofReal (by positivity)]

lemma exponential_increment_square (a u : ℝ) :
    (exp (a*u)-1)^2 = exp ((2*a)*u)-2*exp (a*u)+1 := by
  rw [show (2*a)*u = a*u+a*u by ring, exp_add]
  ring

lemma integrable_exponential_increment_square (a : ℝ) (ha : 2*a < 1) :
    Integrable (fun u => (exp (a*u)-1)^2) (expMeasure 1) := by
  simp_rw [exponential_increment_square]
  exact ((integrable_exponential (2*a) ha).sub
    ((integrable_exponential a (by linarith)).const_mul 2)).add (integrable_const 1)

theorem integral_exponential_increment_square (a : ℝ) (ha : 2*a < 1) :
    (∫ u, (exp (a*u)-1)^2 ∂expMeasure 1) =
      2*a^2/((1-2*a)*(1-a)) := by
  simp_rw [exponential_increment_square]
  rw [integral_add (f := fun u => exp ((2*a)*u)-2*exp (a*u)) (g := fun _ => (1 : ℝ)) ((integrable_exponential (2*a) ha).sub
      ((integrable_exponential a (by linarith)).const_mul 2)) (integrable_const 1),
    integral_sub (f := fun u => exp ((2*a)*u)) (g := fun u => 2*exp (a*u)) (integrable_exponential (2*a) ha)
      ((integrable_exponential a (by linarith)).const_mul 2), integral_const_mul,
    integral_exponential (2*a) ha, integral_exponential a (by linarith)]
  simp only [integral_const, probReal_univ, smul_eq_mul, one_mul]
  field_simp [show 1-a ≠ 0 by linarith, show 1-2*a ≠ 0 by linarith]
  ring

theorem exponential_half_increment_square_le (a : ℝ) (ha : |a| ≤ 1/2) :
    (∫⁻ u, ENNReal.ofReal ((exp (a*u/2)-1)^2) ∂expMeasure 1) ≤
      ENNReal.ofReal (2*a^2) := by
  have hb := abs_le.mp ha
  have hp : 2*(a/2) < 1 := by linarith
  have he (u : ℝ) : a*u/2 = (a/2)*u := by ring
  simp_rw [he]
  rw [← ofReal_integral_eq_lintegral_ofReal (integrable_exponential_increment_square (a/2) hp)
    (by filter_upwards [] with u; positivity), integral_exponential_increment_square (a/2) hp]
  apply ENNReal.ofReal_le_ofReal
  have hd : 0 < (1-2*(a/2))*(1-a/2) := mul_pos (by linarith) (by linarith)
  apply (div_le_iff₀ hd).mpr
  have hden : (3/8 : ℝ) ≤ (1-2*(a/2))*(1-a/2) := by nlinarith
  nlinarith [mul_nonneg (sq_nonneg a) (sub_nonneg.mpr hden)]

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/ResamplingTransform.lean



namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory Real Finset
open scoped ENNReal

theorem sum_upwardResampling_transform (ω : Environment) (hω : ∀ e, 0 ≤ ω e)
    (x y : Vertex) (R : ℕ) (hR : latticeDistance x y < R)
    (φ : ℝ → ℝ≥0∞) (hφ : MonotoneOn φ (Set.Ici 0)) (hzero : φ 0 = 0) :
    (∑ e ∈ localEdges x R, ∫⁻ u, φ (upwardResampling ω x y R e u) ∂expMeasure 1) ≤
      (∫⁻ u, φ u ∂expMeasure 1) * R := by
  classical
  obtain ⟨p,hp,hl,hm⟩ := local_geodesic_exists ω x y R hR
  have hsub : (pathEdges p).toFinset ⊆ localEdges x R := by
    intro e he
    exact mem_biUnion.mpr ⟨⟨y,p⟩, mem_localCandidates p hp hl, he⟩
  have he : ∀ e, (∫⁻ u, φ (upwardResampling ω x y R e u) ∂expMeasure 1) ≤
      if e ∈ pathEdges p then ∫⁻ u, φ u ∂expMeasure 1 else 0 := by
    intro e
    by_cases he : e ∈ pathEdges p
    · rw [if_pos he]
      apply lintegral_mono_ae
      filter_upwards [exponential_positive] with u hu
      apply hφ (by change 0 ≤ upwardResampling ω x y R e u; unfold upwardResampling; positivity) hu.le
      simpa only [if_pos he] using upwardResampling_le ω hω p hp hl hm e u hu.le
    · rw [if_neg he, ← lintegral_zero (μ := expMeasure 1)]
      apply lintegral_mono_ae
      filter_upwards [exponential_positive] with u hu
      have hb := upwardResampling_le ω hω p hp hl hm e u hu.le
      simp only [if_neg he] at hb
      have hn : 0 ≤ upwardResampling ω x y R e u := by unfold upwardResampling; positivity
      rw [le_antisymm hb hn, hzero]
  calc
    _ ≤ ∑ e ∈ localEdges x R, if e ∈ pathEdges p then ∫⁻ u, φ u ∂expMeasure 1 else 0 :=
      sum_le_sum (fun e _ => he e)
    _ = ∑ e ∈ (pathEdges p).toFinset, ∫⁻ u, φ u ∂expMeasure 1 := by
      rw [← sum_filter]
      congr 1
      ext e
      simp only [mem_filter, List.mem_toFinset]
      exact and_iff_right_of_imp (fun he => hsub (List.mem_toFinset.mpr he))
    _ = (p.length : ℝ≥0∞) * ∫⁻ u, φ u ∂expMeasure 1 := by
      rw [sum_const, nsmul_eq_mul, List.toFinset_card_of_nodup (pathEdges_nodup hp.isTrail),
        pathEdges_length]
    _ ≤ (∫⁻ u, φ u ∂expMeasure 1)*R := by
      rw [mul_comm]
      gcongr

lemma exponential_increment_monotone (a : ℝ) :
    MonotoneOn (fun u => ENNReal.ofReal ((exp (a*u/2)-1)^2)) (Set.Ici 0) := by
  intro u hu v hv huv
  change 0 ≤ u at hu
  change 0 ≤ v at hv
  apply ENNReal.ofReal_le_ofReal
  rcases le_total 0 a with ha | ha
  · have he : exp (a*u/2) ≤ exp (a*v/2) := exp_le_exp.mpr (by nlinarith)
    have h1 : 1 ≤ exp (a*u/2) := one_le_exp_iff.mpr (by nlinarith)
    nlinarith
  · have he : exp (a*v/2) ≤ exp (a*u/2) := exp_le_exp.mpr (by nlinarith)
    have h1 : exp (a*u/2) ≤ 1 := exp_le_one_iff.mpr (by nlinarith)
    nlinarith

theorem sum_upwardResampling_exponential (ω : Environment) (hω : ∀ e, 0 ≤ ω e)
    (x y : Vertex) (R : ℕ) (hR : latticeDistance x y < R)
    (a : ℝ) (ha : |a| ≤ 1/2) :
    (∑ e ∈ localEdges x R, ∫⁻ u, ENNReal.ofReal
      ((exp (a * upwardResampling ω x y R e u / 2)-1)^2) ∂expMeasure 1) ≤
      ENNReal.ofReal (2*a^2) * R := by
  apply (sum_upwardResampling_transform ω hω x y R hR _ (exponential_increment_monotone a)
    (by simp)).trans
  gcongr
  exact exponential_half_increment_square_le a ha

theorem finite_upward_exponential_sum (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) (v : LocalCoordinates x R) (hv : ∀ e, 0 ≤ v e)
    (a : ℝ) (ha : |a| ≤ 1/2) :
    (∑ e : ↥(localEdges x R), ∫⁻ u, ENNReal.ofReal
      ((exp (a * max (finitePassageTime x y R (Function.update v e u) -
        finitePassageTime x y R v) 0 / 2)-1)^2) ∂expMeasure 1) ≤
      ENNReal.ofReal (2*a^2) * R := by
  classical
  have hn : ∀ e, 0 ≤ extendLocalCoordinates x R v e := by
    intro e
    unfold extendLocalCoordinates
    split_ifs with he
    · exact hv ⟨e,he⟩
    · exact le_rfl
  have h := sum_upwardResampling_exponential (extendLocalCoordinates x R v) hn x y R hR a ha
  rw [← sum_attach (localEdges x R)] at h
  simpa only [attach_eq_univ, finitePassageTime, extendLocalCoordinates_update, upwardResampling]
    using h

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/ExponentialEnergy.lean


namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory Real Finset
open scoped ENNReal

lemma exponential_square_difference (a b t : ℝ) :
    (exp (t*b/2)-exp (t*a/2))^2 = exp (t*a)*(exp (t*(b-a)/2)-1)^2 := by
  have h₁ : exp (t*b/2) = exp (t*a/2)*exp (t*(b-a)/2) := by
    rw [← exp_add]
    congr 1
    ring
  have h₂ : exp (t*a) = exp (t*a/2)^2 := by
    rw [pow_two, ← exp_add]
    congr 1
    ring
  rw [h₁, h₂]
  ring

lemma exponential_square_difference_split (a b t : ℝ) :
    (exp (t*b/2)-exp (t*a/2))^2 =
      exp (t*a)*(exp (t*max (b-a) 0/2)-1)^2 +
      exp (t*b)*(exp (t*max (a-b) 0/2)-1)^2 := by
  rcases le_total a b with h | h
  · rw [max_eq_left (sub_nonneg.mpr h), max_eq_right (sub_nonpos.mpr h)]
    simp only [mul_zero, zero_div, exp_zero, sub_self, zero_pow (by omega : 2 ≠ 0),
      mul_zero, add_zero]
    exact exponential_square_difference a b t
  · rw [max_eq_left (sub_nonneg.mpr h), max_eq_right (sub_nonpos.mpr h)]
    simp only [mul_zero, zero_div, exp_zero, sub_self, zero_pow (by omega : 2 ≠ 0),
      mul_zero, zero_add]
    rw [sub_sq_comm]
    exact exponential_square_difference b a t

theorem exponential_resampling_energy_split {ι : Type*} [Fintype ι] [DecidableEq ι]
    (μ : Measure ℝ) [IsProbabilityMeasure μ] (f : (ι → ℝ) → ℝ) (hf : Measurable f)
    (i : ι) (a : ℝ) :
    (∫⁻ z : (ι → ℝ) × (ι → ℝ), ENNReal.ofReal
      ((exp (a*f (Function.update z.1 i (z.2 i))/2)-exp (a*f z.1/2))^2)
      ∂(Measure.pi (fun _ : ι => μ)).prod (Measure.pi (fun _ : ι => μ))) =
    2 * (∫⁻ z : (ι → ℝ) × (ι → ℝ), ENNReal.ofReal
      (exp (a*f z.1)*(exp (a*max (f (Function.update z.1 i (z.2 i))-f z.1) 0/2)-1)^2)
      ∂(Measure.pi (fun _ : ι => μ)).prod (Measure.pi (fun _ : ι => μ))) := by
  let P := (Measure.pi (fun _ : ι => μ)).prod (Measure.pi (fun _ : ι => μ))
  let H := fun z : (ι → ℝ) × (ι → ℝ) => ENNReal.ofReal
    (exp (a*f z.1)*(exp (a*max (f (Function.update z.1 i (z.2 i))-f z.1) 0/2)-1)^2)
  have hH : Measurable H := by dsimp [H]; fun_prop
  have hswap := lintegral_map (μ := P) hH (exchangeCoordinate_preserving μ i).measurable
  rw [(exchangeCoordinate_preserving μ i).map_eq] at hswap
  have he (x y : ℝ) : ENNReal.ofReal ((exp (a*y/2)-exp (a*x/2))^2) =
      ENNReal.ofReal (exp (a*x)*(exp (a*max (y-x) 0/2)-1)^2) +
      ENNReal.ofReal (exp (a*y)*(exp (a*max (x-y) 0/2)-1)^2) := by
    rw [exponential_square_difference_split, ENNReal.ofReal_add (by positivity) (by positivity)]
  simp_rw [he]
  rw [lintegral_add_left (by fun_prop)]
  have hb : (∫⁻ z, ENNReal.ofReal
      (exp (a*f (Function.update z.1 i (z.2 i)))*
        (exp (a*max (f z.1-f (Function.update z.1 i (z.2 i))) 0/2)-1)^2) ∂P) =
      ∫⁻ z, H z ∂P := by
    rw [hswap]
    apply lintegral_congr
    intro z
    dsimp [H]
    rw [exchangeCoordinate_resample, exchangeCoordinate_first]
  change (∫⁻ z, H z ∂P) + _ = 2*(∫⁻ z, H z ∂P)
  rw [hb, two_mul]

theorem finite_exponential_forward_energy (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) (a : ℝ) (ha : |a| ≤ 1/2) :
    (∑ e : ↥(localEdges x R), ∫⁻ z : LocalCoordinates x R × LocalCoordinates x R,
      ENNReal.ofReal (exp (a*finitePassageTime x y R z.1) *
        (exp (a*max (finitePassageTime x y R (Function.update z.1 e (z.2 e))-
          finitePassageTime x y R z.1) 0/2)-1)^2)
      ∂(Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)).prod
        (Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1))) ≤
    (ENNReal.ofReal (2*a^2)*R) *
      ∫⁻ v, ENNReal.ofReal (exp (a*finitePassageTime x y R v))
        ∂Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1) := by
  classical
  let P := Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)
  let F := finitePassageTime x y R
  let K := fun v e u => ENNReal.ofReal ((exp (a*max (F (Function.update v e u)-F v) 0/2)-1)^2)
  have he : ∀ e : ↥(localEdges x R),
      (∫⁻ z : LocalCoordinates x R × LocalCoordinates x R,
        ENNReal.ofReal (exp (a*F z.1))*K z.1 e (z.2 e) ∂P.prod P) =
      ∫⁻ v, ENNReal.ofReal (exp (a*F v))*(∫⁻ u, K v e u ∂expMeasure 1) ∂P := by
    intro e
    rw [lintegral_prod _ (by dsimp [K,F]; fun_prop)]
    apply lintegral_congr
    intro v
    dsimp only
    rw [lintegral_const_mul _ (show Measurable (fun w : LocalCoordinates x R => K v e (w e)) from by dsimp [K,F]; fun_prop)]
    congr 1
    have h := lintegral_map (μ := P) (show Measurable (K v e) from by dsimp [K,F]; fun_prop)
      (measurable_pi_apply e)
    rw [(measurePreserving_eval (fun _ : ↥(localEdges x R) => expMeasure 1) e).map_eq] at h
    exact h.symm
  simp_rw [ENNReal.ofReal_mul (exp_pos _).le]
  change (∑ e, ∫⁻ z : LocalCoordinates x R × LocalCoordinates x R,
    ENNReal.ofReal (exp (a*F z.1))*K z.1 e (z.2 e) ∂P.prod P) ≤ _
  simp_rw [he]
  rw [← lintegral_finsetSum _ (fun e _ => by dsimp [K,F]; fun_prop)]
  simp_rw [← mul_sum]
  calc
    _ ≤ ∫⁻ v, ENNReal.ofReal (exp (a*F v))*(ENNReal.ofReal (2*a^2)*R) ∂P := by
      apply lintegral_mono_ae
      filter_upwards [finite_coordinates_nonnegative x R] with v hv
      gcongr
      exact finite_upward_exponential_sum x y R hR v hv a ha
    _ = _ := by
      simp_rw [mul_comm _ (ENNReal.ofReal (2*a^2)*R)]
      exact lintegral_const_mul _ (by dsimp [F]; fun_prop)

theorem finite_exponential_resampling_energy (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) (a : ℝ) (ha : |a| ≤ 1/2) :
    (∑ e : ↥(localEdges x R), ∫⁻ z : LocalCoordinates x R × LocalCoordinates x R,
      ENNReal.ofReal ((exp (a*finitePassageTime x y R (Function.update z.1 e (z.2 e))/2) -
        exp (a*finitePassageTime x y R z.1/2))^2)
      ∂(Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)).prod
        (Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1))) ≤
    (ENNReal.ofReal (4*a^2)*R) *
      ∫⁻ v, ENNReal.ofReal (exp (a*finitePassageTime x y R v))
        ∂Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1) := by
  classical
  simp_rw [exponential_resampling_energy_split (expMeasure 1) (finitePassageTime x y R)
    (measurable_finitePassageTime x y R), ← mul_sum]
  have h := finite_exponential_forward_energy x y R hR a ha
  calc
    _ ≤ 2*((ENNReal.ofReal (2*a^2)*R)*
      ∫⁻ v, ENNReal.ofReal (exp (a*finitePassageTime x y R v))
        ∂Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)) := by
      gcongr
    _ = _ := by
      have he : (2 : ℝ≥0∞)*ENNReal.ofReal (2*a^2) = ENNReal.ofReal (4*a^2) := by
        rw [← ENNReal.ofReal_ofNat, ← ENNReal.ofReal_mul (by norm_num : (0 : ℝ) ≤ 2)]
        congr 1
        ring
      simp only [← mul_assoc, he]

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/PassageMGF.lean




namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory Real Finset
open scoped ENNReal

lemma integrable_localPassageTime_exp (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) (a : ℝ) (ha : a ≤ 1/2) :
    Integrable (fun ω => exp (a*localPassageTime ω x y R)) environmentLaw := by
  obtain ⟨p,hp,hl⟩ := coordinate_path x y
  apply (integrable_trail_exp p hp.isTrail).mono' (by fun_prop)
  filter_upwards [all_edge_weights_positive] with ω hω
  rw [Real.norm_eq_abs, abs_of_pos (exp_pos _)]
  apply exp_le_exp.mpr
  have hn := (passageTime_nonneg ω (fun e => (hω e).le) (lattice_walk x y)).trans
    (passageTime_le_localPassageTime ω (fun e => (hω e).le) x y R hR)
  have hb := localPassageTime_le_pathCost ω p hp (hl.trans_lt hR)
  nlinarith

lemma integrable_finitePassageTime_exp (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) (a : ℝ) (ha : a ≤ 1/2) :
    Integrable (fun v => exp (a*finitePassageTime x y R v))
      (Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)) := by
  have hg : AEStronglyMeasurable (fun u : ℝ => exp (a*u))
      (Measure.map (localPassageTime · x y R) environmentLaw) := by fun_prop
  have h₁ := integrable_map_measure (μ := environmentLaw) hg
    (measurable_localPassageTime x y R).aemeasurable
  rw [finitePassageTime_law] at h₁
  have h₂ := integrable_map_measure
    (μ := Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1))
    (g := fun u : ℝ => exp (a*u)) (by fun_prop)
    (measurable_finitePassageTime x y R).aemeasurable
  exact h₂.mp (h₁.mpr (integrable_localPassageTime_exp x y R hR a ha))

theorem finitePassageTime_mgf_recursion (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) (a : ℝ) (ha : |a| ≤ 1/2) :
    mgf (finitePassageTime x y R) (Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)) a ≤
      (mgf (finitePassageTime x y R) (Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)) (a/2))^2 +
      (4*a^2*R) * mgf (finitePassageTime x y R)
        (Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)) a := by
  classical
  let P := Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)
  let F := finitePassageTime x y R
  let H := fun v => exp (a*F v/2)
  have hHmeas : Measurable H := by dsimp [H,F]; fun_prop
  have hExp : Integrable (fun v => exp (a*F v)) P :=
    integrable_finitePassageTime_exp x y R hR a (le_trans (le_abs_self a) ha)
  have hs : (fun v => (H v)^2) = fun v => exp (a*F v) := by
    funext v
    dsimp [H]
    rw [pow_two, ← exp_add]
    congr 1
    ring
  have hH : MemLp H 2 P := by
    apply (memLp_two_iff_integrable_sq hHmeas.aestronglyMeasurable).mpr
    rw [hs]
    exact hExp
  have henergy := finite_exponential_resampling_energy x y R hR a ha
  have hv : ENNReal.ofReal (variance H P) ≤ ENNReal.ofReal
      ((4*a^2*R)*(∫ v, exp (a*F v) ∂P)) := by
    rw [variance_eq_integral hHmeas.aemeasurable,
      ofReal_integral_eq_lintegral_ofReal
        (f := fun v => (H v - ∫ w, H w ∂P)^2)
        (hH.sub (memLp_const _)).integrable_sq (by filter_upwards [] with v; positivity)]
    apply (centered_square_lintegral_le_resampling (expMeasure 1) hHmeas
      (hH.integrable (by norm_num))).trans
    apply henergy.trans_eq
    rw [← ofReal_integral_eq_lintegral_ofReal hExp (by filter_upwards [] with v; positivity)]
    rw [ENNReal.ofReal_mul (by positivity : 0 ≤ 4*a^2*R),
      ENNReal.ofReal_mul (by positivity : 0 ≤ 4*a^2), ENNReal.ofReal_natCast]
  have hM : 0 ≤ ∫ v, exp (a*F v) ∂P := integral_nonneg (fun _ => (exp_pos _).le)
  have hv' := (ENNReal.ofReal_le_ofReal_iff (by positivity :
    0 ≤ (4*a^2*R)*(∫ v, exp (a*F v) ∂P))).mp hv
  rw [variance_eq_sub hH] at hv'
  simp only [Pi.pow_apply] at hv'
  rw [hs] at hv'
  have he : (∫ v, H v ∂P) = mgf F P (a/2) := by
    unfold mgf
    apply integral_congr_ae
    apply Filter.Eventually.of_forall
    intro v
    dsimp [H]
    congr 1
    ring
  rw [he] at hv'
  change mgf F P a ≤ (mgf F P (a/2))^2 + (4*a^2*R)*mgf F P a
  change mgf F P a - (mgf F P (a/2))^2 ≤ (4*a^2*R)*mgf F P a at hv'
  linarith

lemma neg_log_one_sub_le (q : ℝ) (hq : 0 ≤ q) (hq' : q ≤ 1/2) :
    -log (1-q) ≤ 2*q := by
  have hp : 0 < 1-q := by linarith
  have h := log_le_sub_one_of_pos (inv_pos.mpr hp)
  rw [log_inv] at h
  have hb : (1-q)⁻¹ - 1 ≤ 2*q := by
    rw [inv_eq_one_div]
    apply (sub_le_iff_le_add).mpr
    apply (div_le_iff₀ hp).mpr
    nlinarith
  exact h.trans hb

theorem finitePassageTime_cgf_recursion (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) (a : ℝ) (ha : |a| ≤ 1/2)
    (hq : 4*a^2*R ≤ 1/2) :
    cgf (finitePassageTime x y R) (Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)) a ≤
      2*cgf (finitePassageTime x y R) (Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)) (a/2)
        + 8*a^2*R := by
  let P := Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)
  let F := finitePassageTime x y R
  have hM : 0 < mgf F P a := mgf_pos (integrable_finitePassageTime_exp x y R hR a
    ((le_abs_self a).trans ha))
  have hM2 : 0 < mgf F P (a/2) := mgf_pos (integrable_finitePassageTime_exp x y R hR (a/2)
    (by have := (le_abs_self a).trans ha; linarith))
  have hrec := finitePassageTime_mgf_recursion x y R hR a ha
  have hden : 0 < 1-4*a^2*R := by linarith
  have hr : mgf F P a ≤ (mgf F P (a/2))^2/(1-4*a^2*R) := by
    apply (le_div_iff₀ hden).mpr
    change mgf F P a ≤ (mgf F P (a/2))^2 + (4*a^2*R)*mgf F P a at hrec
    nlinarith
  have hl := log_le_log hM hr
  rw [log_div (pow_ne_zero _ hM2.ne') hden.ne', log_pow] at hl
  have hlog := neg_log_one_sub_le (4*a^2*R) (by positivity) hq
  change log (mgf F P a) ≤ 2*log (mgf F P (a/2)) + 8*a^2*R
  norm_num only [Nat.cast_ofNat] at hl
  linarith

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/DyadicMGF.lean



namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory Real Filter Topology

theorem dyadic_derivative_bound (G : ℝ → ℝ) (a m K : ℝ) (hK : 0 ≤ K)
    (hzero : G 0 = 0) (hd : HasDerivAt G m 0)
    (hrec : ∀ n : ℕ, G (a*(1/2 : ℝ)^n) ≤
      2*G (a*(1/2 : ℝ)^(n+1)) + K*((1/2 : ℝ)^n)^2) :
    G a ≤ a*m+2*K := by
  have hi : ∀ n : ℕ, G a ≤ G (a*(1/2 : ℝ)^n)/(1/2 : ℝ)^n +
      2*K*(1-(1/2 : ℝ)^n) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      have hn : 0 < (1/2 : ℝ)^n := pow_pos (by norm_num) n
      have hdiv := div_le_div_of_nonneg_right (hrec n) hn.le
      calc
        _ ≤ G (a*(1/2 : ℝ)^n)/(1/2 : ℝ)^n + 2*K*(1-(1/2 : ℝ)^n) := ih
        _ ≤ (2*G (a*(1/2 : ℝ)^(n+1))+K*((1/2 : ℝ)^n)^2)/(1/2 : ℝ)^n +
            2*K*(1-(1/2 : ℝ)^n) := add_le_add hdiv le_rfl
        _ = _ := by
          rw [pow_succ]
          field_simp
          ring
  by_cases ha : a = 0
  · subst a
    simp only [hzero, zero_mul, zero_add]
    positivity
  have hp : Tendsto (fun n : ℕ => (1/2 : ℝ)^n) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  have hb : Tendsto (fun n : ℕ => a*(1/2 : ℝ)^n) atTop (𝓝[≠] (0 : ℝ)) := by
    apply tendsto_nhdsWithin_iff.mpr
    constructor
    · simpa using hp.const_mul a
    · exact .of_forall (fun n => by simp [ha])
  have hsl := (hd.tendsto_slope.comp hb).const_mul a
  have hmain : Tendsto (fun n : ℕ => G (a*(1/2 : ℝ)^n)/(1/2 : ℝ)^n)
      atTop (𝓝 (a*m)) := by
    convert hsl using 1
    funext n
    simp only [Function.comp_def, slope, sub_zero, hzero, smul_eq_mul, vsub_eq_sub, sub_zero]
    field_simp [ha]
  have hc : Tendsto (fun n : ℕ => 2*K*(1-(1/2 : ℝ)^n)) atTop (𝓝 (2*K)) := by
    simpa using ((tendsto_const_nhds (x := (1 : ℝ))).sub hp).const_mul (2*K)
  exact ge_of_tendsto (hmain.add hc) (.of_forall hi)

theorem finitePassageTime_cgf_centered (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) (a : ℝ) (ha : |a| ≤ 1/2)
    (hq : 4*a^2*R ≤ 1/2) :
    cgf (finitePassageTime x y R) (Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)) a ≤
      a*(∫ v, finitePassageTime x y R v
        ∂Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)) + 16*a^2*R := by
  let P := Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)
  let F := finitePassageTime x y R
  have h0 : (0 : ℝ) ∈ interior (integrableExpSet F P) := by
    apply mem_interior_iff_mem_nhds.mpr
    apply Filter.mem_of_superset (Iio_mem_nhds (by norm_num : (0 : ℝ) < 1/2))
    intro t ht
    exact integrable_finitePassageTime_exp x y R hR t ht.le
  have hd : HasDerivAt (cgf F P) (∫ v, F v ∂P) 0 := by
    have h := (analyticAt_cgf h0).differentiableAt.hasDerivAt
    rw [deriv_cgf_zero h0] at h
    simpa using h
  have hb := dyadic_derivative_bound (cgf F P) a (∫ v, F v ∂P) (8*a^2*R)
    (by positivity) (cgf_zero (X := F) (μ := P)) hd (fun n => ?_)
  · convert hb using 1; ring
  have hn0 : 0 ≤ (1/2 : ℝ)^n := by positivity
  have hn1 : (1/2 : ℝ)^n ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  have han : |a*(1/2 : ℝ)^n| ≤ 1/2 := by
    rw [abs_mul, abs_of_nonneg hn0]
    calc
      _ ≤ |a| * 1 := mul_le_mul_of_nonneg_left hn1 (abs_nonneg a)
      _ ≤ _ := by simpa using ha
  have hqn : 4*(a*(1/2 : ℝ)^n)^2*R ≤ 1/2 := by
    have hs : ((1/2 : ℝ)^n)^2 ≤ 1 := by nlinarith
    calc
      _ = (4*a^2*R)*((1/2 : ℝ)^n)^2 := by ring
      _ ≤ (4*a^2*R)*1 := mul_le_mul_of_nonneg_left hs (by positivity)
      _ ≤ _ := by simpa using hq
  have hr := finitePassageTime_cgf_recursion x y R hR (a*(1/2 : ℝ)^n) han hqn
  have he : a*(1/2 : ℝ)^n/2 = a*(1/2 : ℝ)^(n+1) := by rw [pow_succ]; ring
  rw [he] at hr
  convert hr using 1; ring

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/CenteredConcentration.lean


namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory Real Finset
open scoped ENNReal

theorem finitePassageTime_centered_exponential (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) (t : ℝ) :
    (Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1))
      {v | t*sqrt R ≤ |finitePassageTime x y R v - ∫ w, finitePassageTime x y R w
        ∂Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)|} ≤
      2*ENNReal.ofReal (exp (1-t/4)) := by
  let P := Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)
  let F := finitePassageTime x y R
  let M := ∫ v, F v ∂P
  let a : ℝ := 1/(4*sqrt R)
  have hpos : 0 < R := lt_of_le_of_lt (Nat.zero_le _) hR
  have hs : 0 < sqrt R := sqrt_pos.mpr (by exact_mod_cast hpos)
  have hs1 : 1 ≤ sqrt R := by
    have hr : (1 : ℝ) ≤ R := by exact_mod_cast hpos
    nlinarith [sq_sqrt (Nat.cast_nonneg R), sqrt_nonneg (R : ℝ)]
  have ha : 0 < a := by dsimp [a]; positivity
  have ha1 : a ≤ 1/2 := by
    dsimp [a]
    apply (div_le_iff₀ (by positivity : 0 < 4*sqrt R)).mpr
    linarith
  have has : a*sqrt R = 1/4 := by dsimp [a]; field_simp
  have ha2 : a^2*R = 1/16 := by
    calc
      _ = (a*sqrt R)^2 := by rw [mul_pow, sq_sqrt (Nat.cast_nonneg R)]
      _ = _ := by rw [has]; norm_num
  have hc := finitePassageTime_cgf_centered x y R hR a
    (by rwa [abs_of_pos ha]) (by nlinarith [ha2])
  have hcn := finitePassageTime_cgf_centered x y R hR (-a)
    (by simpa only [abs_neg, abs_of_pos ha] using ha1) (by nlinarith [ha2])
  have hu : P.real {v | M+t*sqrt R ≤ F v} ≤ exp (1-t/4) := by
    apply (measure_ge_le_exp_cgf (μ := P) (X := F) (M+t*sqrt R) ha.le
      (integrable_finitePassageTime_exp x y R hR a ha1)).trans
    apply exp_le_exp.mpr
    change cgf F P a ≤ a*M+16*a^2*R at hc
    calc
      _ ≤ -a*(M+t*sqrt R)+(a*M+16*a^2*R) := add_le_add le_rfl hc
      _ = _ := by
        rw [show -a*(M+t*sqrt R)+(a*M+16*a^2*R) = 16*(a^2*R)-t*(a*sqrt R) by ring,
          ha2, has]
        ring
  have hl : P.real {v | F v ≤ M-t*sqrt R} ≤ exp (1-t/4) := by
    apply (measure_le_le_exp_cgf (μ := P) (X := F) (M-t*sqrt R) (neg_nonpos.mpr ha.le)
      (integrable_finitePassageTime_exp x y R hR (-a) (by linarith))).trans
    apply exp_le_exp.mpr
    change cgf F P (-a) ≤ (-a)*M+16*(-a)^2*R at hcn
    calc
      _ ≤ -(-a)*(M-t*sqrt R)+((-a)*M+16*(-a)^2*R) := add_le_add le_rfl hcn
      _ = _ := by
        rw [show -(-a)*(M-t*sqrt R)+((-a)*M+16*(-a)^2*R) =
          16*(a^2*R)-t*(a*sqrt R) by ring, ha2, has]
        ring
  have hu' : P {v | M+t*sqrt R ≤ F v} ≤ ENNReal.ofReal (exp (1-t/4)) := by
    have h := ENNReal.ofReal_le_ofReal hu
    simpa only [measureReal_def, ENNReal.ofReal_toReal (measure_ne_top _ _)] using h
  have hl' : P {v | F v ≤ M-t*sqrt R} ≤ ENNReal.ofReal (exp (1-t/4)) := by
    have h := ENNReal.ofReal_le_ofReal hl
    simpa only [measureReal_def, ENNReal.ofReal_toReal (measure_ne_top _ _)] using h
  have hsub : {v | t*sqrt R ≤ |F v-M|} ⊆
      {v | M+t*sqrt R ≤ F v} ∪ {v | F v ≤ M-t*sqrt R} := by
    intro v hv
    change t*sqrt R ≤ |F v-M| at hv
    rcases le_total M (F v) with h | h
    · left
      change M+t*sqrt R ≤ F v
      rw [abs_of_nonneg (sub_nonneg.mpr h)] at hv
      linarith
    · right
      change F v ≤ M-t*sqrt R
      rw [abs_of_nonpos (sub_nonpos.mpr h)] at hv
      linarith
  change P {v | t*sqrt R ≤ |F v-M|} ≤ _
  apply (measure_mono hsub).trans
  apply (measure_union_le _ _).trans
  simpa only [two_mul] using add_le_add hu' hl'

theorem localPassageTime_centered_exponential (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) (t : ℝ) :
    environmentLaw {ω | t*sqrt R ≤ |localPassageTime ω x y R -
      ∫ η, localPassageTime η x y R ∂environmentLaw|} ≤ 2*ENNReal.ofReal (exp (1-t/4)) := by
  let S := {u : ℝ | t*sqrt R ≤ |u - ∫ η, localPassageTime η x y R ∂environmentLaw|}
  have hsub : Measurable (fun u : ℝ =>
      u - ∫ η, localPassageTime η x y R ∂environmentLaw) :=
    measurable_id.sub measurable_const
  have hS : MeasurableSet S := by
    exact measurableSet_le measurable_const (by
      simpa only [Real.norm_eq_abs] using hsub.norm)
  have h₁ := Measure.map_apply (μ := environmentLaw) (measurable_localPassageTime x y R) hS
  have h₂ := Measure.map_apply (μ := Measure.pi (fun _ : ↥(localEdges x R) => expMeasure 1)) (measurable_finitePassageTime x y R) hS
  rw [finitePassageTime_law] at h₁
  have he := h₁.symm.trans h₂
  change environmentLaw ((localPassageTime · x y R) ⁻¹' S) ≤ _
  rw [he]
  dsimp [S]
  rw [← finitePassageTime_mean]
  exact finitePassageTime_centered_exponential x y R hR t

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/CenteredLocalization.lean


namespace OAI

namespace CompanionFPP
open MeasureTheory Real

lemma mean_passageTime_nonneg (x y : Vertex) :
    0 ≤ ∫ ω : Environment, passageTime ω x y ∂environmentLaw := by
  apply integral_nonneg_of_ae
  filter_upwards [passageTime_properties] with ω hω
  exact hω.1 x y

theorem passageTime_centered_large (x y : Vertex) (hd : 1 ≤ latticeDistance x y)
    (u : ℝ) (hu : 4*(latticeDistance x y : ℝ) ≤ u) :
    environmentLaw.real {ω : Environment |
      u ≤ |passageTime ω x y - ∫ η : Environment, passageTime η x y ∂environmentLaw|} ≤
      exp (-u/4) := by
  have hm := mean_passageTime_le_distance x y
  have hm0 := mean_passageTime_nonneg x y
  have hd' : (1 : ℝ) ≤ latticeDistance x y := by exact_mod_cast hd
  have hsub : environmentLaw {ω : Environment |
      u ≤ |passageTime ω x y - ∫ η : Environment, passageTime η x y ∂environmentLaw|} ≤
      environmentLaw {ω : Environment | u ≤ passageTime ω x y} := by
    apply measure_mono_ae
    filter_upwards [passageTime_properties] with ω hω
    intro he
    have hn := hω.1 x y
    change u ≤ passageTime ω x y
    rcases le_abs.mp he with he | he <;> linarith
  apply (ENNReal.toReal_mono (measure_ne_top _ _) hsub).trans
  apply (passageTime_upper_tail x y u).trans
  rw [show (2 : ℝ)^latticeDistance x y = exp ((latticeDistance x y : ℝ)*log 2) by
    rw [exp_nat_mul, exp_log (by norm_num : (0 : ℝ) < 2)], ← exp_add, exp_le_exp]
  have hlog := log_le_sub_one_of_pos (by norm_num : (0 : ℝ) < 2)
  nlinarith

theorem passageTime_centered_large_sqrt (x y : Vertex) (hd : 1 ≤ latticeDistance x y)
    (t : ℝ) (ht : 4*sqrt (latticeDistance x y) ≤ t) :
    environmentLaw.real {ω : Environment |
      t*sqrt (latticeDistance x y) ≤
        |passageTime ω x y - ∫ η : Environment, passageTime η x y ∂environmentLaw|} ≤
      exp (-t/4) := by
  have hd' : (1 : ℝ) ≤ latticeDistance x y := by exact_mod_cast hd
  have hs := sqrt_nonneg (latticeDistance x y : ℝ)
  have hsq := sq_sqrt (show 0 ≤ (latticeDistance x y : ℝ) by positivity)
  have hs1 : 1 ≤ sqrt (latticeDistance x y : ℝ) := by nlinarith
  have ht0 : 0 ≤ t := by linarith
  apply (passageTime_centered_large x y hd (t*sqrt (latticeDistance x y))
    (by nlinarith)).trans
  rw [exp_le_exp]
  nlinarith

theorem localPassageTime_center_shift (x y : Vertex) (R : ℕ) (hR : 1 ≤ R)
    (hscale : 40*latticeDistance x y ≤ R) :
    |(∫ ω : Environment, localPassageTime ω x y R ∂environmentLaw) -
      (∫ ω : Environment, passageTime ω x y ∂environmentLaw)| ≤
        ((11/3 : ℝ)*R+4)*exp (-(log 2/40)*R) := by
  have hd : latticeDistance x y < R := by omega
  have hn : 0 ≤ (∫ ω : Environment, localPassageTime ω x y R ∂environmentLaw) -
      (∫ ω : Environment, passageTime ω x y ∂environmentLaw) := by
    apply sub_nonneg.mpr
    apply integral_mono_ae (integrable_passageTime x y) (integrable_localPassageTime x y R hd)
    filter_upwards [all_edge_weights_positive] with ω hω
    exact passageTime_le_localPassageTime ω (fun e => (hω e).le) x y R hd
  rw [abs_of_nonneg hn, ← integral_sub (integrable_localPassageTime x y R hd)
    (integrable_passageTime x y)]
  exact localPassageTime_mean_error_exponential x y R hR hscale

theorem passageTime_centered_localization (x y : Vertex) (R : ℕ) (hR : 1 ≤ R)
    (hscale : 40*latticeDistance x y ≤ R) (u : ℝ) :
    environmentLaw.real {ω : Environment |
      u ≤ |passageTime ω x y - ∫ η : Environment, passageTime η x y ∂environmentLaw|} ≤
      (11/3 : ℝ)*exp (-(log 2/40)*R) +
      environmentLaw.real {ω : Environment |
        u - ((11/3 : ℝ)*R+4)*exp (-(log 2/40)*R) ≤
          |localPassageTime ω x y R -
            ∫ η : Environment, localPassageTime η x y R ∂environmentLaw|} := by
  let F := {ω : Environment | localPassageTime ω x y R ≠ passageTime ω x y}
  let G := {ω : Environment |
    u - ((11/3 : ℝ)*R+4)*exp (-(log 2/40)*R) ≤
      |localPassageTime ω x y R -
        ∫ η : Environment, localPassageTime η x y R ∂environmentLaw|}
  have hs : {ω : Environment |
      u ≤ |passageTime ω x y - ∫ η : Environment, passageTime η x y ∂environmentLaw|} ⊆
      F ∪ G := by
    intro ω hω
    by_cases hf : ω ∈ F
    · exact Or.inl hf
    · right
      have he : localPassageTime ω x y R = passageTime ω x y := not_not.mp hf
      have hb := abs_add_le (localPassageTime ω x y R -
        ∫ η : Environment, localPassageTime η x y R ∂environmentLaw)
        ((∫ η : Environment, localPassageTime η x y R ∂environmentLaw) -
        ∫ η : Environment, passageTime η x y ∂environmentLaw)
      rw [sub_add_sub_cancel, he] at hb
      have hc := localPassageTime_center_shift x y R hR hscale
      change u ≤ |passageTime ω x y - ∫ η : Environment, passageTime η x y ∂environmentLaw| at hω
      change u - ((11/3 : ℝ)*R+4)*exp (-(log 2/40)*R) ≤
        |localPassageTime ω x y R - ∫ η : Environment, localPassageTime η x y R ∂environmentLaw|
      rw [he]
      linarith
  apply (measureReal_mono hs).trans
  apply (measureReal_union_le F G).trans
  exact add_le_add (localPassageTime_failure_probability x y R hR hscale) le_rfl

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/MetricConcentration.lean



namespace OAI

namespace CompanionFPP
open MeasureTheory ProbabilityTheory Real

lemma localization_shift_uniform (R : ℕ) :
    ((11/3 : ℝ)*R+4)*exp (-(log 2/40)*R) ≤ 300 := by
  have hlog := one_sub_inv_le_log_of_pos (by norm_num : (0 : ℝ) < 2)
  norm_num at hlog
  have hc : 1/80 ≤ log 2/40 := by linarith
  have hn : 0 ≤ (R : ℝ) := Nat.cast_nonneg R
  have he : exp (-(log 2/40)*R) ≤ 1 := exp_le_one_iff.mpr (by nlinarith)
  have hb : (R : ℝ)/80 ≤ exp ((log 2/40)*R) := by
    have hp := mul_le_mul_of_nonneg_right hc hn
    linarith [add_one_le_exp ((log 2/40)*R)]
  have hm := mul_le_mul_of_nonneg_right hb (exp_pos (-(log 2/40)*R)).le
  have hid : exp ((log 2/40)*R)*exp (-(log 2/40)*R) = 1 := by
    rw [← exp_add]
    convert exp_zero using 2; ring
  rw [hid] at hm
  nlinarith

lemma sqrt_sixtyfour_mul (d : ℕ) : sqrt ((64*d : ℕ) : ℝ) = 8*sqrt d := by
  rw [Nat.cast_mul, Nat.cast_ofNat, sqrt_mul (by norm_num : (0 : ℝ) ≤ 64)]
  have he : sqrt (64 : ℝ) = 8 := by
    nlinarith [sq_sqrt (by norm_num : (0 : ℝ) ≤ 64), sqrt_nonneg (64 : ℝ)]
  rw [he]

theorem passageTime_centered_intermediate (x y : Vertex) (hd : 1 ≤ latticeDistance x y)
    (t : ℝ) (ht : 600 ≤ t) (ht' : t ≤ 4*sqrt (latticeDistance x y)) :
    environmentLaw.real {ω | t*sqrt (latticeDistance x y) ≤
      |passageTime ω x y - ∫ η, passageTime η x y ∂environmentLaw|} ≤
      (2*exp 1+4)*exp (-t/64) := by
  let d := latticeDistance x y
  let R := 64*d
  have hR : 1 ≤ R := by dsimp [R,d]; omega
  have hscale : 40*latticeDistance x y ≤ R := by dsimp [R,d]; omega
  have hRd : latticeDistance x y < R := by dsimp [R,d]; omega
  have hd1 : (1 : ℝ) ≤ d := by exact_mod_cast hd
  have hs0 : 0 ≤ sqrt d := sqrt_nonneg _
  have hs1 : 1 ≤ sqrt d := by nlinarith [sq_sqrt (Nat.cast_nonneg d)]
  have hsd : sqrt d ≤ d := by nlinarith [sq_sqrt (Nat.cast_nonneg d)]
  have ht0 : 0 ≤ t := by linarith
  have hmean := localization_shift_uniform R
  have hthreshold : (t/16)*sqrt R ≤
      t*sqrt d - ((11/3 : ℝ)*R+4)*exp (-(log 2/40)*R) := by
    rw [show R = 64*d from rfl, sqrt_sixtyfour_mul]
    have hprod := mul_le_mul_of_nonneg_left hs1 ht0
    nlinarith
  have hlocal := localPassageTime_centered_exponential x y R hRd (t/16)
  have hlocal' := ENNReal.toReal_mono (by finiteness) hlocal
  simp only [ENNReal.toReal_mul, ENNReal.toReal_ofNat,
    ENNReal.toReal_ofReal (exp_pos _).le] at hlocal'
  have hlog := one_sub_inv_le_log_of_pos (by norm_num : (0 : ℝ) < 2)
  norm_num at hlog
  have hdecay : exp (-(log 2/40)*R) ≤ exp (-t/64) := by
    apply exp_le_exp.mpr
    have hp := mul_le_mul_of_nonneg_right hlog (Nat.cast_nonneg d)
    dsimp [R]
    push_cast
    change t ≤ 4*sqrt d at ht'
    nlinarith
  apply (passageTime_centered_localization x y R hR hscale (t*sqrt d)).trans
  have hsub : environmentLaw.real {ω |
      t*sqrt d - ((11/3 : ℝ)*R+4)*exp (-(log 2/40)*R) ≤
        |localPassageTime ω x y R - ∫ η, localPassageTime η x y R ∂environmentLaw|} ≤
      environmentLaw.real {ω | (t/16)*sqrt R ≤
        |localPassageTime ω x y R - ∫ η, localPassageTime η x y R ∂environmentLaw|} :=
    measureReal_mono (fun _ h => hthreshold.trans h)
  calc
    _ ≤ (11/3 : ℝ)*exp (-t/64) + 2*exp (1-t/16/4) :=
      add_le_add (mul_le_mul_of_nonneg_left hdecay (by norm_num)) (hsub.trans hlocal')
    _ ≤ (2*exp 1+4)*exp (-t/64) := by
      rw [show 1-t/16/4 = 1+(-t/64) by ring, exp_add]
      nlinarith [exp_pos (-t/64)]

theorem passageTime_centered_concentration (x y : Vertex) (hd : 1 ≤ latticeDistance x y)
    (t : ℝ) (_ht : 0 ≤ t) :
    environmentLaw.real {ω | t*sqrt (latticeDistance x y) ≤
      |passageTime ω x y - ∫ η, passageTime η x y ∂environmentLaw|} ≤
      ((2*exp 1+4)*exp 10)*exp (-t/64) := by
  have hC : 1 ≤ 2*exp 1+4 := by linarith [exp_pos 1]
  have h10 : 1 ≤ exp (10 : ℝ) := one_le_exp_iff.mpr (by norm_num)
  by_cases hs : t ≤ 600
  · have hp : environmentLaw.real {ω | t*sqrt (latticeDistance x y) ≤
        |passageTime ω x y - ∫ η, passageTime η x y ∂environmentLaw|} ≤ 1 := by
      simp
    apply hp.trans
    rw [mul_assoc, ← exp_add]
    have he : 1 ≤ exp (10+-t/64) := one_le_exp_iff.mpr (by linarith)
    nlinarith
  · by_cases hl : 4*sqrt (latticeDistance x y) ≤ t
    · apply (passageTime_centered_large_sqrt x y hd t hl).trans
      have he : exp (-t/4) ≤ exp (-t/64) := exp_le_exp.mpr (by linarith)
      apply he.trans
      have hprod : (1 : ℝ) ≤ (2*exp 1+4)*exp 10 :=
        by simpa only [one_mul] using (mul_le_mul hC h10 (by norm_num) (by linarith))
      simpa only [one_mul] using mul_le_mul_of_nonneg_right hprod (exp_pos (-t/64)).le
    · apply (passageTime_centered_intermediate x y hd t (by linarith) (by linarith)).trans
      have hnon : 0 ≤ (2*exp 1+4)*exp (-t/64) := by positivity
      have hprod := mul_le_mul_of_nonneg_left h10 hnon
      nlinarith [hprod]

theorem metric_centered_concentration :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ x y : Vertex, 2 ≤ latticeDistance x y →
      ∀ t : ℝ, 0 ≤ t → environmentLaw.real {ω |
        t*sqrt (latticeDistance x y) ≤
          |passageTime ω x y - ∫ η, passageTime η x y ∂environmentLaw|} ≤ C*exp (-c*t) := by
  refine ⟨(2*exp 1+4)*exp 10, 1/64, by positivity, by norm_num, ?_⟩
  intro x y hd t ht
  simpa only [show -(1/64 : ℝ)*t = -t/64 by ring] using
    passageTime_centered_concentration x y (by omega) t ht

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/OffsetCalibration.lean



namespace OAI

namespace CompanionFPP
open MeasureTheory Real Finset

lemma mean_passageTime_endpoint_lipschitz (s t : Vertex) :
    |(∫ ω, passageTime ω 0 s ∂environmentLaw) -
      (∫ ω, passageTime ω 0 t ∂environmentLaw)| ≤ (latticeDistance s t : ℝ) := by
  have he : (∫ ω, passageTime ω 0 s ∂environmentLaw) -
      (∫ ω, passageTime ω 0 t ∂environmentLaw) =
      ∫ ω, targetCocycle 0 ω s t ∂environmentLaw := by
    rw [← integral_sub (integrable_passageTime 0 s) (integrable_passageTime 0 t)]
    apply integral_congr_ae
    filter_upwards [passageTime_properties] with ω hω
    unfold targetCocycle
    rw [hω.2.2.1 s 0, hω.2.2.1 t 0]
  rw [he]
  have hnorm := norm_integral_le_integral_norm (μ := environmentLaw) (fun ω => targetCocycle 0 ω s t)
  simp only [Real.norm_eq_abs] at hnorm
  apply hnorm.trans
  apply (integral_mono_ae (integrable_targetCocycle 0 s t).abs (integrable_passageTime s t)
    (by filter_upwards [targetCocycle_dominated] with ω hω; exact hω 0 s t)).trans
  exact mean_passageTime_le_distance s t

noncomputable def offsetTargetCocycle (s d : Vertex) (N : ℕ)
    (ω : Environment) (x y : Vertex) : ℝ :=
  (∑ k ∈ range N, targetCocycle (s+scaleVertex (k+1) d) ω x y) / N

@[fun_prop] lemma measurable_offsetTargetCocycle (s d x y : Vertex) (N : ℕ) :
    Measurable (fun ω => offsetTargetCocycle s d N ω x y) := by
  unfold offsetTargetCocycle
  fun_prop

lemma integrable_offsetTargetCocycle (s d x y : Vertex) (N : ℕ) :
    Integrable (fun ω => offsetTargetCocycle s d N ω x y) environmentLaw :=
  (integrable_finsetSum _ (fun _k _ => integrable_targetCocycle _ _ _)).div_const _

lemma integral_offset_target_step (s d : Vertex) (k : ℕ) :
    (∫ ω, targetCocycle (s+scaleVertex (k+1) d) ω 0 d ∂environmentLaw) =
      (∫ ω, passageTime ω 0 (s+scaleVertex (k+1) d) ∂environmentLaw) -
      (∫ ω, passageTime ω 0 (s+scaleVertex k d) ∂environmentLaw) := by
  unfold targetCocycle
  rw [integral_sub (integrable_passageTime _ _) (integrable_passageTime _ _)]
  have he : s+scaleVertex (k+1) d = d+(s+scaleVertex k d) := by
    rw [scaleVertex_succ]
    abel
  have ht := mean_passageTime_translation d 0 (s+scaleVertex k d)
  simp only [add_zero] at ht
  rw [he, ht]

theorem integral_offsetTargetCocycle (s d : Vertex) (N : ℕ) :
    (∫ ω, offsetTargetCocycle s d N ω 0 d ∂environmentLaw) =
      ((∫ ω, passageTime ω 0 (s+scaleVertex N d) ∂environmentLaw) -
        (∫ ω, passageTime ω 0 s ∂environmentLaw)) / N := by
  unfold offsetTargetCocycle
  rw [integral_div, integral_finsetSum _ (fun _k _ => integrable_targetCocycle _ _ _)]
  simp_rw [integral_offset_target_step]
  rw [sum_range_sub (fun k => ∫ ω, passageTime ω 0 (s+scaleVertex k d) ∂environmentLaw)]
  have hz : scaleVertex 0 d = (0 : Vertex) := by ext <;> simp [scaleVertex]
  rw [hz, add_zero]

theorem offsetTargetCocycle_mean_error (s d : Vertex) (N : ℕ) :
    |(∫ ω, offsetTargetCocycle s d N ω 0 d ∂environmentLaw) -
      meanPassageSequence d N/N| ≤ 2*(latticeDistance 0 s : ℝ)/N := by
  rw [integral_offsetTargetCocycle, ← sub_div, abs_div,
    show |(N : ℝ)| = (N : ℝ) from abs_of_nonneg (Nat.cast_nonneg N)]
  apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg N)
  have h₁ := mean_passageTime_endpoint_lipschitz (s+scaleVertex N d) (scaleVertex N d)
  have hdist : latticeDistance (s+scaleVertex N d) (scaleVertex N d) = latticeDistance 0 s := by
    simp [latticeDistance]
  rw [hdist] at h₁
  have h₂ := mean_passageTime_le_distance 0 s
  have h₃ := mean_passageTime_nonneg 0 s
  have htri := abs_sub ((∫ ω, passageTime ω 0 (s+scaleVertex N d) ∂environmentLaw) -
    meanPassageSequence d N) (∫ ω, passageTime ω 0 s ∂environmentLaw)
  rw [abs_of_nonneg h₃] at htri
  change |(∫ ω, passageTime ω 0 (s+scaleVertex N d) ∂environmentLaw) -
    meanPassageSequence d N| ≤ _ at h₁
  have he : (∫ ω, passageTime ω 0 (s+scaleVertex N d) ∂environmentLaw) -
      (∫ ω, passageTime ω 0 s ∂environmentLaw) - meanPassageSequence d N =
      ((∫ ω, passageTime ω 0 (s+scaleVertex N d) ∂environmentLaw) - meanPassageSequence d N) -
      (∫ ω, passageTime ω 0 s ∂environmentLaw) := by ring
  rw [he]
  linarith

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/LatticeMetric.lean


namespace OAI

namespace CompanionFPP
open MeasureTheory Real

lemma latticeDistance_triangle (x y z : Vertex) :
    latticeDistance x z ≤ latticeDistance x y + latticeDistance y z := by
  have h₁ := Int.natAbs_add_le (y.1-x.1) (z.1-y.1)
  have h₂ := Int.natAbs_add_le (y.2-x.2) (z.2-y.2)
  rw [show y.1-x.1+(z.1-y.1)=z.1-x.1 by ring] at h₁
  rw [show y.2-x.2+(z.2-y.2)=z.2-x.2 by ring] at h₂
  unfold latticeDistance
  omega

lemma latticeDistance_of_adj {x y : Vertex} (h : lattice.Adj x y) :
    latticeDistance x y = 1 := by
  change |x.1-y.1| + |x.2-y.2| = 1 at h
  have he : (latticeDistance x y : ℤ) = 1 := by
    simpa only [latticeDistance, Nat.cast_add, Int.natCast_natAbs, abs_sub_comm] using h
  exact_mod_cast he

theorem latticeDistance_le_length {x y : Vertex} (p : lattice.Walk x y) :
    latticeDistance x y ≤ p.length := by
  induction p with
  | nil => simp [latticeDistance]
  | @cons x y z h p ih =>
    have ht := latticeDistance_triangle x y z
    rw [latticeDistance_of_adj h] at ht
    simp only [SimpleGraph.Walk.length_cons]
    omega

theorem exact_coordinate_path (x y : Vertex) :
    ∃ p : lattice.Walk x y, p.IsPath ∧ p.length = latticeDistance x y := by
  obtain ⟨p,hp,hl⟩ := coordinate_path x y
  exact ⟨p,hp,le_antisymm hl (latticeDistance_le_length p)⟩

theorem passageTime_lower_tail (x y : Vertex) (hd : 1 ≤ latticeDistance x y)
    (t : ℝ) (ht : 0 ≤ t) :
    environmentLaw.real {ω : Environment | passageTime ω x y ≤ t} ≤
      (8/3 : ℝ)*exp (5*t)*(1/2 : ℝ)^latticeDistance x y := by
  have hsub : environmentLaw {ω : Environment | passageTime ω x y ≤ t} ≤
      environmentLaw {ω : Environment | ∃ a ∈ ({x} : Finset Vertex), ∃ b,
        ∃ p : lattice.Walk a b, p.IsPath ∧ latticeDistance x y ≤ p.length ∧ pathCost ω p ≤ t} := by
    apply measure_mono_ae
    filter_upwards [geodesics_exist] with ω hω
    intro hcost
    obtain ⟨p,hp,hc⟩ := hω x y
    exact ⟨x,Finset.mem_singleton_self x,y,p,hp,latticeDistance_le_length p,hc ▸ hcost⟩
  apply (ENNReal.toReal_mono (measure_ne_top _ _) hsub).trans
  change environmentLaw.real _ ≤ _
  simpa only [Finset.card_singleton, Nat.cast_one, mul_one] using
    no_long_cheap_paths {x} (latticeDistance x y) hd t ht

theorem passageTime_small_linear_tail (x y : Vertex) (hd : 1 ≤ latticeDistance x y) :
    environmentLaw.real {ω : Environment |
      passageTime ω x y ≤ (log 2/10)*latticeDistance x y} ≤
      (8/3 : ℝ)*exp (-(log 2/2)*latticeDistance x y) := by
  apply (passageTime_lower_tail x y hd ((log 2/10)*latticeDistance x y) (by positivity)).trans_eq
  have hp : (1/2 : ℝ)^latticeDistance x y =
      exp (-((latticeDistance x y : ℝ)*log 2)) := by
    rw [exp_neg, exp_nat_mul, exp_log (by norm_num : (0 : ℝ) < 2)]
    simp [one_div]
  rw [hp, mul_assoc, ← exp_add]
  congr 2
  ring

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/MeanPositivity.lean



namespace OAI

namespace CompanionFPP
open MeasureTheory Real Filter Topology

lemma passageTime_mean_lower_of_tail (x y : Vertex) (t b : ℝ) (ht : 0 ≤ t)
    (hb : environmentLaw.real {ω : Environment | passageTime ω x y ≤ t} ≤ b) :
    t*(1-b) ≤ ∫ ω : Environment, passageTime ω x y ∂environmentLaw := by
  classical
  let F := {ω : Environment | passageTime ω x y ≤ t}
  have hF : MeasurableSet F := measurableSet_le (measurable_passageTime x y) measurable_const
  have hi := integral_mono_ae ((integrable_const t).indicator hF.compl)
    (integrable_passageTime x y) (by
      filter_upwards [passageTime_properties] with ω hω
      by_cases hf : ω ∈ Fᶜ
      · rw [Set.indicator_of_mem hf]
        exact (lt_of_not_ge (show ¬ passageTime ω x y ≤ t from hf)).le
      · rw [Set.indicator_of_notMem hf]
        exact hω.1 x y)
  rw [integral_indicator_const t hF.compl] at hi
  have hu : environmentLaw.real Set.univ = 1 := by simp [measureReal_def]
  simp only [smul_eq_mul, measureReal_compl hF, hu] at hi
  have he : t*(1-b) ≤ (1-environmentLaw.real F)*t := by
    nlinarith
  exact he.trans hi

private lemma small_tail_at_most_half (d : ℕ) (hd : 8 ≤ d) :
    (8/3 : ℝ)*exp (-(log 2/2)*d) ≤ 1/2 := by
  have hlog : 0 < log (2 : ℝ) := log_pos (by norm_num)
  have hd' : (8 : ℝ) ≤ d := by exact_mod_cast hd
  have he : exp (-(log 2/2)*d) ≤ exp (-((4 : ℕ)*log 2)) := by
    rw [exp_le_exp]
    norm_num
    nlinarith
  have hv : exp (-((4 : ℕ)*log (2 : ℝ))) = 1/16 := by
    rw [exp_neg, exp_nat_mul, exp_log (by norm_num : (0 : ℝ) < 2)]
    norm_num
  rw [hv] at he
  linarith

theorem passageTime_mean_linear_lower (x y : Vertex) (hd : 8 ≤ latticeDistance x y) :
    (log 2/20)*latticeDistance x y ≤
      ∫ ω : Environment, passageTime ω x y ∂environmentLaw := by
  have hb := (passageTime_small_linear_tail x y (by omega)).trans
    (small_tail_at_most_half (latticeDistance x y) hd)
  have hm := passageTime_mean_lower_of_tail x y ((log 2/10)*latticeDistance x y)
    (1/2) (by positivity) hb
  nlinarith

lemma latticeDistance_scaleVertex (n : ℕ) (x : Vertex) :
    latticeDistance 0 (scaleVertex n x) = n*latticeDistance 0 x := by
  simp [latticeDistance, scaleVertex, Int.natAbs_mul, Nat.mul_add]

theorem directionalMeanConstant_linear_lower (x : Vertex) :
    (log 2/20)*latticeDistance 0 x ≤ directionalMeanConstant x := by
  by_cases hx : latticeDistance 0 x = 0
  · simpa only [hx, Nat.cast_zero, mul_zero] using directionalMeanConstant_nonneg x
  have hd : 1 ≤ latticeDistance 0 x := by omega
  apply ge_of_tendsto (meanPassageSequence_tendsto x)
  filter_upwards [eventually_ge_atTop (8 : ℕ)] with n hn
  have hnd : 8 ≤ latticeDistance 0 (scaleVertex n x) := by
    rw [latticeDistance_scaleVertex]
    nlinarith
  have hm := passageTime_mean_linear_lower 0 (scaleVertex n x) hnd
  rw [latticeDistance_scaleVertex, Nat.cast_mul] at hm
  change (log 2/20)*((n : ℝ)*latticeDistance 0 x) ≤ meanPassageSequence x n at hm
  apply (le_div_iff₀ (by exact_mod_cast (show 0 < n by omega))).mpr
  nlinarith

theorem directionalMeanConstant_pos {x : Vertex} (hx : x ≠ 0) :
    0 < directionalMeanConstant x := by
  have hd : 0 < latticeDistance 0 x := by
    by_contra h
    have he : x.1 = 0 ∧ x.2 = 0 := by
      have hn : x.1.natAbs = 0 ∧ x.2.natAbs = 0 := by
        simp [latticeDistance] at h
        omega
      simpa only [Int.natAbs_eq_zero] using hn
    exact hx (Prod.ext he.1 he.2)
  exact lt_of_lt_of_le (by positivity) (directionalMeanConstant_linear_lower x)

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/PlanarCalibration.lean




namespace OAI

namespace CompanionFPP
open MeasureTheory Real Finset Filter Topology

lemma abs_range_average_le {f : ℕ → ℝ} {N : ℕ} (hN : 1 ≤ N) {B : ℝ}
    (h : ∀ k ∈ range N, |f k| ≤ B) : |(∑ k ∈ range N, f k) / N| ≤ B := by
  rw [abs_div, show |(N : ℝ)| = N from abs_of_nonneg (Nat.cast_nonneg N)]
  have hb : |∑ k ∈ range N, f k| ≤ (N : ℝ)*B :=
    (abs_sum_le_sum_abs _ _).trans (by simpa using sum_le_sum h)
  have hn : (0 : ℝ) < N := by exact_mod_cast hN
  exact (div_le_iff₀ hn).mpr (by simpa only [mul_comm B] using hb)

noncomputable def planarTargetCocycle (d a b : Vertex) (N M : ℕ)
    (ω : Environment) (x y : Vertex) : ℝ :=
  (∑ k ∈ range N, rectangleTargetCocycle (scaleVertex (k+1) d) a b M M ω x y) / N

@[fun_prop] lemma measurable_planarTargetCocycle (d a b x y : Vertex) (N M : ℕ) :
    Measurable (fun ω => planarTargetCocycle d a b N M ω x y) := by
  unfold planarTargetCocycle
  fun_prop

lemma integrable_planarTargetCocycle (d a b x y : Vertex) (N M : ℕ) :
    Integrable (fun ω => planarTargetCocycle d a b N M ω x y) environmentLaw :=
  (integrable_finsetSum _ (fun _ _ => integrable_rectangleTargetCocycle _ _ _ _ _ _ _)).div_const _

theorem planarTargetCocycle_add (d a b : Vertex) (N M : ℕ)
    (ω : Environment) (x y z : Vertex) :
    planarTargetCocycle d a b N M ω x z =
      planarTargetCocycle d a b N M ω x y + planarTargetCocycle d a b N M ω y z := by
  unfold planarTargetCocycle
  simp_rw [rectangleTargetCocycle_add _ _ _ _ _ _ x y z]
  rw [sum_add_distrib, add_div]

theorem planarTargetCocycle_dominated (d a b : Vertex) (N M : ℕ)
    (hN : 1 ≤ N) (hM : 1 ≤ M) :
    ∀ᵐ ω ∂environmentLaw, ∀ x y,
      |planarTargetCocycle d a b N M ω x y| ≤ passageTime ω x y := by
  have hall : ∀ᵐ ω ∂environmentLaw, ∀ k : ℕ, ∀ x y,
      |rectangleTargetCocycle (scaleVertex (k+1) d) a b M M ω x y| ≤ passageTime ω x y :=
    ae_all_iff.mpr (fun k => rectangleTargetCocycle_dominated _ _ _ _ _ hM hM)
  filter_upwards [hall] with ω hω
  intro x y
  exact abs_range_average_le hN (fun k _ => hω k x y)

theorem planarTargetCocycle_memLp_two (d a b x y : Vertex) (N M : ℕ)
    (hN : 1 ≤ N) (hM : 1 ≤ M) :
    MemLp (fun ω => planarTargetCocycle d a b N M ω x y) 2 environmentLaw := by
  apply (passageTime_memLp_two x y).mono' (by fun_prop)
  filter_upwards [planarTargetCocycle_dominated d a b N M hN hM] with ω hω
  simpa only [Real.norm_eq_abs] using hω x y

theorem planarTargetCocycle_second_moment (d a b x y : Vertex) (N M : ℕ)
    (hN : 1 ≤ N) (hM : 1 ≤ M) :
    (∫ ω, (planarTargetCocycle d a b N M ω x y)^2 ∂environmentLaw) ≤
      (latticeDistance x y : ℝ)*(latticeDistance x y+1) := by
  apply (integral_mono_ae (planarTargetCocycle_memLp_two d a b x y N M hN hM).integrable_sq
    (passageTime_memLp_two x y).integrable_sq (by
      filter_upwards [planarTargetCocycle_dominated d a b N M hN hM] with ω hω
      simpa only [sq_abs] using pow_le_pow_left₀ (abs_nonneg _) (hω x y) 2)).trans
    (passageTime_second_moment x y)

theorem planarTargetCocycle_swap (d a b : Vertex) (N M : ℕ)
    (ω : Environment) (x y : Vertex) :
    planarTargetCocycle d a b N M ω x y = planarTargetCocycle d b a N M ω x y := by
  simp only [planarTargetCocycle, rectangleTargetCocycle_swap _ a b]

theorem planarTargetCocycle_shift_bound (d a b x y : Vertex) (N M : ℕ)
    (hN : 1 ≤ N) (hM : 1 ≤ M) :
    ∀ᵐ ω ∂environmentLaw,
      |planarTargetCocycle d a b N M (environmentTranslation a ω) x y -
        planarTargetCocycle d a b N M ω (a+x) (a+y)| ≤
      2*passageTime ω (a+x) (a+y)/M := by
  have hall : ∀ᵐ ω ∂environmentLaw, ∀ k : ℕ,
      |rectangleTargetCocycle (scaleVertex (k+1) d) a b M M (environmentTranslation a ω) x y -
        rectangleTargetCocycle (scaleVertex (k+1) d) a b M M ω (a+x) (a+y)| ≤
      2*passageTime ω (a+x) (a+y)/M :=
    ae_all_iff.mpr (fun k => rectangleTargetCocycle_shift_bound _ _ _ _ _ hM hM x y)
  filter_upwards [hall] with ω hω
  simp only [planarTargetCocycle, ← sub_div, ← sum_sub_distrib]
  exact abs_range_average_le hN (fun k _ => hω k)

theorem planarTargetCocycle_shift_integral (d a b x y : Vertex) (N M : ℕ)
    (hN : 1 ≤ N) (hM : 1 ≤ M) :
    (∫ ω, |planarTargetCocycle d a b N M (environmentTranslation a ω) x y -
      planarTargetCocycle d a b N M ω (a+x) (a+y)| ∂environmentLaw) ≤
      2*(latticeDistance x y : ℝ)/M := by
  have hi := ((environmentTranslation_preserving a).integrable_comp_of_integrable
    (integrable_planarTargetCocycle d a b x y N M)).sub
    (integrable_planarTargetCocycle d a b (a+x) (a+y) N M)
  apply (integral_mono_ae hi.abs
    (((integrable_passageTime (a+x) (a+y)).const_mul 2).div_const M)
    (planarTargetCocycle_shift_bound d a b x y N M hN hM)).trans
  rw [integral_div, integral_const_mul, mean_passageTime_translation]
  exact div_le_div_of_nonneg_right
    (mul_le_mul_of_nonneg_left (mean_passageTime_le_distance x y) (by norm_num)) (Nat.cast_nonneg M)

theorem planarTargetCocycle_eq_offsets (d a b : Vertex) (N M : ℕ)
    (ω : Environment) (x y : Vertex) :
    planarTargetCocycle d a b N M ω x y =
      (∑ i ∈ range M, ∑ j ∈ range M,
        offsetTargetCocycle (scaleVertex i a+scaleVertex j b) d N ω x y) / ((M : ℝ)*M) := by
  unfold planarTargetCocycle rectangleTargetCocycle offsetTargetCocycle
  simp only [← sum_div]
  rw [sum_comm (s := range N), sum_congr rfl (fun i _ => sum_comm (s := range N))]
  have he : ∀ k i j : ℕ,
      scaleVertex (k+1) d+scaleVertex i a+scaleVertex j b =
      scaleVertex i a+scaleVertex j b+scaleVertex (k+1) d := by intros; abel
  simp only [he]
  ring

theorem planarTargetCocycle_mean_error (d a b : Vertex) (N M : ℕ) (hM : 1 ≤ M)
    (K : ℝ) (hK : ∀ i ∈ range M, ∀ j ∈ range M,
      (latticeDistance 0 (scaleVertex i a+scaleVertex j b) : ℝ) ≤ K) :
    |(∫ ω, planarTargetCocycle d a b N M ω 0 d ∂environmentLaw) -
      meanPassageSequence d N/N| ≤ 2*K/N := by
  simp_rw [planarTargetCocycle_eq_offsets]
  rw [integral_div, integral_finsetSum _ (fun _ _ => integrable_finsetSum _
    (fun _ _ => integrable_offsetTargetCocycle _ _ _ _ _))]
  simp_rw [integral_finsetSum _ (fun _ _ => integrable_offsetTargetCocycle _ _ _ _ _)]
  have hn : (M : ℝ) ≠ 0 := by exact_mod_cast (show M ≠ 0 by omega)
  have he (c : ℝ) :
      (∑ i ∈ range M, ∑ j ∈ range M,
        ((∫ ω, offsetTargetCocycle (scaleVertex i a+scaleVertex j b) d N ω 0 d ∂environmentLaw)-c)) /
          ((M : ℝ)*M) =
      (∑ i ∈ range M, ∑ j ∈ range M,
        ∫ ω, offsetTargetCocycle (scaleVertex i a+scaleVertex j b) d N ω 0 d ∂environmentLaw) /
          ((M : ℝ)*M)-c := by
    simp only [sum_sub_distrib, sum_const, card_range, nsmul_eq_mul]
    field_simp
  rw [← he]
  have he' : ∀ f : ℕ → ℕ → ℝ,
      (∑ i ∈ range M, ∑ j ∈ range M, f i j) / ((M : ℝ)*M) =
      (∑ i ∈ range M, (∑ j ∈ range M, f i j)/M)/M := by
    intro f; rw [← sum_div, div_div]
  rw [he']
  apply abs_range_average_le hM
  intro i hi
  apply abs_range_average_le hM
  intro j hj
  exact (offsetTargetCocycle_mean_error _ d N).trans
    (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left (hK i hi j hj) (by norm_num))
      (Nat.cast_nonneg N))

lemma latticeDistance_planar_offset_le (a b : Vertex) (M i j : ℕ)
    (hi : i ∈ range M) (hj : j ∈ range M) :
    (latticeDistance 0 (scaleVertex i a+scaleVertex j b) : ℝ) ≤
      (M : ℝ)*((latticeDistance 0 a : ℝ)+latticeDistance 0 b) := by
  have ht := latticeDistance_triangle 0 (scaleVertex i a) (scaleVertex i a+scaleVertex j b)
  have he : latticeDistance (scaleVertex i a) (scaleVertex i a+scaleVertex j b) =
      latticeDistance 0 (scaleVertex j b) := by simp [latticeDistance]
  rw [he, latticeDistance_scaleVertex, latticeDistance_scaleVertex] at ht
  have hb : i*latticeDistance 0 a+j*latticeDistance 0 b ≤
      M*latticeDistance 0 a+M*latticeDistance 0 b :=
    Nat.add_le_add (Nat.mul_le_mul_right _ (Nat.le_of_lt (mem_range.mp hi)))
      (Nat.mul_le_mul_right _ (Nat.le_of_lt (mem_range.mp hj)))
  have hc := ht.trans hb
  exact_mod_cast (by simpa only [Nat.mul_add] using hc)

noncomputable def calibrationApprox (d a b : Vertex) (n : ℕ)
    (ω : Environment) (x y : Vertex) : ℝ :=
  planarTargetCocycle d a b ((n+1)*(n+1)) (n+1) ω x y

theorem calibrationApprox_mean_error (d a b : Vertex) (n : ℕ) :
    |(∫ ω, calibrationApprox d a b n ω 0 d ∂environmentLaw) -
      meanPassageSequence d ((n+1)*(n+1))/((n+1)*(n+1))| ≤
      (2*((latticeDistance 0 a : ℝ)+latticeDistance 0 b))/(n+1) := by
  have h := planarTargetCocycle_mean_error d a b ((n+1)*(n+1)) (n+1) (by omega)
    ((n+1)*((latticeDistance 0 a : ℝ)+latticeDistance 0 b))
    (by
      intro i hi j hj
      simpa only [Nat.cast_add, Nat.cast_one] using latticeDistance_planar_offset_le a b (n+1) i j hi hj)
  convert h using 1 <;> push_cast <;> try rfl
  field_simp

theorem calibrationApprox_mean_tendsto (d a b : Vertex) :
    Tendsto (fun n : ℕ => ∫ ω, calibrationApprox d a b n ω 0 d ∂environmentLaw)
      atTop (𝓝 (directionalMeanConstant d)) := by
  have hn : Tendsto (fun n : ℕ => n+1) atTop atTop := tendsto_add_atTop_nat 1
  have hs : Tendsto (fun n : ℕ => (n+1)*(n+1)) atTop atTop :=
    tendsto_atTop_mono (fun n => by nlinarith : ∀ n : ℕ, n+1 ≤ (n+1)*(n+1)) hn
  have hmean := (meanPassageSequence_tendsto d).comp hs
  have herr := (tendsto_const_div_atTop_nhds_zero_nat
    (2*((latticeDistance 0 a : ℝ)+latticeDistance 0 b))).comp hn
  have hz : Tendsto (fun n : ℕ =>
      (∫ ω, calibrationApprox d a b n ω 0 d ∂environmentLaw) -
      meanPassageSequence d ((n+1)*(n+1))/((n+1)*(n+1))) atTop (𝓝 0) := by
    apply squeeze_zero_norm (fun n => ?_) (by simpa only [Nat.cast_add, Nat.cast_one] using herr)
    simpa only [Real.norm_eq_abs, Function.comp_apply, Nat.cast_add, Nat.cast_one] using calibrationApprox_mean_error d a b n
  have ht := hz.add hmean
  simpa only [Function.comp_apply, Nat.cast_mul, Nat.cast_add, Nat.cast_one, sub_add_cancel, zero_add] using ht

theorem calibrationApprox_shift_tendsto (d a b x y : Vertex) :
    Tendsto (fun n : ℕ => ∫ ω,
      |calibrationApprox d a b n (environmentTranslation a ω) x y -
        calibrationApprox d a b n ω (a+x) (a+y)| ∂environmentLaw) atTop (𝓝 0) := by
  apply squeeze_zero (fun _ => integral_nonneg (fun _ => abs_nonneg _))
    (fun n => planarTargetCocycle_shift_integral d a b x y _ _ (by nlinarith) (by omega))
    ((tendsto_const_div_atTop_nhds_zero_nat (2*(latticeDistance x y : ℝ))).comp
      (tendsto_add_atTop_nat 1))

theorem calibrationApprox_second_shift_tendsto (d a b x y : Vertex) :
    Tendsto (fun n : ℕ => ∫ ω,
      |calibrationApprox d a b n (environmentTranslation b ω) x y -
        calibrationApprox d a b n ω (b+x) (b+y)| ∂environmentLaw) atTop (𝓝 0) := by
  unfold calibrationApprox
  simp_rw [planarTargetCocycle_swap d a b]
  exact calibrationApprox_shift_tendsto d b a x y

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/HilbertWeakCompactness.lean




namespace OAI

namespace CompanionFPP
open Topology Filter Metric Bornology

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]

lemma hilbert_bidual_surjective : Function.Surjective (NormedSpace.inclusionInDoubleDual ℝ H) := by
  intro F
  let g : StrongDual ℝ H := F.comp (InnerProductSpace.toDual ℝ H).toContinuousLinearEquiv.toContinuousLinearMap
  refine ⟨(InnerProductSpace.toDual ℝ H).symm g, ?_⟩
  ext l
  obtain ⟨y, rfl⟩ := (InnerProductSpace.toDual ℝ H).surjective l
  change inner ℝ y ((InnerProductSpace.toDual ℝ H).symm g) = g y
  rw [real_inner_comm, InnerProductSpace.toDual_symm_apply]

omit [CompleteSpace H] in

lemma isClosed_weakImage {s : Set H} (hc : Convex ℝ s) (hs : IsClosed s) :
    IsClosed (toWeakSpace ℝ H '' s) := by
  rw [← closure_eq_iff_isClosed, ← hc.toWeakSpace_closure ℝ, hs.closure_eq]

theorem hilbert_isCompact_weak_closedBall (r : ℝ) :
    IsCompact (toWeakSpace ℝ H '' closedBall (0 : H) r) := by
  have hc := NormedSpace.isCompact_closure_of_isBounded ℝ H
    (toWeakSpace ℝ H '' closedBall (0 : H) r) (by
      simpa only [Set.preimage_image_eq _ (toWeakSpace ℝ H).injective] using
        (isBounded_closedBall (x := (0 : H)) (r := r))) (by
      intro x _
      obtain ⟨y, hy⟩ := hilbert_bidual_surjective (H := H) (WeakDual.toStrongDual x)
      refine ⟨toWeakSpace ℝ H y, ?_⟩
      exact hy)
  rwa [(isClosed_weakImage (convex_closedBall (0 : H) r) isClosed_closedBall).closure_eq] at hc

theorem exists_weak_product_limit {I : Type*} (f : ℕ → I → H) (R : I → ℝ)
    (hb : ∀ n i, ‖f n i‖ ≤ R i) :
    ∃ (u : I → WeakSpace ℝ H) (l : Filter ℕ), l.NeBot ∧ l ≤ atTop ∧
      Tendsto (fun n i => toWeakSpace ℝ H (f n i)) l (𝓝 u) := by
  have hc : IsCompact {x : I → WeakSpace ℝ H | ∀ i, x i ∈ toWeakSpace ℝ H '' closedBall (0 : H) (R i)} :=
    isCompact_pi_infinite (fun i => hilbert_isCompact_weak_closedBall (H := H) (R i))
  obtain ⟨u, _, hu⟩ := hc.exists_mapClusterPt (f := atTop)
    (u := fun n i => toWeakSpace ℝ H (f n i)) (le_principal_iff.mpr (by
      change ∀ᶠ n : ℕ in atTop, ∀ i, toWeakSpace ℝ H (f n i) ∈ _
      exact Eventually.of_forall (fun n i => ⟨f n i, mem_closedBall_zero_iff.mpr (hb n i), rfl⟩)))
  exact ⟨u, atTop ⊓ comap (fun n i => toWeakSpace ℝ H (f n i)) (𝓝 u),
    (by simpa only [MapClusterPt, ClusterPt, ← Filter.push_pull', map_neBot_iff, inf_comm] using hu), inf_le_left, tendsto_iff_comap.mpr inf_le_right⟩

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/CalibrationL2.lean





namespace OAI

namespace CompanionFPP
open MeasureTheory Real Filter Topology

noncomputable abbrev CalibrationL2 := Lp ℝ 2 environmentLaw

noncomputable def passageL2 (x y : Vertex) : CalibrationL2 :=
  (passageTime_memLp_two x y).toLp (fun ω => passageTime ω x y)

noncomputable def approxL2 (d a b : Vertex) (n : ℕ) (x y : Vertex) : CalibrationL2 :=
  (planarTargetCocycle_memLp_two d a b x y ((n+1)*(n+1)) (n+1)
    (by nlinarith) (by omega)).toLp (fun ω => calibrationApprox d a b n ω x y)

lemma coe_passageL2 (x y : Vertex) : passageL2 x y =ᵐ[environmentLaw] fun ω => passageTime ω x y :=
  MemLp.coeFn_toLp _

lemma coe_approxL2 (d a b : Vertex) (n : ℕ) (x y : Vertex) :
    approxL2 d a b n x y =ᵐ[environmentLaw] fun ω => calibrationApprox d a b n ω x y :=
  MemLp.coeFn_toLp _

theorem approxL2_norm_le (d a b : Vertex) (n : ℕ) (x y : Vertex) :
    ‖approxL2 d a b n x y‖ ≤ ‖passageL2 x y‖ := by
  apply Lp.norm_le_norm_of_ae_le
  filter_upwards [coe_approxL2 d a b n x y, coe_passageL2 x y,
    planarTargetCocycle_dominated d a b ((n+1)*(n+1)) (n+1) (by nlinarith) (by omega)] with ω hc hp hd
  rw [hc, hp, Real.norm_eq_abs, Real.norm_eq_abs]
  exact (hd x y).trans (le_abs_self _)

theorem approxL2_add (d a b : Vertex) (n : ℕ) (x y z : Vertex) :
    approxL2 d a b n x z = approxL2 d a b n x y + approxL2 d a b n y z := by
  apply Lp.ext
  filter_upwards [coe_approxL2 d a b n x z, coe_approxL2 d a b n x y,
    coe_approxL2 d a b n y z, Lp.coeFn_add (approxL2 d a b n x y) (approxL2 d a b n y z)]
    with ω hx hy hz ha
  rw [hx, ha, Pi.add_apply, hy, hz]
  exact planarTargetCocycle_add d a b _ _ ω x y z

noncomputable def translationL2 (a : Vertex) : CalibrationL2 →L[ℝ] CalibrationL2 :=
  (Lp.compMeasurePreservingₗᵢ ℝ (environmentTranslation a)
    (environmentTranslation_preserving a)).toContinuousLinearMap

lemma coe_translationL2 (a : Vertex) (f : CalibrationL2) :
    translationL2 a f =ᵐ[environmentLaw] fun ω => f (environmentTranslation a ω) :=
  Lp.coeFn_compMeasurePreserving f (environmentTranslation_preserving a)

theorem approxL2_shift_norm_le (d a b : Vertex) (n : ℕ) (x y : Vertex) :
    ‖translationL2 a (approxL2 d a b n x y) - approxL2 d a b n (a+x) (a+y)‖ ≤
      (2/(n+1))*‖passageL2 (a+x) (a+y)‖ := by
  apply Lp.norm_le_mul_norm_of_ae_le_mul
  have hcomp := (environmentTranslation_preserving a).quasiMeasurePreserving.ae
    (coe_approxL2 d a b n x y)
  filter_upwards [coe_translationL2 a (approxL2 d a b n x y), hcomp,
    coe_approxL2 d a b n (a+x) (a+y), coe_passageL2 (a+x) (a+y),
    Lp.coeFn_sub (translationL2 a (approxL2 d a b n x y)) (approxL2 d a b n (a+x) (a+y)),
    planarTargetCocycle_shift_bound d a b x y ((n+1)*(n+1)) (n+1) (by nlinarith) (by omega)]
    with ω ht hc he hp hs hb
  rw [hs, Pi.sub_apply, ht, hc, he, hp, Real.norm_eq_abs, Real.norm_eq_abs]
  calc
    _ ≤ 2*passageTime ω (a+x) (a+y)/(n+1) := by exact_mod_cast hb
    _ ≤ (2/(n+1))*|passageTime ω (a+x) (a+y)| := by
      calc
        _ = (2/((n : ℝ)+1))*passageTime ω (a+x) (a+y) := by ring
        _ ≤ _ := mul_le_mul_of_nonneg_left (le_abs_self _) (by positivity)

theorem approxL2_shift_tendsto (d a b x y : Vertex) :
    Tendsto (fun n : ℕ => translationL2 a (approxL2 d a b n x y) -
      approxL2 d a b n (a+x) (a+y)) atTop (𝓝 0) := by
  apply squeeze_zero_norm (fun n => approxL2_shift_norm_le d a b n x y)
  have h := ((tendsto_const_div_atTop_nhds_zero_nat (2 : ℝ)).comp
    (tendsto_add_atTop_nat 1)).mul_const ‖passageL2 (a+x) (a+y)‖
  simpa only [Function.comp_apply, Nat.cast_add, Nat.cast_one, zero_mul] using h

theorem exists_calibration_weak_limit (d a b : Vertex) :
    ∃ (B : Vertex → Vertex → CalibrationL2) (l : Filter ℕ), l.NeBot ∧ l ≤ atTop ∧
      ∀ x y, Tendsto (fun n => toWeakSpace ℝ CalibrationL2 (approxL2 d a b n x y)) l
        (𝓝 (toWeakSpace ℝ CalibrationL2 (B x y))) := by
  obtain ⟨u,l,hl,hle,hu⟩ := exists_weak_product_limit
    (fun n (p : Vertex × Vertex) => approxL2 d a b n p.1 p.2)
    (fun p => ‖passageL2 p.1 p.2‖) (fun n p => approxL2_norm_le d a b n p.1 p.2)
  refine ⟨fun x y => (toWeakSpace ℝ CalibrationL2).symm (u (x,y)), l, hl, hle, ?_⟩
  intro x y
  exact (continuous_apply (x,y)).tendsto (u) |>.comp hu

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/WeakCalibration.lean


namespace OAI

namespace CompanionFPP
open MeasureTheory Real Filter Topology

lemma convex_calibrationL2_Icc (u v : CalibrationL2) : Convex ℝ (Set.Icc u v) := by
  intro f hf g hg a b ha hb hab
  have hu₁ := (Lp.coeFn_le u f).mpr hf.1
  have hv₁ := (Lp.coeFn_le f v).mpr hf.2
  have hu₂ := (Lp.coeFn_le u g).mpr hg.1
  have hv₂ := (Lp.coeFn_le g v).mpr hg.2
  have he : ∀ᵐ ω ∂environmentLaw, (a • f + b • g) ω = a*f ω+b*g ω := by
    filter_upwards [Lp.coeFn_add (a • f) (b • g), Lp.coeFn_smul a f, Lp.coeFn_smul b g]
      with ω h₁ h₂ h₃
    simp only [h₁, Pi.add_apply, h₂, h₃, Pi.smul_apply, smul_eq_mul]
  constructor
  · apply (Lp.coeFn_le _ _).mp
    filter_upwards [hu₁,hu₂,he] with ω h₁ h₂ he
    rw [he]
    calc
      u ω = a*u ω+b*u ω := by rw [← add_mul, hab, one_mul]
      _ ≤ _ := add_le_add (mul_le_mul_of_nonneg_left h₁ ha) (mul_le_mul_of_nonneg_left h₂ hb)
  · apply (Lp.coeFn_le _ _).mp
    filter_upwards [hv₁,hv₂,he] with ω h₁ h₂ he
    rw [he]
    calc
      _ ≤ a*v ω+b*v ω := add_le_add (mul_le_mul_of_nonneg_left h₁ ha) (mul_le_mul_of_nonneg_left h₂ hb)
      _ = v ω := by rw [← add_mul, hab, one_mul]

lemma approxL2_mem_Icc (d a b : Vertex) (n : ℕ) (x y : Vertex) :
    approxL2 d a b n x y ∈ Set.Icc (-passageL2 x y) (passageL2 x y) := by
  have he : ∀ᵐ ω ∂environmentLaw,
      -(passageL2 x y) ω ≤ (approxL2 d a b n x y) ω ∧
      (approxL2 d a b n x y) ω ≤ (passageL2 x y) ω := by
    filter_upwards [coe_approxL2 d a b n x y, coe_passageL2 x y,
      planarTargetCocycle_dominated d a b ((n+1)*(n+1)) (n+1) (by nlinarith) (by omega)] with ω hc hp hd
    rw [hc,hp]
    exact abs_le.mp (hd x y)
  constructor
  · apply (Lp.coeFn_le _ _).mp
    filter_upwards [he,Lp.coeFn_neg (passageL2 x y)] with ω h hn
    simpa only [hn, Pi.neg_apply] using h.1
  · exact (Lp.coeFn_le _ _).mp (he.mono (fun _ h => h.2))

lemma weakLimit_mem_Icc {f : ℕ → CalibrationL2} {u v B : CalibrationL2}
    {l : Filter ℕ} [l.NeBot]
    (hconv : Tendsto (fun n => toWeakSpace ℝ CalibrationL2 (f n)) l
      (𝓝 (toWeakSpace ℝ CalibrationL2 B))) (hb : ∀ n, f n ∈ Set.Icc u v) :
    B ∈ Set.Icc u v := by
  have hc := isClosed_weakImage (convex_calibrationL2_Icc u v) isClosed_Icc
  have hmem := hc.mem_of_tendsto hconv (Eventually.of_forall (fun n => ⟨f n,hb n,rfl⟩))
  obtain ⟨g,hg,he⟩ := hmem
  have heq := (toWeakSpace ℝ CalibrationL2).injective he
  exact heq ▸ hg

noncomputable def meanL2 : CalibrationL2 →L[ℝ] ℝ :=
  innerSL ℝ ((memLp_const (μ := environmentLaw) (p := 2) (1 : ℝ)).toLp (fun _ => 1))

lemma meanL2_eq_integral (f : CalibrationL2) : meanL2 f = ∫ ω, f ω ∂environmentLaw := by
  change inner ℝ _ f = _
  rw [L2.inner_def]
  apply integral_congr_ae
  filter_upwards [MemLp.coeFn_toLp (memLp_const (μ := environmentLaw) (p := 2) (1 : ℝ))] with ω hω
  simp [RCLike.inner_apply]

lemma weak_eval_continuous (F : CalibrationL2 →L[ℝ] ℝ) :
    Continuous (fun f : WeakSpace ℝ CalibrationL2 => F ((toWeakSpace ℝ CalibrationL2).symm f)) :=
  WeakBilin.eval_continuous _ F

lemma approxL2_swap (d a b : Vertex) (n : ℕ) (x y : Vertex) :
    approxL2 d a b n x y = approxL2 d b a n x y := by
  apply Lp.ext
  filter_upwards [coe_approxL2 d a b n x y, coe_approxL2 d b a n x y] with ω h₁ h₂
  rw [h₁,h₂]
  exact planarTargetCocycle_swap d a b _ _ ω x y

theorem calibration_weak_limit_properties (d a b : Vertex)
    (B : Vertex → Vertex → CalibrationL2) (l : Filter ℕ) [l.NeBot] (hle : l ≤ atTop)
    (hconv : ∀ x y, Tendsto (fun n => toWeakSpace ℝ CalibrationL2 (approxL2 d a b n x y)) l
      (𝓝 (toWeakSpace ℝ CalibrationL2 (B x y)))) :
    (∀ x y, B x y ∈ Set.Icc (-passageL2 x y) (passageL2 x y)) ∧
    (∀ x y z, B x z = B x y + B y z) ∧
    meanL2 (B 0 d) = directionalMeanConstant d ∧
    (∀ x y, translationL2 a (B x y) = B (a+x) (a+y)) ∧
    (∀ x y, translationL2 b (B x y) = B (b+x) (b+y)) := by
  refine ⟨fun x y => weakLimit_mem_Icc (hconv x y) (fun n => approxL2_mem_Icc d a b n x y), ?_, ?_, ?_, ?_⟩
  · intro x y z
    apply (toWeakSpace ℝ CalibrationL2).injective
    have h := (hconv x y).add (hconv y z)
    simp only [← map_add, ← approxL2_add] at h
    exact tendsto_nhds_unique (hconv x z) h
  · have hm := ((weak_eval_continuous meanL2).tendsto _).comp (hconv 0 d)
    have he : ∀ n, meanL2 (approxL2 d a b n 0 d) =
        ∫ ω, calibrationApprox d a b n ω 0 d ∂environmentLaw := by
      intro n
      rw [meanL2_eq_integral]
      exact integral_congr_ae (coe_approxL2 d a b n 0 d)
    have hm' : Tendsto (fun n => meanL2 (approxL2 d a b n 0 d)) l
        (𝓝 (directionalMeanConstant d)) := by
      simp_rw [he]
      exact (calibrationApprox_mean_tendsto d a b).mono_left hle
    exact tendsto_nhds_unique hm hm'
  · intro x y
    have h := (((WeakSpace.map (translationL2 a)).continuous.tendsto _).comp (hconv x y)).sub
      (hconv (a+x) (a+y))
    have hz := (toWeakSpaceCLM ℝ CalibrationL2).continuous.tendsto 0 |>.comp
      ((approxL2_shift_tendsto d a b x y).mono_left hle)
    have he : toWeakSpace ℝ CalibrationL2 (translationL2 a (B x y) - B (a+x) (a+y)) =
        toWeakSpace ℝ CalibrationL2 0 := tendsto_nhds_unique h hz
    exact sub_eq_zero.mp ((toWeakSpace ℝ CalibrationL2).injective he)
  · intro x y
    have h := (((WeakSpace.map (translationL2 b)).continuous.tendsto _).comp (hconv x y)).sub
      (hconv (b+x) (b+y))
    have hz' := approxL2_shift_tendsto d b a x y
    simp_rw [approxL2_swap d b a] at hz'
    have hz := (toWeakSpaceCLM ℝ CalibrationL2).continuous.tendsto 0 |>.comp (hz'.mono_left hle)
    have he : toWeakSpace ℝ CalibrationL2 (translationL2 b (B x y) - B (b+x) (b+y)) =
        toWeakSpace ℝ CalibrationL2 0 := tendsto_nhds_unique h hz
    exact sub_eq_zero.mp ((toWeakSpace ℝ CalibrationL2).injective he)

theorem exists_directional_calibrationL2 (d a b : Vertex) :
    ∃ B : Vertex → Vertex → CalibrationL2,
    (∀ x y, B x y ∈ Set.Icc (-passageL2 x y) (passageL2 x y)) ∧
    (∀ x y z, B x z = B x y + B y z) ∧
    meanL2 (B 0 d) = directionalMeanConstant d ∧
    (∀ x y, translationL2 a (B x y) = B (a+x) (a+y)) ∧
    (∀ x y, translationL2 b (B x y) = B (b+x) (b+y)) := by
  obtain ⟨B,l,hl,hle,hconv⟩ := exists_calibration_weak_limit d a b
  let : l.NeBot := hl
  exact ⟨B, calibration_weak_limit_properties d a b B l hle hconv⟩

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/LocalSelection.lean



namespace OAI

namespace CompanionFPP
open MeasureTheory

noncomputable instance encodable_lattice_walk (x y : Vertex) : Encodable (lattice.Walk x y) :=
  Encodable.ofCountable _

noncomputable def enumerateWalk (x y : Vertex) (n : ℕ) : lattice.Walk x y :=
  (Encodable.decode (α := lattice.Walk x y) n).getD (Classical.choice (lattice_walk x y))

lemma enumerateWalk_surjective (x y : Vertex) : Function.Surjective (enumerateWalk x y) := by
  intro p
  exact ⟨Encodable.encode p, by simp [enumerateWalk]⟩

def minimizesLocally (x y : Vertex) (R n : ℕ) (ω : Environment) : Prop :=
  (enumerateWalk x y n).IsPath ∧ (enumerateWalk x y n).length < R ∧
    pathCost ω (enumerateWalk x y n) = localPassageTime ω x y R

lemma exists_minimizesLocally (x y : Vertex) (R : ℕ) (hR : latticeDistance x y < R)
    (ω : Environment) : ∃ n, minimizesLocally x y R n ω := by
  obtain ⟨p,hp,hl,hm⟩ := local_geodesic_exists ω x y R hR
  obtain ⟨n,rfl⟩ := enumerateWalk_surjective x y p
  exact ⟨n,hp,hl,hm⟩

lemma measurableSet_minimizesLocally (x y : Vertex) (R n : ℕ) :
    MeasurableSet {ω : Environment | minimizesLocally x y R n ω} := by
  unfold minimizesLocally
  by_cases hp : (enumerateWalk x y n).IsPath
  · by_cases hl : (enumerateWalk x y n).length < R
    · simpa [hp,hl] using measurableSet_eq_fun (measurable_pathCost (enumerateWalk x y n))
        (measurable_localPassageTime x y R)
    · simp [hl]
  · simp [hp]

noncomputable def localSelectionIndex (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) (ω : Environment) : ℕ := by
  classical
  exact Nat.find (exists_minimizesLocally x y R hR ω)

@[fun_prop] theorem measurable_localSelectionIndex (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) : Measurable (localSelectionIndex x y R hR) := by
  classical
  exact measurable_find _ (measurableSet_minimizesLocally x y R)

noncomputable def selectedLocalPath (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) (ω : Environment) : lattice.Walk x y :=
  enumerateWalk x y (localSelectionIndex x y R hR ω)

theorem selectedLocalPath_spec (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) (ω : Environment) :
    (selectedLocalPath x y R hR ω).IsPath ∧
    (selectedLocalPath x y R hR ω).length < R ∧
    pathCost ω (selectedLocalPath x y R hR ω) = localPassageTime ω x y R := by
  classical
  exact Nat.find_spec (exists_minimizesLocally x y R hR ω)

theorem measurable_selectedLocalPath_observation (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) (f : lattice.Walk x y → ℝ) :
    Measurable (fun ω => f (selectedLocalPath x y R hR ω)) := by
  exact (measurable_of_countable (f := fun n : ℕ => f (enumerateWalk x y n))).comp
    (measurable_localSelectionIndex x y R hR)

theorem selectedLocalPath_eq_of_agree (x y : Vertex) (R : ℕ)
    (hR : latticeDistance x y < R) (ω ω' : Environment)
    (h : ∀ e ∈ localEdges x R, ω e = ω' e) :
    selectedLocalPath x y R hR ω = selectedLocalPath x y R hR ω' := by
  classical
  have he : ∀ n, minimizesLocally x y R n ω ↔ minimizesLocally x y R n ω' := by
    intro n
    unfold minimizesLocally
    by_cases hp : (enumerateWalk x y n).IsPath
    · by_cases hl : (enumerateWalk x y n).length < R
      · rw [local_pathCost_eq ω ω' h _ hp hl,
          localPassageTime_eq_of_agree ω ω' x y R h]
      · simp [hl]
    · simp [hp]
  unfold selectedLocalPath localSelectionIndex
  congr 1
  exact Nat.find_congr' (fun {n} => he n)

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/LocalCovariance.lean



namespace OAI

namespace CompanionFPP
open MeasureTheory

lemma environmentTranslation_add (a b : Vertex) (ω : Environment) :
    environmentTranslation a (environmentTranslation b ω) =
      environmentTranslation (b+a) ω := by
  funext e
  unfold environmentTranslation
  congr 1
  apply Subtype.ext
  change Sym2.map (fun x : Vertex => b+x) (Sym2.map (fun x : Vertex => a+x) e.val) =
    Sym2.map (fun x : Vertex => (b+a)+x) e.val
  rw [Sym2.map_map]
  congr 1
  funext x
  simp only [Function.comp_apply, add_assoc]

lemma pathCost_copy {x y x' y' : Vertex} (ω : Environment)
    (p : lattice.Walk x y) (hx : x = x') (hy : y = y') :
    pathCost ω (p.copy hx hy) = pathCost ω p := by
  cases hx
  cases hy
  rfl

noncomputable def localPatch (d : Vertex) (R : ℕ) (hR : latticeDistance 0 d < R)
    (x : Vertex) (ω : Environment) : lattice.Walk x (x+d) :=
  ((selectedLocalPath 0 d R hR (environmentTranslation x ω)).map
    (latticeTranslation x).toHom).copy
      (show (latticeTranslation x).toHom 0 = x from add_zero x)
      (show (latticeTranslation x).toHom d = x+d from rfl)

lemma localPatch_support (d : Vertex) (R : ℕ) (hR : latticeDistance 0 d < R)
    (x : Vertex) (ω : Environment) :
    (localPatch d R hR x ω).support =
      (selectedLocalPath 0 d R hR (environmentTranslation x ω)).support.map (fun v => x+v) := by
  unfold localPatch
  rw [SimpleGraph.Walk.support_copy, SimpleGraph.Walk.support_map]
  rfl

theorem localPatch_spec (d : Vertex) (R : ℕ) (hR : latticeDistance 0 d < R)
    (x : Vertex) (ω : Environment) :
    (localPatch d R hR x ω).IsPath ∧ (localPatch d R hR x ω).length < R ∧
      pathCost ω (localPatch d R hR x ω) =
        localPassageTime (environmentTranslation x ω) 0 d R := by
  obtain ⟨hp,hl,hm⟩ := selectedLocalPath_spec 0 d R hR (environmentTranslation x ω)
  constructor
  · unfold localPatch
    rw [SimpleGraph.Walk.isPath_copy]
    exact hp.map (f := (latticeTranslation x).toHom) (latticeTranslation x).injective
  constructor
  · unfold localPatch
    rw [SimpleGraph.Walk.length_copy, SimpleGraph.Walk.length_map]
    exact hl
  · unfold localPatch
    rw [pathCost_copy, pathCost_map_translation]
    exact hm

theorem localPatch_covariance (d : Vertex) (R : ℕ) (hR : latticeDistance 0 d < R)
    (a x : Vertex) (ω : Environment) :
    (localPatch d R hR (a+x) ω).support =
      (localPatch d R hR x (environmentTranslation a ω)).support.map (fun v => a+v) := by
  simp only [localPatch_support, environmentTranslation_add, List.map_map]
  congr 1
  funext v
  simp only [Function.comp_apply, add_assoc]

theorem measurable_localPatch_observation (d : Vertex) (R : ℕ)
    (hR : latticeDistance 0 d < R) (x : Vertex) (f : lattice.Walk x (x+d) → ℝ) :
    Measurable (fun ω => f (localPatch d R hR x ω)) := by
  exact (measurable_selectedLocalPath_observation 0 d R hR
    (fun p => f ((p.map (latticeTranslation x).toHom).copy (add_zero x) rfl))).comp
      (measurable_environmentTranslation x)

theorem localPatch_eq_of_agree (d : Vertex) (R : ℕ) (hR : latticeDistance 0 d < R)
    (x : Vertex) (ω ω' : Environment)
    (h : ∀ e ∈ localEdges 0 R,
      ω ((latticeTranslation x).mapEdgeSet e) = ω' ((latticeTranslation x).mapEdgeSet e)) :
    localPatch d R hR x ω = localPatch d R hR x ω' := by
  unfold localPatch
  rw [selectedLocalPath_eq_of_agree 0 d R hR (environmentTranslation x ω)
    (environmentTranslation x ω') h]

theorem localPatch_cost_integrable (d : Vertex) (R : ℕ) (hR : latticeDistance 0 d < R)
    (x : Vertex) : Integrable (fun ω : Environment => pathCost ω (localPatch d R hR x ω))
      environmentLaw := by
  simp_rw [(localPatch_spec d R hR x _).2.2]
  exact (environmentTranslation_preserving x).integrable_comp_of_integrable
    (integrable_localPassageTime 0 d R hR)

theorem localPatch_mean (d : Vertex) (R : ℕ) (hR : latticeDistance 0 d < R)
    (x : Vertex) :
    (∫ ω : Environment, pathCost ω (localPatch d R hR x ω) ∂environmentLaw) =
      ∫ ω : Environment, localPassageTime ω 0 d R ∂environmentLaw := by
  simp_rw [(localPatch_spec d R hR x _).2.2]
  have hm := integral_map (μ := environmentLaw) (measurable_environmentTranslation x).aemeasurable
    (measurable_localPassageTime 0 d R).aestronglyMeasurable
  rw [(environmentTranslation_preserving x).map_eq] at hm
  exact hm.symm

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/StationaryCalibration.lean



namespace OAI

namespace CompanionFPP
open MeasureTheory Filter Topology

lemma environmentTranslation_zero (ω : Environment) : environmentTranslation 0 ω = ω := by
  funext e
  unfold environmentTranslation
  congr 1
  apply Subtype.ext
  change Sym2.map (fun x : Vertex => 0+x) e.val = e.val
  simp

lemma translationL2_zero (f : CalibrationL2) : translationL2 0 f = f := by
  apply Lp.ext
  filter_upwards [coe_translationL2 0 f] with ω hω
  simpa only [environmentTranslation_zero] using hω

lemma translationL2_add (a b : Vertex) (f : CalibrationL2) :
    translationL2 (a+b) f = translationL2 a (translationL2 b f) := by
  apply Lp.ext
  have hc := (environmentTranslation_preserving a).quasiMeasurePreserving.ae (coe_translationL2 b f)
  filter_upwards [coe_translationL2 (a+b) f, coe_translationL2 a (translationL2 b f), hc]
    with ω h₁ h₂ h₃
  rw [h₁,h₂,h₃,environmentTranslation_add]

lemma translationL2_injective (a : Vertex) : Function.Injective (translationL2 a) :=
  (Lp.compMeasurePreservingₗᵢ ℝ (E := ℝ) (p := 2) (environmentTranslation a)
    (environmentTranslation_preserving a)).injective

noncomputable def calibrationCovarianceSubgroup (B : Vertex → Vertex → CalibrationL2) :
    AddSubgroup Vertex where
  carrier := {a | ∀ x y, translationL2 a (B x y) = B (a+x) (a+y)}
  zero_mem' := by intro x y; simp only [translationL2_zero, zero_add]
  add_mem' := by
    intro a b ha hb x y
    rw [translationL2_add, hb, ha]
    simp only [add_assoc]
  neg_mem' := by
    intro a ha x y
    apply translationL2_injective a
    rw [← translationL2_add, add_neg_cancel, translationL2_zero, ha]
    simp only [add_neg_cancel_left]

lemma covariance_of_generators (B : Vertex → Vertex → CalibrationL2)
    (h₁ : ∀ x y, translationL2 (1,0) (B x y) = B ((1,0)+x) ((1,0)+y))
    (h₂ : ∀ x y, translationL2 (0,1) (B x y) = B ((0,1)+x) ((0,1)+y)) :
    ∀ a x y, translationL2 a (B x y) = B (a+x) (a+y) := by
  intro a
  have hmem : a ∈ calibrationCovarianceSubgroup B := by
    have he : a = a.1 • ((1,0) : Vertex) + a.2 • ((0,1) : Vertex) := by ext <;> simp
    rw [he]
    exact (calibrationCovarianceSubgroup B).add_mem
      ((calibrationCovarianceSubgroup B).zsmul_mem h₁ a.1)
      ((calibrationCovarianceSubgroup B).zsmul_mem h₂ a.2)
  exact hmem

structure DirectionalCalibration (d : Vertex) where
  value : Environment → Vertex → Vertex → ℝ
  measurable : ∀ x y, Measurable (fun ω => value ω x y)
  memLp : ∀ x y, MemLp (fun ω => value ω x y) 2 environmentLaw
  dominated : ∀ᵐ ω ∂environmentLaw, ∀ x y, |value ω x y| ≤ passageTime ω x y
  additive : ∀ᵐ ω ∂environmentLaw, ∀ x y z, value ω x z = value ω x y+value ω y z
  covariant : ∀ᵐ ω ∂environmentLaw, ∀ a x y,
    value (environmentTranslation a ω) x y = value ω (a+x) (a+y)
  directional_mean : (∫ ω, value ω 0 d ∂environmentLaw) = directionalMeanConstant d

theorem exists_directionalCalibration (d : Vertex) : Nonempty (DirectionalCalibration d) := by
  obtain ⟨B,hdom,hadd,hmean,h₁,h₂⟩ := exists_directional_calibrationL2 d (1,0) (0,1)
  have hcov := covariance_of_generators B h₁ h₂
  refine ⟨{ value := fun ω x y => B x y ω
            measurable := fun x y => (Lp.stronglyMeasurable (B x y)).measurable
            memLp := fun x y => Lp.memLp (B x y)
            dominated := ?_
            additive := ?_
            covariant := ?_
            directional_mean := ?_ }⟩
  · apply ae_all_iff.mpr
    intro x
    apply ae_all_iff.mpr
    intro y
    have hlow := (Lp.coeFn_le _ _).mpr (hdom x y).1
    have hupp := (Lp.coeFn_le _ _).mpr (hdom x y).2
    filter_upwards [hlow,hupp,coe_passageL2 x y,Lp.coeFn_neg (passageL2 x y)]
      with ω hl hu hp hn
    apply abs_le.mpr
    rw [hn,Pi.neg_apply,hp] at hl
    rw [hp] at hu
    exact ⟨hl,hu⟩
  · apply ae_all_iff.mpr
    intro x
    apply ae_all_iff.mpr
    intro y
    apply ae_all_iff.mpr
    intro z
    have h := Lp.coeFn_add (B x y) (B y z)
    rw [← hadd] at h
    exact h
  · apply ae_all_iff.mpr
    intro a
    apply ae_all_iff.mpr
    intro x
    apply ae_all_iff.mpr
    intro y
    have h := coe_translationL2 a (B x y)
    rw [hcov] at h
    exact h.symm
  · rwa [meanL2_eq_integral] at hmean

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/CalibrationMean.lean


namespace OAI

namespace CompanionFPP
open MeasureTheory Filter Topology
namespace DirectionalCalibration
variable {d : Vertex} (C : DirectionalCalibration d)

lemma integrable (x y : Vertex) : Integrable (fun ω => C.value ω x y) environmentLaw :=
  MemLp.integrable (by norm_num) (C.memLp x y)

lemma mean_translation (a x y : Vertex) :
    (∫ ω, C.value ω (a+x) (a+y) ∂environmentLaw) =
      ∫ ω, C.value ω x y ∂environmentLaw := by
  calc
    _ = ∫ ω, C.value (environmentTranslation a ω) x y ∂environmentLaw := by
      apply integral_congr_ae
      filter_upwards [C.covariant] with ω hω
      exact (hω a x y).symm
    _ = _ := by
      have h := integral_map (μ := environmentLaw) (measurable_environmentTranslation a).aemeasurable
        (C.measurable x y).aestronglyMeasurable
      rw [(environmentTranslation_preserving a).map_eq] at h
      exact h.symm

noncomputable def meanHom : Vertex →+ ℝ where
  toFun x := ∫ ω, C.value ω 0 x ∂environmentLaw
  map_zero' := by
    apply integral_eq_zero_of_ae
    filter_upwards [C.additive] with ω hω
    have h := hω 0 0 0
    change C.value ω 0 0 = 0
    linarith
  map_add' x y := by
    have he : (∫ ω, C.value ω 0 (x+y) ∂environmentLaw) =
        (∫ ω, C.value ω 0 x ∂environmentLaw) + (∫ ω, C.value ω x (x+y) ∂environmentLaw) := by
      rw [← integral_add (C.integrable 0 x) (C.integrable x (x+y))]
      apply integral_congr_ae
      filter_upwards [C.additive] with ω hω
      exact hω 0 x (x+y)
    have ht := C.mean_translation x 0 y
    simp only [add_zero] at ht
    exact he.trans (congrArg (_ + ·) ht)

lemma meanHom_direction : C.meanHom d = directionalMeanConstant d := C.directional_mean

lemma scaleVertex_eq_nsmul (n : ℕ) (x : Vertex) : scaleVertex n x = n • x := by
  ext <;> simp [scaleVertex]

lemma meanHom_scale (n : ℕ) (x : Vertex) : C.meanHom (scaleVertex n x) = (n : ℝ)*C.meanHom x := by
  rw [scaleVertex_eq_nsmul, map_nsmul, nsmul_eq_mul]

lemma meanHom_le_mean (x : Vertex) :
    C.meanHom x ≤ ∫ ω, passageTime ω 0 x ∂environmentLaw := by
  apply integral_mono_ae (C.integrable 0 x) (integrable_passageTime 0 x)
  filter_upwards [C.dominated] with ω hω
  exact (le_abs_self _).trans (hω 0 x)

theorem meanHom_le_directionalMeanConstant (x : Vertex) : C.meanHom x ≤ directionalMeanConstant x := by
  apply ge_of_tendsto (meanPassageSequence_tendsto x)
  filter_upwards [eventually_ge_atTop 1] with n hn
  have h := C.meanHom_le_mean (scaleVertex n x)
  rw [C.meanHom_scale] at h
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  change (n : ℝ)*C.meanHom x ≤ meanPassageSequence x n at h
  exact (le_div_iff₀ hn').mpr (by simpa only [mul_comm (C.meanHom x)] using h)

lemma meanHom_coordinates (x : Vertex) :
    C.meanHom x = (x.1 : ℝ)*C.meanHom (1,0)+(x.2 : ℝ)*C.meanHom (0,1) := by
  have he : x = x.1 • ((1,0) : Vertex) + x.2 • ((0,1) : Vertex) := by ext <;> simp
  conv_lhs => rw [he, map_add, map_zsmul, map_zsmul]
  simp only [zsmul_eq_mul]

noncomputable def meanLinear : Plane →ₗ[ℝ] ℝ where
  toFun x := x.1*C.meanHom (1,0)+x.2*C.meanHom (0,1)
  map_add' x y := by simp only [Prod.fst_add, Prod.snd_add]; ring
  map_smul' c x := by simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, RingHom.id_apply]; ring

lemma meanLinear_embed (x : Vertex) : C.meanLinear (embed x) = C.meanHom x :=
  (C.meanHom_coordinates x).symm

lemma mean_value (x y : Vertex) :
    (∫ ω, C.value ω x y ∂environmentLaw) = C.meanHom (y-x) := by
  change (∫ ω, C.value ω x y ∂environmentLaw) = ∫ ω, C.value ω 0 (y-x) ∂environmentLaw
  have h := C.mean_translation x 0 (y-x)
  simpa only [add_zero, add_sub_cancel] using h

theorem meanHom_eq_of_flat_neighborhood (h : Vertex →+ ℝ)
    (hd : directionalMeanConstant d = h d)
    (hflat : ∀ e ∈ ({(1,0),(0,1)} : Finset Vertex), ∃ n : ℕ,
      directionalMeanConstant (scaleVertex n d+e) = h (scaleVertex n d+e) ∧
      directionalMeanConstant (scaleVertex n d-e) = h (scaleVertex n d-e)) :
    C.meanHom = h := by
  have heq (e : Vertex) (he : e ∈ ({(1,0),(0,1)} : Finset Vertex)) : C.meanHom e = h e := by
    obtain ⟨n,hp,hm⟩ := hflat e he
    have hbase : C.meanHom (scaleVertex n d) = h (scaleVertex n d) := by
      rw [scaleVertex_eq_nsmul, map_nsmul, map_nsmul, C.meanHom_direction, hd]
    have h₁ := C.meanHom_le_directionalMeanConstant (scaleVertex n d+e)
    have h₂ := C.meanHom_le_directionalMeanConstant (scaleVertex n d-e)
    rw [hp, map_add, map_add, hbase] at h₁
    rw [hm, map_sub, map_sub, hbase] at h₂
    linarith
  ext x
  have hx : x = x.1 • ((1,0) : Vertex) + x.2 • ((0,1) : Vertex) := by ext <;> simp
  rw [hx, map_add, map_add, map_zsmul, map_zsmul, map_zsmul, map_zsmul,
    heq (1,0) (by simp), heq (0,1) (by simp)]

end DirectionalCalibration

theorem exists_calibration_prescribed_mean (d : Vertex) (h : Vertex →+ ℝ)
    (hd : directionalMeanConstant d = h d)
    (hflat : ∀ e ∈ ({(1,0),(0,1)} : Finset Vertex), ∃ n : ℕ,
      directionalMeanConstant (scaleVertex n d+e) = h (scaleVertex n d+e) ∧
      directionalMeanConstant (scaleVertex n d-e) = h (scaleVertex n d-e)) :
    ∃ C : DirectionalCalibration d, ∀ x y,
      (∫ ω, C.value ω x y ∂environmentLaw) = h (y-x) := by
  obtain ⟨C⟩ := exists_directionalCalibration d
  refine ⟨C,fun x y => ?_⟩
  rw [C.mean_value, C.meanHom_eq_of_flat_neighborhood h hd hflat]

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/DirectionalConvergence.lean





namespace OAI

namespace CompanionFPP
open MeasureTheory Real Filter Topology

lemma exp_neg_sqrt_le (a m : ℝ) (ha : 0 < a) (hm : 0 < m) :
    exp (-(a*sqrt m)) ≤ (24/a^4)/m^2 := by
  have h := Real.pow_div_factorial_le_exp (a*sqrt m) (by positivity) 4
  have hs := sq_sqrt hm.le
  have he : (a*sqrt m)^4 = a^4*m^2 := by
    rw [mul_pow, show sqrt m^4 = (sqrt m^2)^2 by ring, hs]
  rw [he] at h
  norm_num at h
  rw [exp_neg, ← one_div, div_div]
  apply (div_le_div_iff₀ (exp_pos _) (by positivity)).mpr
  nlinarith

lemma summable_exp_neg_sqrt (a : ℝ) (ha : 0 < a) :
    Summable (fun n : ℕ => exp (-(a*sqrt (n+1)))) := by
  have h := ((summable_one_div_nat_pow.mpr (by norm_num : 1 < (2 : ℕ))).comp_injective
    (show Function.Injective (fun n : ℕ => n+1) from fun _ _ h => Nat.add_right_cancel h)).mul_left (24/a^4)
  apply h.of_nonneg_of_le (fun n => (exp_pos _).le)
  intro n
  simpa only [Function.comp_apply, Nat.cast_add, Nat.cast_one, mul_one_div] using exp_neg_sqrt_le a (n+1) ha (by positivity)

lemma directional_centered_tail (x : Vertex) (hx : x ≠ 0) (ε : ℝ) (hε : 0 < ε) (n : ℕ) :
    environmentLaw.real {ω | ε*(n+1) ≤
      |passageTime ω 0 (scaleVertex (n+1) x)-meanPassageSequence x (n+1)|} ≤
      ((2*exp 1+4)*exp 10)*exp (-((ε/(64*sqrt (latticeDistance 0 x)))*sqrt (n+1))) := by
  have hd : 0 < latticeDistance 0 x := by
    by_contra h
    have hz : latticeDistance 0 x = 0 := by omega
    apply hx
    ext <;> simp_all [latticeDistance]
  have hd' : (0 : ℝ) < latticeDistance 0 x := by exact_mod_cast hd
  have hm : 1 ≤ latticeDistance 0 (scaleVertex (n+1) x) := by
    rw [latticeDistance_scaleVertex]
    nlinarith
  have ht := passageTime_centered_concentration 0 (scaleVertex (n+1) x) hm
    ((ε/sqrt (latticeDistance 0 x))*sqrt (n+1)) (by positivity)
  rw [latticeDistance_scaleVertex, Nat.cast_mul, Nat.cast_add, Nat.cast_one, sqrt_mul (by positivity)] at ht
  have he : ε/sqrt (latticeDistance 0 x)*sqrt (n+1)*
      (sqrt (n+1)*sqrt (latticeDistance 0 x)) = ε*(n+1) := by
    have hs : sqrt (latticeDistance 0 x) ≠ 0 := (sqrt_pos.mpr hd').ne'
    have hn := sq_sqrt (show (0 : ℝ) ≤ n+1 by positivity)
    field_simp
    nlinarith
  rw [he] at ht
  convert ht using 1 <;> try rfl
  congr 2
  ring

lemma ae_directional_centered_small (x : Vertex) (hx : x ≠ 0) (ε : ℝ) (hε : 0 < ε) :
    ∀ᵐ ω ∂environmentLaw, ∀ᶠ n : ℕ in atTop,
      |passageTime ω 0 (scaleVertex (n+1) x)-meanPassageSequence x (n+1)| < ε*(n+1) := by
  have hd : (0 : ℝ) < latticeDistance 0 x := by
    have h : 0 < latticeDistance 0 x := by
      by_contra h
      have hz : latticeDistance 0 x = 0 := by omega
      apply hx
      ext <;> simp_all [latticeDistance]
    exact_mod_cast h
  have hs := (summable_exp_neg_sqrt (ε/(64*sqrt (latticeDistance 0 x))) (by positivity)).mul_left
    ((2*exp 1+4)*exp 10)
  have hsum : Summable (fun n : ℕ => environmentLaw.real {ω |
      ε*(n+1) ≤ |passageTime ω 0 (scaleVertex (n+1) x)-meanPassageSequence x (n+1)|}) :=
    hs.of_nonneg_of_le (fun _ => measureReal_nonneg) (directional_centered_tail x hx ε hε)
  have hsum' : (∑' n : ℕ, environmentLaw {ω |
      ε*(n+1) ≤ |passageTime ω 0 (scaleVertex (n+1) x)-meanPassageSequence x (n+1)|}) ≠ ⊤ := by
    simpa only [measureReal_def, ENNReal.ofReal_toReal (measure_ne_top _ _)] using hsum.tsum_ofReal_ne_top
  simpa only [Set.mem_ofPred_eq, not_le] using ae_eventually_notMem hsum'

theorem passageTime_directional_tendsto (x : Vertex) :
    ∀ᵐ ω ∂environmentLaw,
      Tendsto (fun n : ℕ => passageTime ω 0 (scaleVertex n x)/(n : ℝ)) atTop
        (𝓝 (directionalMeanConstant x)) := by
  by_cases hx : x = 0
  · subst x
    have hm : directionalMeanConstant 0 = 0 := by
      apply le_antisymm _ (directionalMeanConstant_nonneg 0)
      apply (directionalMeanConstant_le_mean 0).trans_eq
      apply integral_eq_zero_of_ae
      filter_upwards [passageTime_properties] with ω hω
      exact hω.2.1 0
    filter_upwards [passageTime_properties] with ω hω
    have hz : ∀ n, scaleVertex n (0 : Vertex) = 0 := by intro n; ext <;> simp [scaleVertex]
    simp_rw [hz, hω.2.1 0, zero_div, hm]
    exact tendsto_const_nhds
  · have hall : ∀ᵐ ω ∂environmentLaw, ∀ k : ℕ, ∀ᶠ n : ℕ in atTop,
        |passageTime ω 0 (scaleVertex (n+1) x)-meanPassageSequence x (n+1)| <
          (1/(k+1 : ℝ))*(n+1) :=
      ae_all_iff.mpr (fun k => ae_directional_centered_small x hx (1/(k+1)) (by positivity))
    filter_upwards [hall] with ω hω
    have hz : Tendsto (fun n : ℕ =>
        (passageTime ω 0 (scaleVertex (n+1) x)-meanPassageSequence x (n+1))/(n+1 : ℝ))
        atTop (𝓝 0) := by
      apply Metric.tendsto_nhds.mpr
      intro ε hε
      obtain ⟨k,hk⟩ := exists_nat_one_div_lt hε
      filter_upwards [hω k] with n hn
      rw [Real.dist_eq, sub_zero, abs_div, abs_of_pos (by positivity : (0 : ℝ) < n+1)]
      exact ((div_lt_iff₀ (by positivity : (0 : ℝ) < n+1)).mpr hn).trans hk
    have hm := (meanPassageSequence_tendsto x).comp (tendsto_add_atTop_nat 1)
    have ht := hz.add hm
    have hs : Tendsto (fun n : ℕ => passageTime ω 0 (scaleVertex (n+1) x)/(n+1 : ℝ))
        atTop (𝓝 (directionalMeanConstant x)) := by
      simpa only [Function.comp_apply, Nat.cast_add, Nat.cast_one, sub_div, sub_add_cancel, zero_add] using ht
    exact (tendsto_add_atTop_iff_nat 1).mp (by simpa only [Nat.cast_add, Nat.cast_one] using hs)

theorem passageTime_all_directions_tendsto :
    ∀ᵐ ω ∂environmentLaw, ∀ x : Vertex,
      Tendsto (fun n : ℕ => passageTime ω 0 (scaleVertex n x)/(n : ℝ)) atTop
        (𝓝 (directionalMeanConstant x)) :=
  ae_all_iff.mpr passageTime_directional_tendsto

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/LatticePassage/TimeConstantNorm.lean



namespace OAI

namespace CompanionFPP
open MeasureTheory Real Filter Topology Set
open scoped NNReal

lemma meanPassageSequence_neg (x : Vertex) (n : ℕ) :
    meanPassageSequence (-x) n = meanPassageSequence x n := by
  have he : scaleVertex n (-x) = -(scaleVertex n x) := by ext <;> simp [scaleVertex]
  unfold meanPassageSequence
  rw [he]
  have ht := mean_passageTime_translation (-(scaleVertex n x)) (scaleVertex n x) 0
  simp only [neg_add_cancel, add_zero] at ht
  rw [ht]
  apply integral_congr_ae
  filter_upwards [passageTime_properties] with ω hω
  exact hω.2.2.1 _ _

lemma directionalMeanConstant_neg (x : Vertex) : directionalMeanConstant (-x) = directionalMeanConstant x := by
  have h := meanPassageSequence_tendsto (-x)
  simp_rw [meanPassageSequence_neg] at h
  exact tendsto_nhds_unique h (meanPassageSequence_tendsto x)

lemma DirectionalCalibration.abs_meanHom_le {d : Vertex} (C : DirectionalCalibration d) (x : Vertex) :
    |C.meanHom x| ≤ directionalMeanConstant x := by
  apply abs_le.mpr
  have hp := C.meanHom_le_directionalMeanConstant x
  have hn := C.meanHom_le_directionalMeanConstant (-x)
  rw [map_neg, directionalMeanConstant_neg] at hn
  exact ⟨by linarith,hp⟩

lemma DirectionalCalibration.abs_meanHom_le_distance {d : Vertex} (C : DirectionalCalibration d) (x : Vertex) :
    |C.meanHom x| ≤ (latticeDistance 0 x : ℝ) :=
  (C.abs_meanHom_le x).trans ((directionalMeanConstant_le_mean x).trans (mean_passageTime_le_distance 0 x))

noncomputable def chosenCalibration (d : Vertex) : DirectionalCalibration d :=
  Classical.choice (exists_directionalCalibration d)

noncomputable def supportSeminorm (d : Vertex) : Seminorm ℝ Plane :=
  (normSeminorm ℝ ℝ).comp (chosenCalibration d).meanLinear

lemma supportSeminorm_apply (d : Vertex) (v : Plane) :
    supportSeminorm d v = |v.1*(chosenCalibration d).meanHom (1,0)+
      v.2*(chosenCalibration d).meanHom (0,1)| := rfl

lemma supportSeminorm_bound (d : Vertex) (v : Plane) : supportSeminorm d v ≤ 2*‖v‖ := by
  have h₁ : |(chosenCalibration d).meanHom (1,0)| ≤ 1 := by
    simpa [latticeDistance] using (chosenCalibration d).abs_meanHom_le_distance (1,0)
  have h₂ : |(chosenCalibration d).meanHom (0,1)| ≤ 1 := by
    simpa [latticeDistance] using (chosenCalibration d).abs_meanHom_le_distance (0,1)
  rw [supportSeminorm_apply]
  calc
    _ ≤ |v.1| * |(chosenCalibration d).meanHom (1,0)|+
        |v.2| * |(chosenCalibration d).meanHom (0,1)| := by
      simpa only [abs_mul] using abs_add_le (v.1*(chosenCalibration d).meanHom (1,0))
        (v.2*(chosenCalibration d).meanHom (0,1))
    _ ≤ |v.1|+|v.2| := by
      nlinarith [mul_le_mul_of_nonneg_left h₁ (abs_nonneg v.1),
        mul_le_mul_of_nonneg_left h₂ (abs_nonneg v.2)]
    _ ≤ 2*‖v‖ := by
      have hfst := norm_fst_le v
      have hsnd := norm_snd_le v
      simp only [Real.norm_eq_abs] at hfst hsnd
      linarith

lemma supportSeminorm_bddAbove : BddAbove (range supportSeminorm) := by
  refine ⟨(2 : ℝ≥0) • normSeminorm ℝ Plane, ?_⟩
  rintro _ ⟨d,rfl⟩ v
  exact supportSeminorm_bound d v

noncomputable def timeSeminorm : Seminorm ℝ Plane := ⨆ d : Vertex, supportSeminorm d

lemma timeSeminorm_bound (v : Plane) : timeSeminorm v ≤ 2*‖v‖ := by
  rw [timeSeminorm, Seminorm.iSup_apply supportSeminorm_bddAbove]
  exact ciSup_le (fun d => supportSeminorm_bound d v)

lemma timeSeminorm_continuous : Continuous timeSeminorm := by
  apply Seminorm.continuous_of_le (q := (2 : ℝ≥0) • normSeminorm ℝ Plane)
    (show Continuous (fun v : Plane => (2 : ℝ)*‖v‖) by fun_prop)
  exact timeSeminorm_bound

theorem timeSeminorm_embed (x : Vertex) : timeSeminorm (embed x) = directionalMeanConstant x := by
  have he (d : Vertex) : supportSeminorm d (embed x) = |(chosenCalibration d).meanHom x| := by
    change |(chosenCalibration d).meanLinear (embed x)| = _
    rw [(chosenCalibration d).meanLinear_embed]
  rw [timeSeminorm, Seminorm.iSup_apply supportSeminorm_bddAbove]
  apply le_antisymm
  · apply ciSup_le
    intro d
    rw [he]
    exact (chosenCalibration d).abs_meanHom_le x
  · have hb : BddAbove (range (fun d => supportSeminorm d (embed x))) :=
      ⟨2*‖embed x‖,by rintro _ ⟨d,rfl⟩; exact supportSeminorm_bound d (embed x)⟩
    have h := le_ciSup hb x
    rw [he, (chosenCalibration x).meanHom_direction, abs_of_nonneg (directionalMeanConstant_nonneg x)] at h
    exact h

lemma scaled_floor_tendsto (r : ℝ) :
    Tendsto (fun n : ℕ => (⌊(n+1 : ℝ)*r⌋ : ℝ)/(n+1)) atTop (𝓝 r) := by
  have hl : ∀ n : ℕ, r-1/(n+1 : ℝ) ≤ (⌊(n+1 : ℝ)*r⌋ : ℝ)/(n+1) := by
    intro n
    rw [le_div_iff₀ (by positivity : (0 : ℝ) < n+1), sub_mul,
      div_mul_cancel₀ _ (by positivity : (n+1 : ℝ) ≠ 0)]
    linarith [Int.lt_floor_add_one ((n+1 : ℝ)*r)]
  have hu : ∀ n : ℕ, (⌊(n+1 : ℝ)*r⌋ : ℝ)/(n+1) ≤ r := by
    intro n
    apply (div_le_iff₀ (by positivity : (0 : ℝ) < n+1)).mpr
    simpa only [mul_comm r] using Int.floor_le ((n+1 : ℝ)*r)
  have hlim := (tendsto_const_nhds (x := r) (f := atTop)).sub (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le (by simpa using hlim)
    tendsto_const_nhds hl hu

noncomputable def floorVertex (v : Plane) (n : ℕ) : Vertex := (⌊(n+1 : ℝ)*v.1⌋,⌊(n+1 : ℝ)*v.2⌋)

lemma floorVertex_scaled_tendsto (v : Plane) :
    Tendsto (fun n : ℕ => (1/(n+1 : ℝ)) • embed (floorVertex v n)) atTop (𝓝 v) := by
  have h := (scaled_floor_tendsto v.1).prodMk_nhds (scaled_floor_tendsto v.2)
  simpa only [floorVertex, embed, Prod.smul_mk, smul_eq_mul, one_div, div_eq_mul_inv, mul_comm, one_mul, Prod.mk.eta] using h

lemma timeSeminorm_scaled_lattice_lower (x : Vertex) (a : ℝ) (ha : 0 ≤ a) :
    (log 2/20)*(|(a • embed x).1|+|(a • embed x).2|) ≤ timeSeminorm (a • embed x) := by
  have h := mul_le_mul_of_nonneg_left (directionalMeanConstant_linear_lower x) ha
  rw [map_smul_eq_mul, Real.norm_eq_abs, abs_of_nonneg ha, timeSeminorm_embed]
  have he : (latticeDistance 0 x : ℝ) = |(x.1 : ℝ)|+|(x.2 : ℝ)| := by
    simp [latticeDistance]
  rw [he] at h
  simpa only [embed, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, abs_mul, abs_of_nonneg ha,
    mul_add, mul_assoc, mul_left_comm] using h

theorem timeSeminorm_linear_lower (v : Plane) :
    (log 2/20)*(|v.1|+|v.2|) ≤ timeSeminorm v := by
  have h := floorVertex_scaled_tendsto v
  have hl := ((continuous_fst.tendsto v).comp h).abs.add (((continuous_snd.tendsto v).comp h).abs)
  apply le_of_tendsto_of_tendsto (hl.const_mul (log 2/20)) (timeSeminorm_continuous.tendsto v |>.comp h)
  exact Eventually.of_forall (fun n => timeSeminorm_scaled_lattice_lower (floorVertex v n) _ (by positivity))

noncomputable def actualTimeNorm : TimeNorm where
  seminorm := timeSeminorm
  definite v hv := by
    have h := timeSeminorm_linear_lower v
    rw [hv] at h
    have hc : 0 < log 2/20 := by positivity
    have hz : |v.1|+|v.2| = 0 := by nlinarith [abs_nonneg v.1,abs_nonneg v.2]
    have h₁ : v.1 = 0 := abs_eq_zero.mp (by linarith [abs_nonneg v.1,abs_nonneg v.2])
    have h₂ : v.2 = 0 := abs_eq_zero.mp (by linarith [abs_nonneg v.1,abs_nonneg v.2])
    exact Prod.ext h₁ h₂

theorem actualTimeNorm_hasTimeConstant : HasTimeConstant actualTimeNorm := by
  filter_upwards [passageTime_all_directions_tendsto] with ω hω
  intro x
  change Tendsto (fun n : ℕ => passageTime ω (0 : Vertex) (scaleVertex n x)/(n : ℝ))
    atTop (𝓝 (timeSeminorm (embed x)))
  rw [timeSeminorm_embed]
  exact hω x

theorem exists_timeNorm_hasTimeConstant : ∃ μ : TimeNorm, HasTimeConstant μ :=
  ⟨actualTimeNorm, actualTimeNorm_hasTimeConstant⟩

end CompanionFPP

end OAI


-- BEGIN OAI/Probability/FirstPassage/ActualTimeConstant.lean





namespace OAI

namespace PlanarFPP
open MeasureTheory ProbabilityTheory Filter Set
open scoped Topology

noncomputable def actualSourceTimeConstant (v : Plane) : ℝ :=
  CompanionFPP.timeSeminorm (v 0,v 1)

theorem actualSourceTimeConstant_norm : TimeConstantNorm actualSourceTimeConstant where
  nonneg v := apply_nonneg _ _
  zero_iff v := by
    constructor
    · intro hv
      have he := CompanionFPP.actualTimeNorm.definite (v 0,v 1) hv
      ext i
      fin_cases i
      · exact congrArg Prod.fst he
      · exact congrArg Prod.snd he
    · rintro rfl
      exact map_zero _
  triangle v w := CompanionFPP.timeSeminorm.add_le' (v 0,v 1) (w 0,w 1)
  homogeneous a v := by
    change CompanionFPP.timeSeminorm (a • (v 0,v 1)) = _
    rw [map_smul_eq_mul,Real.norm_eq_abs]
    rfl

theorem actualSourceTimeConstant_bounds (v : Plane) :
    (Real.log 2/20)*‖v‖ ≤ actualSourceTimeConstant v ∧
      actualSourceTimeConstant v ≤ 2*‖v‖ := by
  constructor
  · exact (mul_le_mul_of_nonneg_left (plane_norm_le_coordinates v) (by positivity)).trans
      (CompanionFPP.timeSeminorm_linear_lower (v 0,v 1))
  · apply (CompanionFPP.timeSeminorm_bound (v 0,v 1)).trans
    have hh : ‖(v 0,v 1)‖ ≤ ‖v‖ := by
      rw [Prod.norm_def]
      exact max_le (plane_coordinate_le_norm v 0) (plane_coordinate_le_norm v 1)
    linarith

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} {τ : Edge → Ω → ℝ}

theorem actualSourceTimeConstant_lattice_limits (h : ExponentialEnvironment P τ) :
    ∀ᵐ ω ∂P, ∀ z : Vertex,
      Tendsto (fun n : ℕ => passageTime (fun e => τ e ω) 0 (n • z)/n) atTop
        (𝓝 (actualSourceTimeConstant (latticeEmbed z))) := by
  have hm : MeasurePreserving (fun ω => companionWeights (fun e => τ e ω)) P
      CompanionFPP.environmentLaw := ⟨measurable_companionWeights h.measurable,h.companionLaw⟩
  filter_upwards [hm.quasiMeasurePreserving.ae CompanionFPP.actualTimeNorm_hasTimeConstant] with ω hω
  intro z
  have hz := hω z
  simp only [companion_passageTime_eq] at hz
  have he (n : ℕ) : CompanionFPP.scaleVertex n z = n • z := by
    ext <;> simp [CompanionFPP.scaleVertex,nsmul_eq_mul]
  simp only [he] at hz
  exact hz

theorem actualSourceTimeConstant_all_real_limits (h : ExponentialEnvironment P τ) :
    ∀ᵐ ω ∂P, ∀ v : Plane,
      Tendsto (fun t : ℝ => passageTime (fun e => τ e ω) 0 (latticeFloor (t • v))/t)
        atTop (𝓝 (actualSourceTimeConstant v)) := by
  have hc : ∀ᵐ ω ∂P, ∀ k : ℕ, ∀ᶠ n : ℕ in atTop,
      ∀ p ∈ latticeBox n, ∀ q ∈ latticeBox n,
      passageTime (fun e => τ e ω) p q <
        4*(latticeDistance p q : ℝ)+(1/(k+1 : ℝ))*n := by
    rw [ae_all_iff]
    intro k
    exact ae_eventually_passageTime_connections h (by positivity)
  filter_upwards [h.ae_positive,actualSourceTimeConstant_lattice_limits h,hc] with ω hp hr hc
  exact real_direction_limits_of_lattice_limits _ (fun e => (hp e).le)
    actualSourceTimeConstant actualSourceTimeConstant_norm hr hc

theorem actualSourceTimeConstant_isTimeConstant (h : ExponentialEnvironment P τ) :
    IsTimeConstant P τ actualSourceTimeConstant := by
  intro v
  filter_upwards [actualSourceTimeConstant_all_real_limits h] with ω hω
  exact hω v

theorem actualSourceTimeConstant_uniform_shape (h : ExponentialEnvironment P τ) :
    ∀ᵐ ω ∂P, UniformShape (fun e => τ e ω) actualSourceTimeConstant :=
  exponential_uniform_shape h actualSourceTimeConstant actualSourceTimeConstant_norm
    (actualSourceTimeConstant_isTimeConstant h)

theorem timeConstantExistence : TimeConstantExistenceTarget := by
  intro Ω _ P τ h
  exact ⟨actualSourceTimeConstant,actualSourceTimeConstant_norm,
    actualSourceTimeConstant_isTimeConstant h⟩

theorem actualSourceTimeConstant_unique (h : ExponentialEnvironment P τ)
    {μ : Plane → ℝ} (hμ : IsTimeConstant P τ μ) : μ=actualSourceTimeConstant :=
  isTimeConstant_unique h hμ (actualSourceTimeConstant_isTimeConstant h)

end PlanarFPP

end OAI

