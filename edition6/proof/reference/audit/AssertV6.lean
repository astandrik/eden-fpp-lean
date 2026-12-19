import ArticleV6
open MeasureTheory Filter IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 7000000
set_option maxRecDepth 36000
set_option maxErrors 300
namespace V6Audit
theorem exact0 :
    (401430268786:ℝ)/10^12 ≤ EdenAxis.mu :=
  EdenSix.lower
theorem exact1 :
    EdenAxis.mu ≤ (10^17:ℝ)/244506386786418781 :=
  EdenSix.upper
theorem exact2 :
    (401430268786:ℝ)/10^12 ≤ EdenAxis.mu ∧
    EdenAxis.mu ≤ (10^17:ℝ)/244506386786418781 :=
  EdenSix.bounds
theorem exact3 :
    (40143:ℝ)/10^5 < EdenAxis.mu ∧ EdenAxis.mu < (408987271516:ℝ)/10^12 :=
  EdenSix.strict
theorem exact4 :
    (401401002706:ℝ)/10^12 < EdenAxis.mu ∧
    EdenAxis.mu ≤ (10^17:ℝ)/244506386786418781 :=
  EdenSix.original_request
theorem exact5 :
    ∃! c : ℝ, (401430268786:ℝ)/10^12 ≤ c ∧
    c ≤ (10^17:ℝ)/244506386786418781 ∧
    (244506386786418781:ℝ)/10^17 ≤ 1/c ∧
    1/c ≤ (10^12:ℝ)/401430268786 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0) :=
  EdenSix.axial
theorem exact6 :
    (401430268786/10^6 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41303255/100) ∧
    1-1/10^5 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200} ∧
    1-1/10^55 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400} :=
  EdenSix.million
theorem exact7 :
    1-136/10^15 ≤ law.real {w | 395000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
    1-39/10^74 ≤ law.real {w | 389600 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250} :=
  EdenSix.previous_windows
theorem exact8 :
    (1-1/10^5 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ 416200} ∧ 1-1/10^5 ≤ law.real {w | 397200 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200}) ∧
    (1-1/10^55 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ 423400} ∧ 1-1/10^55 ≤ law.real {w | 391000 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400}) :=
  EdenSix.marginals
theorem exact9 :
    (1-136/10^15 ≤ law.real {w | 395000 ≤ line 1000000 w ∧ line 1000000 w ≤ 418000} ∧ 1-136/10^15 ≤ law.real {w | 395000 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000}) ∧
    (1-39/10^74 ≤ law.real {w | 389600 ≤ line 1000000 w ∧ line 1000000 w ≤ 425250} ∧ 1-39/10^74 ≤ law.real {w | 389600 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250}) :=
  EdenSix.previous_marginals
theorem exact10 :
    (law.real {w | line 1000000 w < 397200} ≤ 8343 * ((10460/10000)/2^31) ∧ law.real {w | 416200 < passage 1000000 w} ≤ (14819/10000)/2^18) ∧
    (law.real {w | line 1000000 w < 391000} ≤ 21063 * ((14005/10000)/2^198) ∧ law.real {w | 423400 < passage 1000000 w} ≤ (12890/10000)/2^185) ∧
    (law.real {w | line 1000000 w < 395000} ≤ 12913 * ((12561/10000)/2^74) ∧ law.real {w | 418000 < passage 1000000 w} ≤ (11873/10000)/2^43) ∧
    (law.real {w | line 1000000 w < 389600} ≤ 23819 * ((18542/10000)/2^256) ∧ law.real {w | 425250 < passage 1000000 w} ≤ (12669/10000)/2^256) :=
  EdenSix.tails
theorem exact11 :
    ∀ r L : ℕ, 16*(r+1)*4^r ≤ L → (EdenRect.compute L : ℝ) - (2^r:ℝ)⁻¹ ≤ EdenAxis.mu ∧ EdenAxis.mu ≤ (EdenRect.compute L : ℝ) :=
  EdenSix.effective
theorem exact12 :
    Tendsto (fun L ↦ (EdenRect.compute L : ℝ)) atTop (𝓝 EdenAxis.mu) :=
  EdenSix.converges
theorem exact13 :
    ∃! c : ℝ, (401430268786:ℝ)/10^12 ≤ c ∧
    c ≤ (10^17:ℝ)/244506386786418781 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0) ∧
    Tendsto (fun L ↦ (EdenRect.compute L : ℝ)) atTop (𝓝 c) ∧
    (∀ r L : ℕ, 16*(r+1)*4^r ≤ L → (EdenRect.compute L : ℝ) - (2^r:ℝ)⁻¹ ≤ c ∧ c ≤ (EdenRect.compute L : ℝ)) ∧
    (401430268786/10^6 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41303255/100) ∧
    1-1/10^5 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200} ∧
    1-1/10^55 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400} :=
  EdenSix.common
theorem exact14 :
    (401401002706:ℝ)/10^12 < EdenAxis.mu :=
  EdenSix.lower_requested
theorem exact15 :
    (40143:ℝ)/10^5 < EdenAxis.mu :=
  EdenSix.lower_strict
end V6Audit
#check EdenSix.lower
#print axioms EdenSix.lower
#print axioms V6Audit.exact0
#check EdenSix.upper
#print axioms EdenSix.upper
#print axioms V6Audit.exact1
#check EdenSix.bounds
#print axioms EdenSix.bounds
#print axioms V6Audit.exact2
#check EdenSix.strict
#print axioms EdenSix.strict
#print axioms V6Audit.exact3
#check EdenSix.original_request
#print axioms EdenSix.original_request
#print axioms V6Audit.exact4
#check EdenSix.axial
#print axioms EdenSix.axial
#print axioms V6Audit.exact5
#check EdenSix.million
#print axioms EdenSix.million
#print axioms V6Audit.exact6
#check EdenSix.previous_windows
#print axioms EdenSix.previous_windows
#print axioms V6Audit.exact7
#check EdenSix.marginals
#print axioms EdenSix.marginals
#print axioms V6Audit.exact8
#check EdenSix.previous_marginals
#print axioms EdenSix.previous_marginals
#print axioms V6Audit.exact9
#check EdenSix.tails
#print axioms EdenSix.tails
#print axioms V6Audit.exact10
#check EdenSix.effective
#print axioms EdenSix.effective
#print axioms V6Audit.exact11
#check EdenSix.converges
#print axioms EdenSix.converges
#print axioms V6Audit.exact12
#check EdenSix.common
#print axioms EdenSix.common
#print axioms V6Audit.exact13
#check EdenSix.lower_requested
#print axioms EdenSix.lower_requested
#print axioms V6Audit.exact14
#check EdenSix.lower_strict
#print axioms EdenSix.lower_strict
#print axioms V6Audit.exact15
