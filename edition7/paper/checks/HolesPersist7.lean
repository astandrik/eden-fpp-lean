import GapEvent7

/-! The obstruction applies even to a coverage event selected by another
argument. A reached abscissa need not fill the part of the axis behind it. -/
noncomputable section
namespace V7Hole
open V7Front IndependentAxis MeasureTheory
set_option autoImplicit false
set_option maxHeartbeats 3500000
set_option maxRecDepth 28000
local instance : IsProbabilityMeasure law := IndependentAxis.probability

theorem hole {S : Set IndependentAxis.Field} (hs : MeasurableSet S)
    (hp : 1-1/10^5 ≤ law.real S) :
    ∃ w ∈ S, (∀ e, 0 < w e) ∧ StrictMono (fun n ↦ line n w) ∧
      passage 2 w ≤ 1 ∧ 1 < passage 1 w ∧
      2 ∈ axis w 1 ∧ 1 ∉ axis w 1 ∧ 2 ≤ extent (axis w) 1 ∧ 1 ∈ front w 1 := by
  by_contra no
  have sub : trap ≤ᵐ[law] Sᶜ := by
    filter_upwards [gap, IndependentAxis.positive,feasible,grid,strictly] with w g h f k v
    intro ht hS
    obtain ⟨two,one⟩ := g ht
    obtain ⟨cmp,b⟩ := k 1 zero_le_one
    have ok := (b 2).1 two
    have x : 1 ≤ extent (front w) 1 := le_trans (by decide : 1 ≤ (2:ℕ)) (ok.trans cmp)
    exact no ⟨w,hS,h,v,two,one,(f 1 2).1.mpr two,
      fun r ↦ one.not_ge ((f 1 1).1.mp r),ok,(f 1 1).2.mpr ((b 1).2.mp x)⟩
  have h : law.real trap ≤ law.real Sᶜ :=
    ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae sub)
  have q := sizeable.trans_le h
  rw [probReal_compl_eq_one_sub hs] at q
  linarith only [q,hp]

theorem endpoint {w : IndependentAxis.Field} (h : Grid w)
    (n : ℕ) (hp : 0 ≤ line n w) :
    n ≤ extent (front w) (line n w) := ((h _ hp).2 n).2.mpr le_rfl

end V7Hole
#check V7Hole.hole
#print axioms V7Hole.hole
#print axioms V7Hole.endpoint
