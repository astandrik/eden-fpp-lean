import T2Statement

/-! Literal comparison against the walk-level definition, without using any of
the conclusions or certificates. Every path has a vertex for each integer step. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory
noncomputable section
namespace EdenT2Literal
set_option autoImplicit false
set_option maxHeartbeats 1500000

abbrev W := ((ℤ × ℤ) × Bool) → ℝ
def μ : Measure W := Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1)
def distance (w : W) (j : ℤ) : ℝ :=
  sInf {t : ℝ | ∃ d : List Step, (0 : Vertex) + displacement d = ((10:ℤ)^6,j) ∧
    pathCost w 0 d = t}
def pt (w : W) := distance w 0
def ln (w : W) := ⨅ j : ℤ, distance w j

def intervals : Prop :=
  (3843339737/10000 ≤ (∫ w, pt w ∂μ) ∧ (∫ w, pt w ∂μ) ≤ 437508362247/1000000) ∧
  995040162892/1000000000000 ≤ μ.real {w | 384326 ≤ ln w ∧ ln w ≤ 435712} ∧
  995022872069/1000000000000 ≤ μ.real {w | 384326 ≤ pt w ∧ pt w ≤ 439102} ∧
  995073164971/1000000000000 ≤ μ.real {w |
    (384326 ≤ ln w ∧ ln w ≤ 435810) ∧ (384326 ≤ pt w ∧ pt w ≤ 439165)}

def five : Prop :=
  μ.real {w | ln w ≤ 384326} ≤ 17615828/1000000000000 ∧
  μ.real {w | 435712 ≤ ln w} ≤ 4942221280/1000000000000 ∧
  μ.real {w | 439102 ≤ pt w} ≤ 4959512103/1000000000000 ∧
  μ.real {w | 435810 ≤ ln w} ≤ 1253343628/1000000000000 ∧
  μ.real {w | 439165 ≤ pt w} ≤ 3660463391/1000000000000

theorem same_point : pt = EdenFiniteDistance.T := by
  unfold pt distance EdenFiniteDistance.T
  rw [show (10:ℤ)^6 = 1000000 by norm_num]
  rfl

theorem same_line : ln = EdenFiniteDistance.L := by
  unfold ln distance EdenFiniteDistance.L
  rw [show (10:ℤ)^6 = 1000000 by norm_num]
  rfl

theorem same_intervals : intervals = EdenFiniteDistance.Claim := by
  unfold intervals EdenFiniteDistance.Claim EdenFiniteDistance.Mean
  rw [same_point,same_line,show (10:ℝ)^6 = 1000000 by norm_num,
    show (10:ℝ)^12 = 1000000000000 by norm_num]
  rfl

theorem same_five : five = EdenFiniteDistance.Tails := by
  unfold five EdenFiniteDistance.Tails
  rw [same_point,same_line,show (10:ℝ)^12 = 1000000000000 by norm_num]
  rfl

example (v : Vertex) (d : Step) : d.reverse.edge (v+d.delta) = d.edge v :=
  Step.edge_reverse v d
#print axioms EdenT2Literal.same_point
#print axioms EdenT2Literal.same_line
#print axioms EdenT2Literal.same_intervals
#print axioms EdenT2Literal.same_five
end EdenT2Literal
end
