import FromVerified40
import Margins40
import TablesChecked01

/-! The two-fifths bound and finite windows for the independent undirected
edge model. Each result is stated on the same probability space. -/
noncomputable section
namespace EdenForty
open MeasureTheory Filter IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 4000000

theorem lower : (400150651079:ℝ)/10^12 < EdenAxis.mu :=
  sharp_lower_of_planes01 Packed.verified01

theorem strict : (2:ℝ)/5 < EdenAxis.mu ∧ EdenAxis.mu < 41/100 :=
  ⟨lt_trans (by norm_num) lower, Eden897.upper.trans_lt (by norm_num)⟩

theorem common : EdenTwoFifths ∧ EdenSharper40 ∧ EdenMillion40 :=
  from_verified01 Packed.verified01

theorem two_fifths_limit :
  ∃! c : ℝ, (2 : ℝ)/5 < c ∧ c < 41/100 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0) :=
  limits_of_lower strict.1

theorem sharper_limit :
  ∃! c : ℝ,
    (400150651079:ℝ)/10^12 < c ∧
    c ≤ (10^27:ℝ)/2439267478112032667356825409 ∧
    c < 0.409959141001622 ∧
    (2439267478112032667356825409:ℝ)/10^27 ≤ 1/c ∧
    1/c < (10^12:ℝ)/400150651079 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0) :=
  common.2.1

theorem million :
  (400150651079/1000000 < (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 414962108/1000) ∧
  99998433/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
  1 - 1/10^54 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250} :=
  common.2.2

theorem separate_tails :
    law.real {w | line 1000000 w < 395000} ≤ 8000000 * (1/2^48) ∧
    law.real {w | 418000 < passage 1000000 w} ≤ 1564/100000000 ∧
    law.real {w | line 1000000 w < 389600} ≤ 8000000 * (1/2^204) ∧
    law.real {w | 425250 < passage 1000000 w} ≤ 1/2^180 :=
  Million.four_tails_of_lower lower

theorem separate_windows :
    (99998433/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧ line 1000000 w ≤ 418000} ∧
     99998433/100000000 ≤ law.real {w | 395000 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000}) ∧
    (1-1/10^54 ≤ law.real {w | 389600 ≤ line 1000000 w ∧ line 1000000 w ≤ 425250} ∧
     1-1/10^54 ≤ law.real {w | 389600 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250}) :=
  Million.windows_of_lower lower

end EdenForty
#check EdenForty.lower
#check EdenForty.strict
#check EdenForty.two_fifths_limit
#check EdenForty.sharper_limit
#check EdenForty.million
#check EdenForty.separate_tails
#check EdenForty.separate_windows
#print axioms EdenForty.lower
#print axioms EdenForty.strict
#print axioms EdenForty.common
#print axioms EdenForty.two_fifths_limit
#print axioms EdenForty.sharper_limit
#print axioms EdenForty.million
#print axioms EdenForty.separate_tails
#print axioms EdenForty.separate_windows
