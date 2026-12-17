import V5Statement
import V5Budget
import V5Windows
import TablesChecked01
import RectExact
import RectLimit

/-! Two independent certificates for the same axial constant. Only the
lower comparison uses the G01 contact tables. The upper comparison uses
the shifts and mass transfers of the witness in desk note 12926. -/
noncomputable section
namespace EdenFive
open MeasureTheory Filter IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 30000

theorem lower : (400234241705:ℝ)/10^12 < EdenAxis.mu :=
  EdenForty.V5Budget.sharp
    (EdenForty.local40 (EdenForty.grid40_of_passed01 EdenForty.Packed.verified01))

theorem lower11505 : (400234239066:ℝ)/10^12 < EdenAxis.mu :=
  lt_trans (by norm_num) lower

theorem upper : EdenAxis.mu ≤ (10^28:ℝ)/24395186016480318590202839368 :=
  Eden897.upper.trans_eq (by norm_num)

theorem upper12926 : EdenAxis.mu < 409916939894/10^12 :=
  upper.trans_lt (by norm_num)

theorem bounds :
    (400234239066:ℝ)/10^12 < EdenAxis.mu ∧ EdenAxis.mu < 409916939894/10^12 :=
  ⟨lower11505,upper12926⟩

theorem requested_limit :
    ∃! c : ℝ, (400234239066 : ℝ)/10^12 < c ∧ c < 409916939894/10^12 ∧
      (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
      (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0) := by
  exact ⟨EdenAxis.mu, ⟨bounds.1,bounds.2,IndependentAxis.limits⟩,
    fun _ hc ↦ IndependentAxis.identify hc.2.2.1⟩

theorem sharper_limit :
    ∃! c : ℝ,
      (400234241705:ℝ)/10^12 < c ∧
      c ≤ (10^28:ℝ)/24395186016480318590202839368 ∧
      c < 0.409916939894 ∧
      (24395186016480318590202839368:ℝ)/10^28 ≤ 1/c ∧
      1/c < (10^12:ℝ)/400234241705 ∧
      (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
      (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0) := by
  have pos : 0 < EdenAxis.mu := lt_trans (by norm_num) lower
  refine ⟨EdenAxis.mu, ⟨lower,upper,upper.trans_lt (by norm_num),?_,?_,IndependentAxis.limits⟩,?_⟩
  · rw [le_div_iff₀ pos]
    linarith only [upper]
  · rw [div_lt_iff₀ pos]
    linarith only [lower]
  · exact fun _ hc ↦ IndependentAxis.identify hc.2.2.2.2.2.1

theorem million :
    (400234241705/1000000 < (∫ w, passage 1000000 w ∂law) ∧
     (∫ w, passage 1000000 w ∂law) < 41491965/100) ∧
    99998854/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
      line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
    1 - 145/10^57 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
      line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250} :=
  EdenForty.V5Windows.million lower upper

theorem separate_tails :
    law.real {w | line 1000000 w < 395000} ≤ 8000000 * ((8/7)/2^50) ∧
    law.real {w | 418000 < passage 1000000 w} ≤ (1501/1000)/2^17 ∧
    law.real {w | line 1000000 w < 389600} ≤ 8000000 * ((10/7)/2^208) ∧
    law.real {w | 425250 < passage 1000000 w} ≤ (10/7)/2^183 :=
  EdenForty.V5Windows.separate_tails lower upper

theorem separate_windows :
    (99998854/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧ line 1000000 w ≤ 418000} ∧
     99998854/100000000 ≤ law.real {w | 395000 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000}) ∧
    (1-145/10^57 ≤ law.real {w | 389600 ≤ line 1000000 w ∧ line 1000000 w ≤ 425250} ∧
     1-145/10^57 ≤ law.real {w | 389600 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250}) :=
  EdenForty.V5Windows.separate_windows lower upper

theorem effective (r L : ℕ) (h : 16*(r+1)*4^r ≤ L) :
    (EdenRect.compute L : ℝ) - (2^r:ℝ)⁻¹ ≤ EdenAxis.mu ∧
    EdenAxis.mu ≤ (EdenRect.compute L : ℝ) := by
  rw [EdenRect.correct]
  exact EdenRect.effective r L h

theorem converges :
    Tendsto (fun L ↦ (EdenRect.compute L : ℝ)) atTop (𝓝 EdenAxis.mu) := by
  simp_rw [EdenRect.correct]
  exact EdenRect.converges

theorem common :
    EdenRequestedV5 ∧ EdenSharpV5 ∧ EdenMillionV5 ∧ EdenTailsV5 ∧ EdenMarginalV5 :=
  ⟨requested_limit, sharper_limit, million, separate_tails, separate_windows⟩

end EdenFive

#check EdenFive.lower
#check EdenFive.lower11505
#check EdenFive.upper
#check EdenFive.upper12926
#check EdenFive.bounds
#check EdenFive.requested_limit
#check EdenFive.sharper_limit
#check EdenFive.million
#check EdenFive.separate_tails
#check EdenFive.separate_windows
#check EdenFive.effective
#check EdenFive.converges
#check EdenFive.common

#print axioms EdenFive.lower
#print axioms EdenFive.lower11505
#print axioms EdenFive.upper
#print axioms EdenFive.upper12926
#print axioms EdenFive.bounds
#print axioms EdenFive.requested_limit
#print axioms EdenFive.sharper_limit
#print axioms EdenFive.million
#print axioms EdenFive.separate_tails
#print axioms EdenFive.separate_windows
#print axioms EdenFive.effective
#print axioms EdenFive.converges
#print axioms EdenFive.common
