import GammaPaths
import GammaRoutes

/-! Static families of routes with arbitrary allowed edge sets and endpoint pairs. -/
open MeasureTheory OAI.PlanarFPP EdenAxis
noncomputable section
namespace EdenGammaPaths

/-- A summary convenient for rewriting a random variable only once. -/
structure Moments (X : Sample → ℝ) : Prop where
  integrable : Integrable X law
  exp_integrable : ∀ {t : ℝ}, t < 1 → Integrable (fun w => Real.exp (t * X w)) law
  log_moment : ∀ {t : ℝ}, t < 1 →
    Real.log (∫ w, Real.exp (t * X w) ∂law) ≤ -Real.log (1 - t) * ∫ w, X w ∂law
  moment_pair : ∀ {s : ℝ}, s < 1 →
    (∫ w, Real.exp (s * X w) ∂law) * (∫ w, Real.exp (-(s / (1-s)) * X w) ∂law) ≤ 1

theorem F_moments {ι : Type} [Countable ι] [Nonempty ι] (p : ι → Finset Edge) (b : ι → ℝ)
    (hb : ∀ i, 0 ≤ b i) : Moments (F p b) :=
  ⟨integrable p b hb, exp_integrable p b hb, log_moment p b hb, moment_pair p b hb⟩

section Family
variable {ι : Type} (S : ι → Set Edge) (x y : ι → Vertex) (toll : ι → ℝ)

def best (w : Sample) : ℝ := ⨅ i, restricted (S i) (x i) (y i) w + toll i

abbrev Trail := {a : ι × List Step //
  Allowed (S a.1) (x a.1) (y a.1) a.2 ∧ (bonds (x a.1) a.2).Nodup}

def support (a : Trail S x y) : Finset Edge := (bonds (x a.val.1) a.val.2).toFinset

def charge (a : Trail S x y) : ℝ := toll a.val.1

variable (ha : ∀ i, ∃ ds, Allowed (S i) (x i) (y i) ds) (hb : ∀ i, 0 ≤ toll i)

include ha in
theorem trails_exist [Nonempty ι] : Nonempty (Trail S x y) := by
  obtain ⟨i⟩ := ‹Nonempty ι›
  obtain ⟨_,hd⟩ := ha i
  obtain ⟨es,he,hn,_⟩ := simplify_route hd
  exact ⟨⟨(i,es), he, hn⟩⟩

include ha hb in
theorem best_le (w : Sample) (i : ι) :
    best S x y toll w ≤ restricted (S i) (x i) (y i) w + toll i := by
  apply ciInf_le _ i
  refine ⟨0,?_⟩
  rintro _ ⟨j,rfl⟩
  exact add_nonneg (restricted_nonneg (ha j) w) (hb j)

include ha hb in
theorem best_eq_F [Nonempty ι] :
    best S x y toll = F (support S x y) (charge S x y toll) := by
  let _ : Nonempty (Trail S x y) := trails_exist S x y ha
  funext w
  have hc (a : Trail S x y) : 0 ≤ charge S x y toll a := hb _
  have hfee (a : Trail S x y) :
      fee (support S x y a) (charge S x y toll a) w =
        pathCost (weights w) (x a.val.1) a.val.2 + toll a.val.1 := by
    rw [pathCost_finset a.property.2]
    rfl
  apply le_antisymm
  · apply le_ciInf
    intro a
    refine (best_le S x y toll ha hb w a.val.1).trans ?_
    exact (add_le_add_left (restricted_le_cost a.property.1 w) _).trans (hfee a).ge
  · apply le_ciInf
    intro i
    let _ : Nonempty {ds // Allowed (S i) (x i) (y i) ds} := nonempty_subtype.mpr (ha i)
    apply sub_le_iff_le_add.mp
    apply le_ciInf
    intro ds
    obtain ⟨es,he,hn,_,hw⟩ := simplify_route ds.property
    let a : Trail S x y := ⟨(i,es), he, hn⟩
    have h := cost_le (support S x y) (charge S x y toll) hc w a
    rw [hfee] at h
    exact sub_le_iff_le_add.mpr
      (h.trans (add_le_add_left (hw (weights w) (fun _ => le_max_left _ _)) _))

variable [Countable ι] [Nonempty ι]
include ha hb

theorem best_moments : Moments (best S x y toll) := by
  let _ : Nonempty (Trail S x y) := trails_exist S x y ha
  rw [best_eq_F S x y toll ha hb]
  exact F_moments _ _ fun _ => hb _

theorem best_integrable : Integrable (best S x y toll) law :=
  (best_moments S x y toll ha hb).integrable

theorem best_exp_integrable {t : ℝ} (ht : t < 1) :
    Integrable (fun w => Real.exp (t * best S x y toll w)) law :=
  (best_moments S x y toll ha hb).exp_integrable ht

theorem best_log_moment {t : ℝ} (ht : t < 1) :
    Real.log (∫ w, Real.exp (t * best S x y toll w) ∂law) ≤
      -Real.log (1 - t) * ∫ w, best S x y toll w ∂law :=
  (best_moments S x y toll ha hb).log_moment ht

theorem best_pair {s : ℝ} (hs : s < 1) :
    (∫ w, Real.exp (s * best S x y toll w) ∂law) *
      (∫ w, Real.exp (-(s / (1-s)) * best S x y toll w) ∂law) ≤ 1 :=
  (best_moments S x y toll ha hb).moment_pair hs

end Family

section Single
variable (S : Set Edge) (x y : Vertex) (ha : ∃ ds, Allowed S x y ds)
include ha

theorem restricted_moments : Moments (restricted S x y) := by
  have h := best_moments (fun _ : Unit => S) (fun _ => x) (fun _ => y)
    (fun _ => 0) (fun _ => ha) (fun _ => le_rfl)
  have he : best (fun _ : Unit => S) (fun _ => x) (fun _ => y) (fun _ => 0) =
      restricted S x y := by
    funext w
    simp [best]
  rwa [he] at h

theorem restricted_integrable : Integrable (restricted S x y) law :=
  (restricted_moments S x y ha).integrable

theorem restricted_exp_integrable {t : ℝ} (ht : t < 1) :
    Integrable (fun w => Real.exp (t * restricted S x y w)) law :=
  (restricted_moments S x y ha).exp_integrable ht

theorem restricted_log_moment {t : ℝ} (ht : t < 1) :
    Real.log (∫ w, Real.exp (t * restricted S x y w) ∂law) ≤
      -Real.log (1 - t) * ∫ w, restricted S x y w ∂law :=
  (restricted_moments S x y ha).log_moment ht

theorem restricted_pair {s : ℝ} (hs : s < 1) :
    (∫ w, Real.exp (s * restricted S x y w) ∂law) *
      (∫ w, Real.exp (-(s / (1-s)) * restricted S x y w) ∂law) ≤ 1 :=
  (restricted_moments S x y ha).moment_pair hs

end Single

theorem Moments.congr {X Y : Sample → ℝ} (h : Moments X) (hxy : X =ᵐ[law] Y) :
    Moments Y := by
  have he (t : ℝ) : (fun w => Real.exp (t * X w)) =ᵐ[law] fun w => Real.exp (t * Y w) := by
    filter_upwards [hxy] with w hw
    rw [hw]
  refine ⟨h.integrable.congr hxy, fun {t} ht => (h.exp_integrable ht).congr (he t), ?_, ?_⟩
  · intro t ht
    rw [← integral_congr_ae hxy, ← integral_congr_ae (he t)]
    exact h.log_moment ht
  · intro s hs
    rw [← integral_congr_ae (he s), ← integral_congr_ae (he (-(s / (1-s))))]
    exact h.moment_pair hs

theorem passageTime_moments (x y : Vertex) :
    Moments (fun w => passageTime (weights w) x y) := by
  have h := restricted_moments Set.univ x y (allowed_univ x y)
  rwa [show restricted Set.univ x y = (fun w => passageTime (weights w) x y)
    from funext (restricted_univ x y)] at h

theorem original_moments (x y : Vertex) :
    Moments (fun w => passageTime w x y) := by
  apply (passageTime_moments x y).congr
  filter_upwards [ae_weights] with w hw
  rw [hw]

theorem point_moments (n : ℕ) : Moments (point n) :=
  passageTime_moments 0 (n • axis)

theorem line_moments (n : ℕ) : Moments (line n) := by
  have h := best_moments (fun _ : ℤ => Set.univ) (fun _ => 0) (fun j => (n,j))
    (fun _ => 0) (fun j => allowed_univ 0 (n,j)) (fun _ => le_rfl)
  have he : best (fun _ : ℤ => Set.univ) (fun _ => 0) (fun j => (n,j)) (fun _ => 0) =
      line n := by
    funext w
    simp only [best, restricted_univ, add_zero, line]
  rwa [he] at h

end EdenGammaPaths
