import Shared7
import ArticleRim7

/-! Apply the revised rates to the distance and real-time bounds on the same field.
The proof uses the full revised article tree and the structural lemma in Shared7.
The tabulated examples retain the original rates. -/
noncomputable section
namespace V7Front
open MeasureTheory Filter Real IndependentAxis EdenDistance
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 7800000
set_option maxRecDepth 54000

theorem revised :
    ∃! c : ℝ,
      (40169171120966 : ℝ)/10^14 ≤ c ∧ c ≤ (10^17 : ℝ)/244709083731903178 ∧
      244709083731903178/10^17 ≤ 1/c ∧ 1/c ≤ 10^14/40169171120966 ∧
      (∀ᵐ w ∂law,
        Tendsto (fun n : ℕ ↦ line n w/n) atTop (𝓝 c) ∧
        Tendsto (fun n : ℕ ↦ passage n w/n) atTop (𝓝 c) ∧
        Tendsto (fun t : ℝ ↦ (extent (axis w) t : ℝ)/t) atTop (𝓝 (1/c)) ∧
        Tendsto (fun t : ℝ ↦ (extent (front w) t : ℝ)/t) atTop (𝓝 (1/c))) ∧
      (∀ n : ℕ, Integrable (fun w ↦ line n w / n) law) ∧
      (∀ n : ℕ, Integrable (fun w ↦ passage n w / n) law) ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |line n w / n - c| ∂law) atTop (𝓝 0) ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / n - c| ∂law) atTop (𝓝 0) ∧
      (∀ δ : ℝ, 0 < δ → δ ≤ 1 →
        let A := V7Formula.A (40169171120966/10^14) δ
        let B := V7Formula.B (10^17/244709083731903178) δ
        Tendsto (fun n : ℕ ↦ A n / n) atTop (𝓝 c) ∧
        Tendsto (fun n : ℕ ↦ B n / n) atTop (𝓝 c) ∧
        Tendsto (fun t : ℝ ↦ (cutoff B t : ℝ)/t) atTop (𝓝 (1/c)) ∧
        Tendsto (fun t : ℝ ↦ (cutoff A t : ℝ)/t) atTop (𝓝 (1/c)) ∧
        ∃ E : Set IndependentAxis.Field, MeasurableSet E ∧ 1-δ ≤ law.real E ∧ ∀ w ∈ E,
          (∀ n : ℕ, 0 < n → A n ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ B n) ∧
          (∀ t : ℝ, 0 ≤ t →
            cutoff B t ≤ extent (axis w) t ∧ extent (axis w) t ≤ extent (front w) t ∧
            extent (front w) t ≤ cutoff A t ∧
            ∀ n : ℕ, (n ∈ axis w t ↔ passage n w ≤ t) ∧
              (n ∈ front w t ↔ line n w ≤ t) ∧
              (n ≤ extent (front w) t ↔ line n w ≤ t))) := by
  obtain ⟨c, hc, _⟩ := EdenArticle7.joint_rim
  obtain ⟨lo, hi, a, b, ae, il, ip, ll, lp, _, _, alln, _⟩ := hc
  have same : c = EdenAxis.mu := identify (ae.mono fun _ h ↦ h.2)
  subst c
  refine ⟨EdenAxis.mu, ⟨lo, hi, a, b, ?_, il, ip, ll, lp, ?_⟩, ?_⟩
  · filter_upwards [ae, spatial] with w l v
    exact ⟨l.1, l.2, v.2⟩
  · intro δ hd hd1
    have pos : (0 : ℝ) < 40169171120966/10^14 := by norm_num
    obtain ⟨_, an, bn, _⟩ := alln δ hd
    obtain ⟨bt, at', S, hs, ps, h⟩ := shared pos lo hi hd hd1
    refine ⟨?_, ?_, bt, at', S, hs, ps, ?_⟩
    · refine an.congr' ?_
      filter_upwards [eventually_gt_atTop (0 : ℕ)] with n hn
      exact congrArg (fun x : ℝ ↦ x/n) (V7Formula.as_printed pos lo hi hd hn).1
    · refine bn.congr' ?_
      filter_upwards [eventually_gt_atTop (0 : ℕ)] with n hn
      exact congrArg (fun x : ℝ ↦ x/n) (V7Formula.as_printed pos lo hi hd hn).2
    · intro w hw
      obtain ⟨k, _, e, g, r⟩ := h w hw
      refine ⟨k, ?_⟩
      intro t ht
      obtain ⟨u, v, z⟩ := r t ht
      exact ⟨u, v, z, fun n ↦ ⟨(e t n).1, (e t n).2, ((g t ht).2 n).2⟩⟩
  · intro c hc
    exact identify (hc.2.2.2.2.1.mono fun _ h ↦ h.2.1)

end V7Front
#check V7Front.revised
#print axioms V7Front.revised

