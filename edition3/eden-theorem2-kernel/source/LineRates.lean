import CycleBound

/-! Any collection of individually verified rows, with a flat start, controls
passage times to columns at finite distances. Interior moves need not be acyclic. -/
open Set MeasureTheory Real Filter OAI.PlanarFPP EdenRace ProbabilityTheory EdenAxis EdenUpper
open AhlbergHoffman.Strict.Improvement.EntropyTensorization
noncomputable section
namespace EdenT2
local instance : IsProbabilityMeasure EdenAxis.law :=
  exponentialProductLaw_environment.probability
set_option autoImplicit false
set_option maxHeartbeats 1500000
set_option maxRecDepth 8192

variable {σ : Type} {sites : σ → Finset Label}

def expPrice (U : σ → ℝ) (ρ low : ℝ) (k : ℕ) (i : σ) := ρ^k / low * U i

theorem exp_pays {U : σ → ℝ} {η ρ low : ℝ} (hρ : 0 < ρ) (hl : 0 < low)
    (rows : ∀ i, EdenMoment.Row η ρ sites U i) :
    Pays sites η 0 (expPrice U ρ low) := by
  intro k i
  obtain ⟨m,a,dest,adv,cost,src,inj,ok⟩ := rows i
  refine ⟨m,a,dest,adv,?_,src,inj,ok⟩
  let scale := ρ^(k+1)/low
  have eq (e : Fin m) : expPrice U ρ low (advance (adv e) k) (dest e) =
      scale*(U (dest e)/(if adv e then ρ else 1)) := by
    unfold expPrice advance scale
    cases adv e <;> simp only [Bool.false_eq_true,if_false,if_true,div_one,pow_succ]
    field_simp
  simp_rw [eq]
  rw [zero_add, ← Finset.mul_sum]
  have h := mul_le_mul_of_nonneg_left cost (show 0 ≤ scale by unfold scale; positivity)
  exact h.trans (by unfold scale expPrice; exact le_of_eq (by ring))

def meanPrice (W : σ → ℤ) (k : ℕ) (i : σ) :=
  ((k:ℝ)*434953314 + W i)/1000000000 + 1/1000

theorem mean_pays {W : σ → ℤ} (rows : ∀ i, EdenCap.Row sites W i) :
    Pays sites 0 1 (meanPrice W) := by
  intro k i
  obtain ⟨m,a,dest,adv,cost,src,inj,ok⟩ := rows i
  refine ⟨m,a,dest,adv,?_,src,inj,ok⟩
  have c := Int.cast_le (R := ℝ) |>.mpr cost
  let term (e : Fin m) : ℤ := W (dest e) - (if adv e then 434953314 else 0) - W i
  have sum : (1000000000:ℝ) + ∑ e, (term e:ℝ) ≤ 0 := by
    norm_num only [Int.cast_add,Int.cast_sum,Int.cast_ofNat,Int.cast_zero] at c
    exact c
  have eq (e : Fin m) :
      meanPrice W (advance (adv e) k) (dest e) = meanPrice W (k+1) i + (term e:ℝ)/1000000000 := by
    unfold meanPrice term advance
    cases adv e <;> simp only [Bool.false_eq_true,if_false,if_true,Nat.cast_succ,Int.cast_sub,
      Int.cast_ofNat,Int.cast_zero] <;> ring
  simp_rw [eq]
  rw [Finset.sum_add_distrib, Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,
    ← Finset.sum_div]
  linarith only [sum]

lemma startup_exp {G : Set Vertex → ℝ} {η : ℝ} (h : inequality G η 0) (hη : η < 1)
    (m : ℕ) : (1-η)^m * G {(0,0)} ≤ G (row 0 0 m) := by
  induction m with
  | zero =>
    have eq : row 0 0 0 = {(0,0)} := by
      ext z
      simp only [row,mem_ofPred_eq,mem_singleton_iff,Prod.ext_iff,Nat.cast_zero,add_zero]
      omega
    rw [eq,pow_zero,one_mul]
  | succ m ih =>
    let a : Move := ⟨((m:ℤ),0),.east⟩
    have keep : row 0 0 (m+1) ⊆ insert a.dst (row 0 0 m) := by
      rintro ⟨u,v⟩ hv
      simp only [row,mem_ofPred_eq,mem_insert_iff,Prod.ext_iff,a,Move.dst,
        Step.delta,Prod.fst_add,Prod.snd_add] at *
      omega
    have le : (1-η)*G (row 0 0 m) ≤ G (row 0 0 (m+1)) := by
      have ne : (row 0 0 (m+1)).Nonempty := ⟨(0,0), by simp [row]; omega⟩
      simpa using h 1 (row 0 0 m) (fun _ ↦ a) (fun _ ↦ row 0 0 (m+1))
        (fun _ ↦ by simp [a,row]) (fun _ _ _ ↦ Subsingleton.elim _ _) (fun _ ↦ ne) (fun _ ↦ keep)
    rw [pow_succ', mul_assoc]
    exact (mul_le_mul_of_nonneg_left ih (sub_nonneg.mpr hη.le)).trans le

lemma start_sites {i : σ} (flat : ∀ c ∈ sites i, c.2 = 0) (k : ℕ) :
    Holds (sites i) (((k+4:ℕ):ℤ)-k) (row 0 0 4) ⟨0,false⟩ := by
  rw [show ((k+4:ℕ):ℤ)-k=0+4 by omega]
  exact Holds.seed flat 0 0

theorem line_moment [Finite σ] {η ρ low N : ℝ} {U : σ → ℝ}
    (hη : 0 < η) (h1 : η < 1) (hρ : 0 < ρ) (hl : 0 < low) (hN : 0 ≤ N)
    (hu : ∀ i, low ≤ U i) (rows : ∀ i, EdenMoment.Row η ρ sites U i)
    (lead : ∀ i, ∃ c ∈ sites i, c.1 = 0) (i : σ) (flat : ∀ c ∈ sites i, c.2 = 0)
    (k : ℕ) :
    (∫ w, exp (η * min N (line (k+4) w)) ∂law) ≤ (ρ^k/low*U i)/(1-η)^4 := by
  have ctrl := mg_local (k+4) hN hη.le h1
  have pos (s : ℕ) (j : σ) : 0 < expPrice U ρ low s j :=
    mul_pos (div_pos (pow_pos hρ _) hl) (hl.trans_le (hu j))
  have terminal (j : σ) (B : Set Vertex) (f : Frame)
      (h : Holds (sites j) ((k+4:ℕ):ℤ) B f) :
      mg (k+4) N η B ≤ expPrice U ρ low 0 j := by
    obtain ⟨v,hv,hx⟩ := h.leader (lead j)
    rw [mg_terminal _ hN hv hx, expPrice, pow_zero,one_div,le_inv_mul_iff₀ hl,mul_one]
    exact hu _
  have bound := controlled _ ctrl (fun {_ _} ↦ mg_down _ hN hη.le) le_rfl
    (fun u hp ↦ by rw [zero_add]; exact mul_pos hη hp) pos
    (exp_pays hρ hl rows) terminal k i _ _ (start_sites flat k)
  have both := (startup_exp ctrl h1 4).trans bound
  rw [le_div_iff₀ (pow_pos (sub_pos.mpr h1) 4),mul_comm]
  simpa only [mg,truncated,hit_origin,expPrice,show ((0,0):Vertex) = 0 from rfl] using both

theorem line_average [Finite σ] {N : ℝ} {W : σ → ℤ} (hN : 0 ≤ N)
    (hw : ∀ i, 0 ≤ W i) (rows : ∀ i, EdenCap.Row sites W i)
    (lead : ∀ i, ∃ c ∈ sites i, c.1 = 0) (i : σ) (flat : ∀ c ∈ sites i, c.2 = 0)
    (k : ℕ) :
    (∫ w, min N (line (k+4) w) ∂law) ≤ 4 + meanPrice W k i := by
  have ctrl := av_local (k+4) hN
  have pos (s : ℕ) (j : σ) : 0 < meanPrice W s j := by
    have : 0 ≤ (W j : ℝ) := by exact_mod_cast hw j
    unfold meanPrice
    positivity
  have terminal (j : σ) (B : Set Vertex) (f : Frame)
      (h : Holds (sites j) ((k+4:ℕ):ℤ) B f) :
      av (k+4) N B ≤ meanPrice W 0 j := by
    obtain ⟨v,hv,hx⟩ := h.leader (lead j)
    rw [av_terminal _ hN hv hx]
    exact (pos _ _).le
  have bound := controlled _ ctrl (fun {_ _} ↦ av_down _ hN) zero_le_one
    (fun u _ ↦ by simp) pos (mean_pays rows) terminal k i _ _ (start_sites flat k)
  have recu : obeys (av (k+4) N) := by
    unfold inequality at ctrl
    simpa only [obeys,sub_zero] using ctrl
  have both := (warmup recu 0 0 4).trans (add_le_add_right bound _)
  simpa only [av,truncated,hit_origin,Nat.cast_ofNat,show ((0,0):Vertex) = 0 from rfl] using both

#print axioms EdenT2.line_moment
#print axioms EdenT2.line_average

end EdenT2
end

