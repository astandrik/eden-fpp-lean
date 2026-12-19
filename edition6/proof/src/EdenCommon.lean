import AxialSource

/-! One model, three literal statements. Its object file is used without change
in the different environments for the five- and six-window lower proofs. -/
open MeasureTheory ProbabilityTheory OAI.PlanarFPP Filter
open scoped Topology
namespace EdenCommon
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 3000000

abbrev Field := ((ℤ × ℤ) × Bool) → ℝ
def P : Measure Field := Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1)
def reach (w : Field) (q : ℤ × ℤ) : ℝ :=
  sInf {r : ℝ | ∃ d : List Step, (0 : Vertex)+displacement d = q ∧ pathCost w 0 d = r}

def T (n : ℕ) (w : Field) : ℝ := reach w ((n:ℤ),0)
def L (n : ℕ) (w : Field) : ℝ := ⨅ i : ℤ, reach w ((n:ℤ),i)
def Limit (μ : ℝ) := ∀ᵐ w ∂P, Tendsto (fun n : ℕ ↦ T n w / (n:ℝ)) atTop (𝓝 μ)
def First (μ : ℝ) :=
  3843339737/10000000000 ≤ μ ∧ μ ≤ 434953314/1000000000 ∧
  2299097/1000000 ≤ 1/μ ∧ 1/μ ≤ 2601904/1000000
def Third (μ : ℝ) :=
  Real.log (100/59) / (4321247915177881/3147649367500000) ≤ μ ∧
  μ ≤ 1739813255/4000000043 ∧
  384334085775197/1000000000000000 < μ ∧ μ < 434953309074252/1000000000000000 ∧
  229909734938/100000000000 < 1/μ ∧ 1/μ < 260190297195/100000000000

def Second : Prop :=
  (3843339737/10000 ≤ (∫ w, T 1000000 w ∂P) ∧ (∫ w, T 1000000 w ∂P) ≤ 437508362247/10^6) ∧
  995040162892/10^12 ≤ P.real {w | 384326 ≤ L 1000000 w ∧ L 1000000 w ≤ 435712} ∧
  995022872069/10^12 ≤ P.real {w | 384326 ≤ T 1000000 w ∧ T 1000000 w ≤ 439102} ∧
  995073164971/10^12 ≤ P.real {w | (384326 ≤ L 1000000 w ∧ L 1000000 w ≤ 435810) ∧
    (384326 ≤ T 1000000 w ∧ T 1000000 w ≤ 439165)}

def Five : Prop :=
  P.real {w | L 1000000 w ≤ 384326} ≤ 17615828/10^12 ∧
  P.real {w | 435712 ≤ L 1000000 w} ≤ 4942221280/10^12 ∧
  P.real {w | 439102 ≤ T 1000000 w} ≤ 4959512103/10^12 ∧
  P.real {w | 435810 ≤ L 1000000 w} ≤ 1253343628/10^12 ∧
  P.real {w | 439165 ≤ T 1000000 w} ≤ 3660463391/10^12

theorem only_limit {μ ν : ℝ} (x : Limit μ) (y : Limit ν) : μ = ν := by
  let _ : IsProbabilityMeasure P := exponentialProductLaw_environment.probability
  obtain ⟨w,hw,hw'⟩ := (x.and y).exists
  exact tendsto_nhds_unique hw hw'

theorem speeds {μ : ℝ} (lo : 3843339737/10000000000 ≤ μ) (hi : μ ≤ 434953314/1000000000) :
    First μ := by
  have hp : 0 < μ := by linarith
  refine ⟨lo,hi,?_,?_⟩
  · rw [le_div_iff₀ hp]
    linarith only [hi]
  · rw [div_le_iff₀ hp]
    linarith only [lo]

theorem inclusion {μ : ℝ} (p : Third μ) : First μ :=
  speeds (le_trans (by norm_num) p.2.2.1.le) (le_trans p.2.2.2.1.le (by norm_num))

theorem one_law : ExponentialEnvironment P (fun e w ↦ w e) :=
  exponentialProductLaw_environment

theorem opposite (p : Vertex) (s : Step) :
    s.reverse.edge (p+s.delta) = s.edge p := Step.edge_reverse _ _

end
end EdenCommon
#print axioms EdenCommon.only_limit
#print axioms EdenCommon.speeds
#print axioms EdenCommon.inclusion
#print axioms EdenCommon.one_law
#print axioms EdenCommon.opposite
