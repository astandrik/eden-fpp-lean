import ArticleV5
open MeasureTheory Filter IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 35000
namespace CheckLiteralV5
theorem result0 :
  ∃! c : ℝ, (400234239066 : ℝ)/10^12 < c ∧ c < 409916939894/10^12 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0) :=
  EdenFive.requested_limit
theorem result1 :
  ∃! c : ℝ,
    (400234241705:ℝ)/10^12 < c ∧
    c ≤ (10^28:ℝ)/24395186016480318590202839368 ∧
    c < 0.409916939894 ∧
    (24395186016480318590202839368:ℝ)/10^28 ≤ 1/c ∧
    1/c < (10^12:ℝ)/400234241705 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0) :=
  EdenFive.sharper_limit
theorem result2 :
  (400234241705/1000000 < (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 41491965/100) ∧
  99998854/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
  1 - 145/10^57 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250} :=
  EdenFive.million
theorem result3 :
  law.real {w | line 1000000 w < 395000} ≤ 8000000 * ((8/7)/2^50) ∧
  law.real {w | 418000 < passage 1000000 w} ≤ (1501/1000)/2^17 ∧
  law.real {w | line 1000000 w < 389600} ≤ 8000000 * ((10/7)/2^208) ∧
  law.real {w | 425250 < passage 1000000 w} ≤ (10/7)/2^183 :=
  EdenFive.separate_tails
theorem result4 :
  (99998854/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧ line 1000000 w ≤ 418000} ∧
   99998854/100000000 ≤ law.real {w | 395000 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000}) ∧
  (1-145/10^57 ≤ law.real {w | 389600 ≤ line 1000000 w ∧ line 1000000 w ≤ 425250} ∧
   1-145/10^57 ≤ law.real {w | 389600 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250}) :=
  EdenFive.separate_windows
end CheckLiteralV5
#check CheckLiteralV5.result0
#print axioms CheckLiteralV5.result0
#check CheckLiteralV5.result1
#print axioms CheckLiteralV5.result1
#check CheckLiteralV5.result2
#print axioms CheckLiteralV5.result2
#check CheckLiteralV5.result3
#print axioms CheckLiteralV5.result3
#check CheckLiteralV5.result4
#print axioms CheckLiteralV5.result4
