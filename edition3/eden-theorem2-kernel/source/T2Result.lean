import T2Early
import T2Harris

/-! Theorem 2 conditional only on the four late tails and the point mean
upper bound. All events use the same infinite product measure. -/
noncomputable section
namespace EdenTails
open OAI.PlanarFPP MeasureTheory Filter Set EdenAxis
local instance : IsProbabilityMeasure EdenAxis.law := exponentialProductLaw_environment.probability
set_option maxHeartbeats 2200000
set_option maxRecDepth 8192

variable {Ω : Type} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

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


theorem joint_of_tails {n : ℕ} {a b c e l r : ℝ}
    (early : EdenAxis.law.real {w | line n w ≤ a} ≤ e)
    (lateL : EdenAxis.law.real {w | b ≤ line n w} ≤ l)
    (lateT : EdenAxis.law.real {w | c ≤ point n w} ≤ r)
    (hl : l ≤ 1) (hr : r ≤ 1) :
    (1-l)*(1-r) - e ≤ EdenAxis.law.real
      {w | (a ≤ line n w ∧ line n w ≤ b) ∧ (a ≤ point n w ∧ point n w ≤ c)} :=
  le_trans (sub_le_sub (mul_le_mul (sub_le_sub_left lateL 1) (sub_le_sub_left lateT 1)
    (sub_nonneg.mpr hr) (sub_nonneg.mpr (lateL.trans hl))) early) (joint n a b c)

theorem line_interval
    (late : EdenAxis.law.real {w | 435712 ≤ line 1000000 w} ≤ 4942221280/10^12) :
    995040162892/10^12 ≤ EdenAxis.law.real
      {w | 384326 ≤ line 1000000 w ∧ line 1000000 w ≤ 435712} :=
  le_trans (by norm_num) (interval_of_tails _ early326 late)

theorem point_interval
    (late : EdenAxis.law.real {w | 439102 ≤ point 1000000 w} ≤ 4959512103/10^12) :
    995022872069/10^12 ≤ EdenAxis.law.real
      {w | 384326 ≤ point 1000000 w ∧ point 1000000 w ≤ 439102} := by
  have he : EdenAxis.law.real {w | point 1000000 w ≤ 384326} ≤ 17615828/10^12 :=
    le_trans (measureReal_mono (fun w h ↦ le_trans (cover 1000000 w) h)) early326
  exact le_trans (by norm_num) (interval_of_tails _ he late)

theorem joint_exact
    (lateL : EdenAxis.law.real {w | 435810 ≤ line 1000000 w} ≤ 1253343628/10^12)
    (lateT : EdenAxis.law.real {w | 439165 ≤ point 1000000 w} ≤ 3660463391/10^12) :
    995073164971466637122548/10^24 ≤ EdenAxis.law.real
      {w | (384326 ≤ line 1000000 w ∧ line 1000000 w ≤ 435810) ∧
           (384326 ≤ point 1000000 w ∧ point 1000000 w ≤ 439165)} :=
  le_trans (by norm_num) (joint_of_tails early326 lateL lateT (by norm_num) (by norm_num))

theorem previous
    (lateL : EdenAxis.law.real {w | 436800 ≤ line 1000000 w} ≤ 1199/10^12)
    (lateT : EdenAxis.law.real {w | 440165 ≤ point 1000000 w} ≤ 30492937/10^12) :
    999899983576/10^12 ≤ EdenAxis.law.real
      {w | (384327 ≤ line 1000000 w ∧ line 1000000 w ≤ 436800) ∧
           (384327 ≤ point 1000000 w ∧ point 1000000 w ≤ 440165)} :=
  le_trans (by norm_num) (joint_of_tails early327 lateL lateT (by norm_num) (by norm_num))

theorem theorem2
    (line712 : EdenAxis.law.real {w | 435712 ≤ line 1000000 w} ≤ 4942221280/10^12)
    (point102 : EdenAxis.law.real {w | 439102 ≤ point 1000000 w} ≤ 4959512103/10^12)
    (line810 : EdenAxis.law.real {w | 435810 ≤ line 1000000 w} ≤ 1253343628/10^12)
    (point165 : EdenAxis.law.real {w | 439165 ≤ point 1000000 w} ≤ 3660463391/10^12)
    (mean : (∫ w, point 1000000 w ∂EdenAxis.law) ≤ 437508362247/10^6) :
    (3843339737/10000 ≤ (∫ w, point 1000000 w ∂EdenAxis.law) ∧
      (∫ w, point 1000000 w ∂EdenAxis.law) ≤ 437508362247/10^6) ∧
    995040162892/10^12 ≤ EdenAxis.law.real
      {w | 384326 ≤ line 1000000 w ∧ line 1000000 w ≤ 435712} ∧
    995022872069/10^12 ≤ EdenAxis.law.real
      {w | 384326 ≤ point 1000000 w ∧ point 1000000 w ≤ 439102} ∧
    995073164971/10^12 ≤ EdenAxis.law.real
      {w | (384326 ≤ line 1000000 w ∧ line 1000000 w ≤ 435810) ∧
           (384326 ≤ point 1000000 w ∧ point 1000000 w ≤ 439165)} :=
  ⟨⟨point_mean_lower,mean⟩,line_interval line712,point_interval point102,
    le_trans (by norm_num) (joint_exact line810 point165)⟩

end EdenTails
end

#check EdenTails.theorem2
#check EdenTails.previous
#print axioms EdenTails.line_interval
#print axioms EdenTails.point_interval
#print axioms EdenTails.joint_exact
#print axioms EdenTails.previous
#print axioms EdenTails.theorem2
