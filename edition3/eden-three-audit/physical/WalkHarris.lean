import WalkClaims
import T2Raw

/-! Harris is used for the two late events only. Here the inclusion argument
is carried out on the unmodified weights on the unordered edge set. -/
open OAI.CompanionFPP MeasureTheory ProbabilityTheory Set
noncomputable section
namespace EdenWalk
local instance : IsProbabilityMeasure law := probability
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 8192

theorem pair_on_graph (n : ℕ) (u : ℝ → ℝ → Prop) :
    law.real {w | u (line n w) (point n w)} =
      EdenAxis.law.real {w | u (EdenAxis.line n w) (EdenAxis.point n w)} :=
  (pair n u).trans (EdenTails.raw_probability n u)

theorem harris (n : ℕ) (b c : ℝ) :
    law.real {w | b ≤ line n w} * law.real {w | c ≤ point n w} ≤
      law.real {w | b ≤ line n w ∧ c ≤ point n w} := by
  rw [pair_on_graph n (fun l _ ↦ b ≤ l), pair_on_graph n (fun _ t ↦ c ≤ t),
    pair_on_graph n (fun l t ↦ b ≤ l ∧ c ≤ t)]
  exact EdenTails.late_harris n b c

theorem point_covers_line : ∀ᵐ w ∂law, ∀ n : ℕ, line n w ≤ point n w := by
  filter_upwards [show ∀ᵐ w ∂law, ∀ e, 0 < w e from all_edge_weights_positive] with w hw
  intro n
  have nonneg (k : ℤ) : 0 ≤ time w (n, k) :=
    passageTime_nonneg w (fun e ↦ (hw e).le) (lattice_walk (0, 0) (n, k))
  exact ciInf_le ⟨0, Set.forall_mem_range.mpr nonneg⟩ 0

theorem joint_bound (n : ℕ) (a b c : ℝ) :
    (1 - law.real {w | b ≤ line n w}) * (1 - law.real {w | c ≤ point n w}) -
        law.real {w | line n w ≤ a} ≤
      law.real {w | (a ≤ line n w ∧ line n w ≤ b) ∧ (a ≤ point n w ∧ point n w ≤ c)} := by
  let A := {w | line n w ≤ a}
  let B := {w | b ≤ line n w}
  let C := {w | c ≤ point n w}
  let J := {w | (a ≤ line n w ∧ line n w ≤ b) ∧ (a ≤ point n w ∧ point n w ≤ c)}
  have incl : ∀ᵐ w ∂law, w ∈ (univ : Set Field) → w ∈ ((B ∪ C) ∪ A) ∪ J := by
    filter_upwards [point_covers_line] with w h
    intro _
    by_cases hl : b ≤ line n w
    · exact Or.inl (Or.inl (Or.inl hl))
    by_cases ht : c ≤ point n w
    · exact Or.inl (Or.inl (Or.inr ht))
    by_cases ha : line n w ≤ a
    · exact Or.inl (Or.inr ha)
    have low := (lt_of_not_ge ha).le
    exact Or.inr ⟨⟨low, (lt_of_not_ge hl).le⟩, low.trans (h n), (lt_of_not_ge ht).le⟩
  have p : 1 ≤ law.real (B ∪ C) + law.real A + law.real J := by
    rw [← probReal_univ (μ := law)]
    have mono : law.real univ ≤ law.real (((B ∪ C) ∪ A) ∪ J) :=
      ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae incl)
    exact (mono.trans (measureReal_union_le _ _)).trans
      (add_le_add (measureReal_union_le _ _) le_rfl)
  have mc : MeasurableSet C :=
    measurableSet_le measurable_const (measurable_passageTime (0, 0) ((n : ℤ), 0))
  have add := measureReal_union_add_inter (μ := law) (s := B) mc
  have corr : law.real B * law.real C ≤ law.real (B ∩ C) := harris n b c
  change (1 - law.real B) * (1 - law.real C) - law.real A ≤ law.real J
  linarith only [p, add, corr]

theorem exact_from_tails (bounds : Tails) :
    995073164971466637122548/10^24 ≤ law.real {w |
      (384326 ≤ line 1000000 w ∧ line 1000000 w ≤ 435810) ∧
      (384326 ≤ point 1000000 w ∧ point 1000000 w ≤ 439165)} := by
  obtain ⟨e, _, _, l, t⟩ := bounds
  refine le_trans ?_ (joint_bound 1000000 384326 435810 439165)
  have u : (0 : ℝ) ≤ 1 - 3660463391/10^12 := by norm_num
  have v := sub_nonneg.mpr (l.trans (by norm_num : (1253343628 : ℝ)/10^12 ≤ 1))
  have mul := mul_le_mul (sub_le_sub_left l 1) (sub_le_sub_left t 1) u v
  exact le_trans (by norm_num) (sub_le_sub mul e)

end EdenWalk
end

#check EdenWalk.harris
#check EdenWalk.joint_bound
#print axioms EdenWalk.pair_on_graph
#print axioms EdenWalk.harris
#print axioms EdenWalk.point_covers_line
#print axioms EdenWalk.joint_bound
#print axioms EdenWalk.exact_from_tails
