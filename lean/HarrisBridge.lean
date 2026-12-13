import HarrisJoint

/-! No product-space identification of the original FPP model with a clock
simulation is required. Only the law of the chosen path cost is transferred. -/
open MeasureTheory ProbabilityTheory Filter Set
open scoped ENNReal Topology

namespace EdenHarris
set_option autoImplicit false
set_option maxHeartbeats 1500000

noncomputable section
variable {Ω Ξ : Type} [MeasurableSpace Ω] [MeasurableSpace Ξ]
  {P : Measure Ω} {Q : Measure Ξ} [IsProbabilityMeasure P] [IsProbabilityMeasure Q]

/-- An exponential tail comparison between two probability spaces. In the
paper the input hypotheses are verified by the construction of the strips. -/
theorem guarded_transfer {T S : Ω → ℝ} {S' : Ξ → ℝ} (G : Set Ξ) (x : ℝ)
    {h : ℝ} (hp : 0 < h) (dom : ∀ w, T w ≤ S w) (law : IdentDistrib S S' P Q)
    (fin : Integrable (G.indicator fun v ↦ Real.exp (h*S' v)) Q) :
    P.real {w | x ≤ T w} ≤ Q.real Gᶜ +
      Real.exp (-(h*x)) * ∫ v, G.indicator (fun u ↦ Real.exp (h*S' u)) v ∂Q := by
  let f := G.indicator fun v ↦ Real.exp (h*S' v)
  have nonneg : 0 ≤ᵐ[Q] f :=
    ae_of_all _ (Set.indicator_nonneg fun _ _ ↦ (Real.exp_pos _).le)
  have use := mul_meas_ge_le_integral_of_nonneg nonneg fin (Real.exp (h*x))
  have same : P.real {w | x ≤ S w} = Q.real {v | x ≤ S' v} := by
    exact congrArg ENNReal.toReal (law.measure_mem_eq (measurableSet_Ici (a:=x)))
  have split : {v | x ≤ S' v} ⊆ Gᶜ ∪ {v | Real.exp (h*x) ≤ f v} := by
    intro v hv
    by_cases gv : v ∈ G
    · right
      change Real.exp (h*x) ≤ f v
      rw [show f v = Real.exp (h*S' v) from Set.indicator_of_mem gv _]
      exact Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left hv hp.le)
    exact Or.inl gv
  calc
    _ ≤ P.real {w | x ≤ S w} := measureReal_mono (fun w hw ↦ le_trans hw (dom w))
    _ = _ := same
    _ ≤ _ := measureReal_mono split
    _ ≤ Q.real Gᶜ + Q.real {v | Real.exp (h*x) ≤ f v} := measureReal_union_le _ _
    _ ≤ _ := by
      apply add_le_add_right
      rw [Real.exp_neg,le_inv_mul_iff₀ (Real.exp_pos _)]
      exact use

omit [IsProbabilityMeasure Q] in
theorem interval_of_tails (Y : Ω → ℝ) {a b e l : ℝ}
    (early : P.real {w | Y w ≤ a} ≤ e) (late : P.real {w | b ≤ Y w} ≤ l) :
    1-e-l ≤ P.real {w | a ≤ Y w ∧ Y w ≤ b} := by
  let A := {w | Y w ≤ a}
  let B := {w | b ≤ Y w}
  let C := {w | a ≤ Y w ∧ Y w ≤ b}
  have sub : Set.univ ⊆ (A ∪ B) ∪ C := by
    intro w _
    by_cases u : Y w ≤ a
    · exact Or.inl (Or.inl u)
    by_cases v : b ≤ Y w
    · exact Or.inl (Or.inr v)
    exact Or.inr ⟨le_of_not_ge u,le_of_not_ge v⟩
  have p := (measureReal_mono (μ:=P) sub).trans (measureReal_union_le _ _)
  rw [probReal_univ] at p
  change P.real A ≤ _ at early
  change P.real B ≤ _ at late
  change 1-e-l ≤ P.real C
  linarith only [early,late,p,measureReal_union_le (μ:=P) A B]

/-- The displayed marginal probabilities with all scalar inputs visible. -/
theorem both_marginals {X : Bond → Ω → ℝ} (pos : ∀ i w, 0 ≤ X i w)
    (el : P.real {w | passage X (toLine 1000000) w ≤ 384326} ≤ 17615828/10^12)
    (ll : P.real {w | 435712 ≤ passage X (toLine 1000000) w} ≤ 4942221280/10^12)
    (lt : P.real {w | 439102 ≤ passage X (toPoint 1000000) w} ≤ 4959512103/10^12) :
    995040162892/10^12 ≤ P.real {w | 384326 ≤ passage X (toLine 1000000) w ∧
                                      passage X (toLine 1000000) w ≤ 435712} ∧
    995022872069/10^12 ≤ P.real {w | 384326 ≤ passage X (toPoint 1000000) w ∧
                                      passage X (toPoint 1000000) w ≤ 439102} := by
  have step := passage_le pos (point_subset 1000000) (point_nonempty _)
  have et' : P.real {w | passage X (toPoint 1000000) w ≤ 384326} ≤ 17615828/10^12 :=
    (measureReal_mono (fun w hw ↦ (step w).trans hw)).trans el
  exact ⟨le_trans (by norm_num) (interval_of_tails _ el ll),
    le_trans (by norm_num) (interval_of_tails _ et' lt)⟩

end
end EdenHarris
