import Cross7

/-! The fixed-rate and convergent windows hold on the same event.
They control the spatial frontiers at all times without another allocation
of error probability. -/
noncomputable section
namespace V7Front
open Real Filter MeasureTheory IndependentAxis EdenDistance
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 6200000
set_option maxRecDepth 32000

theorem earlier {a b d : ℝ} {n : ℕ} (hn : 0 < n)
    (ha : 0 < a) (hab : a ≤ b) (hd : 0 < d) (hd1 : d ≤ 1) :
    lower a d n ≤ lower b d n := by
  have h := lineLog_pos hn hd hd1
  have hrad : radius b (lineLog d n) n ≤ radius a (lineLog d n) n :=
    sqrt_le_sqrt (div_le_div_of_nonneg_left (by positivity) ha hab)
  have hr := radius_pos (ha.trans_le hab) h hn
  have hb : bend (radius b (lineLog d n) n) ≤ bend (radius a (lineLog d n) n) := by
    unfold bend
    gcongr
  unfold lower earlyTime
  exact mul_le_mul_of_nonneg_right
    (mul_le_mul hab (exp_le_exp.mpr (neg_le_neg hb)) (exp_pos _).le (ha.trans_le hab).le)
    (Nat.cast_nonneg n)

theorem later {a b d : ℝ} {n : ℕ} (hn : 0 < n)
    (ha : 0 < a) (hab : a ≤ b) (hd : 0 < d) (hd1 : d ≤ 1) :
    EdenDistance.upper a d n ≤ EdenDistance.upper b d n := by
  have hb := ha.trans_le hab
  have h := pointLog_pos hn hd hd1
  unfold EdenDistance.upper
  rw [V7Formula.shapeB hn (meanRate_pos ha hn) h,
    V7Formula.shapeB hn (meanRate_pos hb hn) h,
    V7Formula.shapeM hn ha,V7Formula.shapeM hn hb]
  have aux : V7Formula.M a n ≤ V7Formula.M b n := by
    unfold V7Formula.M
    gcongr
  gcongr

theorem nested {m u δ : ℝ} (hp : 0 < m) (lo : m ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ u)
    (hd : 0 < δ) (hd1 : δ ≤ 1) {w : IndependentAxis.Field}
    (h : band (V7Formula.A m δ) (V7Formula.B u δ) w) :
    band (lower m δ) (EdenDistance.upper u δ) w := by
  intro n hn
  have rates := rectRates hp lo hi n hn
  obtain ⟨l,r⟩ := V7Formula.as_printed hp lo hi hd hn
  obtain ⟨a,b,c⟩ := h n hn
  rw [← l,rectA,min_eq_left hd1] at a
  rw [← r,rectB,min_eq_left hd1] at c
  have lm : m ≤ rectLower m n := le_max_left _ _
  have hu : rectUpper u n ≤ u := min_le_left _ _
  exact ⟨(earlier hn hp lm hd hd1).trans a, b,
    c.trans (later hn (mu_pos.trans_le rates.2.2) hu hd hd1)⟩

def Joint (m u δ : ℝ) : Prop :=
  let A := V7Formula.A m δ
  let B := V7Formula.B u δ
  Tendsto (fun t : ℝ ↦ (cutoff B t : ℝ)/t) atTop (𝓝 (1 / EdenAxis.mu)) ∧
  Tendsto (fun t : ℝ ↦ (cutoff A t : ℝ)/t) atTop (𝓝 (1 / EdenAxis.mu)) ∧
  ∃ E : Set IndependentAxis.Field, MeasurableSet E ∧ 1-δ ≤ law.real E ∧ ∀ w ∈ E,
    band A B w ∧ band (lower m δ) (EdenDistance.upper u δ) w ∧
    corresponds w ∧ Grid w ∧ ∀ t : ℝ, 0 ≤ t →
      cutoff B t ≤ extent (axis w) t ∧ extent (axis w) t ≤ extent (front w) t ∧
      extent (front w) t ≤ cutoff A t

theorem shared {m u δ : ℝ} (hp : 0 < m) (lo : m ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ u)
    (hd : 0 < δ) (hd1 : δ ≤ 1) : Joint m u δ := by
  obtain ⟨_,ltb,lta,E,me,pe,g⟩ := from_rates hp lo hi hd
  let N := {w | ¬ Grid w}
  have hz : law (toMeasurable law N) = 0 :=
    (measure_toMeasurable (μ:=law) N).trans (ae_iff.mp grid)
  refine ⟨ltb,lta,E \ toMeasurable law N,me.diff (measurableSet_toMeasurable law N),?_,?_⟩
  · rw [measureReal_def,measure_sdiff_null hz]
    exact pe
  · rintro w ⟨he,hn⟩
    obtain ⟨h,k,q⟩ := g w he
    exact ⟨h,nested hp lo hi hd hd1 h,k,
      Classical.byContradiction (fun v ↦ hn (subset_toMeasurable law N v)),
      fun t ht ↦ (q t ht).2.2⟩

theorem without_inputs {δ : ℝ} (hd : 0 < δ) (hd1 : δ ≤ 1) :
    Joint (log 2 / 20) 1 δ :=
  shared baseline.1 baseline.2.1 baseline.2.2 hd hd1

end V7Front
#check V7Front.without_inputs
#print axioms V7Front.earlier
#print axioms V7Front.later
#print axioms V7Front.nested
#print axioms V7Front.shared
#print axioms V7Front.without_inputs
