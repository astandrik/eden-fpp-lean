import UpperChart

/-! Explicit bounded table format. Each actual directed arrow occupies one entry.
No transition matrix, multiplicity oracle or real-valued check is required. -/
open EdenFinal
noncomputable section
namespace EdenUpper

structure Record (σ S : Type) where
  sites : Finset Label
  rank : Fin 107586808
  size : Fin 109
  slot : Fin size.val → Slot
  tag : Fin size.val → σ ⊕ S
  frame : Fin size.val → Frame

variable {σ S : Type} [Fintype σ] [Fintype S] [DecidableEq σ] [DecidableEq S]
  {start : S → σ} {seed : S} {R : σ → Record σ S}

namespace Record

def count (r : Record σ S) (d : σ ⊕ S) : ℤ :=
  ∑ e, if r.tag e = d then 1 else 0

def advances (r : Record σ S) : ℤ :=
  ∑ e, Sum.elim (fun _ ↦ 0) (fun _ ↦ 1) (r.tag e)

def error (r : Record σ S) (V : S → ℤ) (W : σ → ℤ) (price : ℤ) : ℤ :=
  (r.size.val:ℤ)*price - (10^9 + ∑ e, Sum.elim W V (r.tag e))

omit [Fintype σ] [Fintype S] in
lemma count_nonneg (r : Record σ S) (d : σ ⊕ S) : 0 ≤ r.count d :=
  Finset.sum_nonneg fun _ _ ↦ by split <;> norm_num

omit [Fintype σ] [Fintype S] in
lemma count_pos (r : Record σ S) (d : σ ⊕ S) (h : 0 < r.count d) :
    ∃ e, r.tag e = d := by
  by_contra! hn
  simp [count,hn] at h

omit [Fintype σ] [Fintype S] in
lemma count_cast (r : Record σ S) (d : σ ⊕ S) : mult r.tag d = (r.count d : ℝ) := by
  simp [mult,count]

lemma group (r : Record σ S) (f : σ → ℤ) (g : S → ℤ) :
    ∑ e, Sum.elim f g (r.tag e) =
      (∑ j, r.count (.inl j) * f j) + ∑ s, r.count (.inr s) * g s := by
  simp only [count,Finset.sum_mul,ite_mul,one_mul,zero_mul]
  rw [Finset.sum_comm (γ := σ),Finset.sum_comm (γ := S),← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun e _ ↦ ?_
  cases r.tag e <;> simp

lemma degree (r : Record σ S) :
    (r.size.val:ℤ) = (∑ j, r.count (.inl j)) + ∑ s, r.count (.inr s) := by
  have he (e) : Sum.elim (fun _ : σ ↦ (1:ℤ)) (fun _ : S ↦ (1:ℤ)) (r.tag e) = 1 := by
    cases r.tag e <;> rfl
  simpa only [he,Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,
    mul_one] using r.group (fun _ ↦ 1) (fun _ ↦ 1)

lemma advances_eq (r : Record σ S) : r.advances = ∑ s, r.count (.inr s) := by
  simp [advances,r.group]

end Record

/-- Per-arrow check after the unique declared rotation/reflection for this slot. -/
def sends (r t : Record σ S) (d : ℤ) (e : Fin r.size.val) :=
  ∀ b ∈ t.sites, rebase d (r.frame e) b = (r.slot e).target ∨
    ∃ c ∈ r.sites, rebase d (r.frame e) b = addr c

/-- A finite checklist using only clock counts and bounded label data. -/
structure Checked (R : σ → Record σ S) (start : S → σ) (seed : S) : Prop where
  flat : ∀ b ∈ (R (start seed)).sites, b.2 = 0
  leader : ∀ i, ∃ b ∈ (R i).sites, b.1 = 0
  positive : ∀ i, 0 < (R i).size.val
  sources : ∀ i e, ((R i).slot e).site ∈ (R i).sites
  distinct : ∀ i, Function.Injective (R i).slot
  valid : ∀ i e, Sum.elim
    (fun j ↦ (R j).rank.val < (R i).rank.val ∧ sends (R i) (R j) 0 e)
    (fun s ↦ sends (R i) (R (start s)) 1 e) ((R i).tag e)

namespace Checked

def counts (h : Checked R start seed) : EdenInternal.Counts σ S where
  rank i := (R i).rank.val
  r i j := (R i).count (.inl j)
  q i s := (R i).count (.inr s)
  r_nonneg i j := (R i).count_nonneg _
  q_nonneg i s := (R i).count_nonneg _
  earlier i j hp := by
    obtain ⟨e,he⟩ := (R i).count_pos _ hp
    have hh := h.valid i e
    rw [he] at hh
    exact hh.1
  positive i := by
    rw [← (R i).degree]
    exact_mod_cast h.positive i

theorem chart (h : Checked R start seed) :
    Chart h.counts.network start seed (fun i ↦ (R i).sites) := by
  refine ⟨fun i ↦ (R i).rank.isLt,h.flat,h.leader,fun i ↦ ?_⟩
  refine ⟨(R i).size.val,(R i).slot,(R i).tag,h.sources i,h.distinct i,
    ⟨fun j ↦ (R i).count_cast _,fun s ↦ (R i).count_cast _⟩,?_⟩
  intro e
  have hp := h.valid i e
  cases he : (R i).tag e with
  | inl j =>
    rw [he] at hp
    exact ⟨(R i).frame e,hp.2⟩
  | inr s =>
    rw [he] at hp
    exact ⟨(R i).frame e,hp⟩

theorem advance (h : Checked R start seed) (i : σ) :
    h.counts.advance i = (R i).advances := (R i).advances_eq.symm

theorem slack (h : Checked R start seed) (V : S → ℤ) (W : σ → ℤ) (i : σ) :
    h.counts.slack V W i = (R i).error V W (W i) := by
  unfold EdenInternal.Counts.slack EdenInternal.Counts.degree EdenInternal.Counts.numerator
    EdenInternal.Counts.advance counts Record.error
  dsimp only
  rw [← (R i).degree,(R i).group]
  ring

end Checked
end EdenUpper
end
