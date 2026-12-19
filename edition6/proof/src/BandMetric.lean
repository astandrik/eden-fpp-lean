import RectError

/-! A lower price for a fixed endpoint uses reflection in its transverse coordinate. Walks have no local confinement here. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths
open scoped Topology
noncomputable section
namespace EdenBands
open Real EdenRect EdenMirror Finset
set_option autoImplicit false
set_option maxHeartbeats 4200000
set_option maxRecDepth 16000
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

abbrev fare (p q : Vertex) := restricted Set.univ p q

theorem integ (p q : Vertex) : Integrable (fare p q) law :=
  restricted_integrable _ _ _ (allowed_univ p q)

theorem pay {p q : Vertex} {ds : List Step}
    (h : p + displacement ds = q) (w : Sample) : fare p q w ≤ pathCost (weights w) p ds :=
  restricted_le_cost ⟨h,fun _ _ ↦ Set.mem_univ _⟩ w

theorem commute (p q : Vertex) (w : Sample) : fare p q w = fare q p w :=
  le_antisymm (reversed_le (Set.Subset.refl _) (allowed_univ q p) w)
    (reversed_le (Set.Subset.refl _) (allowed_univ p q) w)

theorem via (p q r : Vertex) (w : Sample) :
    fare p r w ≤ fare p q w + fare q r w :=
  restricted_triangle (allowed_univ _ _) (allowed_univ _ _) _

theorem rotated (r : Frame) (p : Vertex) (w : Sample) :
    fare r.base (r.loc p) w ≤ fare r.center p (r.pull w) := by
  let _ : Nonempty {ds // Allowed Set.univ r.center p ds} :=
    nonempty_subtype.mpr (allowed_univ _ _)
  apply le_ciInf
  intro d
  have endpt := r.finish r.center d.val
  rw [d.property.1,r.origin] at endpt
  have e := r.payment w r.center d.val
  rw [r.origin] at e
  exact (pay endpt.symm w).trans_eq e

def avg (n : ℕ) : ℝ := ∫ w, point n w ∂law

theorem join (p q : Vertex) (n : ℕ) (b a : Bool)
    (h : Frame.loc ⟨p,0,b,a⟩ q = Frame.loc ⟨p,far n,b,!a⟩ q) :
    avg (2*n)/2 ≤ ∫ w, fare p q w ∂law := by
  let r : Frame := ⟨p,0,b,a⟩
  let t : Frame := ⟨p,far n,b,!a⟩
  have y := integ p q
  have i1 : Integrable (fun w ↦ fare p q (r.pull w)) law := (r.preserves.integrable_comp y.aestronglyMeasurable).mpr y
  have i2 : Integrable (fun w ↦ fare p q (t.pull w)) law := (t.preserves.integrable_comp y.aestronglyMeasurable).mpr y
  have target : (2*n) • axis = far n := by rw [axis_scale]; simp [far]
  have hb : r.loc q=t.loc q := h
  have cmp (w : Sample) :
      point (2*n) w ≤ fare p q (r.pull w) + fare p q (t.pull w) := by
    rw [point,target,← restricted_univ]
    have left : fare 0 (r.loc q) w ≤ fare p q (r.pull w) := rotated r q w
    have right : fare (far n) (t.loc q) w ≤ fare p q (t.pull w) := rotated t q w
    rw [← hb,commute] at right
    exact (via 0 (r.loc q) (far n) w).trans (add_le_add left right)
  have d := integral_mono (point_integrable (2*n)) (i1.add i2) cmp
  simp only [Pi.add_apply] at d
  rw [integral_add i1 i2,same_mean r y,same_mean t y] at d
  unfold avg
  linarith only [d]

theorem horizontal {p q : Vertex} {n : ℕ} (h : q.1-p.1=(n:ℤ)) :
    avg (2*n)/2 ≤ ∫ w, fare p q w ∂law :=
  join p q n false false (by simp [Frame.loc,Frame.sign,far,Prod.ext_iff];omega)

theorem vertical {p q : Vertex} {n : ℕ} (h : q.2-p.2=(n:ℤ) ∨ q.2-p.2 = -(n:ℤ)) :
    avg (2*n)/2 ≤ ∫ w, fare p q w ∂law := by
  rcases h with h|h
  · exact join p q n true false (by simp [Frame.loc,Frame.sign,far,Prod.ext_iff];omega)
  exact join p q n true true (by simp [Frame.loc,Frame.sign,far,Prod.ext_iff];omega)

theorem floor (n : ℕ) {m : ℝ} (hm : m ≤ mu) : m * n ≤ avg (2*n)/2 := by
  have e := mu_le_mean (2*n)
  rw [Nat.cast_mul,Nat.cast_ofNat] at e
  unfold avg
  linarith only [e,mul_le_mul_of_nonneg_right hm (Nat.cast_nonneg (α:=ℝ) n)]

end EdenBands
#print axioms EdenBands.join
#print axioms EdenBands.horizontal
#print axioms EdenBands.vertical
#print axioms EdenBands.floor
