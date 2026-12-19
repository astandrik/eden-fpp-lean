import EdenEntropy

/-! Stop after sufficient axial progress, or after a fixed number of cuts.
The same entire walk, with all repeat edges removed, is an option. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths
open EdenBoxes Real
open scoped Topology Classical
noncomputable section
namespace EdenTilt
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 12000

variable {d R n k : ℕ}

def progress (R d : ℕ) : (n : ℕ) → Plan d n → ℤ
  | 0, _ => 0
  | n+1, f => (offset R (f 0)).1 + progress R d n (fun i => f i.succ)

theorem stop (len : 0 < d*R) (m : ℕ) (x p : Vertex) (ds : List Step)
    (hp : EdenRect.Inside R x p) :
    ∃ n ≤ m, ∃ f : Plan d n,
      (n = m ∨ (p+displacement ds).1 ≤ x.1 + progress R d n f + ↑(d*R+R)) ∧
      ∀ w, score R d x n f w ≤ pathCost (weights w) p ds := by
  induction m generalizing x p ds with
  | zero =>
    exact ⟨0,le_rfl,Fin.elim0,.inl rfl,fun _ => pathCost_nonneg (fun _ => le_max_left _ _) _ _⟩
  | succ m ih =>
    by_cases close : (p+displacement ds).1 ≤ x.1 + ↑(d*R+R)
    · exact ⟨0,by omega,Fin.elim0,.inr (by simpa only [progress,add_zero] using close),
        fun _ => pathCost_nonneg (fun _ => le_max_left _ _) _ _⟩
    have more : EdenRect.Away (d*R+R) x (p+displacement ds) := by
      unfold EdenRect.Away
      omega
    have inside : ¬EdenRect.Away (d*R+R) x p := by
      unfold EdenRect.Inside at hp
      unfold EdenRect.Away
      omega
    obtain ⟨v,a,b,rfl,hv⟩ := EdenRect.cut (by omega) x p ds inside more
    obtain ⟨mark,hm,goal⟩ := choose_mark len x v
    obtain ⟨n,hn,f,stop,low⟩ := ih _ _ b hm
    refine ⟨n+1,by omega,Fin.cons mark f,?_,fun w => ?_⟩
    · rcases stop with e|h
      · exact .inl (congrArg Nat.succ e)
      right
      rw [displacement_append,← add_assoc,hv.1]
      simp only [progress, Fin.cons_zero, Fin.cons_succ]
      rw [Prod.fst_add x (offset R mark)] at h
      rw [← add_assoc x.1]
      exact h
    · simp only [score, Fin.cons_zero, Fin.cons_succ,pathCost_append,hv.1]
      exact add_le_add (EdenPlane.phase_le (r := frame R x mark) len
        (by simp [frame]) (frame_start hp mark) goal hv w) (low w)

def Z (R d : ℕ) (θ : ℝ) := ∑ v : Mark d, exp (θ * ((offset R v).1 : ℝ))

theorem factor (R d n : ℕ) (θ : ℝ) :
    (∑ f : Plan d n, exp (θ * (progress R d n f : ℝ))) = (Z R d θ)^n := by
  induction n with
  | zero => simp [progress]
  | succ n ih =>
    let e := Fin.consEquiv (n := n) (fun _ => Mark d)
    rw [← e.sum_comp (fun f => exp (θ * (progress R d (n+1) f : ℝ))), Fintype.sum_prod_type]
    change (∑ v : Mark d, ∑ f : Plan d n,
      exp (θ * (progress R d (n+1) (Fin.cons v f) : ℝ))) = _
    simp only [progress,Fin.cons_zero,Fin.cons_succ,Int.cast_add,mul_add,exp_add]
    simp only [← Finset.mul_sum,ih,← Finset.sum_mul]
    rw [pow_succ']
    rfl

def threshold (L k : ℕ) : ℝ := ((k:ℝ)-1) * L

def weight (R k : ℕ) (θ : ℝ) (f : Plan d n) :=
  if n = 2*k then (1:ℝ) else
    exp (θ * ((progress R d n f : ℝ) - threshold (d*R) k))

theorem weight_pos (R k : ℕ) (θ : ℝ) (f : Plan d n) : 0 < weight R k θ f := by
  unfold weight
  split
  · exact one_pos
  · exact exp_pos _

def fee (R d k : ℕ) (s θ : ℝ) (w : Sample) :=
  ∑ r ∈ Finset.range (2*k+1), ∑ f : Plan d r, weight R k θ f * charge R s f w

theorem pass_cost (len : 0 < d*R) {s θ : ℝ} (hs : 0 < s) (ht : 0 ≤ θ) (w : Sample)
    (ds : List Step) (hx : (0 : Vertex) + displacement ds = (k*(d*R)) • axis) :
    exp (-s * pathCost (weights w) 0 ds) ≤ fee R d k s θ w := by
  have ha : Allowed Set.univ 0 ((k*(d*R)) • axis) ds :=
    ⟨hx,fun _ _ => Set.mem_univ _⟩
  obtain ⟨es,he,hn,_,hc⟩ := simplify_route ha
  have here : EdenRect.Inside R (start R) 0 := by
    simp only [EdenRect.Inside,start,Prod.fst_zero,Prod.snd_zero]
    omega
  obtain ⟨n,le,f,hit,bound⟩ := stop len (2*k) _ _ es here
  let a : OptionFor R f := ⟨es,bound,hn⟩
  have pay : cheapest R f w ≤ pathCost (weights w) 0 ds :=
    (option_upper a w).trans (hc _ (fun _ => le_max_left _ _))
  have high : (1:ℝ) ≤ weight R k θ f := by
    unfold weight
    by_cases eq : n=2*k
    · rw [if_pos eq]
    rw [if_neg eq,one_le_exp_iff]
    have reach := hit.resolve_left eq
    rw [he.1,axis_scale] at reach
    simp only [start] at reach
    have cmp : ((k*(d*R):ℕ):ℤ) - ((d*R:ℕ):ℤ) ≤ progress R d n f := by omega
    apply mul_nonneg ht (sub_nonneg.mpr _)
    unfold threshold
    rw [sub_mul,one_mul]
    exact_mod_cast cmp
  have pos (j : ℕ) (g : Plan d j) : 0 ≤ weight R k θ g * charge R s g w :=
    mul_nonneg (weight_pos ..).le (charge_nonneg ..)
  unfold fee
  refine le_trans ?_ (Finset.single_le_sum (f := fun j =>
    ∑ g : Plan d j, weight R k θ g * charge R s g w)
    (fun j _ => Finset.sum_nonneg (fun g _ => pos j g)) (Finset.mem_range.mpr (Nat.lt_succ_of_le le)))
  refine le_trans ?_ (Finset.single_le_sum (f := fun g : Plan d n =>
    weight R k θ g * charge R s g w) (fun g _ => pos n g) (Finset.mem_univ f))
  rw [EdenBoxes.charge, if_pos (show Nonempty (OptionFor R f) from ⟨a⟩)]
  exact (exp_le_exp.mpr (mul_le_mul_of_nonpos_left pay (by linarith))).trans
    (le_mul_of_one_le_left (exp_pos _).le high)

theorem pass_point (len : 0 < d*R) {s θ : ℝ} (hs : 0 < s) (ht : 0 ≤ θ) (w : Sample) :
    exp (-s * point (k*(d*R)) w) ≤ fee R d k s θ w := by
  obtain ⟨ds,hd⟩ := exists_path 0 ((k*(d*R)) • axis)
  have pos := (exp_pos _).trans_le (pass_cost (k := k) len hs ht w ds hd)
  apply (le_log_iff_exp_le pos).mp
  have key : -log (fee R d k s θ w) / s ≤ point (k*(d*R)) w := by
    unfold point passageTime
    apply le_csInf (path_costs_nonempty _ _ _)
    rintro _ ⟨p,hp,rfl⟩
    have low := (le_log_iff_exp_le pos).mpr (pass_cost (k := k) len hs ht w p hp)
    rw [div_le_iff₀ hs]
    linarith
  rw [div_le_iff₀ hs] at key
  linarith

end EdenTilt
#print axioms EdenTilt.stop
#print axioms EdenTilt.factor
#print axioms EdenTilt.pass_point
