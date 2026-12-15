import AxialSource

/-! Theorem 2 of the second preprint. The two variables are evaluated on a single
field of independent undirected Exp(1) bond times, without truncating the field. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory
noncomputable section
namespace EdenFiniteDistance
set_option autoImplicit false
set_option maxHeartbeats 2400000
set_option maxRecDepth 8192

abbrev P : Measure (((ℤ × ℤ) × Bool) → ℝ) :=
  Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1)
def T (w : Edge → ℝ) := passageTime w 0 (1000000,0)
def L (w : Edge → ℝ) := ⨅ y : ℤ, passageTime w 0 (1000000,y)

def Mean : Prop :=
  3843339737/10000 ≤ (∫ w, T w ∂P) ∧ (∫ w, T w ∂P) ≤ 437508362247/10^6

def Claim : Prop :=
  Mean ∧
  995040162892/10^12 ≤ P.real {w | 384326 ≤ L w ∧ L w ≤ 435712} ∧
  995022872069/10^12 ≤ P.real {w | 384326 ≤ T w ∧ T w ≤ 439102} ∧
  995073164971/10^12 ≤ P.real {w | (384326 ≤ L w ∧ L w ≤ 435810) ∧
    (384326 ≤ T w ∧ T w ≤ 439165)}

def Tails : Prop :=
  P.real {w | L w ≤ 384326} ≤ 17615828/10^12 ∧
  P.real {w | 435712 ≤ L w} ≤ 4942221280/10^12 ∧
  P.real {w | 439102 ≤ T w} ≤ 4959512103/10^12 ∧
  P.real {w | 435810 ≤ L w} ≤ 1253343628/10^12 ∧
  P.real {w | 439165 ≤ T w} ≤ 3660463391/10^12

def Previous : Prop :=
  999899983576/10^12 ≤ P.real {w | (384327 ≤ L w ∧ L w ≤ 436800) ∧
    (384327 ≤ T w ∧ T w ≤ 440165)}

end EdenFiniteDistance
end

