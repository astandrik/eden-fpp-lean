import TheoremThree
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter
open scoped Topology
set_option maxHeartbeats 4000000
set_option maxRecDepth 8192

example : Real.log (100/59) / (4321247915177881/3147649367500000) ≤
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) :=
  EdenRevision.sharp_lower

example : actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ≤ (1739813255:ℝ)/4000000043 :=
  Tight.upper

example :
    (384334085775197:ℝ)/1000000000000000 <
      actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ∧
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) <
      434953309074252/1000000000000000 :=
  EdenRevision.decimal_interval

example :
    ∃! μ : ℝ, Real.log (100/59) / (4321247915177881/3147649367500000) ≤ μ ∧
        μ ≤ 1739813255/4000000043 ∧
        384334085775197/1000000000000000 < μ ∧ μ < 434953309074252/1000000000000000 ∧
        229909734938/100000000000 < 1/μ ∧ 1/μ < 260190297195/100000000000 ∧
      ∀ᵐ τ ∂Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1),
        Tendsto (fun n : ℕ ↦
          sInf {t : ℝ | ∃ ds : List Step, (0 : Vertex) + displacement ds = ((n:ℤ),0) ∧
            pathCost τ (0 : Vertex) ds = t} / (n:ℝ)) atTop (𝓝 μ) :=
  EdenRevision.strong

example :
    (384334085775197:ℝ)/1000000000 <
      ∫ τ, passageTime τ 0 ((1000000:ℤ),0) ∂Measure.infinitePi
        (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1) :=
  EdenRevision.million_mean

#check EdenRevision.million_mean
#print axioms EdenRevision.million_mean
#check EdenRevision.sharp_lower
#check Tight.upper
#check EdenRevision.interval
#check EdenRevision.decimal_interval
#check EdenRevision.strong
#print axioms Quinn7463.checked
#print axioms Quinn7463.same
#print axioms EdenRevision.sharp_lower
#print axioms Tight.upper
#print axioms EdenRevision.interval
#print axioms EdenRevision.decimal_interval
#print axioms EdenRevision.strong
