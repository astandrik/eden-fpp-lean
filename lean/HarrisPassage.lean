import HarrisLimits

/-!
Each route is represented by its finite set of edges. For nonnegative
undirected weights it suffices to take simple paths. The two families may
overlap. They are evaluated on the *same* edge variables.
-/
open MeasureTheory ProbabilityTheory Filter Set
open scoped ENNReal Topology

namespace EdenHarris
set_option autoImplicit false
set_option maxHeartbeats 1500000

noncomputable section
open scoped Classical
variable {Ω E : Type} {X : E → Ω → ℝ} {F G : Set (Finset E)}

/-- Infimum of the costs of a nonempty family (nonemptiness is checked at use). -/
def passage (X : E → Ω → ℝ) (F : Set (Finset E)) (w : Ω) : ℝ :=
  ⨅ p : F, ∑ e ∈ p.val, X e w

theorem cost_bdd (pos : ∀ i w, 0 ≤ X i w) (F : Set (Finset E)) (w : Ω) :
    BddBelow (Set.range fun p : F ↦ ∑ e ∈ p.val, X e w) := by
  refine ⟨0,?_⟩
  rintro _ ⟨p,rfl⟩
  exact Finset.sum_nonneg fun i _ ↦ pos i w

theorem passage_le (pos : ∀ i w, 0 ≤ X i w) (sub : G ⊆ F) (ne : G.Nonempty) (w : Ω) :
    passage X F w ≤ passage X G w := by
  let : Nonempty G := ne.to_subtype
  exact le_ciInf fun p : G ↦ ciInf_le (cost_bdd pos F w) ⟨p.val,sub p.property⟩

/-- Zero extension outside the finite coordinates. Only paths contained in the
finite set are tested, so the extension has no effect on a tested sum. -/
def atEdge (s : Finset E) (x : s → ℝ) (i : E) : ℝ :=
  if h : i ∈ s then x ⟨i,h⟩ else 0

def testLate (F : Set (Finset E)) (a : ℝ) (s : Finset E) : Set (s → ℝ) :=
  {x | ∀ p : F, p.val ⊆ s → a ≤ ∑ e ∈ p.val, atEdge s x e}

def box (X : E → Ω → ℝ) (F : Set (Finset E)) (a : ℝ) (s : Finset E) : Set Ω :=
  (fun w (i : s) ↦ X i.val w) ⁻¹' testLate F a s

theorem test_upper (F : Set (Finset E)) (a : ℝ) (s : Finset E) :
    IsUpperSet (testLate F a s) := by
  intro x y le h p sub
  refine (h p sub).trans (Finset.sum_le_sum ?_)
  intro i hi
  simp only [atEdge,dif_pos (sub hi)]
  exact le _

theorem mem_box (X : E → Ω → ℝ) (F : Set (Finset E)) (a : ℝ) (s : Finset E) (w : Ω) :
    w ∈ box X F a s ↔ ∀ p : F, p.val ⊆ s → a ≤ ∑ e ∈ p.val, X e w := by
  have eq (p : F) (sub : p.val ⊆ s) :
      ∑ e ∈ p.val, atEdge s (fun i ↦ X i.val w) e = ∑ e ∈ p.val, X e w := by
    refine Finset.sum_congr rfl ?_
    intro i hi
    simp only [atEdge,dif_pos (sub hi)]
  change (∀ p : F, p.val ⊆ s → a ≤ ∑ e ∈ p.val, atEdge s (fun i ↦ X i.val w) e) ↔ _
  exact ⟨fun h p sub ↦ (eq p sub) ▸ h p sub,fun h p sub ↦ (eq p sub).symm ▸ h p sub⟩

theorem box_anti (X : E → Ω → ℝ) (F : Set (Finset E)) (a : ℝ) :
    Antitone (box X F a) := by
  intro s t st w hw
  exact (mem_box X F a s w).mpr fun p sub ↦
    (mem_box X F a t w).mp hw p (Finset.Subset.trans sub st)

theorem late_eq (pos : ∀ i w, 0 ≤ X i w) (ne : F.Nonempty) (a : ℝ) :
    {w | a ≤ passage X F w} = ⋂ s : Finset E, box X F a s := by
  let : Nonempty F := ne.to_subtype
  ext w
  rw [Set.mem_ofPred,mem_iInter]
  exact ⟨fun h s ↦ (mem_box X F a s w).mpr fun p _ ↦
    h.trans (ciInf_le (cost_bdd pos F w) p),
    fun h ↦ le_ciInf fun p : F ↦ (mem_box X F a p.val w).mp (h p.val) p (Finset.Subset.refl _)⟩

variable [Countable E] [MeasurableSpace Ω]

theorem test_meas (F : Set (Finset E)) (a : ℝ) (s : Finset E) :
    MeasurableSet (testLate F a s) := by
  unfold testLate
  rw [Set.ofPred_forall]
  refine MeasurableSet.iInter fun p ↦ ?_
  by_cases h : p.val ⊆ s
  · simp only [h,true_implies]
    apply measurableSet_le measurable_const
    refine Finset.measurable_fun_sum _ fun i hi ↦ ?_
    simp only [atEdge,dif_pos (h hi)]
    exact measurable_pi_apply _
  simp [h]

theorem box_meas (mx : ∀ i, Measurable (X i)) (F : Set (Finset E)) (a : ℝ) (s : Finset E) :
    MeasurableSet (box X F a s) :=
  (test_meas F a s).preimage (measurable_pi_lambda _ fun i : s ↦ mx i.val)

theorem passage_meas (mx : ∀ i, Measurable (X i)) (F : Set (Finset E)) :
    Measurable (passage X F) :=
  Measurable.iInf (fun p : F ↦ Finset.measurable_fun_sum p.val (fun i _ ↦ mx i))

/-- The two late events are positively associated on the original probability space. -/
theorem late_harris {P : Measure Ω} [IsProbabilityMeasure P]
    (mx : ∀ i, Measurable (X i)) (ind : iIndepFun X P) (pos : ∀ i w, 0 ≤ X i w)
    (nf : F.Nonempty) (ng : G.Nonempty) (a b : ℝ) :
    P.real {w | a ≤ passage X F w} * P.real {w | b ≤ passage X G w} ≤
      P.real ({w | a ≤ passage X F w} ∩ {w | b ≤ passage X G w}) := by
  rw [late_eq pos nf a,late_eq pos ng b]
  exact antitone_events (box_meas mx F a) (box_meas mx G b) (box_anti X F a) (box_anti X G b)
    (fun s ↦ finite_events mx ind s _ _ (test_meas F a s) (test_meas G b s)
      (test_upper F a s) (test_upper G b s))

end
end EdenHarris
