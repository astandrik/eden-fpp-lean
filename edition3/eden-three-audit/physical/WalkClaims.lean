import EdenWalk

/-! The joint event is transported by the same map as each marginal. -/
open MeasureTheory Filter
open scoped Topology
namespace EdenWalk
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192

def Convergence (c : ℝ) : Prop :=
  (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ point n w / n) atTop (𝓝 c)) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |point n w / n - c| ∂law) atTop (𝓝 0)

theorem converge_iff (c : ℝ) :
    Convergence c ↔ EdenCommon.Limit c ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |EdenCommon.T n w / n - c| ∂EdenCommon.P) atTop (𝓝 0) := by
  unfold Convergence
  rw [limit_iff]
  simp only [absolute]

theorem unique {c d : ℝ} (h : Convergence c) (k : Convergence d) : c = d :=
  EdenCommon.only_limit ((limit_iff c).mp h.1) ((limit_iff d).mp k.1)

def Intervals : Prop :=
  (3843339737/10000 ≤ (∫ w, point 1000000 w ∂law) ∧
    (∫ w, point 1000000 w ∂law) ≤ 437508362247/10^6) ∧
  995040162892/10^12 ≤ law.real {w | 384326 ≤ line 1000000 w ∧ line 1000000 w ≤ 435712} ∧
  995022872069/10^12 ≤ law.real {w | 384326 ≤ point 1000000 w ∧ point 1000000 w ≤ 439102} ∧
  995073164971/10^12 ≤ law.real {w | (384326 ≤ line 1000000 w ∧ line 1000000 w ≤ 435810) ∧
    (384326 ≤ point 1000000 w ∧ point 1000000 w ≤ 439165)}

def Tails : Prop :=
  law.real {w | line 1000000 w ≤ 384326} ≤ 17615828/10^12 ∧
  law.real {w | 435712 ≤ line 1000000 w} ≤ 4942221280/10^12 ∧
  law.real {w | 439102 ≤ point 1000000 w} ≤ 4959512103/10^12 ∧
  law.real {w | 435810 ≤ line 1000000 w} ≤ 1253343628/10^12 ∧
  law.real {w | 439165 ≤ point 1000000 w} ≤ 3660463391/10^12

theorem intervals_iff : Intervals ↔ EdenCommon.Second := by
  unfold Intervals EdenCommon.Second
  rw [mean, pair 1000000 (fun l _ ↦ 384326 ≤ l ∧ l ≤ 435712),
    pair 1000000 (fun _ t ↦ 384326 ≤ t ∧ t ≤ 439102),
    pair 1000000 (fun l t ↦ (384326 ≤ l ∧ l ≤ 435810) ∧ (384326 ≤ t ∧ t ≤ 439165))]

theorem tails_iff : Tails ↔ EdenCommon.Five := by
  unfold Tails EdenCommon.Five
  rw [pair 1000000 (fun l _ ↦ l ≤ 384326), pair 1000000 (fun l _ ↦ 435712 ≤ l),
    pair 1000000 (fun _ t ↦ 439102 ≤ t), pair 1000000 (fun l _ ↦ 435810 ≤ l),
    pair 1000000 (fun _ t ↦ 439165 ≤ t)]

theorem measurable_intervals (a b c : ℝ) :
    MeasurableSet {w | a ≤ line 1000000 w ∧ line 1000000 w ≤ b} ∧
    MeasurableSet {w | a ≤ point 1000000 w ∧ point 1000000 w ≤ c} ∧
    MeasurableSet {w | (a ≤ line 1000000 w ∧ line 1000000 w ≤ b) ∧
      (a ≤ point 1000000 w ∧ point 1000000 w ≤ c)} := by
  have m : Measurable (point 1000000) := OAI.CompanionFPP.measurable_passageTime _ _
  have u := line_measurable 1000000 (measurableSet_Icc (a := a) (b := b))
  have v := m (measurableSet_Icc (a := a) (b := c))
  exact ⟨u, v, u.inter v⟩

end EdenWalk

#print axioms EdenWalk.converge_iff
#print axioms EdenWalk.unique
#print axioms EdenWalk.intervals_iff
#print axioms EdenWalk.tails_iff
#print axioms EdenWalk.measurable_intervals
