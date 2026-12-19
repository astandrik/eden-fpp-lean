import V6Lower
import V6Axial
import X6Upper
import V6Controls
import W6Negative
import W6RimReal
import X6Controls

/-! Axial passage in ordinary, undirected rate-one exponential FPP.
The first theorem supplies both certificates. The second uses them on the
same field, and the third gives an independent approximation procedure. -/
noncomputable section
namespace EdenSix
open MeasureTheory Filter IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 35000

theorem upper : EdenAxis.mu ≤ (10^17:ℝ)/244506386786418781 :=
  EdenUpper1184.upper.trans_eq (by norm_num)

theorem bounds :
    (401430268786:ℝ)/10^12 ≤ EdenAxis.mu ∧
    EdenAxis.mu ≤ (10^17:ℝ)/244506386786418781 := ⟨lower,upper⟩

theorem strict :
    (40143:ℝ)/10^5 < EdenAxis.mu ∧ EdenAxis.mu < (408987271516:ℝ)/10^12 :=
  ⟨lower_strict,EdenUpper1184.strict⟩

theorem original_request :
    (401401002706:ℝ)/10^12 < EdenAxis.mu ∧
    EdenAxis.mu ≤ (10^17:ℝ)/244506386786418781 := ⟨lower_requested,upper⟩

/-- Theorem 1. One deterministic value controls time and reciprocal speed. -/
theorem axial :
    ∃! c : ℝ,
      (401430268786:ℝ)/10^12 ≤ c ∧
      c ≤ (10^17:ℝ)/244506386786418781 ∧
      (244506386786418781:ℝ)/10^17 ≤ 1/c ∧
      1/c ≤ (10^12:ℝ)/401430268786 ∧
      (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
      (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0) :=
  Consequences.identify_rate lower upper

/-- Theorem 2. Both events are evaluated jointly over the same product law. -/
theorem million :
    (401430268786/10^6 ≤ (∫ w, passage 1000000 w ∂law) ∧
      (∫ w, passage 1000000 w ∂law) < 41303255/100) ∧
    1-1/10^5 ≤ law.real {w | 397200 ≤ line 1000000 w ∧
      line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200} ∧
    1-1/10^55 ≤ law.real {w | 391000 ≤ line 1000000 w ∧
      line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400} :=
  ⟨EdenBands.mean lower upper, EdenBands.togetherNarrow lower upper,
    EdenBands.togetherWide lower upper⟩

theorem previous_windows :
    1-136/10^15 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
      line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
    1-39/10^74 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
      line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250} :=
  ⟨EdenBands.togetherFirst lower upper, EdenBands.togetherSecond lower upper⟩

theorem marginals :
    (1-1/10^5 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ 416200} ∧
     1-1/10^5 ≤ law.real {w | 397200 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200}) ∧
    (1-1/10^55 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ 423400} ∧
     1-1/10^55 ≤ law.real {w | 391000 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400}) :=
  ⟨EdenBands.apartNarrow lower upper, EdenBands.apartWide lower upper⟩

theorem previous_marginals :
    (1-136/10^15 ≤ law.real {w | 395000 ≤ line 1000000 w ∧ line 1000000 w ≤ 418000} ∧
     1-136/10^15 ≤ law.real {w | 395000 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000}) ∧
    (1-39/10^74 ≤ law.real {w | 389600 ≤ line 1000000 w ∧ line 1000000 w ≤ 425250} ∧
     1-39/10^74 ≤ law.real {w | 389600 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250}) :=
  ⟨EdenBands.apartFirst lower upper, EdenBands.apartSecond lower upper⟩

theorem tails :
    (law.real {w | line 1000000 w < 397200} ≤ 8343 * ((10460/10000)/2^31) ∧
      law.real {w | 416200 < passage 1000000 w} ≤ (14819/10000)/2^18) ∧
    (law.real {w | line 1000000 w < 391000} ≤ 21063 * ((14005/10000)/2^198) ∧
      law.real {w | 423400 < passage 1000000 w} ≤ (12890/10000)/2^185) ∧
    (law.real {w | line 1000000 w < 395000} ≤ 12913 * ((12561/10000)/2^74) ∧
      law.real {w | 418000 < passage 1000000 w} ≤ (11873/10000)/2^43) ∧
    (law.real {w | line 1000000 w < 389600} ≤ 23819 * ((18542/10000)/2^256) ∧
      law.real {w | 425250 < passage 1000000 w} ≤ (12669/10000)/2^256) :=
  ⟨EdenBands.tailsNarrow lower upper, EdenBands.tailsWide lower upper,
    EdenBands.tailsFirst lower upper, EdenBands.tailsSecond lower upper⟩

/-- Theorem 3. A separate rational procedure with an explicit error bound. -/
theorem effective (r L : ℕ) (h : 16*(r+1)*4^r ≤ L) :
    (EdenRect.compute L : ℝ) - (2^r:ℝ)⁻¹ ≤ EdenAxis.mu ∧
    EdenAxis.mu ≤ (EdenRect.compute L : ℝ) := Consequences.effective r L h

theorem converges :
    Tendsto (fun L ↦ (EdenRect.compute L : ℝ)) atTop (𝓝 EdenAxis.mu) :=
  Consequences.converges

theorem common :
    ∃! c : ℝ,
      (401430268786:ℝ)/10^12 ≤ c ∧
      c ≤ (10^17:ℝ)/244506386786418781 ∧
      (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
      (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0) ∧
      Tendsto (fun L ↦ (EdenRect.compute L : ℝ)) atTop (𝓝 c) ∧
      (∀ r L : ℕ, 16*(r+1)*4^r ≤ L →
        (EdenRect.compute L : ℝ) - (2^r:ℝ)⁻¹ ≤ c ∧ c ≤ (EdenRect.compute L : ℝ)) ∧
      (401430268786/10^6 ≤ (∫ w, passage 1000000 w ∂law) ∧
        (∫ w, passage 1000000 w ∂law) < 41303255/100) ∧
      1-1/10^5 ≤ law.real {w | 397200 ≤ line 1000000 w ∧
        line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200} ∧
      1-1/10^55 ≤ law.real {w | 391000 ≤ line 1000000 w ∧
        line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400} :=
  ⟨EdenAxis.mu,⟨lower,upper,IndependentAxis.limits.1,IndependentAxis.limits.2.1,
    IndependentAxis.limits.2.2,converges,effective,million⟩,
    fun _ h ↦ IndependentAxis.identify h.2.2.1⟩

end EdenSix

#check EdenSix.lower
#check EdenSix.upper
#check EdenSix.bounds
#check EdenSix.strict
#check EdenSix.original_request
#check EdenSix.axial
#check EdenSix.million
#check EdenSix.previous_windows
#check EdenSix.marginals
#check EdenSix.previous_marginals
#check EdenSix.tails
#check EdenSix.effective
#check EdenSix.converges
#check EdenSix.common

#print axioms EdenSix.lower
#print axioms EdenSix.upper
#print axioms EdenSix.bounds
#print axioms EdenSix.strict
#print axioms EdenSix.original_request
#print axioms EdenSix.axial
#print axioms EdenSix.million
#print axioms EdenSix.previous_windows
#print axioms EdenSix.marginals
#print axioms EdenSix.previous_marginals
#print axioms EdenSix.tails
#print axioms EdenSix.effective
#print axioms EdenSix.converges
#print axioms EdenSix.common
