import UpperHold

/-! Localize any bounded observation on the full lattice to a finite family of
active clocks. No restriction is placed on its dependence on the remaining field. -/
open Set MeasureTheory Real Filter OAI.PlanarFPP EdenRace ProbabilityTheory EdenAxis
open AhlbergHoffman.Strict.Improvement.EntropyTensorization
noncomputable section
namespace EdenUpper
local instance : IsProbabilityMeasure EdenAxis.law :=
  exponentialProductLaw_environment.probability

variable {E : Type} [Fintype E] {u : E → Edge}

abbrev Remainder (u : E → Edge) := {e // e ∉ Set.range u} → ℝ

def outside (u : E → Edge) (w : Sample) : Remainder u := fun e ↦ w e.val

def paste (u : E → Edge) (y : Remainder u) (x : E → ℝ) (e : Edge) : ℝ := by
  classical
  exact if h : e ∈ Set.range u then x (Classical.choose h) else y ⟨e,h⟩

lemma paste_on (hu : Function.Injective u) (y : Remainder u) (x : E → ℝ) (i : E) :
    paste u y x (u i) = x i := by
  have h : u i ∈ Set.range u := ⟨i,rfl⟩
  rw [paste,dif_pos h,hu (Classical.choose_spec h)]

lemma paste_off (y : Remainder u) (x : E → ℝ) (e : Edge) (he : e ∉ Set.range u) :
    paste u y x e = y ⟨e,he⟩ := by rw [paste,dif_neg he]

lemma paste_restore (hu : Function.Injective u) (w : Sample) :
    paste u (outside u w) (read u w) = w := by
  ext e
  by_cases he : e ∈ Set.range u
  · obtain ⟨i,rfl⟩ := he
    rw [paste_on hu]
    rfl
  · rw [paste_off _ _ _ he]
    rfl

omit [Fintype E] in
lemma outside_meas (u : E → Edge) : Measurable (outside u) :=
  measurable_pi_lambda _ fun e ↦ measurable_pi_apply e.val

lemma paste_meas (u : E → Edge) :
    Measurable (fun z : Remainder u × (E → ℝ) ↦ paste u z.1 z.2) := by
  apply measurable_pi_lambda
  intro e
  by_cases he : e ∈ Set.range u
  · simp only [paste,dif_pos he]
    exact (measurable_pi_apply _).comp measurable_snd
  · simp only [paste,dif_neg he]
    exact (measurable_pi_apply _).comp measurable_fst

lemma split_indep (u : E → Edge) : IndepFun (outside u) (read u) law := by
  classical
  apply IndepFun.symm
  refine IndepFun.indepFun_process (X := read u)
    (Y := fun e : {e // e ∉ Set.range u} ↦ fun w : Sample ↦ w e.val)
    (read_meas _) (fun e ↦ measurable_pi_apply _) ?_
  intro J
  let L := Finset.univ.image u
  let R := J.image Subtype.val
  have sep : Disjoint L R := by
    refine Finset.disjoint_left.mpr ?_
    intro z hz h
    obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp hz
    obtain ⟨e,_,he⟩ := Finset.mem_image.mp h
    exact e.property ⟨i,he.symm⟩
  let a (i : E) : L := ⟨u i,Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩⟩
  let b (i : J) : R := ⟨i.val.val,Finset.mem_image.mpr ⟨i.val,i.property,rfl⟩⟩
  have h := exponentialProductLaw_environment.independent.indepFun_finset L R sep
    exponentialProductLaw_environment.measurable
  have ml : Measurable (fun w : L → ℝ ↦ fun i ↦ w (a i)) :=
    measurable_pi_lambda _ fun i ↦ measurable_pi_apply (a i)
  have mr : Measurable (fun w : R → ℝ ↦ fun i ↦ w (b i)) :=
    measurable_pi_lambda _ fun i ↦ measurable_pi_apply (b i)
  exact h.comp ml mr

def rest (u : E → Edge) := law.map (outside u)

instance (u : E → Edge) : IsProbabilityMeasure (rest u) :=
  Measure.isProbabilityMeasure_map (outside_meas u).aemeasurable

def condition (u : E → Edge) (g : Sample → ℝ) (y : Remainder u) :=
  ∫ x, g (paste u y x) ∂EdenTensor.law E

lemma condition_bm (u : E → Edge) {g : Sample → ℝ} (hg : BM g) :
    BM (condition u g) :=
  (hg.comp (paste_meas u)).integral_right _

lemma condition_law (hu : Function.Injective u) {g : Sample → ℝ} (hg : BM g) :
    (∫ y, condition u g y ∂rest u) = ∫ w, g w ∂law := by
  let h (z : Remainder u × (E → ℝ)) := g (paste u z.1 z.2)
  have hb : BM h := hg.comp (paste_meas u)
  have hp : law.map (fun w ↦ (outside u w,read u w)) = (rest u).prod (EdenTensor.law E) := by
    rw [(split_indep u).map_prod_eq_prod_map_map (outside_meas u).aemeasurable
      (read_meas u).aemeasurable,read_law hu]
    rfl
  calc
    _ = ∫ z, h z ∂(rest u).prod (EdenTensor.law E) :=
      (integral_prod h (hb.integrable _)).symm
    _ = _ := by
      rw [← hp,integral_map ((outside_meas u).prodMk (read_meas u)).aemeasurable
        hb.1.aestronglyMeasurable]
      simp only [h,paste_restore hu]

end EdenUpper
end
