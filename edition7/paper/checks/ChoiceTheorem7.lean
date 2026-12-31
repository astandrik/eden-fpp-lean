import ChosenDistance7
import Meaning7

/-! A complete statement using the explicit formulas of the article,
without either of the two large numerical certificates. -/
noncomputable section
namespace V7Choice
open Real MeasureTheory Filter IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 4500000
set_option maxRecDepth 40000

theorem all_distances :
    ∃! c : ℝ, 0 < c ∧
      c = sInf (Set.range fun n : ℕ ↦
        (∫ w, passage (n+1) w ∂law) / ((n:ℝ)+1)) ∧
      (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ line n w / n) atTop (𝓝 c) ∧
        Tendsto (fun n : ℕ ↦ passage n w / n) atTop (𝓝 c)) ∧
      (∀ n : ℕ, Integrable (fun w ↦ line n w / n) law) ∧
      (∀ n : ℕ, Integrable (fun w ↦ passage n w / n) law) ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |line n w / n - c| ∂law) atTop (𝓝 0) ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / n - c| ∂law) atTop (𝓝 0) ∧
      (∀ᵐ w ∂law, ∃ C : ℝ, 0<C ∧ ∀ n : ℕ, 0<n →
        c*n - C*√(n*log (8*n)) ≤ line n w ∧ line n w ≤ passage n w ∧
          passage n w ≤ c*n + C*√(n*log (8*n))) ∧
      (∀ δ : ℝ, 0<δ →
        (∀ n : ℕ, 0<n → 0 < V7Formula.A (log 2/20) δ n) ∧
        Tendsto (fun n : ℕ ↦ V7Formula.A (log 2/20) δ n / n) atTop (𝓝 c) ∧
        Tendsto (fun n : ℕ ↦ V7Formula.B 1 δ n / n) atTop (𝓝 c) ∧
        MeasurableSet {w | ∀ N : IndependentAxis.Field → ℕ,
              Measurable N → 0 < N w → good δ (N w) w} ∧
        1-δ ≤ law.real {w | ∀ N : IndependentAxis.Field → ℕ,
              Measurable N → 0 < N w → good δ (N w) w}) := by
  obtain ⟨ae,il,ip,ll,lp⟩ := EdenDistance.both_limits
  refine ⟨EdenAxis.mu,⟨EdenDistance.mu_pos,V7Meaning.mean_infimum,ae,il,ip,ll,lp,
    EdenDistance.centered_ae,?_⟩,?_⟩
  · intro δ hd
    obtain ⟨pa,ta,tb,_⟩ := EdenDistance.explicit_band hd
    have rates := EdenDistance.baseline
    have hw (n : ℕ) (hn : 0<n) :=
      V7Formula.as_printed rates.1 rates.2.1 rates.2.2 hd hn
    refine ⟨?_,ta.congr' ?_,tb.congr' ?_,simultaneous_choices hd⟩
    · intro n hn
      rw [← (hw n hn).1]
      exact pa n hn
    · filter_upwards [eventually_gt_atTop (0:ℕ)] with n hn
      exact congrArg (fun x : ℝ ↦ x/n) (hw n hn).1
    · filter_upwards [eventually_gt_atTop (0:ℕ)] with n hn
      exact congrArg (fun x : ℝ ↦ x/n) (hw n hn).2
  · intro c hc
    exact identify (hc.2.2.1.mono fun _ h ↦ h.2)

end V7Choice
#check V7Choice.all_distances
#print axioms V7Choice.all_distances
