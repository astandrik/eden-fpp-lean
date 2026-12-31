import DistanceCentered

/-! One confidence event for every positive distance, on the
undirected product law. This statement has no large witness inputs. -/
noncomputable section
namespace EdenDistance
open MeasureTheory Filter IndependentAxis Real
open scoped Topology
set_option autoImplicit false

/-- Compute both thresholds without access to the unknown time constant. -/
def A (δ : ℝ) (n : ℕ) := rectA (log 2/20) δ n
def B (δ : ℝ) (n : ℕ) := rectB 1 δ n

theorem uniform_theorem :
    ∃! c : ℝ, 0 < c ∧
      (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ line n w / n) atTop (𝓝 c) ∧
        Tendsto (fun n : ℕ ↦ passage n w / n) atTop (𝓝 c)) ∧
      (∀ n : ℕ, Integrable (fun w ↦ line n w / n) law) ∧
      (∀ n : ℕ, Integrable (fun w ↦ passage n w / n) law) ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |line n w / n - c| ∂law) atTop (𝓝 0) ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / n - c| ∂law) atTop (𝓝 0) ∧
      (∀ δ : ℝ, 0 < δ →
        (∀ n : ℕ, 0 < n → 0 < A δ n) ∧
        Tendsto (fun n : ℕ ↦ A δ n / n) atTop (𝓝 c) ∧
        Tendsto (fun n : ℕ ↦ B δ n / n) atTop (𝓝 c) ∧
        1-δ ≤ law.real {w | ∀ n : ℕ, 0 < n →
          A δ n ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ B δ n}) ∧
      (∀ᵐ w ∂law, ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 0 < n →
        c*n - C*√(n*log (8*n)) ≤ line n w ∧ line n w ≤ passage n w ∧
        passage n w ≤ c*n + C*√(n*log (8*n))) := by
  obtain ⟨h,hl,ht,il,it⟩ := both_limits
  refine ⟨EdenAxis.mu,⟨mu_pos,h,hl,ht,il,it,fun _ hδ ↦ explicit_band hδ,centered_ae⟩,?_⟩
  intro c hc
  exact identify (hc.2.1.mono fun _ h ↦ h.2)

end EdenDistance
#check EdenDistance.uniform_theorem
#print axioms EdenDistance.uniform_theorem
#print axioms EdenDistance.centered
#print axioms EdenDistance.both_limits
