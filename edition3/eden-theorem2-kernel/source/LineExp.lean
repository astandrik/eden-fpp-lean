import PosStep
import UpperComparison

/-! A capped cost to an entire column, with no restriction on the other ends of walks.
The representative is total and agrees almost surely with the original field. -/
open Set MeasureTheory Real Filter OAI.PlanarFPP EdenRace ProbabilityTheory EdenAxis EdenUpper
open AhlbergHoffman.Strict.Improvement.EntropyTensorization
noncomputable section
namespace EdenT2
local instance : IsProbabilityMeasure EdenAxis.law :=
  exponentialProductLaw_environment.probability
set_option autoImplicit false
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

def hit (n : ℕ) (B : Set Vertex) (w : Sample) := ⨅ y : ℤ, time (n,y) B w

lemma hit_nonneg (n : ℕ) {B : Set Vertex} (hb : B.Nonempty) (w : Sample) :
    0 ≤ hit n B w :=
  le_ciInf fun _ ↦ time_nonneg _ hb w

lemma hit_le (n : ℕ) {B : Set Vertex} (hb : B.Nonempty) (w : Sample) (y : ℤ) :
    hit n B w ≤ time (n,y) B w := by
  refine ciInf_le (f := fun y : ℤ ↦ time (n,y) B w) ⟨0, ?_⟩ y
  rintro _ ⟨z,rfl⟩
  exact time_nonneg _ hb _

lemma hit_goal (n : ℕ) {B : Set Vertex} {v : Vertex} (hv : v ∈ B) (hx : v.1 = n)
    (w : Sample) : hit n B w = 0 := by
  have hb : B.Nonempty := ⟨v,hv⟩
  refine le_antisymm ((hit_le n hb w v.2).trans ((time_le _ hv _).trans ?_)) (hit_nonneg _ hb _)
  rw [← hx,Prod.mk.eta,passageTime_self (weights w) (fun _ ↦ le_max_left _ _)]

lemma hit_origin (n : ℕ) (w : Sample) : hit n {0} w = line n w := by
  simp only [hit, time_singleton, line]

lemma hit_mono (n : ℕ) {B C : Set Vertex} (hc : C.Nonempty) (sub : C ⊆ B)
    (w : Sample) : hit n B w ≤ hit n C w :=
  le_ciInf fun y ↦ (hit_le n (hc.mono sub) w y).trans (time_antitone _ hc sub _)

lemma hit_step {E : Type} {a : E → Move} {i : E} {t : ℝ} {w z : Sample}
    (n : ℕ) {B C : Set Vertex} (src : ∀ i, (a i).src ∈ B)
    (ht : 0 < t) (change : Change (fun j ↦ (a j).edge) i t w z)
    (hc : C.Nonempty) (keep : C ⊆ insert (a i).dst B) :
    hit n B z ≤ t + hit n C w := by
  rw [add_comm, ← sub_le_iff_le_add]
  refine le_ciInf fun y ↦ ?_
  rw [sub_le_iff_le_add, add_comm]
  exact (hit_le n ⟨_,src i⟩ z y).trans (time_step src ht change (n,y) hc keep)

def truncated (n : ℕ) (N : ℝ) (B : Set Vertex) (w : Sample) := min N (hit n B w)

lemma trunc_bm (n : ℕ) {N : ℝ} (hN : 0 ≤ N) {B : Set Vertex} (hb : B.Nonempty) :
    BM (truncated n N B) := by
  have meas : Measurable (hit n B) := Measurable.iInf fun y : ℤ ↦ time_meas (n,y) B
  exact BM.of_bounds (measurable_const.min meas) (a := 0) (b := N)
    (fun w ↦ ⟨le_min hN (hit_nonneg n hb w),min_le_left _ _⟩)

def mg (n : ℕ) (N η : ℝ) (B : Set Vertex) :=
  ∫ w, exp (η * truncated n N B w) ∂law
def av (n : ℕ) (N : ℝ) (B : Set Vertex) :=
  ∫ w, truncated n N B w ∂law

variable {N η : ℝ} {B C : Set Vertex}

lemma mg_down (n : ℕ) (hN : 0 ≤ N) (hη : 0 ≤ η) (hc : C.Nonempty) (sub : C ⊆ B) :
    mg n N η B ≤ mg n N η C :=
  integral_mono ((EdenTensor.expBM (trunc_bm n hN (hc.mono sub)) η).integrable _)
    ((EdenTensor.expBM (trunc_bm n hN hc) η).integrable _)
    (fun w ↦ exp_le_exp.mpr (mul_le_mul_of_nonneg_left
      (min_le_min le_rfl (hit_mono n hc sub w)) hη))

lemma av_down (n : ℕ) (hN : 0 ≤ N) (hc : C.Nonempty) (sub : C ⊆ B) :
    av n N B ≤ av n N C :=
  integral_mono ((trunc_bm n hN (hc.mono sub)).integrable _) ((trunc_bm n hN hc).integrable _)
    (fun w ↦ min_le_min le_rfl (hit_mono n hc sub w))

lemma mg_terminal (n : ℕ) (hN : 0 ≤ N) {v : Vertex} (hv : v ∈ B) (hx : v.1 = n) :
    mg n N η B = 1 := by
  simp only [mg,truncated,hit_goal n hv hx,min_eq_right hN,mul_zero,exp_zero,
    integral_const,probReal_univ,one_smul]

lemma av_terminal (n : ℕ) (hN : 0 ≤ N) {v : Vertex} (hv : v ∈ B) (hx : v.1 = n) :
    av n N B = 0 := by
  simp only [av,truncated,hit_goal n hv hx,min_eq_right hN,integral_zero]

/-- The unified recursion is additive at zero tilt, multiplicative at positive tilt. -/
def inequality (G : Set Vertex → ℝ) (η c : ℝ) : Prop :=
  ∀ (m : ℕ) (B : Set Vertex) (a : Fin m → Move) (C : Fin m → Set Vertex),
    (∀ i, (a i).src ∈ B) → Function.Injective a → (∀ i, (C i).Nonempty) →
    (∀ i, C i ⊆ insert (a i).dst B) → ((m:ℝ)-η) * G B ≤ c + ∑ i, G (C i)

def shrinking (G : Set Vertex → ℝ) : Prop :=
  ∀ {B C : Set Vertex}, C.Nonempty → C ⊆ B → G B ≤ G C

lemma all_arrows {G : Set Vertex → ℝ} {c : ℝ}
    (hc : 0 ≤ c) (hη : 0 ≤ η) (gn : ∀ B, 0 ≤ G B) (down : shrinking G)
    (selected : ∀ {E : Type} [Fintype E] [Nonempty E]
      (B : Set Vertex) (a : E → Move) (C : E → Set Vertex),
      (∀ i, (a i).src ∈ B) → Function.Injective (fun i ↦ (a i).edge) →
      (∀ i, (C i).Nonempty) → (∀ i, C i ⊆ insert (a i).dst B) →
      ((Fintype.card E:ℝ)-η)*G B ≤ c + ∑ i, G (C i)) :
    inequality G η c := by
  classical
  intro m B a C src inj fresh keep
  let out (i : Fin m) := (a i).dst ∉ B
  let f (i : Fin m) := G B - G (C i)
  have oldpart : ∑ i : {i // ¬ out i}, f i.val ≤ 0 := by
    refine Finset.sum_nonpos fun i _ ↦ sub_nonpos.mpr (down (fresh i) ?_)
    have hd : (a i.val).dst ∈ B := not_not.mp i.property
    exact (keep i).trans (by rw [Set.insert_eq_of_mem hd])
  have newpart : ∑ i : {i // out i}, f i.val ≤ c + η*G B := by
    by_cases h : Nonempty {i // out i}
    · have huniq : Function.Injective (fun i : {i // out i} ↦ (a i.val).edge) := by
        intro i j he
        rcases Move.same_edge he with h|h
        · exact Subtype.ext (inj h)
        · exact (i.property (h.2.symm ▸ src j : (a i.val).dst ∈ B)).elim
      have step := selected B (fun i : {i // out i} ↦ a i.val)
        (fun i ↦ C i.val) (fun i ↦ src i) huniq (fun i ↦ fresh i) (fun i ↦ keep i)
      unfold f
      rw [Finset.sum_sub_distrib,Finset.sum_const,Finset.card_univ,nsmul_eq_mul]
      linarith only [step]
    · have : IsEmpty {i // out i} := not_nonempty_iff.mp h
      rw [Fintype.sum_empty]
      exact add_nonneg hc (mul_nonneg hη (gn _))
  have total : ∑ i, f i ≤ c + η*G B := by
    rw [← Fintype.sum_subtype_add_sum_subtype out f]
    exact (add_le_add newpart oldpart).trans (by simp)
  unfold f at total
  rw [Finset.sum_sub_distrib,Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul] at total
  linarith only [total]

lemma trunc_step {E : Type} {a : E → Move} {i : E} {t : ℝ} {w z : Sample}
    (n : ℕ) (N : ℝ) (src : ∀ i, (a i).src ∈ B) (ht : 0 < t)
    (change : Change (fun j ↦ (a j).edge) i t w z)
    (hc : C.Nonempty) (keep : C ⊆ insert (a i).dst B) :
    truncated n N B z ≤ t + truncated n N C w := by
  unfold truncated
  rw [min_def N (hit n C w)]
  split
  · exact (min_le_left _ _).trans (le_add_of_nonneg_left ht.le)
  · exact (min_le_right _ _).trans (hit_step n src ht change hc keep)

theorem mg_local (n : ℕ) (hN : 0 ≤ N) (hη : 0 ≤ η) (h1 : η < 1) :
    inequality (mg n N η) η 0 := by
  apply all_arrows (G := mg n N η) le_rfl hη (fun _ ↦ integral_nonneg (fun _ ↦ (exp_pos _).le))
    (fun {_ _} ↦ mg_down n hN hη)
  intro E _ ne B a C src inj fresh keep
  rw [zero_add]
  refine local_exp h1 inj _ _ (EdenTensor.expBM (trunc_bm n hN ⟨_,src (Classical.arbitrary E)⟩) η)
    (fun i ↦ EdenTensor.expBM (trunc_bm n hN (fresh i)) η) (fun _ ↦ (exp_pos _).le) ?_
  intro i t ht w z change
  rw [← exp_add,← mul_add]
  exact exp_le_exp.mpr (mul_le_mul_of_nonneg_left (trunc_step n N src ht change (fresh i) (keep i)) hη)

theorem av_local (n : ℕ) (hN : 0 ≤ N) :
    inequality (av n N) 0 1 := by
  have nn (B : Set Vertex) : 0 ≤ av n N B := by
    apply integral_nonneg
    intro w
    refine le_min hN ?_
    by_cases hb : B.Nonempty
    · exact hit_nonneg _ hb _
    · rw [Set.not_nonempty_iff_eq_empty.mp hb]
      simp [hit,time]
  apply all_arrows zero_le_one le_rfl nn (fun {_ _} ↦ av_down n hN)
  intro E _ ne B a C src inj fresh keep
  have hb : B.Nonempty := ⟨_,src (Classical.arbitrary E)⟩
  rw [sub_zero]
  exact local_mean inj _ _ (trunc_bm n hN hb) (fun i ↦ trunc_bm n hN (fresh i))
    (fun w ↦ le_min hN (hit_nonneg _ hb _))
    (fun i _ ht _ _ change ↦ trunc_step n N src ht change (fresh i) (keep i))

#print axioms EdenT2.mg_local
#print axioms EdenT2.av_local

end EdenT2
end

