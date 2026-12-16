import FortyTargets
open MeasureTheory Filter IndependentAxis
open scoped Topology
set_option autoImplicit false
#check (∃! c : ℝ, (2 : ℝ)/5 < c ∧ c < 41/100 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ,
    (400150651079:ℝ)/10^12 < c ∧
    c ≤ (10^27:ℝ)/2439267478112032667356825409 ∧
    c < 0.409959141001622 ∧
    (2439267478112032667356825409:ℝ)/10^27 ≤ 1/c ∧
    1/c < (10^12:ℝ)/400150651079 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check ((400150651079/1000000 < (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 414962108/1000) ∧
  99998433/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
  1 - 1/10^54 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250})
#check (∃! c : ℝ, (2 : ℝ)/5 ≤ c ∧ c < 41/100 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ, (2 : ℝ)/5 < c ∧ c ≤ 41/100 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ, (2 : ℝ)/5 < c ∧ c < 41/100 ∧
    (∀ᵐ w ∂(law+law), Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ, (2 : ℝ)/5 < c ∧ c < 41/100 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ line n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ, (2 : ℝ)/5 < c ∧ c < 41/100 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ,
    (400150651080:ℝ)/10^12 < c ∧
    c ≤ (10^27:ℝ)/2439267478112032667356825409 ∧
    c < 0.409959141001622 ∧
    (2439267478112032667356825409:ℝ)/10^27 ≤ 1/c ∧
    1/c < (10^12:ℝ)/400150651079 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ,
    (400150651079:ℝ)/10^12 < c ∧
    c < (10^27:ℝ)/2439267478112032667356825409 ∧
    c < 0.409959141001622 ∧
    (2439267478112032667356825409:ℝ)/10^27 ≤ 1/c ∧
    1/c < (10^12:ℝ)/400150651079 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ,
    (400150651079:ℝ)/10^12 < c ∧
    c ≤ (10^27:ℝ)/2439267478112032667356825410 ∧
    c < 0.409959141001622 ∧
    (2439267478112032667356825409:ℝ)/10^27 ≤ 1/c ∧
    1/c < (10^12:ℝ)/400150651079 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ,
    (400150651079:ℝ)/10^12 < c ∧
    c ≤ (10^27:ℝ)/2439267478112032667356825409 ∧
    c < 0.409959141001622 ∧
    (2439267478112032667356825409:ℝ)/10^27 ≤ 1/c ∧
    1/c ≤ (10^12:ℝ)/400150651079 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ,
    (400150651079:ℝ)/10^12 < c ∧
    c ≤ (10^27:ℝ)/2439267478112032667356825409 ∧
    c < 0.409959141001621 ∧
    (2439267478112032667356825409:ℝ)/10^27 ≤ 1/c ∧
    1/c < (10^12:ℝ)/400150651079 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check ((400150651080/1000000 < (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 414962108/1000) ∧
  99998433/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
  1 - 1/10^54 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250})
#check ((400150651079/1000000 < (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 414962107/1000) ∧
  99998433/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
  1 - 1/10^54 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250})
#check ((400150651079/1000000 < (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 414962108/1000) ∧
  99998434/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
  1 - 1/10^54 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250})
#check ((400150651079/1000000 < (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 414962108/1000) ∧
  99998433/100000000 ≤ law.real {w | 395001 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
  1 - 1/10^54 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250})
#check ((400150651079/1000000 < (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 414962108/1000) ∧
  99998433/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 417999} ∧
  1 - 1/10^54 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250})
#check ((400150651079/1000000 < (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 414962108/1000) ∧
  99998433/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
  1 - 1/10^55 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250})
#check ((400150651079/1000000 < (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 414962108/1000) ∧
  99998433/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
  1 - 1/10^54 ≤ law.real {w | 389601 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250})
#check ((400150651079/1000000 < (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 414962108/1000) ∧
  99998433/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
  1 - 1/10^54 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425249})
#check ((400150651079/1000000 < (∫ w, passage 1000000 w ∂law) ∧
    (∫ w, passage 1000000 w ∂law) < 414962108/1000) ∧
  99998433/100000000 ≤ law.real {w | 395000 ≤ line 1000000 w ∧
    passage 1000000 w ≤ line 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
  1 - 1/10^54 ≤ law.real {w | 389600 ≤ line 1000000 w ∧
    line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250})
