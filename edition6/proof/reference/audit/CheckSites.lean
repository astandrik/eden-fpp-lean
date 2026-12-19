import V6Lower
import AxisBounds
open MeasureTheory Filter IndependentAxis
open scoped Topology
set_option autoImplicit false

/-! Connect the time constant to the infimum of mean prices, and its
reciprocal to the furthest reached nonnegative axial index at time t.
The inversion does not require monotone passage times in the spatial variable. -/
noncomputable section
namespace V6Interpretation
set_option maxHeartbeats 6500000
set_option maxRecDepth 24000

def price (n : ℕ) := (∫ w, passage n w ∂law) / (n:ℝ)

theorem mean_limit : Tendsto price atTop (𝓝 EdenAxis.mu) := by
  have eq : EdenAxis.mu = OAI.CompanionFPP.directionalMeanConstant EdenAxis.axis :=
    OAI.CompanionFPP.timeSeminorm_embed _
  have price_eq : price =
      (fun n : ℕ ↦ OAI.CompanionFPP.meanPassageSequence EdenAxis.axis n / (n:ℝ)) := by
    funext n
    rw [price, IndependentAxis.raw_mean, EdenAxis.point_mean]
  rw [price_eq, eq]
  exact OAI.CompanionFPP.meanPassageSequence_tendsto EdenAxis.axis

theorem infimum :
    EdenAxis.mu = sInf {z : ℝ | ∃ n : ℕ, 0 < n ∧ z = (∫ w, passage n w ∂law) / (n:ℝ)} := by
  let costs := {z : ℝ | ∃ n : ℕ, 0 < n ∧ z = price n}
  have small : ∀ z ∈ costs, EdenAxis.mu ≤ z := by
    rintro _ ⟨n,pos,rfl⟩
    rw [price,IndependentAxis.raw_mean]
    exact (le_div_iff₀ (show (0:ℝ)<n by exact_mod_cast pos)).mpr (EdenAxis.mu_le_mean n)
  have bounded : BddBelow costs := ⟨EdenAxis.mu,fun _ h ↦ small _ h⟩
  change EdenAxis.mu = sInf costs
  refine le_antisymm (le_csInf ⟨price 1,1,by decide,rfl⟩ small) ?_
  apply ge_of_tendsto mean_limit
  filter_upwards [eventually_gt_atTop (0:ℕ)] with n hn
  exact csInf_le bounded ⟨n,hn,rfl⟩

def reached (f : ℕ → ℝ) (t : ℝ) : Set ℕ := {n | f n ≤ t}
def lastSite (f : ℕ → ℝ) (t : ℝ) : ℕ := sSup (reached f t)

variable {f : ℕ → ℝ} {c : ℝ}

theorem finite (pos : 0 < c) (lim : Tendsto (fun n ↦ f n / (n:ℝ)) atTop (𝓝 c))
    (t : ℝ) : (reached f t).Finite := by
  have b : 0 < c/2 := by linarith
  have far : ∀ᶠ n in atTop, t < f n := by
    have div : ∀ᶠ n : ℕ in atTop, c/2 < f n / (n:ℝ) :=
      lim.eventually (lt_mem_nhds (show c/2 < c by linarith))
    have scale : ∀ᶠ n : ℕ in atTop, t/(c/2) < (n:ℝ) :=
      tendsto_natCast_atTop_atTop.eventually (eventually_gt_atTop _)
    filter_upwards [div,scale,eventually_gt_atTop (0:ℕ)] with n h j p
    have h₁ := (div_lt_iff₀ b).mp j
    have h₂ := (lt_div_iff₀ (show (0:ℝ)<n by exact_mod_cast p)).mp h
    exact (h₁.trans_eq (mul_comm _ _)).trans h₂
  obtain ⟨N,hN⟩ := eventually_atTop.mp far
  exact (Set.finite_Iic N).subset fun n hn ↦
    (le_of_not_gt fun bad ↦ (not_lt_of_ge (show f n ≤ t from hn)) (hN n bad.le))

theorem maximum (pos : 0 < c) (lim : Tendsto (fun n ↦ f n / (n:ℝ)) atTop (𝓝 c))
    (t : ℝ) (h : f 0 ≤ t) : IsGreatest (reached f t) (lastSite f t) := by
  have bd := (finite pos lim t).bddAbove
  exact ⟨Nat.sSup_mem ⟨0,h⟩ bd,fun _ hn ↦ le_csSup bd hn⟩

theorem inverse (pos : 0 < c) (lim : Tendsto (fun n ↦ f n / (n:ℝ)) atTop (𝓝 c)) :
    Tendsto (fun t : ℝ ↦ (lastSite f t:ℝ) / t) atTop (𝓝 (1/c)) := by
  have front : Tendsto (lastSite f) atTop atTop := by
    apply tendsto_atTop.2
    intro n
    filter_upwards [eventually_ge_atTop (f n)] with t h
    exact le_csSup (finite pos lim t).bddAbove (show n ∈ reached f t from h)
  have step : Tendsto (fun t : ℝ ↦ lastSite f t + 1) atTop atTop := by
    apply tendsto_atTop.2
    intro n
    filter_upwards [front.eventually (eventually_ge_atTop n)] with t h
    exact Nat.le_succ_of_le h
  have positive : ∀ᶠ t in atTop, 0 < (lastSite f t:ℝ) := by
    filter_upwards [front.eventually (eventually_gt_atTop (0:ℕ))] with t h
    exact_mod_cast h
  have v : Tendsto (fun t ↦ (lastSite f t:ℝ)⁻¹) atTop (𝓝 0) :=
    tendsto_inv_atTop_zero.comp (tendsto_natCast_atTop_atTop.comp front)
  have shifted : Tendsto (fun t : ℝ ↦ f (lastSite f t+1) / (lastSite f t:ℝ)) atTop (𝓝 c) := by
    have h := (lim.comp step).mul ((tendsto_const_nhds (x := (1:ℝ))).add v)
    rw [add_zero,mul_one] at h
    refine h.congr' ?_
    filter_upwards [positive] with t ht
    simp only [Function.comp_apply,Nat.cast_add,Nat.cast_one]
    field_simp
  have between : Tendsto (fun t : ℝ ↦ t / (lastSite f t:ℝ)) atTop (𝓝 c) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' (lim.comp front) shifted ?_ ?_
    · filter_upwards [eventually_ge_atTop (f 0),positive] with t h ht
      exact div_le_div_of_nonneg_right (maximum pos lim t h).1 ht.le
    · filter_upwards [eventually_ge_atTop (f 0),positive] with t h ht
      have after : t < f (lastSite f t+1) := by
        by_contra! e
        have bad : lastSite f t+1 ≤ lastSite f t :=
          (maximum pos lim t h).2 (show lastSite f t + 1 ∈ reached f t from e)
        omega
      exact div_le_div_of_nonneg_right after.le ht.le
  simpa only [inv_div,one_div] using between.inv₀ pos.ne'

theorem growth :
    ∀ᵐ w ∂law,
      (∀ t : ℝ, {n : ℕ | passage n w ≤ t}.Finite) ∧
      (∀ᶠ t : ℝ in atTop, IsGreatest {n : ℕ | passage n w ≤ t}
        (lastSite (fun n ↦ passage n w) t)) ∧
      Tendsto (fun t : ℝ ↦ (lastSite (fun n ↦ passage n w) t:ℝ) / t)
        atTop (𝓝 (1/EdenAxis.mu)) := by
  have pos : 0 < EdenAxis.mu := lt_of_lt_of_le (by norm_num) EdenSix.lower
  filter_upwards [IndependentAxis.limits.1] with w lim
  let f := fun n ↦ passage n w
  have trend : Tendsto (fun n ↦ f n / (n:ℝ)) atTop (𝓝 EdenAxis.mu) := lim
  exact ⟨finite pos trend, (eventually_ge_atTop (f 0)).mono (maximum pos trend), inverse pos trend⟩

end V6Interpretation
#check V6Interpretation.infimum
#check V6Interpretation.growth
#print axioms V6Interpretation.mean_limit
#print axioms V6Interpretation.infimum
#print axioms V6Interpretation.finite
#print axioms V6Interpretation.maximum
#print axioms V6Interpretation.inverse
#print axioms V6Interpretation.growth
