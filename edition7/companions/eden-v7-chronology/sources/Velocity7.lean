import FrontRate7

/-! Identification, event order and arithmetic on the limits of two fronts. -/
noncomputable section
namespace V7Front
open MeasureTheory Filter IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 26000

def Limits (v : ℝ) : Prop := ∀ᵐ w ∂law,
    Tendsto (fun t : ℝ ↦ (extent (axis w) t : ℝ)/t) atTop (𝓝 v) ∧
    Tendsto (fun t : ℝ ↦ (extent (front w) t : ℝ)/t) atTop (𝓝 v)

theorem actual : Limits (1/EdenAxis.mu) := spatial.mono (fun _ h ↦ h.2)

theorem identifies {v : ℝ} (h : Limits v) : v = 1/EdenAxis.mu := by
  let _ : IsProbabilityMeasure law := IndependentAxis.probability
  obtain ⟨_,a,b⟩ := (h.and actual).exists
  exact tendsto_nhds_unique a.1 b.1

theorem unique : ∃! v : ℝ, 0<v ∧ Limits v :=
  ⟨1/EdenAxis.mu,⟨one_div_pos.mpr EdenDistance.mu_pos,actual⟩,fun _ h ↦ identifies h.2⟩

theorem growing :
    ∀ᵐ w ∂law, ∀ a b : ℝ, 0≤a → a≤b →
      extent (axis w) a ≤ extent (axis w) b ∧
      extent (front w) a ≤ extent (front w) b := by
  filter_upwards [spatial] with w h
  intro a b ha hab
  obtain ⟨_,_,⟨p,hp⟩,⟨y,q,hq⟩,_⟩ := h.1 a ha
  obtain ⟨hi,ho,_⟩ := h.1 b (ha.trans hab)
  exact ⟨le_csSup hi ⟨p,hp.trans hab⟩,le_csSup ho ⟨y,q,hq.trans hab⟩⟩

theorem from_interval {m u : ℝ} (pos : 0<m)
    (lo : m ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ u) :
    ∃! v : ℝ, 1/u ≤ v ∧ v ≤ 1/m ∧ Limits v :=
  ⟨1/EdenAxis.mu,⟨one_div_le_one_div_of_le EdenDistance.mu_pos hi,
      one_div_le_one_div_of_le pos lo,actual⟩,fun _ h ↦ identifies h.2.2⟩

end V7Front
#check V7Front.unique
#print axioms V7Front.actual
#print axioms V7Front.identifies
#print axioms V7Front.unique
#print axioms V7Front.growing
#print axioms V7Front.from_interval
