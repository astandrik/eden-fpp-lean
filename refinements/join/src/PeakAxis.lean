import PeakTransfer

/-! A shared-law assembly for the strengthened bounds.
Both branches concern the same deterministic time constant. -/
namespace EdenRevision
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter
open scoped Topology
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

theorem limit :
    ∀ᵐ τ ∂Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1),
      Tendsto (fun n : ℕ ↦
        sInf {t : ℝ | ∃ ds : List Step, (0 : Vertex) + displacement ds = ((n:ℤ),0) ∧
          pathCost τ (0 : Vertex) ds = t} / (n:ℝ)) atTop
            (𝓝 (actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)))) := by
  filter_upwards [actualSourceTimeConstant_lattice_limits
    exponentialProductLaw_environment] with τ law
  change Tendsto _ _ (𝓝 (actualSourceTimeConstant (latticeEmbed EdenAxis.axis)))
  simpa only [EdenAxis.axis_scale,passageTime] using law EdenAxis.axis

theorem numerical (c : ℝ)
    (lo : Real.log (100/59) / (4321247915177881/3147649367500000) ≤ c)
    (hi : c ≤ 1739813255/4000000043) :
    384334085775197/1000000000000000 < c ∧ c < 434953309074252/1000000000000000 ∧
    229909734938/100000000000 < 1/c ∧ 1/c < 260190297195/100000000000 := by
  rw [← EdenPeak.newRate_eq] at lo
  have x := EdenPeak.logarithm42.1.trans_le lo
  have p : 0 < c := by linarith only [x]
  refine ⟨x,hi.trans_lt (by norm_num),?_,?_⟩
  · rw [lt_div_iff₀ p]
    linarith only [hi]
  · rw [div_lt_iff₀ p]
    linarith only [x]

theorem uniqueness {c : ℝ}
    (h : ∀ᵐ τ ∂Measure.infinitePi (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1),
      Tendsto (fun n : ℕ ↦
        sInf {t : ℝ | ∃ ds : List Step, (0 : Vertex) + displacement ds = ((n:ℤ),0) ∧
          pathCost τ (0 : Vertex) ds = t} / (n:ℝ)) atTop (𝓝 c)) :
    c = actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) := by
  let _ : IsProbabilityMeasure EdenAxis.law := exponentialProductLaw_environment.probability
  have hx : ∀ᵐ τ ∂EdenAxis.law,
      Tendsto (fun n : ℕ ↦
        sInf {t : ℝ | ∃ ds : List Step, (0 : Vertex) + displacement ds = ((n:ℤ),0) ∧
          pathCost τ (0 : Vertex) ds = t} / (n:ℝ)) atTop (𝓝 c) := h
  obtain ⟨w, hc, hl⟩ := (hx.and limit).exists
  exact tendsto_nhds_unique hc hl

/-- The strengthened axial lower bound controls the mean at every positive distance. -/
theorem point_mean_lower (n : ℕ) (hn : 0 < n)
    (low : (384334085775197:ℝ)/1000000000000000 <
      actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex))) :
    384334085775197 / 1000000000000000 * (n:ℝ) <
      ∫ τ, passageTime τ 0 ((n:ℤ),0) ∂Measure.infinitePi
        (fun _ : (ℤ × ℤ) × Bool ↦ expMeasure 1) := by
  have cmp : (384334085775197:ℝ)/1000000000000000 * (n:ℝ) <
      ∫ τ, EdenAxis.point n τ ∂EdenAxis.law :=
    (mul_lt_mul_of_pos_right low (Nat.cast_pos.mpr hn)).trans_le (EdenAxis.mu_le_mean n)
  refine cmp.trans_eq (integral_congr_ae ?_)
  filter_upwards [EdenAxis.ae_weights] with τ heq
  rw [EdenAxis.point, EdenAxis.axis_scale, heq]

end EdenRevision
#print axioms EdenRevision.point_mean_lower
#print axioms EdenRevision.numerical
#print axioms EdenRevision.limit
#print axioms EdenRevision.uniqueness
