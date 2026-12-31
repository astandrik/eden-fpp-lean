import DistanceTheorem
import Band7Million
import RectLimit

/-! Direct passage, passage to a line and the inverse rate on one field.
    The deterministic statements have only the advertised two rate inputs.
    This file is independent of the choice of finite witnesses. -/
noncomputable section
namespace EdenArticle7
open MeasureTheory Filter Real IndependentAxis EdenDistance
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 4500000
set_option maxRecDepth 35000

theorem effective (r n : ℕ) (h : 16*(r+1)*4^r ≤ n) :
    (EdenRect.compute n : ℝ) - (2^r:ℝ)⁻¹ ≤ EdenAxis.mu ∧
    EdenAxis.mu ≤ (EdenRect.compute n : ℝ) := by
  rw [EdenRect.correct]
  exact EdenRect.effective r n h

theorem converges :
    Tendsto (fun n ↦ (EdenRect.compute n : ℝ)) atTop (𝓝 EdenAxis.mu) := by
  simp_rw [EdenRect.correct]
  exact EdenRect.converges

/-- A statement with explicit constants m and u. No application to a numerical
    certificate is needed for the conjunction of the two limiting results. -/
theorem from_rates {m u : ℝ} (hm : 0 < m)
    (lo : m ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ u) :
    ∃! c : ℝ,
      m ≤ c ∧ c ≤ u ∧ 1/u ≤ 1/c ∧ 1/c ≤ 1/m ∧
      (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ line n w / n) atTop (𝓝 c) ∧
        Tendsto (fun n : ℕ ↦ passage n w / n) atTop (𝓝 c)) ∧
      (∀ n : ℕ, Integrable (fun w ↦ line n w / n) law) ∧
      (∀ n : ℕ, Integrable (fun w ↦ passage n w / n) law) ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |line n w / n - c| ∂law) atTop (𝓝 0) ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / n - c| ∂law) atTop (𝓝 0) ∧
      Tendsto (fun n ↦ (EdenRect.compute n : ℝ)) atTop (𝓝 c) ∧
      (∀ r n : ℕ, 16*(r+1)*4^r ≤ n →
        (EdenRect.compute n : ℝ) - (2^r:ℝ)⁻¹ ≤ c ∧ c ≤ (EdenRect.compute n : ℝ)) ∧
      (∀ δ : ℝ, 0 < δ →
        (∀ n : ℕ, 0 < n → 0 < rectA m δ n) ∧
        Tendsto (fun n : ℕ ↦ rectA m δ n / n) atTop (𝓝 c) ∧
        Tendsto (fun n : ℕ ↦ rectB u δ n / n) atTop (𝓝 c) ∧
        1-δ ≤ law.real {w | ∀ n : ℕ, 0 < n →
          rectA m δ n ≤ line n w ∧ line n w ≤ passage n w ∧
            passage n w ≤ rectB u δ n}) ∧
      (∀ᵐ w ∂law, ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 0 < n →
        c*n - C*√(n*log (8*n)) ≤ line n w ∧ line n w ≤ passage n w ∧
        passage n w ≤ c*n + C*√(n*log (8*n))) := by
  obtain ⟨h,hl,ht,il,it⟩ := both_limits
  refine ⟨EdenAxis.mu,⟨lo,hi,one_div_le_one_div_of_le (hm.trans_le lo) hi,
    one_div_le_one_div_of_le hm lo,h,hl,ht,il,it,converges,effective,
    fun _ hδ ↦ exact_band hm lo hi hδ,centered_ae⟩,?_⟩
  intro c hc
  exact identify (hc.2.2.2.2.1.mono fun _ h ↦ h.2)

theorem observations {m : ℝ} (base : EdenBands7.lower ≤ m) (lo : m ≤ EdenAxis.mu)
    (hi : EdenAxis.mu ≤ EdenBands7.upper) :
    (1000000*m ≤ (∫ w, passage 1000000 w ∂law) ∧
      (∫ w, passage 1000000 w ∂law) < 41269196/100) ∧
    1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧
      line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830} ∧
    1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧
      line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020} := by
  have b := base.trans lo
  refine ⟨⟨?_,(EdenBands7.mean b hi).2⟩, EdenBands7.togetherNarrow b hi,
    EdenBands7.togetherWide b hi⟩
  rw [IndependentAxis.raw_mean]
  have h := EdenAxis.mu_le_mean 1000000
  rw [Nat.cast_ofNat] at h
  linarith only [lo,h]

end EdenArticle7
#check EdenArticle7.from_rates
#check EdenArticle7.observations
#print axioms EdenArticle7.from_rates
#print axioms EdenArticle7.observations
#print axioms EdenArticle7.effective
#print axioms EdenArticle7.converges
