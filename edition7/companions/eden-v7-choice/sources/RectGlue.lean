import RectFrame

/-! A fixed exit of any translated square costs at least half the rectangle
mean. Only equality of expectations is used for the two reflected pieces. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths
open scoped Topology
noncomputable section
namespace EdenRect
set_option autoImplicit false
set_option maxHeartbeats 2400000
set_option maxRecDepth 8192
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

open EdenMirror

theorem glue {L : ℕ} {p : Vertex}
    (ha : ∃ ds, Allowed (square L 0) 0 p ds)
    (hb : ∃ ds, Allowed (square L (far L)) (far L) p ds)
    (w : Sample) :
    trip L w ≤ restricted (square L 0) 0 p w +
      restricted (square L (far L)) (far L) p w := by
  have sub : square L 0 ⊆ rect L := Set.subset_union_left
  have sub' : square L (far L) ⊆ rect L := Set.subset_union_right
  have hx : ∃ ds, Allowed (rect L) 0 p ds :=
    ha.imp fun _ e => enlarge sub e
  have hy : ∃ ds, Allowed (rect L) p (far L) ds := by
    obtain ⟨ds,h⟩ := hb
    exact ⟨_,enlarge sub' (reverse_allowed h)⟩
  exact (restricted_triangle hx hy w).trans
    (add_le_add (enlarged_le sub ha w) (reversed_le sub' hb w))

theorem meet {L : ℕ} (hL : 0 < L) (x : Vertex) (v : Exit L) :
    ∃ b a : Bool, Frame.loc ⟨x,0,b,a⟩ (Loc x v) =
      Frame.loc ⟨x,far L,b,!a⟩ (Loc x v) := by
  rcases exit_of_mem hL v with h|h|h|h
  · exact ⟨false,false,by simp [Loc,Frame.loc,Frame.sign,far,Prod.ext_iff]; omega⟩
  · exact ⟨false,true,by simp [Loc,Frame.loc,Frame.sign,far,Prod.ext_iff]; omega⟩
  · exact ⟨true,false,by simp [Loc,Frame.loc,Frame.sign,far,Prod.ext_iff]; omega⟩
  · exact ⟨true,true,by simp [Loc,Frame.loc,Frame.sign,far,Prod.ext_iff]; omega⟩

theorem same_mean (r : Frame) {Y : Sample → ℝ} (hy : Integrable Y law) :
    (∫ w, Y (r.pull w) ∂law) = ∫ w, Y w ∂law := by
  have hm := r.preserves
  have h : AEStronglyMeasurable Y (Measure.map r.pull law) := by
    rw [hm.map_eq]
    exact hy.aestronglyMeasurable
  rw [← integral_map hm.measurable.aemeasurable h,hm.map_eq]

theorem local_mean {L : ℕ} (hl : 0 < L) (x : Vertex) (v : Exit L)
    (h : ∃ ds, Allowed (square L x) x (Loc x v) ds) :
    (L:ℝ)*EdenRect.U L ≤ ∫ w, restricted (square L x) x (Loc x v) w ∂law := by
  obtain ⟨b,a,hb⟩ := meet hl x v
  let r : Frame := ⟨x,0,b,a⟩
  let t : Frame := ⟨x,far L,b,!a⟩
  let Y := restricted (square L x) x (Loc x v)
  have hy : Integrable Y law := restricted_integrable _ _ _ h
  have i1 : Integrable (fun w => Y (r.pull w)) law :=
    (r.preserves.integrable_comp hy.aestronglyMeasurable).mpr hy
  have i2 : Integrable (fun w => Y (t.pull w)) law :=
    (t.preserves.integrable_comp hy.aestronglyMeasurable).mpr hy
  have hh : r.loc (Loc x v) = t.loc (Loc x v) := hb
  have cmp (w : Sample) : trip L w ≤ Y (r.pull w) + Y (t.pull w) := by
    obtain ⟨ds,hd⟩ := h
    have h := Exists.intro (p := fun es => Allowed (square L x) x (Loc x v) es) ds hd
    have ha := r.permitted hd
    have hz := t.permitted hd
    rw [← hh] at hz
    have ht := t.cost_le h w
    rw [← hh] at ht
    exact (glue ⟨_,ha⟩ ⟨_,hz⟩ w).trans (add_le_add (r.cost_le h w) ht)
  have m := integral_mono (trip_integrable L) (i1.add i2) cmp
  simp only [Pi.add_apply] at m
  rw [integral_add i1 i2,same_mean r hy,same_mean t hy] at m
  change (L:ℝ) * ((∫ w, trip L w ∂law)/(2*L)) ≤ ∫ w, Y w ∂law
  have pos : (0 : ℝ) < L := by exact_mod_cast hl
  rw [← mul_div_assoc,div_le_iff₀ (by positivity)]
  nlinarith [mul_le_mul_of_nonneg_left m pos.le]

end EdenRect
#print axioms EdenRect.local_mean
