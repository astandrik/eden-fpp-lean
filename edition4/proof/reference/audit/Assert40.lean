import Article40
open MeasureTheory Filter IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 35000
namespace CheckLiteral40
theorem result0 :
  ∃! c : ℝ, (2 : ℝ)/5 < c ∧ c < 41/100 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0) :=
  EdenForty.two_fifths_limit
theorem result1 :
  ∃! c : ℝ,
    (400150651079:ℝ)/10^12 < c ∧
    c ≤ (10^27:ℝ)/2439267478112032667356825409 ∧
    c < 0.409959141001622 ∧
    (2439267478112032667356825409:ℝ)/10^27 ≤ 1/c ∧
    1/c < (10^12:ℝ)/400150651079 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0) :=
  EdenForty.sharper_limit
theorem result2 :
  (400150651079/1000000 < (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 414962108/1000) ∧
  99998433/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
  1 - 1/10^54 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250} :=
  EdenForty.million
end CheckLiteral40
#check CheckLiteral40.result0
#print axioms CheckLiteral40.result0
#check CheckLiteral40.result1
#print axioms CheckLiteral40.result1
#check CheckLiteral40.result2
#print axioms CheckLiteral40.result2
