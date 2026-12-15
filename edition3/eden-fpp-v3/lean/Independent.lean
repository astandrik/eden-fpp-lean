import EditionThree

/-! Independent transcription of the three bounds in the third manuscript.
The two times use the same undirected bond weights. Every finite walk is allowed.
The deterministic limit is chosen before the almost-everywhere quantifier. -/

open MeasureTheory ProbabilityTheory Filter OAI.CompanionFPP
open scoped Topology

noncomputable section
namespace EdenIndependent
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

abbrev Sample := lattice.edgeSet → ℝ

def law : Measure Sample :=
  Measure.infinitePi (fun _ : lattice.edgeSet ↦ expMeasure 1)

def T (n : ℕ) (w : Sample) : ℝ :=
  sInf (Set.range fun p : lattice.Walk (0, 0) ((n : ℤ), 0) ↦ pathCost w p)

def L (n : ℕ) (w : Sample) : ℝ :=
  ⨅ j : ℤ, sInf (Set.range fun p : lattice.Walk (0, 0) ((n : ℤ), j) ↦ pathCost w p)

theorem from_manuscript :
    (∃! μ : ℝ,
      (3843339737 / 10000000000 ≤ μ ∧ μ ≤ 434953314 / 1000000000 ∧
        2299097 / 1000000 ≤ 1 / μ ∧ 1 / μ ≤ 2601904 / 1000000) ∧
      (Real.log (100 / 59) / (4321247915177881 / 3147649367500000) ≤ μ ∧
        μ ≤ 1739813255 / 4000000043 ∧
        384334085775197 / 1000000000000000 < μ ∧ μ < 434953309074252 / 1000000000000000 ∧
        229909734938 / 100000000000 < 1 / μ ∧ 1 / μ < 260190297195 / 100000000000) ∧
      (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ T n w / (n : ℝ)) atTop (𝓝 μ)) ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |T n w / (n : ℝ) - μ| ∂law) atTop (𝓝 0)) ∧
    (384334085775197 / 1000000000 < (∫ w, T 1000000 w ∂law) ∧
      (∫ w, T 1000000 w ∂law) ≤ 43750757932 / 10^5) ∧
    995226630050 / 10^12 ≤ law.real {w | 384326 ≤ L 1000000 w ∧ L 1000000 w ≤ 435712} ∧
    995142610811 / 10^12 ≤ law.real {w | 384326 ≤ T 1000000 w ∧ T 1000000 w ≤ 439102} ∧
    995213141310 / 10^12 ≤ law.real {w |
      (384326 ≤ L 1000000 w ∧ L 1000000 w ≤ 435810) ∧
      (384326 ≤ T 1000000 w ∧ T 1000000 w ≤ 439165)} ∧
    999910001189 / 10^12 ≤ law.real {w |
      (384327 ≤ L 1000000 w ∧ L 1000000 w ≤ 436800) ∧
      (384327 ≤ T 1000000 w ∧ T 1000000 w ≤ 440165)} := by
  exact EdenWalk.version_three

end EdenIndependent
end

#print axioms EdenIndependent.from_manuscript
