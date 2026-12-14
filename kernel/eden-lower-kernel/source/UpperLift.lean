import UpperPair

/-! A purely deterministic local criterion. The marks in a column carry actual
planar representatives. Distinct slots may have the same abstract successor. -/
open Set OAI.PlanarFPP EdenInternal EdenCesaro
noncomputable section
namespace EdenUpper
variable {σ S : Type} [Fintype σ] [Fintype S] [DecidableEq σ] [DecidableEq S]
  {N : Network σ S} {start : S → σ} {seed : S} {m : ℕ}

def mult (tag : Fin m → σ ⊕ S) (d : σ ⊕ S) : ℝ :=
  ∑ e, if tag e = d then 1 else 0

/-- Separate counts of within-column moves and advances. -/
structure Counts (N : Network σ S) (i : σ) (tag : Fin m → σ ⊕ S) : Prop where
  internal : ∀ j, mult tag (.inl j) = N.r i j
  advance : ∀ s, mult tag (.inr s) = N.q i s

/-- The witness is local in column x and cell i. Only slots, actual representatives,
the rank bound and their successors need verification. -/
structure Lift (N : Network σ S) (start : S → σ) (seed : S)
    (good : ℤ → σ → Set Vertex → Prop) : Prop where
  rank : ∀ i, N.rank i < 107586808
  init : ∀ x y, good (x+4) (start seed) (row x y 4)
  leader : ∀ x i B, good x i B → ∃ v ∈ B, v.1 = x
  step : ∀ x i B, good x i B → ∃ (m : ℕ) (a : Fin m → Move)
    (C : Fin m → Set Vertex) (tag : Fin m → σ ⊕ S),
    (∀ e, (a e).src ∈ B) ∧ Function.Injective a ∧
    (∀ e, C e ⊆ insert (a e).dst B) ∧ Counts N i tag ∧
    ∀ e, Sum.elim (fun j ↦ good x j (C e)) (fun s ↦ good (x+1) (start s) (C e)) (tag e)

variable {i : σ} {tag : Fin m → σ ⊕ S}

lemma Counts.group (c : Counts N i tag) (f : σ → ℝ) (g : S → ℝ) :
    ∑ e, Sum.elim f g (tag e) =
      (∑ j, N.r i j * f j) + ∑ s, N.q i s * g s := by
  simp only [← c.internal,← c.advance,mult,Finset.sum_mul,ite_mul,one_mul,zero_mul]
  rw [Finset.sum_comm (γ := σ),Finset.sum_comm (γ := S),← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun e _ ↦ ?_
  cases he : tag e <;> simp

lemma Counts.degree (c : Counts N i tag) : (m:ℝ) = N.d i := by
  have he (e) : Sum.elim (fun _ : σ ↦ (1:ℝ)) (fun _ : S ↦ (1:ℝ)) (tag e) = 1 := by
    cases tag e <;> rfl
  simpa only [he,Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,
    mul_one,Network.d,Network.a] using c.group (fun _ ↦ 1) (fun _ ↦ 1)

lemma Counts.earlier (c : Counts N i tag) (e : Fin m) (j : σ) (he : tag e = .inl j) :
    N.rank j < N.rank i := by
  apply N.earlier
  rw [← c.internal]
  exact Finset.sum_pos' (fun _ _ ↦ by split <;> norm_num) ⟨e,Finset.mem_univ _,by simp [he]⟩

lemma Counts.cost (c : Counts N i tag) (g : S → ℝ) (L : ℝ) :
    1 + (∑ e, (Sum.elim (N.H 1 g) g (tag e) + L)) = (m:ℝ) * (N.H 1 g i + L) := by
  rw [Finset.sum_add_distrib,c.group,Finset.sum_const,Finset.card_univ,Fintype.card_fin,
    nsmul_eq_mul,c.degree,mul_add,N.H_eq,Network.base]
  ring

def within (y : ℤ) (k : ℕ) (B : Set Vertex) := ∀ v ∈ B, |v.2-y| ≤ (k:ℤ)

lemma within.mono {y : ℤ} {B : Set Vertex} {k l : ℕ} (h : within y k B) (hl : k ≤ l) :
    within y l B := fun v hv ↦ (h v hv).trans (by exact_mod_cast hl)

lemma within.next {y : ℤ} {B C : Set Vertex} {k : ℕ} {a : Move} (h : within y k B)
    (hs : a.src ∈ B) (keep : C ⊆ insert a.dst B) : within y (k+1) C := by
  intro v hv
  rcases keep hv with rfl|b
  · have le := h _ hs
    obtain ⟨u,s⟩ := a
    cases s <;> simp only [Move.dst,Prod.snd_add,Step.delta,abs_le] at * <;> omega
  · exact h.mono (Nat.le_succ k) v b

omit [DecidableEq σ] [DecidableEq S] in
lemma total_first (N : Network σ S) (start : S → σ) (s : S) (n : ℕ) :
    total (transition (N.P start)) (N.g start 1) s (n+1) =
      N.H 1 (fun t ↦ total (transition (N.P start)) (N.g start 1) t n) (start s) := by
  let P := transition (N.P start)
  let g := N.g start 1
  have h : (fun t ↦ total P g t n) = ∑ j ∈ Finset.range n, (P^j) g := by
    funext t
    simp [total,Finset.sum_apply]
  change total P g s (n+1) = g s + (P (fun t ↦ total P g t n)) s
  rw [h,map_sum,Finset.sum_apply,total,Finset.sum_range_succ']
  simp [pow_succ',Module.End.mul_apply,add_comm]
end EdenUpper
end
