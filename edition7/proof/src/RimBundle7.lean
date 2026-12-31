import Conclude7

/-! Join the four statements on the same product space. This module
isolates the numerical inputs, which ArticleRim7 will supply explicitly. -/
noncomputable section
namespace EdenArticle7
open MeasureTheory Filter Real IndependentAxis EdenDistance
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 6500000
set_option maxRecDepth 50000

theorem beyond_inputs :
    (40169095996119:ℝ)/10^14 < 40169170901641/10^14 ∧
    (40169170901641:ℝ)/10^14 < 40169171120966/10^14 ∧
    (10:ℝ)^17/244709083731903178 < 10^17/244709030338783178 := by
  norm_num

theorem round_out :
    (4016917112:ℝ)/10^10 < 40169171120966/10^14 ∧
    (408648499986:ℝ)/10^12 < 10^17/244709083731903178 ∧
    (10:ℝ)^17/244709083731903178 < 408648499987/10^12 := by
  norm_num

theorem bounds_for_million
    (lo : (40169171120966:ℝ)/10^14 ≤ EdenAxis.mu)
    (hi : EdenAxis.mu ≤ (10^17:ℝ)/244709083731903178) :
    (40169171120966/10^8 ≤ (∫ w, passage 1000000 w ∂law) ∧
      (∫ w, passage 1000000 w ∂law) < 41269196/100) ∧
    1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧
      line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830} ∧
    1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧
      line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020} := by
  have b : EdenBands7.upper ≥ EdenAxis.mu :=
    hi.trans beyond_inputs.2.2.le
  have a := observations (beyond_inputs.1.trans beyond_inputs.2.1).le lo b
  exact ⟨⟨(le_trans (by norm_num) a.1.1), a.1.2⟩, a.2⟩

/-- The same deterministic number and one common event for every n.
The mean and the two finite windows are unconditional in that number. -/
theorem packet
    (lo : (40169171120966:ℝ)/10^14 ≤ EdenAxis.mu)
    (hi : EdenAxis.mu ≤ (10^17:ℝ)/244709083731903178) :
    ∃! c : ℝ,
      (40169171120966:ℝ)/10^14 ≤ c ∧ c ≤ (10^17:ℝ)/244709083731903178 ∧
      244709083731903178/10^17 ≤ 1/c ∧ 1/c ≤ 10^14/40169171120966 ∧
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
        (∀ n : ℕ, 0 < n → 0 < rectA (40169171120966/10^14) δ n) ∧
        Tendsto (fun n : ℕ ↦ rectA (40169171120966/10^14) δ n / n) atTop (𝓝 c) ∧
        Tendsto (fun n : ℕ ↦ rectB (10^17/244709083731903178) δ n / n) atTop (𝓝 c) ∧
        1-δ ≤ law.real {w | ∀ n : ℕ, 0 < n →
          rectA (40169171120966/10^14) δ n ≤ line n w ∧ line n w ≤ passage n w ∧
            passage n w ≤ rectB (10^17/244709083731903178) δ n}) ∧
      (∀ᵐ w ∂law, ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 0 < n →
        c*n - C*√(n*log (8*n)) ≤ line n w ∧ line n w ≤ passage n w ∧
        passage n w ≤ c*n + C*√(n*log (8*n))) ∧
      (40169171120966/10^8 ≤ (∫ w, passage 1000000 w ∂law) ∧
        (∫ w, passage 1000000 w ∂law) < 41269196/100) ∧
      1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧
        line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830} ∧
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧
        line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020} := by
  obtain ⟨ae, il, ip, ll, lp⟩ := both_limits
  have pos : (0:ℝ) < 40169171120966/10^14 := by norm_num
  have a : (244709083731903178:ℝ)/10^17 ≤ 1/EdenAxis.mu :=
    le_trans (by norm_num) (one_div_le_one_div_of_le (pos.trans_le lo) hi)
  have b : 1/EdenAxis.mu ≤ (10:ℝ)^14/40169171120966 :=
    le_trans (one_div_le_one_div_of_le pos lo) (by norm_num)
  refine ⟨EdenAxis.mu,⟨lo,hi,a,b,ae,il,ip,ll,lp,converges,effective,
    fun _ hδ ↦ exact_band pos lo hi hδ,centered_ae,bounds_for_million lo hi⟩,?_⟩
  intro c hc
  exact identify (hc.2.2.2.2.1.mono fun _ h ↦ h.2)

end EdenArticle7
#check EdenArticle7.packet
#print axioms EdenArticle7.packet
#print axioms EdenArticle7.beyond_inputs
#print axioms EdenArticle7.round_out
#print axioms EdenArticle7.bounds_for_million
