import UpperMove

/-! Local mean inequality on arbitrary (possibly history-dependent) sets of
representatives. Arrows to previously reached vertices need no additional clocks. -/
open Set MeasureTheory Real Filter OAI.PlanarFPP EdenAxis
open AhlbergHoffman.Strict.Improvement.EntropyTensorization
noncomputable section
namespace EdenUpper
local instance : IsProbabilityMeasure EdenAxis.law :=
  exponentialProductLaw_environment.probability

variable {B : Set Vertex} {E : Type} [Fintype E] {a : E → Move} {C : E → Set Vertex}

def capped (q : Vertex) (B : Set Vertex) (n : ℕ) (w : Sample) := min (n:ℝ) (time q B w)
def value (q : Vertex) (B : Set Vertex) := ∫ w, time q B w ∂law

lemma time_integrable (q : Vertex) (hb : B.Nonempty) : Integrable (time q B) law := by
  obtain ⟨v,hv⟩ := hb
  obtain ⟨ds,hd⟩ := exists_path v q
  refine (path_integrable v ds).mono' (time_meas q B).aestronglyMeasurable ?_
  filter_upwards with w
  rw [Real.norm_eq_abs,abs_of_nonneg (time_nonneg q ⟨v,hv⟩ w)]
  exact time_path q hv w ds hd

lemma value_antitone (q : Vertex) {D : Set Vertex} (hd : D.Nonempty) (h : D ⊆ B) :
    value q B ≤ value q D :=
  integral_mono (time_integrable q (hd.mono h)) (time_integrable q hd) (time_antitone q hd h)

lemma cap_bm (q : Vertex) (hb : B.Nonempty) (n : ℕ) : BM (capped q B n) :=
  BM.of_bounds (measurable_const.min (time_meas q B)) (a := 0) (b := n) fun w ↦
    ⟨le_min (Nat.cast_nonneg _) (time_nonneg q hb w),min_le_left _ _⟩

lemma cap_limit (q : Vertex) (hb : B.Nonempty) :
    Tendsto (fun n ↦ ∫ w, capped q B n w ∂law) atTop (nhds (value q B)) := by
  refine tendsto_integral_of_dominated_convergence (time q B)
    (fun n ↦ (cap_bm q hb n).1.aestronglyMeasurable) (time_integrable q hb) ?_ ?_
  · intro n
    filter_upwards with w
    have hn : 0 ≤ capped q B n w := le_min (Nat.cast_nonneg _) (time_nonneg q hb w)
    rw [Real.norm_eq_abs,abs_of_nonneg hn]
    exact min_le_right _ _
  · filter_upwards with w
    apply tendsto_nhds_of_eventually_eq
    filter_upwards [(tendsto_natCast_atTop_atTop (R := ℝ)).eventually
      (eventually_ge_atTop (time q B w))] with n hn
    exact min_eq_right hn

theorem selected [Nonempty E] (q : Vertex) (src : ∀ i, (a i).src ∈ B)
    (hinj : Function.Injective (fun i ↦ (a i).edge))
    (fresh : ∀ i, (C i).Nonempty) (keep : ∀ i, C i ⊆ insert (a i).dst B) :
    (Fintype.card E:ℝ) * value q B ≤ 1 + ∑ i, value q (C i) := by
  have hb : B.Nonempty := ⟨_,src (Classical.arbitrary E)⟩
  have inequalities (n : ℕ) :
      (Fintype.card E:ℝ) * (∫ w, capped q B n w ∂law) ≤
      1 + ∑ i, ∫ w, capped q (C i) n w ∂law := by
    refine local_mean hinj (capped q B n) (fun i ↦ capped q (C i) n) (cap_bm q hb n)
      (fun i ↦ cap_bm q (fresh i) n) (fun w ↦ le_min (Nat.cast_nonneg _) (time_nonneg q hb w)) ?_
    intro i t ht w z h
    unfold capped
    rw [min_def (n:ℝ) (time q (C i) w)]
    split
    · exact (min_le_left _ _).trans (le_add_of_nonneg_left ht.le)
    · exact (min_le_right _ _).trans (time_step src ht h q (fresh i) (keep i))
  refine le_of_tendsto_of_tendsto
    (tendsto_const_nhds.mul (cap_limit q hb))
    (tendsto_const_nhds.add (tendsto_finsetSum _ (fun i _ ↦ cap_limit q (fresh i)))) ?_
  exact Eventually.of_forall inequalities

/-- All distinct directed arrows count, including arrows ending in B. -/
theorem bellman (q : Vertex) (src : ∀ i, (a i).src ∈ B) (inj : Function.Injective a)
    (fresh : ∀ i, (C i).Nonempty) (keep : ∀ i, C i ⊆ insert (a i).dst B) :
    (Fintype.card E:ℝ) * value q B ≤ 1 + ∑ i, value q (C i) := by
  classical
  let out (i : E) := (a i).dst ∉ B
  let f (i : E) := value q B - value q (C i)
  have oldpart : ∑ i : {i // ¬ out i}, f i.val ≤ 0 := by
    refine Finset.sum_nonpos fun i _ ↦ sub_nonpos.mpr (value_antitone q (fresh i) ?_)
    have hd : (a i.val).dst ∈ B := not_not.mp i.property
    exact (keep i).trans (by rw [Set.insert_eq_of_mem hd])
  have newpart : ∑ i : {i // out i}, f i.val ≤ 1 := by
    by_cases h : Nonempty {i // out i}
    · have huniq : Function.Injective (fun i : {i // out i} ↦ (a i.val).edge) := by
        intro i j he
        rcases Move.same_edge he with h|h
        · exact Subtype.ext (inj h)
        · exact (i.property (h.2.symm ▸ src j : (a i.val).dst ∈ B)).elim
      have step := selected (a := fun i : {i // out i} ↦ a i.val)
        (C := fun i ↦ C i.val) q (fun i ↦ src i) huniq (fun i ↦ fresh i) (fun i ↦ keep i)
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

end EdenUpper
end
