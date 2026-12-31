import EdenPlane

/-! Static comparison on an open finite wall with extra transitions.
No Markov coupling and no independent edge resampling are assumed. A state
may store additional information beyond the reached vertices. Different
incident edges and extra slots are counted with their own multiplicity. -/
open MeasureTheory OAI.PlanarFPP EdenRect
noncomputable section
namespace EdenPlane
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 16000

variable {T L : ℕ} {X I : Type}

/-- A reached-set model. The auxiliary state may contain dormant marks.
Every real boundary edge has a transition. Extra indexed slots are allowed. -/
structure Faster (T L : ℕ) (X I : Type) where
  reached : X → Finset Vertex
  rank : X → ℕ
  advance : X → Chord T → X
  slots : X → Finset I
  add : X → I → X
  orig : ∀ x, (0:Vertex) ∈ reached x
  cap : ∀ x, rank x ≤ (nodes T).card
  physical : ∀ x, (∀ p ∈ reached x, p.1 < (L:ℤ)) →
    ∀ e ∈ boundaryEdges T (reached x),
      expand (reached x) e ⊆ reached (advance x e) ∧ rank x < rank (advance x e)
  extra : ∀ x, (∀ p ∈ reached x, p.1 < (L:ℤ)) →
    ∀ j ∈ slots x, reached x ⊆ reached (add x j) ∧ rank x < rank (add x j)

def Faster.rate (M : Faster T L X I) (F : X → ℝ) (x : X) :=
  (∑ e ∈ boundaryEdges T (M.reached x), (F (M.advance x e) - F x)) +
  (∑ j ∈ M.slots x, (F (M.add x j) - F x))

theorem Faster.compare (M : Faster T L X I) (len : L ≤ 2*T)
    {r : ℝ} (hr : 0 < r) {F : X → ℝ}
    (finish : ∀ x, (∃ p ∈ M.reached x, (L:ℤ) ≤ p.1) → (L:ℝ) ≤ F x)
    (drift : ∀ x, (∀ p ∈ M.reached x, p.1 < (L:ℤ)) → M.rate F x ≤ r)
    (x : X) : (L:ℝ) - F x ≤ r * mean T L (M.reached x) := by
  suffices aux : ∀ k : ℕ, ∀ y : X, M.rank y + k ≥ (nodes T).card →
      (L:ℝ) - F y ≤ r * mean T L (M.reached y) from
    aux (nodes T).card x (by omega)
  have done (y : X) (h : ∃ p ∈ M.reached y, (L:ℤ) ≤ p.1) :
      (L:ℝ) - F y ≤ r * mean T L (M.reached y) :=
    (sub_nonpos.mpr (finish y h)).trans (mul_nonneg hr.le
      (integral_nonneg (EdenRace.Graph.time_nonneg (avail len (M.orig y)))))
  have edge (y : X) (h : ∀ p ∈ M.reached y, p.1 < (L:ℤ)) :
      (boundaryEdges T (M.reached y)).Nonempty := by
    apply active_some (M.orig y)
    intro he
    have bad := h (far T) he
    simp only [far] at bad
    omega
  intro k
  induction k with
  | zero =>
    intro y fuel
    by_cases hit : ∃ p ∈ M.reached y, (L:ℤ) ≤ p.1
    · exact done y hit
    have miss : ∀ p ∈ M.reached y, p.1 < (L:ℤ) :=
      fun p hp => lt_of_not_ge fun ge => hit ⟨p,hp,ge⟩
    obtain ⟨e,he⟩ := edge y miss
    have step := (M.physical y miss e he).2
    have upper := M.cap (M.advance y e)
    omega
  | succ k ih =>
    intro y fuel
    by_cases hit : ∃ p ∈ M.reached y, (L:ℤ) ≤ p.1
    · exact done y hit
    have miss : ∀ p ∈ M.reached y, p.1 < (L:ℤ) :=
      fun p hp => lt_of_not_ge fun ge => hit ⟨p,hp,ge⟩
    have pos : 0 < ((boundaryEdges T (M.reached y)).card : ℝ) := by
      exact_mod_cast Finset.card_pos.mpr (edge y miss)
    have moves : (∑ e ∈ boundaryEdges T (M.reached y),
        ((L:ℝ) - F (M.advance y e))) ≤
        ∑ e ∈ boundaryEdges T (M.reached y), r * mean T L (expand (M.reached y) e) := by
      apply Finset.sum_le_sum
      intro e he
      obtain ⟨hsub,inc⟩ := M.physical y miss e he
      exact (ih _ (by omega)).trans (mul_le_mul_of_nonneg_left
        (antitone len (expand_sub (M.orig y)) hsub) hr.le)
    have spare : (∑ j ∈ M.slots y, ((L:ℝ) - F (M.add y j))) ≤
        ∑ _j ∈ M.slots y, r * mean T L (M.reached y) := by
      apply Finset.sum_le_sum
      intro j hj
      obtain ⟨hsub,inc⟩ := M.extra y miss j hj
      exact (ih _ (by omega)).trans (mul_le_mul_of_nonneg_left
        (antitone len (M.orig y) hsub) hr.le)
    have charge := drift y miss
    have eqn := equation len (M.orig y) miss
    rw [eq_div_iff pos.ne'] at eqn
    simp only [Faster.rate,Finset.sum_sub_distrib,Finset.sum_const,nsmul_eq_mul] at charge
    rw [Finset.sum_sub_distrib,Finset.sum_const,nsmul_eq_mul,← Finset.mul_sum] at moves
    simp only [Finset.sum_sub_distrib,Finset.sum_const,nsmul_eq_mul] at spare
    apply le_of_mul_le_mul_right _ (add_pos_of_pos_of_nonneg pos
      (Nat.cast_nonneg (α := ℝ) (M.slots y).card))
    linarith only [moves,spare,charge,congrArg (fun z => r*z) eqn]

theorem Faster.flat_bound (M : Faster T L X I) (len : L ≤ 2*T)
    {r B : ℝ} (hr : 0 < r) {F : X → ℝ}
    (finish : ∀ x, (∃ p ∈ M.reached x, (L:ℤ) ≤ p.1) → (L:ℝ) ≤ F x)
    (drift : ∀ x, (∀ p ∈ M.reached x, p.1 < (L:ℤ)) → M.rate F x ≤ r)
    (initial : X) (flat : EdenWall.sites T (EdenWall.flat T) ⊆ M.reached initial)
    (cost : F initial ≤ B) :
    ((L:ℝ)-B)/r ≤ crossing T L := by
  rw [div_le_iff₀ hr,mul_comm (crossing T L)]
  exact ((sub_le_sub_left cost _).trans (M.compare len hr finish drift initial)).trans
    (mul_le_mul_of_nonneg_left (antitone len (EdenWall.origin (EdenWall.flat_fits T)) flat) hr.le)

end EdenPlane
#check EdenPlane.Faster.flat_bound
#print axioms EdenPlane.Faster.compare
#print axioms EdenPlane.Faster.flat_bound
