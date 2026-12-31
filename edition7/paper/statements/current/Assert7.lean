import ArticleRim7
open MeasureTheory Filter IndependentAxis Real EdenDistance
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 50000
set_option maxErrors 200
namespace V7Audit
theorem typed0 :
    (40169171120966:ℝ)/10^14 ≤ EdenAxis.mu :=
  EdenArticle7.lower
theorem typed1 :
    EdenAxis.mu ≤ (10^17:ℝ)/244709083731903178 :=
  EdenArticle7.upper
theorem typed2 :
    (40169171120966:ℝ)/10^14 ≤ EdenAxis.mu ∧
      EdenAxis.mu ≤ (10^17:ℝ)/244709083731903178 :=
  EdenArticle7.bounds
theorem typed3 :
    (40169095996119:ℝ)/10^14 ≤ EdenAxis.mu :=
  EdenArticle7.input_21554
theorem typed4 :
    EdenAxis.mu ≤ (10^17:ℝ)/244709030338783178 :=
  EdenArticle7.input_1329
theorem typed5 :
    (40169095996119:ℝ)/10^14 < EdenAxis.mu ∧ EdenAxis.mu < (10^17:ℝ)/244709030338783178 :=
  EdenArticle7.input_bounds
theorem typed6 :
    (4016917112:ℝ)/10^10 < EdenAxis.mu ∧ EdenAxis.mu < (408648499987:ℝ)/10^12 :=
  EdenArticle7.strict
theorem typed7 :
    (40169171120966/10^8 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41269196/100) ∧
      1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830} ∧
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020} :=
  EdenArticle7.million
theorem typed8 :
    (1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧ line 1000000 w ≤ 415830}) ∧
      (1-1/10^5 ≤ law.real {w | 397430 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830}) ∧
      (1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ 423020}) ∧
      (1-1/10^55 ≤ law.real {w | 391230 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020}) :=
  EdenArticle7.marginals
theorem typed9 :
    1-616/10^9 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200} ∧
      1-773/10^61 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400} :=
  EdenArticle7.earlier_windows
theorem typed10 :
    ∀ r n : ℕ, 16*(r+1)*4^r ≤ n → (EdenRect.compute n : ℝ) - (2^r:ℝ)⁻¹ ≤ EdenAxis.mu ∧ EdenAxis.mu ≤ (EdenRect.compute n : ℝ) :=
  EdenArticle7.effective
theorem typed11 :
    Tendsto (fun n ↦ (EdenRect.compute n : ℝ)) atTop (𝓝 EdenAxis.mu) :=
  EdenArticle7.converges
theorem typed12 :
    ∃! c : ℝ, (40169171120966:ℝ)/10^14 ≤ c ∧
      c ≤ (10^17:ℝ)/244709083731903178 ∧
      244709083731903178/10^17 ≤ 1/c ∧
      1/c ≤ 10^14/40169171120966 ∧
      (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ line n w / n) atTop (𝓝 c) ∧ Tendsto (fun n : ℕ ↦ passage n w / n) atTop (𝓝 c)) ∧
      (∀ n : ℕ, Integrable (fun w ↦ line n w / n) law) ∧
      (∀ n : ℕ, Integrable (fun w ↦ passage n w / n) law) ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |line n w / n - c| ∂law) atTop (𝓝 0) ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / n - c| ∂law) atTop (𝓝 0) ∧
      Tendsto (fun n ↦ (EdenRect.compute n : ℝ)) atTop (𝓝 c) ∧
      (∀ r n : ℕ, 16*(r+1)*4^r ≤ n → (EdenRect.compute n : ℝ) - (2^r:ℝ)⁻¹ ≤ c ∧ c ≤ (EdenRect.compute n : ℝ)) ∧
      (∀ δ : ℝ, 0 < δ →
        (∀ n : ℕ, 0 < n → 0 < rectA (40169171120966/10^14) δ n) ∧
        Tendsto (fun n : ℕ ↦ rectA (40169171120966/10^14) δ n / n) atTop (𝓝 c) ∧
        Tendsto (fun n : ℕ ↦ rectB (10^17/244709083731903178) δ n / n) atTop (𝓝 c) ∧
        1-δ ≤ law.real {w | ∀ n : ℕ, 0 < n →
          rectA (40169171120966/10^14) δ n ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ rectB (10^17/244709083731903178) δ n}) ∧
      (∀ᵐ w ∂law, ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 0 < n →
        c*n - C*√(n*log (8*n)) ≤ line n w ∧ line n w ≤ passage n w ∧
        passage n w ≤ c*n + C*√(n*log (8*n))) ∧
      (40169171120966/10^8 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41269196/100) ∧
      1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830} ∧
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020} :=
  EdenArticle7.joint_rim
theorem typed13 :
    ∃! c : ℝ, 0 < c ∧
      (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ line n w / n) atTop (𝓝 c) ∧ Tendsto (fun n : ℕ ↦ passage n w / n) atTop (𝓝 c)) ∧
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
        passage n w ≤ c*n + C*√(n*log (8*n))) :=
  EdenDistance.uniform_theorem
end V7Audit
#check EdenArticle7.lower
#print axioms EdenArticle7.lower
#print axioms V7Audit.typed0
#check EdenArticle7.upper
#print axioms EdenArticle7.upper
#print axioms V7Audit.typed1
#check EdenArticle7.bounds
#print axioms EdenArticle7.bounds
#print axioms V7Audit.typed2
#check EdenArticle7.input_21554
#print axioms EdenArticle7.input_21554
#print axioms V7Audit.typed3
#check EdenArticle7.input_1329
#print axioms EdenArticle7.input_1329
#print axioms V7Audit.typed4
#check EdenArticle7.input_bounds
#print axioms EdenArticle7.input_bounds
#print axioms V7Audit.typed5
#check EdenArticle7.strict
#print axioms EdenArticle7.strict
#print axioms V7Audit.typed6
#check EdenArticle7.million
#print axioms EdenArticle7.million
#print axioms V7Audit.typed7
#check EdenArticle7.marginals
#print axioms EdenArticle7.marginals
#print axioms V7Audit.typed8
#check EdenArticle7.earlier_windows
#print axioms EdenArticle7.earlier_windows
#print axioms V7Audit.typed9
#check EdenArticle7.effective
#print axioms EdenArticle7.effective
#print axioms V7Audit.typed10
#check EdenArticle7.converges
#print axioms EdenArticle7.converges
#print axioms V7Audit.typed11
#check EdenArticle7.joint_rim
#print axioms EdenArticle7.joint_rim
#print axioms V7Audit.typed12
#check EdenDistance.uniform_theorem
#print axioms EdenDistance.uniform_theorem
#print axioms V7Audit.typed13
