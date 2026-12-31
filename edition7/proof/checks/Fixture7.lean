import DistanceCentered
namespace EdenDistance
noncomputable def A (δ : ℝ) (n : ℕ) : ℝ := rectA (Real.log 2/20) δ n
noncomputable def B (δ : ℝ) (n : ℕ) : ℝ := rectB 1 δ n
end EdenDistance
open MeasureTheory Filter IndependentAxis Real EdenDistance
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 50000
set_option maxErrors 200
example (hypothesis : (40169171120966:ℝ)/10^14 ≤ EdenAxis.mu) :
    (40169171120967:ℝ)/10^14 ≤ EdenAxis.mu :=
  hypothesis
example (hypothesis : (40169171120966:ℝ)/10^14 ≤ EdenAxis.mu) :
    (40169171120966:ℝ)/10^13 ≤ EdenAxis.mu :=
  hypothesis
example (hypothesis : (40169171120966:ℝ)/10^14 ≤ EdenAxis.mu) :
    (40169171120966:ℝ)/10^14 ≥ EdenAxis.mu :=
  hypothesis
example (hypothesis : EdenAxis.mu ≤ (10^17:ℝ)/244709083731903178) :
    EdenAxis.mu ≤ (10^17:ℝ)/244709083731903179 :=
  hypothesis
example (hypothesis : EdenAxis.mu ≤ (10^17:ℝ)/244709083731903178) :
    EdenAxis.mu ≤ (10^16:ℝ)/244709083731903178 :=
  hypothesis
example (hypothesis : EdenAxis.mu ≤ (10^17:ℝ)/244709083731903178) :
    EdenAxis.mu ≥ (10^17:ℝ)/244709083731903178 :=
  hypothesis
example (hypothesis : (40169171120966:ℝ)/10^14 ≤ EdenAxis.mu ∧
      EdenAxis.mu ≤ (10^17:ℝ)/244709083731903178) :
    (40169170901641:ℝ)/10^14 ≤ EdenAxis.mu ∧
      EdenAxis.mu ≤ (10^17:ℝ)/244709083731903178 :=
  hypothesis
example (hypothesis : (40169095996119:ℝ)/10^14 ≤ EdenAxis.mu) :
    (40169095996120:ℝ)/10^14 ≤ EdenAxis.mu :=
  hypothesis
example (hypothesis : EdenAxis.mu ≤ (10^17:ℝ)/244709030338783178) :
    EdenAxis.mu ≤ (10^17:ℝ)/244709030338783179 :=
  hypothesis
example (hypothesis : (40169095996119:ℝ)/10^14 < EdenAxis.mu ∧ EdenAxis.mu < (10^17:ℝ)/244709030338783178) :
    (40169095996119:ℝ)/10^14 ≤ EdenAxis.mu ∧ EdenAxis.mu < (10^17:ℝ)/244709030338783178 :=
  hypothesis
example (hypothesis : (4016917112:ℝ)/10^10 < EdenAxis.mu ∧ EdenAxis.mu < (408648499987:ℝ)/10^12) :
    (4016917112:ℝ)/10^10 < EdenAxis.mu ∧ EdenAxis.mu < (408648499986:ℝ)/10^12 :=
  hypothesis
example (hypothesis : (40169171120966/10^8 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41269196/100) ∧
      1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830} ∧
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020}) :
    (40169171120966/10^9 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41269196/100) ∧
      1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830} ∧
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020} :=
  hypothesis
example (hypothesis : (40169171120966/10^8 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41269196/100) ∧
      1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830} ∧
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020}) :
    (40169171120966/10^8 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41269195/100) ∧
      1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830} ∧
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020} :=
  hypothesis
example (hypothesis : (40169171120966/10^8 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41269196/100) ∧
      1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830} ∧
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020}) :
    (40169171120966/10^8 ≤ (∫ w, line 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41269196/100) ∧
      1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830} ∧
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020} :=
  hypothesis
example (hypothesis : (40169171120966/10^8 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41269196/100) ∧
      1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830} ∧
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020}) :
    (40169171120966/10^8 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41269196/100) ∧
      1-1/10^5 ≤ law.real {w | 397431 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830} ∧
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020} :=
  hypothesis
example (hypothesis : (40169171120966/10^8 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41269196/100) ∧
      1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830} ∧
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020}) :
    (40169171120966/10^8 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41269196/100) ∧
      1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415829} ∧
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020} :=
  hypothesis
example (hypothesis : (40169171120966/10^8 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41269196/100) ∧
      1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830} ∧
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020}) :
    (40169171120966/10^8 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41269196/100) ∧
      1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830} ∧
      1-1/10^56 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020} :=
  hypothesis
example (hypothesis : (40169171120966/10^8 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41269196/100) ∧
      1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830} ∧
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020}) :
    (40169171120966/10^8 ≤ (∫ w, passage 1000001 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41269196/100) ∧
      1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830} ∧
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020} :=
  hypothesis
example (hypothesis : (1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧ line 1000000 w ≤ 415830}) ∧
      (1-1/10^5 ≤ law.real {w | 397430 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830}) ∧
      (1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ 423020}) ∧
      (1-1/10^55 ≤ law.real {w | 391230 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020})) :
    (1-1/10^5 ≤ law.real {w | 397430 ≤ passage 1000000 w ∧ line 1000000 w ≤ 415830}) ∧
      (1-1/10^5 ≤ law.real {w | 397430 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830}) ∧
      (1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ 423020}) ∧
      (1-1/10^55 ≤ law.real {w | 391230 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020}) :=
  hypothesis
example (hypothesis : 1-616/10^9 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200} ∧
      1-773/10^61 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400}) :
    1-616/10^9 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200} ∧
      1-772/10^61 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400} :=
  hypothesis
example (hypothesis : ∀ r n : ℕ, 16*(r+1)*4^r ≤ n → (EdenRect.compute n : ℝ) - (2^r:ℝ)⁻¹ ≤ EdenAxis.mu ∧ EdenAxis.mu ≤ (EdenRect.compute n : ℝ)) :
    ∀ r n : ℕ, 15*(r+1)*4^r ≤ n → (EdenRect.compute n : ℝ) - (2^r:ℝ)⁻¹ ≤ EdenAxis.mu ∧ EdenAxis.mu ≤ (EdenRect.compute n : ℝ) :=
  hypothesis
example (hypothesis : ∀ r n : ℕ, 16*(r+1)*4^r ≤ n → (EdenRect.compute n : ℝ) - (2^r:ℝ)⁻¹ ≤ EdenAxis.mu ∧ EdenAxis.mu ≤ (EdenRect.compute n : ℝ)) :
    ∀ r n : ℕ, 16*(r+1)*3^r ≤ n → (EdenRect.compute n : ℝ) - (2^r:ℝ)⁻¹ ≤ EdenAxis.mu ∧ EdenAxis.mu ≤ (EdenRect.compute n : ℝ) :=
  hypothesis
example (hypothesis : Tendsto (fun n ↦ (EdenRect.compute n : ℝ)) atTop (𝓝 EdenAxis.mu)) :
    Tendsto (fun n ↦ (EdenRect.compute n : ℝ)) atTop (𝓝 (1/EdenAxis.mu)) :=
  hypothesis
example (hypothesis : ∃! c : ℝ, (40169171120966:ℝ)/10^14 ≤ c ∧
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
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020}) :
    ∃ c : ℝ, (40169171120966:ℝ)/10^14 ≤ c ∧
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
  hypothesis
example (hypothesis : ∃! c : ℝ, (40169171120966:ℝ)/10^14 ≤ c ∧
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
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020}) :
    ∃! c : ℝ, (40169171120966:ℝ)/10^14 ≤ c ∧
      c ≤ (10^17:ℝ)/244709083731903178 ∧
      244709083731903177/10^17 ≤ 1/c ∧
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
  hypothesis
example (hypothesis : ∃! c : ℝ, (40169171120966:ℝ)/10^14 ≤ c ∧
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
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020}) :
    ∃! c : ℝ, (40169171120966:ℝ)/10^14 ≤ c ∧
      c ≤ (10^17:ℝ)/244709083731903178 ∧
      244709083731903178/10^17 ≤ 1/c ∧
      c ≤ 10^14/40169171120966 ∧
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
  hypothesis
example (hypothesis : ∃! c : ℝ, (40169171120966:ℝ)/10^14 ≤ c ∧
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
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020}) :
    ∃! c : ℝ, (40169171120966:ℝ)/10^14 ≤ c ∧
      c ≤ (10^17:ℝ)/244709083731903178 ∧
      244709083731903178/10^17 ≤ 1/c ∧
      1/c ≤ 10^14/40169171120966 ∧
      (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / n) atTop (𝓝 c) ∧ Tendsto (fun n : ℕ ↦ passage n w / n) atTop (𝓝 c)) ∧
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
  hypothesis
example (hypothesis : ∃! c : ℝ, (40169171120966:ℝ)/10^14 ≤ c ∧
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
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020}) :
    ∃! c : ℝ, (40169171120966:ℝ)/10^14 ≤ c ∧
      c ≤ (10^17:ℝ)/244709083731903178 ∧
      244709083731903178/10^17 ≤ 1/c ∧
      1/c ≤ 10^14/40169171120966 ∧
      (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ line n w / n) atTop (𝓝 c) ∧ Tendsto (fun n : ℕ ↦ passage n w / n) atTop (𝓝 c)) ∧
      (∀ n : ℕ, Integrable (fun w ↦ line n w / n) law) ∧
      (∀ n : ℕ, Integrable (fun w ↦ passage n w / n) law) ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |line n w / n - c| ∂law) atTop (𝓝 0) ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / n + c| ∂law) atTop (𝓝 0) ∧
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
  hypothesis
example (hypothesis : ∃! c : ℝ, (40169171120966:ℝ)/10^14 ≤ c ∧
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
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020}) :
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
      (∀ δ : ℝ, 0 ≤ δ →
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
  hypothesis
example (hypothesis : ∃! c : ℝ, (40169171120966:ℝ)/10^14 ≤ c ∧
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
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020}) :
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
        (∀ n : ℕ, 0 ≤ n → 0 < rectA (40169171120966/10^14) δ n) ∧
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
  hypothesis
example (hypothesis : ∃! c : ℝ, (40169171120966:ℝ)/10^14 ≤ c ∧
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
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020}) :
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
        1-δ/2 ≤ law.real {w | ∀ n : ℕ, 0 < n →
          rectA (40169171120966/10^14) δ n ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ rectB (10^17/244709083731903178) δ n}) ∧
      (∀ᵐ w ∂law, ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 0 < n →
        c*n - C*√(n*log (8*n)) ≤ line n w ∧ line n w ≤ passage n w ∧
        passage n w ≤ c*n + C*√(n*log (8*n))) ∧
      (40169171120966/10^8 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41269196/100) ∧
      1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830} ∧
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020} :=
  hypothesis
example (hypothesis : ∃! c : ℝ, (40169171120966:ℝ)/10^14 ≤ c ∧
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
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020}) :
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
          rectA (40169171120966/10^14) δ n ≤ line n w ∧ passage n w ≤ line n w ∧ passage n w ≤ rectB (10^17/244709083731903178) δ n}) ∧
      (∀ᵐ w ∂law, ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 0 < n →
        c*n - C*√(n*log (8*n)) ≤ line n w ∧ line n w ≤ passage n w ∧
        passage n w ≤ c*n + C*√(n*log (8*n))) ∧
      (40169171120966/10^8 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41269196/100) ∧
      1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830} ∧
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020} :=
  hypothesis
example (hypothesis : ∃! c : ℝ, (40169171120966:ℝ)/10^14 ≤ c ∧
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
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020}) :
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
        passage n w ≤ c*n - C*√(n*log (8*n))) ∧
      (40169171120966/10^8 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41269196/100) ∧
      1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830} ∧
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020} :=
  hypothesis
example (hypothesis : ∃! c : ℝ, (40169171120966:ℝ)/10^14 ≤ c ∧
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
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020}) :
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
        c*n - C*√(n*log (7*n)) ≤ line n w ∧ line n w ≤ passage n w ∧
        passage n w ≤ c*n + C*√(n*log (8*n))) ∧
      (40169171120966/10^8 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41269196/100) ∧
      1-1/10^5 ≤ law.real {w | 397430 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 415830} ∧
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020} :=
  hypothesis
example (hypothesis : ∃! c : ℝ, (40169171120966:ℝ)/10^14 ≤ c ∧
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
      1-1/10^55 ≤ law.real {w | 391230 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423020}) :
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
        (∀ n : ℕ, 0 < n → 0 < rectA (40169095996119/10^14) δ n) ∧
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
  hypothesis
example (hypothesis : ∃! c : ℝ, 0 < c ∧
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
        passage n w ≤ c*n + C*√(n*log (8*n)))) :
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
          A δ n ≤ passage n w ∧ line n w ≤ passage n w ∧ passage n w ≤ B δ n}) ∧
      (∀ᵐ w ∂law, ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 0 < n →
        c*n - C*√(n*log (8*n)) ≤ line n w ∧ line n w ≤ passage n w ∧
        passage n w ≤ c*n + C*√(n*log (8*n))) :=
  hypothesis
example (hypothesis : ∃! c : ℝ, 0 < c ∧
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
        passage n w ≤ c*n + C*√(n*log (8*n)))) :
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
          A δ n ≤ line n w ∧ line n w ≤ passage n w ∧ line n w ≤ B δ n}) ∧
      (∀ᵐ w ∂law, ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 0 < n →
        c*n - C*√(n*log (8*n)) ≤ line n w ∧ line n w ≤ passage n w ∧
        passage n w ≤ c*n + C*√(n*log (8*n))) :=
  hypothesis
example (hypothesis : (40169171120966:ℝ)/10^14 ≤ EdenAxis.mu) :
    True → (40169171120966:ℝ)/10^14 ≤ EdenAxis.mu :=
  hypothesis
example (hypothesis : (40169171120966:ℝ)/10^14 ≤ EdenAxis.mu) :
    (∀ _ : Fin 65, True) → (40169171120966:ℝ)/10^14 ≤ EdenAxis.mu :=
  hypothesis
example (hypothesis : (40169171120966:ℝ)/10^14 ≤ EdenAxis.mu) :
    (True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → (40169171120966:ℝ)/10^14 ≤ EdenAxis.mu) :=
  hypothesis
example (hypothesis : EdenAxis.mu ≤ (10^17:ℝ)/244709083731903178) :
    EdenAxis.mu ≤ (10^17:ℝ)/244709083731903178 ∧ True :=
  hypothesis
