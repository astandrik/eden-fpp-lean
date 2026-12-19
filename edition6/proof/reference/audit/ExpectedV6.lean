import AxisIndependent
import AxisBridge
import RectGraph
open MeasureTheory Filter IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 7000000
set_option maxRecDepth 36000
set_option maxErrors 300
#check ((401430268786:ℝ)/10^12 ≤ EdenAxis.mu)
#check (EdenAxis.mu ≤ (10^17:ℝ)/244506386786418781)
#check ((401430268786:ℝ)/10^12 ≤ EdenAxis.mu ∧
    EdenAxis.mu ≤ (10^17:ℝ)/244506386786418781)
#check ((40143:ℝ)/10^5 < EdenAxis.mu ∧ EdenAxis.mu < (408987271516:ℝ)/10^12)
#check ((401401002706:ℝ)/10^12 < EdenAxis.mu ∧
    EdenAxis.mu ≤ (10^17:ℝ)/244506386786418781)
#check (∃! c : ℝ, (401430268786:ℝ)/10^12 ≤ c ∧
    c ≤ (10^17:ℝ)/244506386786418781 ∧
    (244506386786418781:ℝ)/10^17 ≤ 1/c ∧
    1/c ≤ (10^12:ℝ)/401430268786 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check ((401430268786/10^6 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41303255/100) ∧
    1-1/10^5 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200} ∧
    1-1/10^55 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400})
#check (1-136/10^15 ≤ law.real {w | 395000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
    1-39/10^74 ≤ law.real {w | 389600 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250})
#check ((1-1/10^5 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ 416200} ∧ 1-1/10^5 ≤ law.real {w | 397200 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200}) ∧
    (1-1/10^55 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ 423400} ∧ 1-1/10^55 ≤ law.real {w | 391000 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400}))
#check ((1-136/10^15 ≤ law.real {w | 395000 ≤ line 1000000 w ∧ line 1000000 w ≤ 418000} ∧ 1-136/10^15 ≤ law.real {w | 395000 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000}) ∧
    (1-39/10^74 ≤ law.real {w | 389600 ≤ line 1000000 w ∧ line 1000000 w ≤ 425250} ∧ 1-39/10^74 ≤ law.real {w | 389600 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250}))
#check ((law.real {w | line 1000000 w < 397200} ≤ 8343 * ((10460/10000)/2^31) ∧ law.real {w | 416200 < passage 1000000 w} ≤ (14819/10000)/2^18) ∧
    (law.real {w | line 1000000 w < 391000} ≤ 21063 * ((14005/10000)/2^198) ∧ law.real {w | 423400 < passage 1000000 w} ≤ (12890/10000)/2^185) ∧
    (law.real {w | line 1000000 w < 395000} ≤ 12913 * ((12561/10000)/2^74) ∧ law.real {w | 418000 < passage 1000000 w} ≤ (11873/10000)/2^43) ∧
    (law.real {w | line 1000000 w < 389600} ≤ 23819 * ((18542/10000)/2^256) ∧ law.real {w | 425250 < passage 1000000 w} ≤ (12669/10000)/2^256))
#check (∀ r L : ℕ, 16*(r+1)*4^r ≤ L → (EdenRect.compute L : ℝ) - (2^r:ℝ)⁻¹ ≤ EdenAxis.mu ∧ EdenAxis.mu ≤ (EdenRect.compute L : ℝ))
#check (Tendsto (fun L ↦ (EdenRect.compute L : ℝ)) atTop (𝓝 EdenAxis.mu))
#check (∃! c : ℝ, (401430268786:ℝ)/10^12 ≤ c ∧
    c ≤ (10^17:ℝ)/244506386786418781 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0) ∧
    Tendsto (fun L ↦ (EdenRect.compute L : ℝ)) atTop (𝓝 c) ∧
    (∀ r L : ℕ, 16*(r+1)*4^r ≤ L → (EdenRect.compute L : ℝ) - (2^r:ℝ)⁻¹ ≤ c ∧ c ≤ (EdenRect.compute L : ℝ)) ∧
    (401430268786/10^6 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41303255/100) ∧
    1-1/10^5 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200} ∧
    1-1/10^55 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400})
#check ((401401002706:ℝ)/10^12 < EdenAxis.mu)
#check ((40143:ℝ)/10^5 < EdenAxis.mu)
#check ((401430268787:ℝ)/10^12 ≤ EdenAxis.mu)
#check ((401430268786:ℝ)/10^12 < EdenAxis.mu)
#check (EdenAxis.mu ≤ (10^17:ℝ)/244506386786418782)
#check (EdenAxis.mu ≤ (10^16:ℝ)/244506386786418781)
#check (EdenAxis.mu < (10^17:ℝ)/244506386786418781)
#check ((40144:ℝ)/10^5 < EdenAxis.mu ∧ EdenAxis.mu < (408987271516:ℝ)/10^12)
#check ((40143:ℝ)/10^5 < EdenAxis.mu ∧ EdenAxis.mu < (408987271515:ℝ)/10^12)
#check ((401401002707:ℝ)/10^12 < EdenAxis.mu ∧
    EdenAxis.mu ≤ (10^17:ℝ)/244506386786418781)
#check ((401430268786:ℝ)/10^12 ≤ EdenAxis.mu ∨
    EdenAxis.mu ≤ (10^17:ℝ)/244506386786418781)
#check (∃ c : ℝ, (401430268786:ℝ)/10^12 ≤ c ∧
    c ≤ (10^17:ℝ)/244506386786418781 ∧
    (244506386786418781:ℝ)/10^17 ≤ 1/c ∧
    1/c ≤ (10^12:ℝ)/401430268786 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ, (401430268786:ℝ)/10^12 ≤ c ∧
    c ≤ (10^17:ℝ)/244506386786418781 ∧
    (244506386786418781:ℝ)/10^17 ≤ 1/c ∧
    1/c < (10^12:ℝ)/401430268786 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ, (401430268786:ℝ)/10^12 ≤ c ∧
    c ≤ (10^17:ℝ)/244506386786418781 ∧
    (244506386786418781:ℝ)/10^17 ≤ c ∧
    1/c ≤ (10^12:ℝ)/401430268786 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ, (401430268786:ℝ)/10^12 ≤ c ∧
    c ≤ (10^17:ℝ)/244506386786418781 ∧
    (244506386786418780:ℝ)/10^17 ≤ 1/c ∧
    1/c ≤ (10^12:ℝ)/401430268786 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ, (401430268786:ℝ)/10^12 ≤ c ∧
    c ≤ (10^17:ℝ)/244506386786418781 ∧
    (244506386786418781:ℝ)/10^17 ≤ 1/c ∧
    1/c ≤ (10^12:ℝ)/401430268786 ∧
    (∀ᵐ w ∂(law+law), Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ, (401430268786:ℝ)/10^12 ≤ c ∧
    c ≤ (10^17:ℝ)/244506386786418781 ∧
    (244506386786418781:ℝ)/10^17 ≤ 1/c ∧
    1/c ≤ (10^12:ℝ)/401430268786 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ line n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ, (401430268786:ℝ)/10^12 ≤ c ∧
    c ≤ (10^17:ℝ)/244506386786418781 ∧
    (244506386786418781:ℝ)/10^17 ≤ 1/c ∧
    1/c ≤ (10^12:ℝ)/401430268786 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / ((n:ℝ)+1)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ, (401430268786:ℝ)/10^12 ≤ c ∧
    c ≤ (10^17:ℝ)/244506386786418781 ∧
    (244506386786418781:ℝ)/10^17 ≤ 1/c ∧
    1/c ≤ (10^12:ℝ)/401430268786 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∃ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ, (401430268786:ℝ)/10^12 ≤ c ∧
    c ≤ (10^17:ℝ)/244506386786418781 ∧
    (244506386786418781:ℝ)/10^17 ≤ 1/c ∧
    1/c ≤ (10^12:ℝ)/401430268786 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w - c| ∂law) atTop (𝓝 0))
#check (∃! c : ℝ, (401430268786:ℝ)/10^12 ≤ c ∧
    c ≤ (10^17:ℝ)/244506386786418781 ∧
    (244506386786418781:ℝ)/10^17 ≤ 1/c ∧
    1/c ≤ (10^12:ℝ)/401430268786 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 1))
#check (∃! c : ℝ, (401430268786:ℝ)/10^12 ≤ c ∧
    c ≤ (10^17:ℝ)/244506386786418781 ∧
    (244506386786418781:ℝ)/10^17 ≤ 1/c ∧
    1/c ≤ (10^12:ℝ)/401430268786 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) (law+law)) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0))
#check ((401430268786/10^5 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41303255/100) ∧
    1-1/10^5 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200} ∧
    1-1/10^55 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400})
#check ((401430268786/10^6 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41303254/100) ∧
    1-1/10^5 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200} ∧
    1-1/10^55 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400})
#check ((401430268786/10^6 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) ≤ 41303255/100) ∧
    1-1/10^5 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200} ∧
    1-1/10^55 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400})
#check ((401430268786/10^6 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41303255/100) ∧
    1-1/10^6 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200} ∧
    1-1/10^55 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400})
#check ((401430268786/10^6 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41303255/100) ∧
    1-1/10^5 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200} ∧
    1-1/10^56 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400})
#check ((401430268786/10^6 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41303255/100) ∧
    1-1/10^5 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ passage 1000000 w ≤ line 1000000 w ∧ passage 1000000 w ≤ 416200} ∧
    1-1/10^55 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400})
#check ((401430268786/10^6 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41303255/100) ∧
    1-1/10^5 ≤ (law+law).real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200} ∧
    1-1/10^55 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400})
#check ((401430268786/10^6 ≤ (∫ w, line 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41303255/100) ∧
    1-1/10^5 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200} ∧
    1-1/10^55 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400})
#check ((401430268786/10^6 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41303255/100) ∧
    1-1/10^5 ≤ law.real {w | 397201 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200} ∧
    1-1/10^55 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400})
#check ((401430268786/10^6 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41303255/100) ∧
    1-1/10^5 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416199} ∧
    1-1/10^55 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400})
#check ((401430268786/10^6 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41303255/100) ∧
    1-1/10^5 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200} ∧
    1-1/10^55 ≤ law.real {w | 391001 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400})
#check ((401430268786/10^6 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41303255/100) ∧
    1-1/10^5 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200} ∧
    1-1/10^55 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423399})
#check (1-17/10^14 ≤ law.real {w | 395000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
    1-39/10^74 ≤ law.real {w | 389600 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250})
#check (1-136/10^15 ≤ law.real {w | 395000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
    1-39/10^75 ≤ law.real {w | 389600 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250})
#check (1-136/10^15 ≤ law.real {w | 395000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000} ∧
    1-39/10^74 ≤ law.real {w | 389601 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250})
#check (1-136/10^15 ≤ law.real {w | 395000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418001} ∧
    1-39/10^74 ≤ law.real {w | 389600 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 425250})
#check ((1-1/10^5 ≤ law.real {w | 397200 < line 1000000 w ∧ line 1000000 w ≤ 416200} ∧ 1-1/10^5 ≤ law.real {w | 397200 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200}) ∧
    (1-1/10^55 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ 423400} ∧ 1-1/10^55 ≤ law.real {w | 391000 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400}))
#check ((1-1/10^5 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ 416200} ∧ 1-1/10^5 ≤ law.real {w | 397200 ≤ passage 1000000 w ∧ line 1000000 w ≤ 416200}) ∧
    (1-1/10^55 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ 423400} ∧ 1-1/10^55 ≤ law.real {w | 391000 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400}))
#check ((1-136/10^15 ≤ law.real {w | 395000 ≤ line 1000000 w ∧ line 1000000 w ≤ 418000} ∧ 1-136/10^15 ≤ law.real {w | 395000 ≤ passage 1000000 w ∧ passage 1000000 w ≤ 418000}) ∧
    (1-39/10^74 ≤ law.real {w | 389600 ≤ line 1000000 w ∧ line 1000000 w ≤ 425250} ∧ 1-39/10^74 ≤ law.real {w | 389600 ≤ passage 1000000 w ∧ passage 1000001 w ≤ 425250}))
#check ((law.real {w | line 1000000 w < 397200} ≤ 8342 * ((10460/10000)/2^31) ∧ law.real {w | 416200 < passage 1000000 w} ≤ (14819/10000)/2^18) ∧
    (law.real {w | line 1000000 w < 391000} ≤ 21063 * ((14005/10000)/2^198) ∧ law.real {w | 423400 < passage 1000000 w} ≤ (12890/10000)/2^185) ∧
    (law.real {w | line 1000000 w < 395000} ≤ 12913 * ((12561/10000)/2^74) ∧ law.real {w | 418000 < passage 1000000 w} ≤ (11873/10000)/2^43) ∧
    (law.real {w | line 1000000 w < 389600} ≤ 23819 * ((18542/10000)/2^256) ∧ law.real {w | 425250 < passage 1000000 w} ≤ (12669/10000)/2^256))
#check ((law.real {w | line 1000000 w < 397200} ≤ 8343 * ((10459/10000)/2^31) ∧ law.real {w | 416200 < passage 1000000 w} ≤ (14819/10000)/2^18) ∧
    (law.real {w | line 1000000 w < 391000} ≤ 21063 * ((14005/10000)/2^198) ∧ law.real {w | 423400 < passage 1000000 w} ≤ (12890/10000)/2^185) ∧
    (law.real {w | line 1000000 w < 395000} ≤ 12913 * ((12561/10000)/2^74) ∧ law.real {w | 418000 < passage 1000000 w} ≤ (11873/10000)/2^43) ∧
    (law.real {w | line 1000000 w < 389600} ≤ 23819 * ((18542/10000)/2^256) ∧ law.real {w | 425250 < passage 1000000 w} ≤ (12669/10000)/2^256))
#check ((law.real {w | line 1000000 w < 397200} ≤ 8343 * ((10460/10000)/2^31) ∧ law.real {w | 416200 < passage 1000000 w} ≤ (14819/10000)/2^18) ∧
    (law.real {w | line 1000000 w < 391000} ≤ 21063 * ((14005/10000)/2^198) ∧ law.real {w | 423400 < passage 1000000 w} ≤ (12889/10000)/2^185) ∧
    (law.real {w | line 1000000 w < 395000} ≤ 12913 * ((12561/10000)/2^74) ∧ law.real {w | 418000 < passage 1000000 w} ≤ (11873/10000)/2^43) ∧
    (law.real {w | line 1000000 w < 389600} ≤ 23819 * ((18542/10000)/2^256) ∧ law.real {w | 425250 < passage 1000000 w} ≤ (12669/10000)/2^256))
#check ((law.real {w | line 1000000 w < 397200} ≤ 8343 * ((10460/10000)/2^31) ∧ law.real {w | 416200 < passage 1000000 w} ≤ (14819/10000)/2^18) ∧
    (law.real {w | line 1000000 w < 391000} ≤ 21063 * ((14005/10000)/2^198) ∧ law.real {w | 423400 < passage 1000000 w} ≤ (12890/10000)/2^185) ∧
    (law.real {w | line 1000000 w < 395000} ≤ 12912 * ((12561/10000)/2^74) ∧ law.real {w | 418000 < passage 1000000 w} ≤ (11873/10000)/2^43) ∧
    (law.real {w | line 1000000 w < 389600} ≤ 23819 * ((18542/10000)/2^256) ∧ law.real {w | 425250 < passage 1000000 w} ≤ (12669/10000)/2^256))
#check ((law.real {w | line 1000000 w < 397200} ≤ 8343 * ((10460/10000)/2^31) ∧ law.real {w | 416200 < passage 1000000 w} ≤ (14819/10000)/2^18) ∧
    (law.real {w | line 1000000 w < 391000} ≤ 21063 * ((14005/10000)/2^198) ∧ law.real {w | 423400 < passage 1000000 w} ≤ (12890/10000)/2^185) ∧
    (law.real {w | line 1000000 w < 395000} ≤ 12913 * ((12561/10000)/2^74) ∧ law.real {w | 418000 < passage 1000000 w} ≤ (11873/10000)/2^43) ∧
    (law.real {w | line 1000000 w < 389600} ≤ 23819 * ((18542/10000)/2^255) ∧ law.real {w | 425250 < passage 1000000 w} ≤ (12669/10000)/2^256))
#check ((law.real {w | line 1000000 w < 397200} ≤ 8343 * ((10460/10000)/2^31) ∧ law.real {w | 416200 < passage 1000000 w} ≤ (14819/10000)/2^18) ∧
    (law.real {w | line 1000000 w < 391001} ≤ 21063 * ((14005/10000)/2^198) ∧ law.real {w | 423400 < passage 1000000 w} ≤ (12890/10000)/2^185) ∧
    (law.real {w | line 1000000 w < 395000} ≤ 12913 * ((12561/10000)/2^74) ∧ law.real {w | 418000 < passage 1000000 w} ≤ (11873/10000)/2^43) ∧
    (law.real {w | line 1000000 w < 389600} ≤ 23819 * ((18542/10000)/2^256) ∧ law.real {w | 425250 < passage 1000000 w} ≤ (12669/10000)/2^256))
#check ((law.real {w | line 1000000 w < 397200} ≤ 8343 * ((10460/10000)/2^31) ∧ law.real {w | 416200 ≤ passage 1000000 w} ≤ (14819/10000)/2^18) ∧
    (law.real {w | line 1000000 w < 391000} ≤ 21063 * ((14005/10000)/2^198) ∧ law.real {w | 423400 < passage 1000000 w} ≤ (12890/10000)/2^185) ∧
    (law.real {w | line 1000000 w < 395000} ≤ 12913 * ((12561/10000)/2^74) ∧ law.real {w | 418000 < passage 1000000 w} ≤ (11873/10000)/2^43) ∧
    (law.real {w | line 1000000 w < 389600} ≤ 23819 * ((18542/10000)/2^256) ∧ law.real {w | 425250 < passage 1000000 w} ≤ (12669/10000)/2^256))
#check ((law.real {w | passage 1000000 w < 397200} ≤ 8343 * ((10460/10000)/2^31) ∧ law.real {w | 416200 < passage 1000000 w} ≤ (14819/10000)/2^18) ∧
    (law.real {w | line 1000000 w < 391000} ≤ 21063 * ((14005/10000)/2^198) ∧ law.real {w | 423400 < passage 1000000 w} ≤ (12890/10000)/2^185) ∧
    (law.real {w | line 1000000 w < 395000} ≤ 12913 * ((12561/10000)/2^74) ∧ law.real {w | 418000 < passage 1000000 w} ≤ (11873/10000)/2^43) ∧
    (law.real {w | line 1000000 w < 389600} ≤ 23819 * ((18542/10000)/2^256) ∧ law.real {w | 425250 < passage 1000000 w} ≤ (12669/10000)/2^256))
#check (Tendsto (fun L ↦ (EdenRect.compute L : ℝ)) atTop (𝓝 (EdenAxis.mu+1)))
#check (∃! c : ℝ, (401430268786:ℝ)/10^12 ≤ c ∧
    c ≤ (10^17:ℝ)/244506386786418781 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0) ∧
    Tendsto (fun L ↦ (EdenRect.compute L : ℝ)) atTop (𝓝 c) ∧
    (∀ r L : ℕ, 16*(r+1)*3^r ≤ L → (EdenRect.compute L : ℝ) - (2^r:ℝ)⁻¹ ≤ c ∧ c ≤ (EdenRect.compute L : ℝ)) ∧
    (401430268786/10^6 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41303255/100) ∧
    1-1/10^5 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200} ∧
    1-1/10^55 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400})
#check (∃! c : ℝ, (401430268786:ℝ)/10^12 ≤ c ∧
    c ≤ (10^17:ℝ)/244506386786418781 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0) ∧
    Tendsto (fun L ↦ (EdenRect.compute L : ℝ)) atTop (𝓝 c) ∧
    (∀ r L : ℕ, 16*(r+1)*4^r ≤ L → (EdenRect.compute L : ℝ) - (2^(r+1):ℝ)⁻¹ ≤ c ∧ c ≤ (EdenRect.compute L : ℝ)) ∧
    (401430268786/10^6 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41303255/100) ∧
    1-1/10^5 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200} ∧
    1-1/10^55 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400})
#check (∃! c : ℝ, (401430268786:ℝ)/10^12 ≤ c ∧
    c ≤ (10^17:ℝ)/244506386786418781 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0) ∧
    Tendsto (fun L ↦ (EdenRect.compute L : ℝ)) atTop (𝓝 c) ∧
    (∀ r L : ℕ, 16*(r+1)*4^r ≤ L → (EdenRect.compute L : ℝ) - (2^r:ℝ)⁻¹ ≤ c ∧ c ≤ (EdenRect.compute L : ℝ)) ∧
    (401430268786/10^6 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41303255/100) ∧
    1-1/10^5 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200} ∧
    1-1/10^54 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400})
#check (∃! c : ℝ, (401430268786:ℝ)/10^12 ≤ c ∧
    c ≤ (10^17:ℝ)/244506386786418781 ∧
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0) ∧
    Tendsto (fun L ↦ (EdenRect.compute L : ℝ)) atTop (𝓝 (c+1)) ∧
    (∀ r L : ℕ, 16*(r+1)*4^r ≤ L → (EdenRect.compute L : ℝ) - (2^r:ℝ)⁻¹ ≤ c ∧ c ≤ (EdenRect.compute L : ℝ)) ∧
    (401430268786/10^6 ≤ (∫ w, passage 1000000 w ∂law) ∧ (∫ w, passage 1000000 w ∂law) < 41303255/100) ∧
    1-1/10^5 ≤ law.real {w | 397200 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 416200} ∧
    1-1/10^55 ≤ law.real {w | 391000 ≤ line 1000000 w ∧ line 1000000 w ≤ passage 1000000 w ∧ passage 1000000 w ≤ 423400})
#check ((True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → True → (401430268786:ℝ)/10^12 ≤ EdenAxis.mu))
#check ((∀ _ : Fin 65, True) → (401430268786:ℝ)/10^12 ≤ EdenAxis.mu)
