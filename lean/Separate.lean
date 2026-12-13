import Triple
open Filter Topology MeasureTheory
namespace EdenSeparate

/-- Two independent intervals with a common target may be intersected
even when their processes were constructed on different spaces. -/
theorem intersection (mu : ℝ)
    (low : 3842918733/10000000000 ≤ mu ∧ mu ≤ 233375449/500000000)
    (high : 3/10 ≤ mu ∧ mu ≤ 435934447/1000000000) :
    3842918733/10000000000 ≤ mu ∧ mu ≤ 435934447/1000000000 :=
  ⟨low.1, high.2⟩

/-- Conditional only on the indicated process bounds, not on the
accuracy of any of the scalar predictors used to propose prices. -/
theorem joint {Ω : Type} [MeasurableSpace Ω] (P : Measure Ω)
    [IsProbabilityMeasure P] (point line : ℕ → Ω → ℝ) (mu : ℝ)
    (conv : ∀ᵐ w ∂P, Tendsto (fun n : ℕ => point n w / n) atTop (𝓝 mu))
    (cover : ∀ n w, line n w ≤ point n w)
    (early : ∀ n : ℕ, P.real {w | line n w ≤ 3842918733/10000000000 * n} ≤
      Real.exp ((((1373:ℝ)/1000)*(3842918733/10000000000)-Real.log (100/59))*n))
    (overhead : ℝ)
    (blocks : ∀ n : ℕ, mu*(n+4) ≤ overhead+n*(435934447/1000000000)) :
    3842918733/10000000000 ≤ mu ∧ mu ≤ 435934447/1000000000 := by
  refine ⟨?_,EdenTilt.discard_overhead mu (435934447/1000000000) overhead blocks⟩
  apply EdenTriple.from_early P point line mu conv cover
  unfold EdenTriple.lower EdenTriple.rate EdenTriple.theta
  rw [show (13730000:ℝ)/10000000=1373/1000 by norm_num]
  exact early

theorem outward_speed (mu : ℝ) (lo : 3842918733/10000000000 ≤ mu)
    (hi : mu ≤ 435934447/1000000000) :
    2293922/1000000 ≤ 1/mu ∧ 1/mu ≤ 2602189/1000000 :=
  EdenTriple.speed mu lo (by linarith)

end EdenSeparate
