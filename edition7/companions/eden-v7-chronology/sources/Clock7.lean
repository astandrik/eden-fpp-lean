import Hit7
import Equation21

/-! Quantitative inversion at every real observation time. No union over
times and no monotonicity of the distance-indexed thresholds are needed. -/
noncomputable section
namespace V7Front
open MeasureTheory Filter Real IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 4800000
set_option maxRecDepth 29000

def ready (H : ℕ → ℝ) (t : ℝ) : Set ℕ :=
  {n | (if n = 0 then (0 : ℝ) else H n) ≤ t}

def cutoff (H : ℕ → ℝ) : ℝ → ℕ := extent (ready H)

theorem clock_limit {H : ℕ → ℝ}
    (h : Tendsto (fun n : ℕ ↦ H n / n) atTop (𝓝 EdenAxis.mu)) :
    (∀ t, BddAbove (ready H t)) ∧
      Tendsto (fun t : ℝ ↦ (cutoff H t : ℝ)/t) atTop (𝓝 (1 / EdenAxis.mu)) := by
  let f (n : ℕ) : ℝ := if n = 0 then 0 else H n
  have lim : Tendsto (fun n : ℕ ↦ f n / n) atTop (𝓝 EdenAxis.mu) := by
    refine h.congr' ?_
    filter_upwards [eventually_gt_atTop (0:ℕ)] with n hn
    simp only [f,if_neg hn.ne']
  exact inverse (S := ready H) EdenDistance.mu_pos lim lim
    (fun _ _ q ↦ q) (fun _ _ q ↦ q)

def band (A B : ℕ → ℝ) (w : IndependentAxis.Field) : Prop :=
  ∀ n : ℕ, 0 < n → A n ≤ line n w ∧ line n w ≤ passage n w ∧ passage n w ≤ B n

def corresponds (w : IndependentAxis.Field) : Prop :=
  ∀ t : ℝ, ∀ n : ℕ, (n ∈ axis w t ↔ passage n w ≤ t) ∧ (n ∈ front w t ↔ line n w ≤ t)

theorem sandwich {w : IndependentAxis.Field} {A B : ℕ → ℝ}
    (hw : corresponds w) (h : band A B w)
    {t : ℝ} (ht : 0 ≤ t) : ready B t ⊆ axis w t ∧ front w t ⊆ ready A t := by
  constructor
  · intro n hn
    by_cases e : n = 0
    · exact e.symm ▸ origin w ht
    · have he : B n ≤ t := by simpa only [ready, Set.mem_ofPred_eq, if_neg e] using hn
      exact (hw t n).1.mpr ((h n (Nat.pos_of_ne_zero e)).2.2.trans he)
  · intro n hn
    change (if n = 0 then (0:ℝ) else A n) ≤ t
    split
    · exact ht
    · rename_i e
      exact (h n (Nat.pos_of_ne_zero e)).1.trans ((hw t n).2.mp hn)

theorem order {S T : Set ℕ} (hne : S.Nonempty) (hb : BddAbove T) (hs : S ⊆ T) :
    sSup S ≤ sSup T :=
  le_csSup hb (hs (Nat.sSup_mem hne (hb.mono hs)))

def Confidence (A B : ℕ → ℝ) (δ : ℝ) : Prop :=
  (∀ t, BddAbove (ready B t) ∧ BddAbove (ready A t)) ∧
  Tendsto (fun t : ℝ ↦ (cutoff B t : ℝ)/t) atTop (𝓝 (1 / EdenAxis.mu)) ∧
  Tendsto (fun t : ℝ ↦ (cutoff A t : ℝ)/t) atTop (𝓝 (1 / EdenAxis.mu)) ∧
  ∃ E : Set IndependentAxis.Field, MeasurableSet E ∧ 1-δ ≤ law.real E ∧
    ∀ w ∈ E, band A B w ∧ corresponds w ∧ ∀ t : ℝ, 0 ≤ t →
      ready B t ⊆ axis w t ∧ front w t ⊆ ready A t ∧
      cutoff B t ≤ extent (axis w) t ∧ extent (axis w) t ≤ extent (front w) t ∧
      extent (front w) t ≤ cutoff A t

theorem invert {A B : ℕ → ℝ} {δ : ℝ}
    (a : Tendsto (fun n : ℕ ↦ A n / n) atTop (𝓝 EdenAxis.mu))
    (b : Tendsto (fun n : ℕ ↦ B n / n) atTop (𝓝 EdenAxis.mu))
    (h : 1-δ ≤ law.real {w | band A B w}) : Confidence A B δ := by
  obtain ⟨fa,ta⟩ := clock_limit a
  obtain ⟨fb,tb⟩ := clock_limit b
  let N := {w | ¬ corresponds w}
  have hz : law (toMeasurable law N) = 0 :=
    (measure_toMeasurable (μ := law) N).trans (ae_iff.mp feasible)
  refine ⟨fun t ↦ ⟨fb t,fa t⟩,tb,ta,
    {w | band A B w} \ toMeasurable law N,
    (EdenDistance.measurable_all A B).diff (measurableSet_toMeasurable law N),?_,?_⟩
  · rw [measureReal_def, measure_sdiff_null hz]
    exact h
  · rintro w ⟨hw,hgood⟩
    have eq : corresponds w := by
      by_contra he
      exact hgood (subset_toMeasurable law N he)
    refine ⟨hw,eq,?_⟩
    intro t ht
    obtain ⟨lo,hi⟩ := sandwich eq hw ht
    have z : (ready B t).Nonempty := ⟨0,by simpa [ready] using ht⟩
    have o : (axis w t).Nonempty := ⟨0,origin w ht⟩
    have p : BddAbove (front w t) := (fa t).mono hi
    exact ⟨lo,hi,order z (p.mono (inside w t)) lo,
      order o p (inside w t),order (o.mono (inside w t)) (fa t) hi⟩

theorem from_rates {m u δ : ℝ} (hp : 0 < m)
    (lo : m ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ u) (hd : 0 < δ) :
    Confidence (V7Formula.A m δ) (V7Formula.B u δ) δ := by
  let _ : IsProbabilityMeasure law := IndependentAxis.probability
  obtain ⟨_,a,b,h⟩ := EdenDistance.exact_band hp lo hi hd
  have r := @V7Formula.as_printed m u δ hp lo hi hd
  apply invert
  · refine a.congr' ?_
    filter_upwards [eventually_gt_atTop (0:ℕ)] with n hn
    exact congrArg (fun x : ℝ ↦ x/n) (r hn).1
  · refine b.congr' ?_
    filter_upwards [eventually_gt_atTop (0:ℕ)] with n hn
    exact congrArg (fun x : ℝ ↦ x/n) (r hn).2
  · refine h.trans (measureReal_mono ?_)
    intro w hw n hn
    rw [← (r hn).1, ← (r hn).2]
    exact hw n hn

theorem anytime {δ : ℝ} (hd : 0 < δ) :
    Confidence (V7Formula.A (log 2/20) δ) (V7Formula.B 1 δ) δ :=
  from_rates EdenDistance.baseline.1 EdenDistance.baseline.2.1 EdenDistance.baseline.2.2 hd

end V7Front
#check V7Front.anytime
#print axioms V7Front.clock_limit
#print axioms V7Front.sandwich
#print axioms V7Front.order
#print axioms V7Front.invert
#print axioms V7Front.from_rates
#print axioms V7Front.anytime
