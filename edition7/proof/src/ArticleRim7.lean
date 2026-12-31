import LowerV7
import UpperRim7
import RimBundle7

/-! All four statements on the original undirected product field.
The unique constant is characterized by the almost sure limits.
Every endpoint and every finite probability threshold is exact. -/
noncomputable section
namespace EdenArticle7
open MeasureTheory Filter Real IndependentAxis EdenDistance
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 5500000
set_option maxRecDepth 50000

theorem bounds :
    (40169171120966:ℝ)/10^14 ≤ EdenAxis.mu ∧
    EdenAxis.mu ≤ (10^17:ℝ)/244709083731903178 := ⟨lower,upper⟩

theorem strict :
    (4016917112:ℝ)/10^10 < EdenAxis.mu ∧
    EdenAxis.mu < (408648499987:ℝ)/10^12 :=
  ⟨round_out.1.trans_le lower, upper.trans_lt round_out.2.2⟩

theorem input_bounds :
    (40169095996119:ℝ)/10^14 < EdenAxis.mu ∧
    EdenAxis.mu < (10^17:ℝ)/244709030338783178 :=
  ⟨(beyond_inputs.1.trans beyond_inputs.2.1).trans_le lower, upper.trans_lt beyond_inputs.2.2⟩

theorem million :
    (40169171120966/10^8 ≤ (∫ w, passage 1000000 w ∂law) ∧
      (∫ w, passage 1000000 w ∂law) < 41269196/100) ∧
    1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧
      line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830} ∧
    1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧
      line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020} :=
  bounds_for_million lower upper

theorem marginals :
    (1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧ line 1000000 w ≤ 415830}) ∧
    (1-1/10^5 ≤ law.real {w | 397430 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830}) ∧
    (1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ 423020}) ∧
    (1-1/10^55 ≤ law.real {w | 391230 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020}) := by
  have lo : EdenBands7.lower ≤ EdenAxis.mu :=
    ((beyond_inputs.1.trans beyond_inputs.2.1).trans_le lower).le
  have hi : EdenAxis.mu ≤ EdenBands7.upper := upper.trans beyond_inputs.2.2.le
  obtain ⟨a,b⟩ := EdenBands7.apartNarrow lo hi
  exact ⟨a,b,EdenBands7.apartWide lo hi⟩

theorem earlier_windows :
    1-616/10^9 ≤ law.real {w | 397200 ≤ line 1000000 w ∧
      line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200} ∧
    1-773/10^61 ≤ law.real {w | 391000 ≤ line 1000000 w ∧
      line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400} := by
  have lo : EdenBands7.lower ≤ EdenAxis.mu :=
    ((beyond_inputs.1.trans beyond_inputs.2.1).trans_le lower).le
  have hi : EdenAxis.mu ≤ EdenBands7.upper := upper.trans beyond_inputs.2.2.le
  exact ⟨EdenBands7.togetherFirst lo hi, EdenBands7.togetherSecond lo hi⟩

theorem joint_rim :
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
        line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020} :=
  packet lower upper

end EdenArticle7
#check EdenArticle7.bounds
#check EdenArticle7.input_bounds
#check EdenArticle7.million
#check EdenArticle7.joint_rim
#print axioms EdenArticle7.bounds
#print axioms EdenArticle7.strict
#print axioms EdenArticle7.input_bounds
#print axioms EdenArticle7.million
#print axioms EdenArticle7.marginals
#print axioms EdenArticle7.earlier_windows
#print axioms EdenArticle7.effective
#print axioms EdenArticle7.converges
#print axioms EdenDistance.uniform_theorem
#print axioms EdenArticle7.joint_rim
