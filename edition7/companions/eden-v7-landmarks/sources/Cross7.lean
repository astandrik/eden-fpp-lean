import Clock7

/-! The first line missed, even if threshold sequences are not monotone. -/
noncomputable section
namespace V7Front
open MeasureTheory Filter IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 5400000
set_option maxRecDepth 32000

theorem positive_cost {w : IndependentAxis.Field} (hw : ∀ e, 0 < w e)
    {x y : Site} (p : graph.Walk x y) : 0 ≤ cost w p := by
  induction p with
  | nil => exact le_rfl
  | cons _ _ ih =>
    rw [cost]
    exact add_nonneg ih (hw _).le

theorem cross {w : IndependentAxis.Field} (hw : ∀ e, 0 < w e)
    {a b : Site} (p : graph.Walk a b) {n : ℤ} (ha : a.1 ≤ n) (hb : n < b.1) :
    ∃ j : ℤ, ∃ q : graph.Walk a (n,j), cost w q < cost w p := by
  induction p with
  | nil => exact False.elim ((not_lt.mpr ha) hb)
  | @cons x y z e p ih =>
    by_cases eq : x.1 = n
    · subst n
      refine ⟨x.2,SimpleGraph.Walk.nil,?_⟩
      rw [cost, cost]
      exact add_pos_of_nonneg_of_pos (positive_cost hw _) (hw _)
    · have he : |x.1-y.1| + |x.2-y.2| = 1 := e
      have hy : y.1 ≤ n := by
        have u := abs_nonneg (x.2-y.2)
        have v := neg_le_abs (x.1-y.1)
        omega
      obtain ⟨j,q,h⟩ := ih hy hb
      refine ⟨j,.cons e q,?_⟩
      change cost w q + w ⟨s(y,x),e.symm⟩ < cost w p + w ⟨s(y,x),e.symm⟩
      exact add_lt_add_left h _

theorem strictly : ∀ᵐ w ∂law, StrictMono (fun n ↦ line n w) := by
  filter_upwards [IndependentAxis.positive,line_attained] with w hw hit
  intro a b h
  obtain ⟨j,p,_,eq⟩ := hit b
  obtain ⟨k,q,hq⟩ := cross hw p (n:=(a:ℤ)) (by simp) (by simpa using h)
  exact (price hw (n:=a) (t:=cost w q) ⟨k,q,le_rfl⟩).trans_lt (hq.trans_eq eq)

def Grid (w : IndependentAxis.Field) : Prop :=
  ∀ t : ℝ, 0 ≤ t → extent (axis w) t ≤ extent (front w) t ∧ ∀ n : ℕ,
    (passage n w ≤ t → n ≤ extent (axis w) t) ∧
      (n ≤ extent (front w) t ↔ line n w ≤ t)

theorem grid : ∀ᵐ w ∂law, Grid w := by
  filter_upwards [spatial,feasible,strictly] with w hs hf hm
  intro t ht
  obtain ⟨ha,hb,_,ho,hle⟩ := hs.1 _ ht
  refine ⟨hle,?_⟩
  intro n
  refine ⟨fun h ↦ le_csSup ha ((hf t n).1.mpr h),?_,fun h ↦ le_csSup hb ((hf t n).2.mpr h)⟩
  intro h
  exact (hm.monotone h).trans ((hf t _).2.mp ho)

theorem on_event {a b : ℕ → ℝ} {δ : ℝ}
    (h : 1-δ ≤ law.real {w | band a b w}) :
    ∃ E : Set IndependentAxis.Field, MeasurableSet E ∧ 1-δ ≤ law.real E ∧
      ∀ w ∈ E, band a b w ∧ Grid w := by
  let N := {w | ¬ Grid w}
  have hz : law (toMeasurable law N) = 0 :=
    (measure_toMeasurable (μ:=law) N).trans (ae_iff.mp grid)
  refine ⟨{w | band a b w} \ toMeasurable law N,
    (EdenDistance.measurable_all a b).diff (measurableSet_toMeasurable law N),?_,?_⟩
  · rw [measureReal_def,measure_sdiff_null hz]
    exact h
  · rintro w ⟨h1,h2⟩
    exact ⟨h1,Classical.byContradiction fun hn ↦ h2 (subset_toMeasurable law N hn)⟩

theorem bounds {a b : ℕ → ℝ} {w : IndependentAxis.Field}
    (h : band a b w) (g : Grid w) {m n : ℕ} (hm : 0<m) (hn : 0<n)
    {t : ℝ} (ht : 0 ≤ t) (r : b m ≤ t) (s : t < a n) :
    m ≤ extent (axis w) t ∧ extent (axis w) t ≤ extent (front w) t ∧
      extent (front w) t < n := by
  obtain ⟨k,f⟩ := g t ht
  exact ⟨(f m).1 ((h m hm).2.2.trans r),k,
    lt_of_not_ge fun x ↦ ((s.trans_le (h n hn).1).not_ge ((f n).2.mp x))⟩

end V7Front
#check V7Front.grid
#print axioms V7Front.cross
#print axioms V7Front.strictly
#print axioms V7Front.grid
#print axioms V7Front.on_event
#print axioms V7Front.bounds
