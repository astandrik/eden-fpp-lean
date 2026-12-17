import V5Statement
open MeasureTheory Filter IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 35000
#check (∃! c : ℝ, (400234239066 : ℝ)/10^12 < c ∧ c < 409916939894/10^12 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ,
    (400234241705:ℝ)/10^12 < c ∧
    c ≤ (10^28:ℝ)/24395186016480318590202839368 ∧
    c < 0.409916939894 ∧
    (24395186016480318590202839368:ℝ)/10^28 ≤ 1/c ∧
    1/c < (10^12:ℝ)/400234241705 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check ((400234241705/1000000 < (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 41491965/100) ∧
  99998854/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
  1 - 145/10^57 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250})
#check (law.real {w | line 1000000 w < 395000} ≤ 8000000 * ((8/7)/2^50) ∧
  law.real {w | 418000 < passage 1000000 w} ≤ (1501/1000)/2^17 ∧
  law.real {w | line 1000000 w < 389600} ≤ 8000000 * ((10/7)/2^208) ∧
  law.real {w | 425250 < passage 1000000 w} ≤ (10/7)/2^183)
#check ((99998854/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧ line 1000000 w ≤ 418000} ∧
   99998854/100000000 ≤ law.real {w | 395000 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000}) ∧
  (1-145/10^57 ≤ law.real {w | 389600 ≤ line 1000000 w ∧ line 1000000 w ≤ 425250} ∧
   1-145/10^57 ≤ law.real {w | 389600 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250}))
#check (∃! c : ℝ, (400234239066 : ℝ)/10^12 ≤ c ∧ c < 409916939894/10^12 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ, (400234239066 : ℝ)/10^12 < c ∧ c ≤ 409916939894/10^12 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ, (400234239067 : ℝ)/10^12 < c ∧ c < 409916939894/10^12 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ, (400234239066 : ℝ)/10^12 < c ∧ c < 409916939893/10^12 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃ c : ℝ, (400234239066 : ℝ)/10^12 < c ∧ c < 409916939894/10^12 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ, (400234239066 : ℝ)/10^12 < c ∧ c < 409916939894/10^12 ∧
    (∀ᵐ w ∂(law+law), Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ, (400234239066 : ℝ)/10^12 < c ∧ c < 409916939894/10^12 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ line n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ, (400234239066 : ℝ)/10^12 < c ∧ c < 409916939894/10^12 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / ((n:ℝ)+1)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ, (400234239066 : ℝ)/10^12 < c ∧ c < 409916939894/10^12 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) (law+law)) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ, (400234239066 : ℝ)/10^12 < c ∧ c < 409916939894/10^12 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ, (400234239066 : ℝ)/10^12 < c ∧ c < 409916939894/10^12 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 1))
#check (∃! c : ℝ,
    (400234241706:ℝ)/10^12 < c ∧
    c ≤ (10^28:ℝ)/24395186016480318590202839368 ∧
    c < 0.409916939894 ∧
    (24395186016480318590202839368:ℝ)/10^28 ≤ 1/c ∧
    1/c < (10^12:ℝ)/400234241705 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ,
    (400234241705:ℝ)/10^12 < c ∧
    c < (10^28:ℝ)/24395186016480318590202839368 ∧
    c < 0.409916939894 ∧
    (24395186016480318590202839368:ℝ)/10^28 ≤ 1/c ∧
    1/c < (10^12:ℝ)/400234241705 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ,
    (400234241705:ℝ)/10^12 < c ∧
    c ≤ (10^27:ℝ)/24395186016480318590202839368 ∧
    c < 0.409916939894 ∧
    (24395186016480318590202839368:ℝ)/10^28 ≤ 1/c ∧
    1/c < (10^12:ℝ)/400234241705 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ,
    (400234241705:ℝ)/10^12 < c ∧
    c ≤ (10^28:ℝ)/24395186016480318590202839369 ∧
    c < 0.409916939894 ∧
    (24395186016480318590202839368:ℝ)/10^28 ≤ 1/c ∧
    1/c < (10^12:ℝ)/400234241705 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ,
    (400234241705:ℝ)/10^12 < c ∧
    c ≤ (10^28:ℝ)/24395186016480318590202839368 ∧
    c < 0.409916939893 ∧
    (24395186016480318590202839368:ℝ)/10^28 ≤ 1/c ∧
    1/c < (10^12:ℝ)/400234241705 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ,
    (400234241705:ℝ)/10^12 < c ∧
    c ≤ (10^28:ℝ)/24395186016480318590202839368 ∧
    c < 0.409916939894 ∧
    (24395186016480318590202839368:ℝ)/10^28 < 1/c ∧
    1/c < (10^12:ℝ)/400234241705 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ,
    (400234241705:ℝ)/10^12 < c ∧
    c ≤ (10^28:ℝ)/24395186016480318590202839368 ∧
    c < 0.409916939894 ∧
    (24395186016480318590202839368:ℝ)/10^28 ≤ 1/c ∧
    1/c ≤ (10^12:ℝ)/400234241705 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ,
    (400234241705:ℝ)/10^12 < c ∧
    c ≤ (10^28:ℝ)/24395186016480318590202839368 ∧
    c < 0.409916939894 ∧
    (24395186016480318590202839368:ℝ)/10^28 ≤ 1/c ∧
    1/c < (10^12:ℝ)/400234241704 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check ((400234241706/1000000 < (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 41491965/100) ∧
  99998854/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
  1 - 145/10^57 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250})
#check ((400234241705/1000000 < (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 41491964/100) ∧
  99998854/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
  1 - 145/10^57 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250})
#check ((400234241705/1000000 < (∫ w, line 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 41491965/100) ∧
  99998854/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
  1 - 145/10^57 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250})
#check ((400234241705/1000000 < (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 41491965/100) ∧
  99998855/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
  1 - 145/10^57 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250})
#check ((400234241705/1000000 < (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 41491965/100) ∧
  99998854/100000000 ≤ law.real {w | 395001 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
  1 - 145/10^57 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250})
#check ((400234241705/1000000 < (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 41491965/100) ∧
  99998854/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 417999} ∧
  1 - 145/10^57 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250})
#check ((400234241705/1000000 < (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 41491965/100) ∧
  99998854/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
  1 - 144/10^57 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250})
#check ((400234241705/1000000 < (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 41491965/100) ∧
  99998854/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
  1 - 145/10^57 ≤ law.real {w | 389601 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250})
#check ((400234241705/1000000 < (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 41491965/100) ∧
  99998854/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
  1 - 145/10^57 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425249})
#check ((400234241705/1000000 < (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 41491965/100) ∧
  99998854/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
    passage 1000000 w ≤ line 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
  1 - 145/10^57 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250})
#check ((400234241705/1000000 < (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 41491965/100) ∧
  99998854/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000001 w ≤ 418000} ∧
  1 - 145/10^57 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250})
#check ((400234241705/1000000 < (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 41491965/100) ∧
  99998854/100000000 ≤ (law+law).real {w | 395000 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
  1 - 145/10^57 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250})
#check (law.real {w | line 1000000 w ≤ 395000} ≤ 8000000 * ((8/7)/2^50) ∧
  law.real {w | 418000 < passage 1000000 w} ≤ (1501/1000)/2^17 ∧
  law.real {w | line 1000000 w < 389600} ≤ 8000000 * ((10/7)/2^208) ∧
  law.real {w | 425250 < passage 1000000 w} ≤ (10/7)/2^183)
#check (law.real {w | line 1000000 w < 395000} ≤ 8000000 * ((8/7)/2^50) ∧
  law.real {w | 418000 < passage 1000000 w} ≤ (1501/1001)/2^17 ∧
  law.real {w | line 1000000 w < 389600} ≤ 8000000 * ((10/7)/2^208) ∧
  law.real {w | 425250 < passage 1000000 w} ≤ (10/7)/2^183)
#check (law.real {w | line 1000000 w < 395000} ≤ 8000000 * ((8/7)/2^50) ∧
  law.real {w | 418000 < passage 1000000 w} ≤ (1501/1000)/2^17 ∧
  law.real {w | line 1000000 w < 389600} ≤ 8000000 * ((10/7)/2^209) ∧
  law.real {w | 425250 < passage 1000000 w} ≤ (10/7)/2^183)
#check (law.real {w | line 1000000 w < 395000} ≤ 8000000 * ((8/7)/2^50) ∧
  law.real {w | 418000 < passage 1000000 w} ≤ (1501/1000)/2^17 ∧
  law.real {w | line 1000000 w < 389600} ≤ 8000000 * ((10/7)/2^208) ∧
  law.real {w | 425250 < passage 1000000 w} ≤ (10/7)/2^184)
#check ((99998854/100000000 ≤ law.real {w | 395000 < line 1000000 w ∧ line 1000000 w ≤ 418000} ∧
   99998854/100000000 ≤ law.real {w | 395000 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000}) ∧
  (1-145/10^57 ≤ law.real {w | 389600 ≤ line 1000000 w ∧ line 1000000 w ≤ 425250} ∧
   1-145/10^57 ≤ law.real {w | 389600 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250}))
#check ((99998854/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧ line 1000000 w ≤ 418000} ∧
   99998854/100000000 ≤ law.real {w | 395000 ≤ passage 1000000 w ∧ line 1000000 w ≤ 418000}) ∧
  (1-145/10^57 ≤ law.real {w | 389600 ≤ line 1000000 w ∧ line 1000000 w ≤ 425250} ∧
   1-145/10^57 ≤ law.real {w | 389600 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250}))
#check ((99998854/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧ line 1000000 w ≤ 418000} ∧
   99998854/100000000 ≤ law.real {w | 395000 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000}) ∧
  (1-145/10^58 ≤ law.real {w | 389600 ≤ line 1000000 w ∧ line 1000000 w ≤ 425250} ∧
   1-145/10^57 ≤ law.real {w | 389600 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250}))
#check ((99998854/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧ line 1000000 w ≤ 418000} ∧
   99998854/100000000 ≤ law.real {w | 395000 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000}) ∧
  (1-145/10^57 ≤ law.real {w | 389600 ≤ line 1000000 w ∧ line 1000000 w ≤ 425250} ∧
   1-145/10^57 ≤ law.real {w | 389600 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425249}))
