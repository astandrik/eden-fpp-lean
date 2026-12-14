import PaperLower
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter
open scoped Topology

example :
    (3843339737:ℝ)/10000000000 ≤ actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) :=
  EdenPaper.lower

example :
    (384333973715964:ℝ)/1000000000000000 < actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) :=
  EdenPaper.lower_fine

example :
    ∃ μ : ℝ, 3843339737/10000000000 ≤ μ ∧
      ∀ᵐ τ ∂Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1),
        Tendsto (fun n : ℕ ↦
          sInf {t : ℝ | ∃ ds : List Step, (0 : Vertex) + displacement ds = ((n:ℤ),0) ∧
            pathCost τ (0 : Vertex) ds = t} / (n:ℝ)) atTop (𝓝 μ) :=
  EdenPaper.limit_lower

#check EdenPaper.lower_data
#check EdenPaper.lower_log
#check EdenPaper.lower_fine
#check EdenPaper.lower
#check EdenPaper.limit_lower
#print axioms LatticeNums.tips
#print axioms LatticeNums.cells
#print axioms LatticeNums.floors
#print axioms LatticeNums.upperBases
#print axioms EdenReads.evenG
#print axioms EdenReads.oddF
#print axioms EdenReads.evenR
#print axioms EdenStencil.equalPairs
#print axioms LatticeNums.gaps
#print axioms EdenPaper.lower_data
#print axioms EdenPaper.lower_log
#print axioms EdenPaper.lower_fine
#print axioms EdenPaper.lower
#print axioms EdenPaper.limit_lower
