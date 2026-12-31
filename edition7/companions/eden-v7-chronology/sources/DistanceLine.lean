import DistanceExact

/-! Line passage at the axial scale. The almost sure result follows from
one band for all n. The L¹ proof only uses domination for the shortfall. -/
noncomputable section
namespace EdenDistance
open MeasureTheory Filter IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 1800000
set_option maxRecDepth 8192
local instance : IsProbabilityMeasure law := IndependentAxis.probability

theorem measurable_all (A B : ℕ → ℝ) :
    MeasurableSet {w | ∀ n : ℕ, 0 < n →
      A n ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ B n} := by
  let G (n : ℕ) := {w | A n ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ B n}
  have eq : {w | ∀ n : ℕ, 0 < n → w ∈ G n} = ⋂ i : ℕ, G (i+1) := by
    ext w
    constructor
    · exact fun hw ↦ Set.mem_iInter.mpr (fun i ↦ hw _ (Nat.succ_pos i))
    · intro hw n hn
      obtain ⟨i,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
      exact Set.mem_iInter.mp hw i
  change MeasurableSet {w | ∀ n : ℕ, 0 < n → w ∈ G n}
  rw [eq]
  exact MeasurableSet.iInter (fun i ↦ measurable_window (i+1) _ _)

/-- The property on the right is independent of δ. -/
theorem line_ae :
    ∀ᵐ w ∂law, (∀ n : ℕ, 0 < n → 0 < line n w ∧ line n w ≤ passage n w) ∧
      Tendsto (fun n : ℕ ↦ line n w / n) atTop (𝓝 EdenAxis.mu) := by
  let P (w : IndependentAxis.Field) :=
    (∀ n : ℕ, 0 < n → 0 < line n w ∧ line n w ≤ passage n w) ∧
      Tendsto (fun n : ℕ ↦ line n w / n) atTop (𝓝 EdenAxis.mu)
  change ∀ᵐ w ∂law, P w
  rw [ae_iff, ← measureReal_eq_zero_iff]
  apply le_antisymm _ measureReal_nonneg
  by_contra! hp
  let δ := law.real {w | ¬P w}/2
  have hδ : 0 < δ := by unfold δ; positivity
  let A := rectA (Real.log 2/20) δ
  let B := rectB 1 δ
  let G := {w | ∀ n : ℕ, 0 < n →
    A n ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ B n}
  obtain ⟨pos,hA,hB,hG⟩ := explicit_band hδ
  have ok (w : IndependentAxis.Field) (good : w ∈ G) : P w := by
    refine ⟨fun n hn ↦ ⟨(pos n hn).trans_le (good n hn).1,(good n hn).2.1⟩,?_⟩
    apply hA.squeeze' hB
    · filter_upwards [eventually_gt_atTop (0:ℕ)] with n hn
      exact div_le_div_of_nonneg_right (good n hn).1 (by positivity)
    · filter_upwards [eventually_gt_atTop (0:ℕ)] with n hn
      exact div_le_div_of_nonneg_right ((good n hn).2.1.trans (good n hn).2.2) (by positivity)
  have sub : {w | ¬P w} ⊆ Gᶜ := fun w hw good ↦ hw (ok w good)
  have v := measureReal_mono (μ:=law) sub
  rw [probReal_compl_eq_one_sub (show MeasurableSet G from measurable_all A B)] at v
  change 1-δ ≤ law.real G at hG
  unfold δ at hG
  linarith only [v,hG,hp]

theorem line_compare (n : ℕ) :
    ∀ᵐ w ∂law, 0 ≤ line n w / n ∧ line n w / n ≤ passage n w / n := by
  by_cases hn : 0 < n
  · filter_upwards [line_ae] with w hw
    exact ⟨div_nonneg (hw.1 n hn).1.le (by positivity),
      div_le_div_of_nonneg_right (hw.1 n hn).2 (by positivity)⟩
  · have : n = 0 := by omega
    simp [this]

theorem line_integrable (n : ℕ) : Integrable (fun w ↦ line n w / n) law := by
  have h : Measurable (line n) := by
    rw [funext (IndependentAxis.line_eq n)]
    exact EdenWalk.line_measurable n
  refine (IndependentAxis.normalized n).mono' (h.div_const _).aestronglyMeasurable ?_
  filter_upwards [line_compare n] with w hw
  rw [Real.norm_eq_abs,abs_of_nonneg hw.1]
  exact hw.2

def shortfall (n : ℕ) (w : IndependentAxis.Field) := max (EdenAxis.mu - line n w / n) 0

theorem shortfall_int (n : ℕ) : Integrable (shortfall n) law :=
  ((integrable_const EdenAxis.mu).sub (line_integrable n)).sup (integrable_const 0)

theorem shortfall_limit : Tendsto (fun n : ℕ ↦ ∫ w, shortfall n w ∂law) atTop (𝓝 0) := by
  have h : Tendsto (fun n : ℕ ↦ ∫ w, shortfall n w ∂law) atTop
      (𝓝 (∫ _ : IndependentAxis.Field, (0:ℝ) ∂law)) := by
    apply tendsto_integral_of_dominated_convergence (fun _ ↦ EdenAxis.mu)
      (fun n ↦ (shortfall_int n).aestronglyMeasurable) (integrable_const _)
    · intro n
      filter_upwards [line_compare n] with w hw
      rw [Real.norm_eq_abs,shortfall,abs_of_nonneg (le_max_right _ _)]
      exact max_le (sub_le_self _ hw.1) mu_pos.le
    · filter_upwards [line_ae] with w hw
      have t := ((tendsto_const_nhds (x:=EdenAxis.mu)).sub hw.2).max
        (tendsto_const_nhds (x:=(0:ℝ)))
      rw [sub_self,max_self] at t
      exact t
  simpa only [integral_zero] using h

theorem line_L1 :
    Tendsto (fun n : ℕ ↦ ∫ w, |line n w / n - EdenAxis.mu| ∂law) atTop (𝓝 0) := by
  have h := IndependentAxis.limits.2.2.add shortfall_limit
  rw [zero_add] at h
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h
    (fun _ ↦ integral_nonneg (fun _ ↦ abs_nonneg _)) ?_
  intro n
  have hT := IndependentAxis.error_integrable n EdenAxis.mu
  dsimp only
  rw [← integral_add hT (shortfall_int n)]
  refine integral_mono_ae ((line_integrable n).sub (integrable_const _)).abs
    (hT.add (shortfall_int n)) ?_
  filter_upwards [line_compare n] with w hw
  simp only [shortfall]
  refine abs_le.mpr ⟨?_,?_⟩
  · linarith only [abs_nonneg (passage n w/n - EdenAxis.mu),
      le_max_left (EdenAxis.mu - line n w/n) 0]
  · linarith only [hw.2,le_abs_self (passage n w/n - EdenAxis.mu),
      le_max_right (EdenAxis.mu - line n w/n) 0]

/-- The two almost sure limits hold simultaneously on the same field. -/
theorem both_limits :
    (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ line n w / n) atTop (𝓝 EdenAxis.mu) ∧
      Tendsto (fun n : ℕ ↦ passage n w / n) atTop (𝓝 EdenAxis.mu)) ∧
    (∀ n : ℕ, Integrable (fun w ↦ line n w / n) law) ∧
    (∀ n : ℕ, Integrable (fun w ↦ passage n w / n) law) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |line n w / n - EdenAxis.mu| ∂law) atTop (𝓝 0) ∧
    Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / n - EdenAxis.mu| ∂law) atTop (𝓝 0) := by
  refine ⟨?_,line_integrable,IndependentAxis.limits.2.1,line_L1,IndependentAxis.limits.2.2⟩
  filter_upwards [line_ae,IndependentAxis.limits.1] with w hl ht
  exact ⟨hl.2,ht⟩

end EdenDistance
#print axioms EdenDistance.line_ae
#print axioms EdenDistance.line_L1
#print axioms EdenDistance.both_limits
