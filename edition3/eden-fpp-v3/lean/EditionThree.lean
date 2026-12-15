import WalkAll
import WalkMean
import WalkHarris

/-! Version 3 of the paper. All events use one field of independent Exp(1)
variables indexed by unordered lattice edges. The joint bounds retain
every digit from substituting the tail ceilings. -/
open MeasureTheory Filter
open scoped Topology
namespace EdenWalk
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

/-- The eight distinct entries in the table of tails in Section 9.1. -/
theorem article_tails :
    law.real {w | line 1000000 w ≤ 384326} ≤ 17615828/10^12 ∧
    law.real {w | line 1000000 w ≤ 384327} ≤ 69522288/10^12 ∧
    law.real {w | 435712 ≤ line 1000000 w} ≤ 4755754122/10^12 ∧
    law.real {w | 435810 ≤ line 1000000 w} ≤ 1206055696/10^12 ∧
    law.real {w | 436800 ≤ line 1000000 w} ≤ 1154/10^12 ∧
    law.real {w | 439102 ≤ point 1000000 w} ≤ 4839773361/10^12 ∧
    law.real {w | 439165 ≤ point 1000000 w} ≤ 3567489757/10^12 ∧
    law.real {w | 440165 ≤ point 1000000 w} ≤ 20475369/10^12 := by
  rw [pair_on_graph 1000000 (fun l _ ↦ l ≤ 384326),
    pair_on_graph 1000000 (fun l _ ↦ l ≤ 384327),
    pair_on_graph 1000000 (fun l _ ↦ 435712 ≤ l),
    pair_on_graph 1000000 (fun l _ ↦ 435810 ≤ l),
    pair_on_graph 1000000 (fun l _ ↦ 436800 ≤ l),
    pair_on_graph 1000000 (fun _ t ↦ 439102 ≤ t),
    pair_on_graph 1000000 (fun _ t ↦ 439165 ≤ t),
    pair_on_graph 1000000 (fun _ t ↦ 440165 ≤ t)]
  have h := EdenFiniteDistance.checked
  exact ⟨EdenTails.early326, EdenTails.early327,
    EdenT2.Reserve.l435712 h, EdenT2.Reserve.l435810 h, EdenT2.Reserve.l436800 h,
    EdenT2.Reserve.p439102 h, EdenT2.Reserve.p439165 h, EdenT2.Reserve.p440165 h⟩

/-- Equation (13) applied twice on the simple graph, before decimal truncation. -/
theorem joint_precision :
    995213141310341851505872/10^24 ≤ law.real {w |
      (384326 ≤ line 1000000 w ∧ line 1000000 w ≤ 435810) ∧
      (384326 ≤ point 1000000 w ∧ point 1000000 w ≤ 439165)} ∧
    999910001189023628575826/10^24 ≤ law.real {w |
      (384327 ≤ line 1000000 w ∧ line 1000000 w ≤ 436800) ∧
      (384327 ≤ point 1000000 w ∧ point 1000000 w ≤ 440165)} := by
  obtain ⟨e, e', _, l, l', _, t, t'⟩ := article_tails
  constructor
  · refine le_trans ?_ (joint_bound 1000000 384326 435810 439165)
    have u : (0 : ℝ) ≤ 1 - 3567489757/10^12 := by norm_num
    have v := sub_nonneg.mpr (l.trans (by norm_num : (1206055696 : ℝ)/10^12 ≤ 1))
    have mul := mul_le_mul (sub_le_sub_left l 1) (sub_le_sub_left t 1) u v
    exact le_trans (by norm_num) (sub_le_sub mul e)
  · refine le_trans ?_ (joint_bound 1000000 384327 436800 440165)
    have u : (0 : ℝ) ≤ 1 - 20475369/10^12 := by norm_num
    have v := sub_nonneg.mpr (l'.trans (by norm_num : (1154 : ℝ)/10^12 ≤ 1))
    have mul := mul_le_mul (sub_le_sub_left l' 1) (sub_le_sub_left t' 1) u v
    exact le_trans (by norm_num) (sub_le_sub mul e')

/-- Theorems 1, 2 and 3 with the printed probability bounds of version 3. -/
theorem version_three :
    (∃! μ : ℝ,
      (3843339737/10000000000 ≤ μ ∧ μ ≤ 434953314/1000000000 ∧
        2299097/1000000 ≤ 1/μ ∧ 1/μ ≤ 2601904/1000000) ∧
      (Real.log (100/59) / (4321247915177881/3147649367500000) ≤ μ ∧
        μ ≤ 1739813255/4000000043 ∧
        384334085775197/1000000000000000 < μ ∧ μ < 434953309074252/1000000000000000 ∧
        229909734938/100000000000 < 1/μ ∧ 1/μ < 260190297195/100000000000) ∧
      (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ point n w / n) atTop (𝓝 μ)) ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |point n w / n - μ| ∂law) atTop (𝓝 0)) ∧
    (384334085775197/1000000000 < (∫ w, point 1000000 w ∂law) ∧
      (∫ w, point 1000000 w ∂law) ≤ 43750757932/10^5) ∧
    995226630050/10^12 ≤ law.real {w | 384326 ≤ line 1000000 w ∧ line 1000000 w ≤ 435712} ∧
    995142610811/10^12 ≤ law.real {w | 384326 ≤ point 1000000 w ∧ point 1000000 w ≤ 439102} ∧
    995213141310/10^12 ≤ law.real {w | (384326 ≤ line 1000000 w ∧ line 1000000 w ≤ 435810) ∧
      (384326 ≤ point 1000000 w ∧ point 1000000 w ≤ 439165)} ∧
    999910001189/10^12 ≤ law.real {w | (384327 ≤ line 1000000 w ∧ line 1000000 w ≤ 436800) ∧
      (384327 ≤ point 1000000 w ∧ point 1000000 w ≤ 440165)} := by
  refine ⟨lattice_results.1, precise_mean, ?_, ?_,
    le_trans (by norm_num) joint_precision.1, le_trans (by norm_num) joint_precision.2⟩
  · rw [pair 1000000 (fun l _ ↦ 384326 ≤ l ∧ l ≤ 435712)]
    exact EdenFiniteDistance.stronger.1
  · rw [pair 1000000 (fun _ t ↦ 384326 ≤ t ∧ t ≤ 439102)]
    exact EdenFiniteDistance.stronger.2.1

end EdenWalk

#check EdenWalk.version_three
#print axioms EdenWalk.article_tails
#print axioms EdenWalk.joint_precision
#print axioms EdenWalk.version_three
