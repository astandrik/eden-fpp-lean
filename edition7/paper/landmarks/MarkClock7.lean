import MarkBudget7

/-! The selected set is fixed before observing the field. It changes the
deterministic envelopes at finitely many indices, so both limits are unchanged. -/
noncomputable section
namespace Scheduled7
open EdenDistance Real IndependentAxis MeasureTheory V7Front Filter
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 28000
local instance : IsProbabilityMeasure law := IndependentAxis.probability

def A (s : Finset ℕ) (m : ℝ) (n : ℕ) :=
  if n ∈ s then max (V7Formula.A m budget n) (earlyMark m n) else V7Formula.A m budget n
def B (s : Finset ℕ) (u : ℝ) (n : ℕ) :=
  if n ∈ s then min (V7Formula.B u budget n) (lateMark u n) else V7Formula.B u budget n

theorem refines {m u : ℝ} {s : Finset ℕ} (hs : ∀ n ∈ s, 0<n) {w : IndependentAxis.Field} :
    band (A s m) (B s u) w ↔
      band (V7Formula.A m budget) (V7Formula.B u budget) w ∧ w ∈ marks m u s := by
  constructor
  · intro h
    constructor
    · intro n hn
      obtain ⟨l,r,g⟩ := h n hn
      by_cases e : n ∈ s
      · rw [A,if_pos e] at l
        rw [B,if_pos e] at g
        exact ⟨(max_le_iff.mp l).1,r,(le_min_iff.mp g).1⟩
      · rw [A,if_neg e] at l
        rw [B,if_neg e] at g
        exact ⟨l,r,g⟩
    · intro n hn
      obtain ⟨l,r,g⟩ := h n (hs n hn)
      rw [A,if_pos hn] at l
      rw [B,if_pos hn] at g
      exact ⟨(max_le_iff.mp l).2,r,(le_min_iff.mp g).2⟩
  · rintro ⟨h,j⟩ n hn
    obtain ⟨l,r,g⟩ := h n hn
    by_cases e : n ∈ s
    · obtain ⟨p,_,q⟩ := j n e
      rw [A,B,if_pos e,if_pos e]
      exact ⟨max_le l p,r,le_min g q⟩
    · rw [A,B,if_neg e,if_neg e]
      exact ⟨l,r,g⟩

def simultaneous (s : Finset ℕ) (m u : ℝ) : Prop :=
  Tendsto (fun n : ℕ ↦ A s m n/n) atTop (𝓝 EdenAxis.mu) ∧
  Tendsto (fun n : ℕ ↦ B s u n/n) atTop (𝓝 EdenAxis.mu) ∧
  Tendsto (fun t : ℝ ↦ (cutoff (B s u) t : ℝ)/t) atTop (𝓝 (1/EdenAxis.mu)) ∧
  Tendsto (fun t : ℝ ↦ (cutoff (A s m) t : ℝ)/t) atTop (𝓝 (1/EdenAxis.mu)) ∧
  ∃ E : Set IndependentAxis.Field, MeasurableSet E ∧ 1-budget ≤ law.real E ∧ ∀ w ∈ E,
    band (A s m) (B s u) w ∧
    band (V7Formula.A m budget) (V7Formula.B u budget) w ∧
    band (lower m budget) (EdenDistance.upper u budget) w ∧ w ∈ marks m u s ∧
    corresponds w ∧ Grid w ∧ ∀ t : ℝ, 0 ≤ t →
      cutoff (B s u) t ≤ extent (axis w) t ∧ extent (axis w) t ≤ extent (front w) t ∧
      extent (front w) t ≤ cutoff (A s m) t

theorem forty_one {m u : ℝ} (hp : 0 < m) (lo : m ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ u)
    (s : Finset ℕ) (hs : ∀ n ∈ s, 0<n) (lim : s.card ≤ 41) :
    simultaneous s m u := by
  obtain ⟨_,a,b,_⟩ := exact_band hp lo hi budget_pos
  have tail : ∀ᶠ n in atTop, 0 < n ∧ n ∉ s := by
    filter_upwards [eventually_gt_atTop (s.sup id)] with n hn
    exact ⟨by omega,fun e ↦ (not_le.mpr hn) (Finset.le_sup (f:=id) e)⟩
  have ta : Tendsto (fun n : ℕ ↦ A s m n/n) atTop (𝓝 EdenAxis.mu) := by
    refine a.congr' ?_
    filter_upwards [tail] with n hn
    have e := (V7Formula.as_printed hp lo hi budget_pos hn.1).1
    rw [A,if_neg hn.2,e]
  have tb : Tendsto (fun n : ℕ ↦ B s u n/n) atTop (𝓝 EdenAxis.mu) := by
    refine b.congr' ?_
    filter_upwards [tail] with n hn
    have e := (V7Formula.as_printed hp lo hi budget_pos hn.1).2
    rw [B,if_neg hn.2,e]
  have h : 1-budget ≤ law.real {w | band (A s m) (B s u) w} := by
    refine (all_and_marked hp lo hi s hs lim).trans (measureReal_mono ?_)
    exact fun _ hw ↦ (refines hs).mpr hw
  obtain ⟨_,ltb,lta,E,me,pe,g⟩ := invert ta tb h
  let N := {w | ¬Grid w}
  have hz : law (toMeasurable law N) = 0 :=
    (measure_toMeasurable (μ:=law) N).trans (ae_iff.mp grid)
  refine ⟨ta,tb,ltb,lta,E \ toMeasurable law N,me.diff (measurableSet_toMeasurable law N),?_,?_⟩
  · rw [measureReal_def,measure_sdiff_null hz]
    exact pe
  · rintro w ⟨he,hn⟩
    obtain ⟨hw,k,q⟩ := g w he
    obtain ⟨old,marked⟩ := (refines hs).mp hw
    refine ⟨hw,old,nested hp lo hi budget_pos budget_le old,marked,k,?_,fun t ht ↦ (q t ht).2.2⟩
    exact Classical.byContradiction (fun h0 ↦ hn (subset_toMeasurable law N h0))

theorem without_inputs (s : Finset ℕ) (hs : ∀ n ∈ s, 0<n) (lim : s.card ≤ 41) :
    simultaneous s (log 2 / 20) 1 :=
  forty_one baseline.1 baseline.2.1 baseline.2.2 s hs lim

#check forty_one
#check without_inputs
#print axioms refines
#print axioms forty_one
#print axioms without_inputs
end Scheduled7
