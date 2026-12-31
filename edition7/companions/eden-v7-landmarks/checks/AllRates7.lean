import Landmark7

/-! One event works for every valid pair of rates. The finite set of distances
is fixed before the field. Its choice is outside the probability statement. -/
noncomputable section
namespace Scheduled7
open EdenDistance Real IndependentAxis MeasureTheory V7Front
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 25000

private theorem earlier_at {a b y : ℝ} {n : ℕ} (hn : 0<n)
    (ha : 0 < a) (hab : a ≤ b) (hy : 0 < y) :
    earlyTime a y n ≤ earlyTime b y n := by
  have hr : radius b y n ≤ radius a y n :=
    sqrt_le_sqrt (div_le_div_of_nonneg_left (by positivity) ha hab)
  have nonneg := radius_pos (ha.trans_le hab) hy hn
  have h : bend (radius b y n) ≤ bend (radius a y n) := by
    unfold bend
    gcongr
  exact mul_le_mul_of_nonneg_right
    (mul_le_mul hab (exp_le_exp.mpr (neg_le_neg h)) (exp_pos _).le (ha.trans_le hab).le)
    (Nat.cast_nonneg n)

private theorem later_at {a b y : ℝ} {n : ℕ} (hn : 0<n)
    (ha : 0 < a) (hab : a ≤ b) (hy : 0 < y) :
    lateTime (meanRate a n) y n ≤ lateTime (meanRate b n) y n := by
  have hb := ha.trans_le hab
  rw [V7Formula.shapeB hn (meanRate_pos ha hn) hy,
    V7Formula.shapeB hn (meanRate_pos hb hn) hy,
    V7Formula.shapeM hn ha,V7Formula.shapeM hn hb]
  have aux : V7Formula.M a n ≤ V7Formula.M b n := by
    unfold V7Formula.M
    gcongr
  have nh : 0 ≤ V7Formula.M a n := by unfold V7Formula.M; positivity
  gcongr

def common (s : Finset ℕ) : Prop :=
  ∃ E : Set IndependentAxis.Field, MeasurableSet E ∧ 1-budget ≤ law.real E ∧
    ∀ w ∈ E, corresponds w ∧ Grid w ∧
    ∀ m u : ℝ, 0 < m → m ≤ EdenAxis.mu → EdenAxis.mu ≤ u →
      band (A s m) (B s u) w ∧ band (V7Formula.A m budget) (V7Formula.B u budget) w ∧
      band (lower m budget) (EdenDistance.upper u budget) w ∧ w ∈ marks m u s ∧
      ∀ t : ℝ, 0 ≤ t → cutoff (B s u) t ≤ extent (axis w) t ∧
        extent (axis w) t ≤ extent (front w) t ∧ extent (front w) t ≤ cutoff (A s m) t

theorem all_rates (s : Finset ℕ) (hs : ∀ n ∈ s, 0<n) (hc : s.card ≤ 41) : common s := by
  obtain ⟨_,_,_,_,E,me,pr,decl⟩ := forty_one mu_pos le_rfl le_rfl s hs hc
  refine ⟨E,me,pr,?_⟩
  intro w hw
  obtain ⟨_,_,exactTimes,marked,hit,grid0,_⟩ := decl w hw
  refine ⟨hit,grid0,?_⟩
  intro m u hp lo hi
  have old : band (V7Formula.A m budget) (V7Formula.B u budget) w := by
    intro n hn
    obtain ⟨l,h,r⟩ := exactTimes n hn
    obtain ⟨p,q⟩ := V7Formula.as_printed hp lo hi budget_pos hn
    have t := rectRates hp lo hi n hn
    rw [← p,← q,rectA,rectB,min_eq_left budget_le]
    exact ⟨(earlier hn t.1 t.2.1 budget_pos budget_le).trans l,h,
      r.trans (later hn mu_pos t.2.2 budget_pos budget_le)⟩
  have added : w ∈ marks m u s := by
    intro n hn
    obtain ⟨l,h,r⟩ := marked n hn
    exact ⟨(earlier_at (hs n hn) hp lo (add_pos (shell_log_pos (hs n hn)) z_pos)).trans l,h,
      r.trans (later_at (hs n hn) mu_pos hi z_pos)⟩
  have joint := (refines hs).mpr ⟨old,added⟩
  refine ⟨joint,old,nested hp lo hi budget_pos budget_le old,added,?_⟩
  have bounded := (clock_limit (forty_one hp lo hi s hs hc).1).1
  intro t ht
  obtain ⟨left,right⟩ := sandwich hit joint ht
  have q : (ready (B s u) t).Nonempty := ⟨0,by simpa [ready] using ht⟩
  have o : (axis w t).Nonempty := ⟨0,origin w ht⟩
  have p : BddAbove (front w t) := (bounded t).mono right
  exact ⟨order q (p.mono (inside w t)) left,(grid0 t ht).1,order (o.mono (inside w t)) (bounded t) right⟩

#check all_rates
#print axioms all_rates
end Scheduled7
