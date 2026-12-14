import CapDrift

/-! No internal rank is assumed. A positive deficit would grow by a fixed ε
at each step while the attained set grows and its remaining value decreases. -/
namespace EdenCap
open EdenUpper OAI.PlanarFPP Set
noncomputable section
set_option maxHeartbeats 1500000

def Decreases (G : Set Vertex → ℝ) : Prop :=
  ∀ B C, B.Nonempty → B ⊆ C → G C ≤ G B

theorem paired_decreases (q : Vertex) (y : ℤ) : Decreases (paired q y) := by
  intro B C h hsub
  exact div_le_div_of_nonneg_right
    (add_le_add (value_antitone q h hsub) (value_antitone q (h.image _) (image_mono hsub)))
    (by norm_num)

theorem go_range (b : Bool) : 0 ≤ go b ∧ go b ≤ 1 := by cases b <;> decide

namespace Plan
variable {σ : Type} {sites : σ → Finset Label} {W : σ → ℤ} {p : Plan sites W}

theorem member (p : Plan sites W) (i : σ) : (sites i).Nonempty :=
  ⟨_,p.src i ⟨0,p.positive i⟩⟩

namespace Buffer
variable (b : p.Buffer)
variable {G : Set Vertex → ℝ} {y z : ℤ} {L ε : ℝ}

theorem grow (hg : obeys G) (mono : Decreases G) (he : 0 < ε)
    (doneAt : ∀ i B f r, Holds (sites i) z B f → within y r B → G B ≤ L + ε*(r:ℝ)^2)
    (j : ℕ) {x : ℤ} (hx : x ≤ z) (i : σ) (B : Set Vertex) (f : Frame) (r : ℕ)
    (h : Holds (sites i) x B f) (hr : within y r B)
    (t : ℝ) (ht : 0 ≤ t) (bad : b.bound z x i r L ε + t < G B) :
    t + (j:ℝ)*ε ≤ G B - L := by
  induction j generalizing x i B f r t with
  | zero =>
    rw [Nat.cast_zero, zero_mul, add_zero]
    unfold bound at bad
    linarith only [bad, b.resource_nonneg hx i,
      mul_nonneg he.le (sq_nonneg (b.weight z x i r))]
  | succ j ih =>
    rcases lt_or_eq_of_le hx with hx'|eq
    · have reps (e : Fin (p.m i)) : ∃ v ∈ B, located x f (addr (p.a i e).site) v :=
        h _ (p.src i e)
      choose v hv loc using reps
      let move (e : Fin (p.m i)) := (p.a i e).lift f (v e)
      let C (e : Fin (p.m i)) := insert (move e).dst B
      have bell := hg _ B move C hv (Slot.lift_injective (p.inj i) loc)
        (fun _ ↦ insert_nonempty _ _) (fun _ ↦ Set.Subset.rfl)
      have pos : 0 < (p.m i:ℝ) := by exact_mod_cast p.positive i
      have step := b.step hx i r L ε t he
      have lt := lt_of_le_of_lt step ((mul_lt_mul_of_pos_left bad pos).trans_le bell)
      have better := Finset.exists_lt_of_sum_lt (lt_of_add_lt_add_left lt)
      obtain ⟨e, _, he'⟩ := better
      obtain ⟨f', h'⟩ := h.transfer (a := p.a i e) (loc e) (p.ok i e)
      have wx : x + go (p.adv i e) ≤ z := by have := go_range (p.adv i e); omega
      have wr : within y (r+1) (C e) := hr.next (a := move e) (hv e) Set.Subset.rfl
      have lower := ih wx (p.dest i e) (C e) f' (r+1) h' wr (t+ε) (add_nonneg ht he.le) he'
      have keep : G (C e) ≤ G B := mono B _ ⟨_,hv e⟩ (Set.subset_insert ..)
      rw [Nat.cast_succ]
      linarith only [lower, keep]
    · subst x
      have w : (r:ℝ) ≤ b.weight z z i r := by
        linarith only [b.weight_lower (le_refl z) i r, b.nonneg]
      have sq := mul_le_mul_of_nonneg_left
        (pow_le_pow_left₀ (Nat.cast_nonneg _) w 2) he.le
      unfold bound at bad
      linarith only [bad, doneAt i B f r h hr, ht, sq, b.resource_nonneg (le_refl z) i]

theorem local_bound (hg : obeys G) (mono : Decreases G) (he : 0 < ε)
    (doneAt : ∀ i B f r, Holds (sites i) z B f → within y r B → G B ≤ L + ε*(r:ℝ)^2)
    {x : ℤ} (hx : x ≤ z) (i : σ) (B : Set Vertex) (f : Frame) (r : ℕ)
    (h : Holds (sites i) x B f) (hr : within y r B) :
    G B ≤ b.bound z x i r L ε := by
  by_contra! contra
  obtain ⟨j, hj⟩ := exists_nat_gt ((G B-L)/ε)
  have lower := b.grow hg mono he doneAt j hx i B f r h hr 0 le_rfl (by simpa using contra)
  rw [zero_add] at lower
  exact not_lt.mpr lower ((div_lt_iff₀ he).mp hj)

end Buffer
end Plan
end
end EdenCap
