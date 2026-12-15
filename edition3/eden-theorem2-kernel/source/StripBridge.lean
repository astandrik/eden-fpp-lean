import StripStatic
import StripAssumptions

/-! Local mean inequality on the actual field, with arbitrary allowed
edges. Only distinct edges exiting B are used in the exponential race. -/
noncomputable section
namespace EdenStrip.Static
open Set MeasureTheory OAI.PlanarFPP EdenAxis EdenUpper EdenGammaPaths
open AhlbergHoffman.Strict.Improvement.EntropyTensorization
local instance : IsProbabilityMeasure EdenAxis.law := exponentialProductLaw_environment.probability
set_option maxHeartbeats 2600000
set_option maxRecDepth 8192

variable {E : Type} [Fintype E] {B : Set Vertex} {a : E → Move} {C : E → Set Vertex}

def av (S : Set Edge) (q : Vertex) (N : ℕ) (B : Set Vertex) :=
  ∫ w, cost S q N B w ∂EdenAxis.law

theorem av_antitone (S : Set Edge) (q : Vertex) (N : ℕ)
    {D : Set Vertex} (sub : D ⊆ B) : av S q N B ≤ av S q N D :=
  integral_mono ((cost_bm S q N B).integrable _)
    ((cost_bm S q N D).integrable _) (mono sub)

theorem av_target (S : Set Edge) (q : Vertex) (N : ℕ) (hq : q ∈ B) :
    av S q N B = 0 := by
  have eq : cost S q N B = fun _ ↦ 0 := funext fun _ ↦ at_target _ hq
  rw [av,eq]
  simp

theorem allowed_selected [Nonempty E] (S : Set Edge) (q : Vertex) (N : ℕ)
    (src : ∀ i, (a i).src ∈ B) (hinj : Function.Injective (fun i ↦ (a i).edge))
    (legal : ∀ i, (a i).edge ∈ S) (keep : ∀ i, C i ⊆ insert (a i).dst B) :
    (Fintype.card E:ℝ) * av S q N B ≤ 1 + ∑ i, av S q N (C i) :=
  local_mean hinj (cost S q N B) (fun i ↦ cost S q N (C i)) (cost_bm ..)
    (fun _ ↦ cost_bm ..) (fun _ ↦ nonneg _) fun i _ ht _ _ change ↦
      change_step src ht change (legal i) (keep i)

theorem bellman (S : Set Edge) (q : Vertex) (N : ℕ) (src : ∀ i, (a i).src ∈ B) (inj : Function.Injective a)
    (legal : ∀ i, (a i).edge ∈ S) (keep : ∀ i, C i ⊆ insert (a i).dst B) :
    (Fintype.card E:ℝ) * av S q N B ≤ 1 + ∑ i, av S q N (C i) := by
  classical
  let out (i : E) := (a i).dst ∉ B
  let f (i : E) := av S q N B - av S q N (C i)
  have oldpart : ∑ i : {i // ¬ out i}, f i.val ≤ 0 := by
    refine Finset.sum_nonpos fun i _ ↦ sub_nonpos.mpr (av_antitone S q N ?_)
    have hd : (a i.val).dst ∈ B := not_not.mp i.property
    exact (keep i).trans (by rw [Set.insert_eq_of_mem hd])
  have newpart : ∑ i : {i // out i}, f i.val ≤ 1 := by
    by_cases h : Nonempty {i // out i}
    · have huniq : Function.Injective (fun i : {i // out i} ↦ (a i.val).edge) := by
        intro i j he
        rcases Move.same_edge he with h|h
        · exact Subtype.ext (inj h)
        · exact (i.property (h.2.symm ▸ src j : (a i.val).dst ∈ B)).elim
      have step := allowed_selected (a := fun i : {i // out i} ↦ a i.val)
        (C := fun i ↦ C i.val) S q N (fun i ↦ src i) huniq (fun i ↦ legal i) (fun i ↦ keep i)
      unfold f
      rw [Finset.sum_sub_distrib,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,sub_le_iff_le_add]
      exact step
    · have : IsEmpty {i // out i} := not_nonempty_iff.mp h
      simp
  have total : ∑ i, f i ≤ 1 := by
    rw [← Fintype.sum_subtype_add_sum_subtype out f]
    exact (add_le_add newpart oldpart).trans (by simp)
  unfold f at total
  rwa [Finset.sum_sub_distrib,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,
    sub_le_iff_le_add] at total


theorem allowed_strip {m : ℕ} (a : Move) (left : inside m a.src) (right : inside m a.dst) :
    a.edge ∈ EdenMirror.S m := by
  obtain ⟨⟨x,y⟩,s⟩ := a
  cases s <;>
    simp [EdenMirror.S,inside,Move.dst,Move.edge,Step.delta,Step.edge] at * <;> omega

theorem strip_obeys (m : ℕ) (q : Vertex) (N : ℕ) :
    Obeys m (av (EdenMirror.S m) q N) := by
  intro r B a C src inj _ keep left right
  have h := bellman (EdenMirror.S m) q N src inj
    (fun i ↦ allowed_strip _ (left i) (right i)) keep
  rwa [Fintype.card_fin] at h

end EdenStrip.Static
end

#print axioms EdenStrip.Static.allowed_selected
#print axioms EdenStrip.Static.bellman
#print axioms EdenStrip.Static.strip_obeys
