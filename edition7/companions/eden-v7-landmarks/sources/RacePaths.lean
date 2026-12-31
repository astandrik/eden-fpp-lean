import RaceBridge
/-! A static path representation. Paths may revisit vertices and are charged once
per used edge. Trimming to the last exit handles cycles without choosing a minimizer. -/
open MeasureTheory ProbabilityTheory Set Real Filter
open AhlbergHoffman.Strict.Improvement.EntropyTensorization
open OAI.PlanarFPP EdenLower
open EdenTensor
noncomputable section
namespace EdenRace
variable {E V : Type} [DecidableEq E]

structure Graph (V E : Type) where
  arc : E → V → V → Prop
  goal : V → Prop

namespace Graph

variable (D : Graph V E)

/-- Reach a target using only edges in p. A label with no arcs is a dummy clock. -/
inductive Reach (p : Finset E) : V → Prop where
  | target {x} : D.goal x → Reach p x
  | step {e x y} : e ∈ p → D.arc e x y → Reach p y → Reach p x

def route (B : Set V) (p : Finset E) := ∃ x ∈ B, D.Reach p x

def exit (B : Set V) (e : E) (x : V) := x ∉ B ∧ ∃ v ∈ B, D.arc e v x

/-- All exits are active. An active clock cannot label an outside-to-outside arc.
This allows undirected edges and arbitrary clocks with no physical effect. -/
structure Front (B : Set V) (A : Finset E) : Prop where
  away : ∀ x ∈ B, ¬ D.goal x
  active : ∀ e x, D.exit B e x → e ∈ A
  outer : ∀ e ∈ A, ∀ v x, D.arc e v x → x ∉ B → v ∈ B

def Expand (B : Set V) (e : E) (B' : Set V) := ∀ x, x ∈ B' ↔ x ∈ B ∨ D.exit B e x

variable {D} {A p q : Finset E} {B B' : Set V}

omit [DecidableEq E] in
lemma Reach.mono {v : V} (h : D.Reach p v) (hp : p ⊆ q) : D.Reach q v := by
  induction h with
  | target h => exact .target h
  | step e a _ ih => exact .step (hp e) a ih

omit [DecidableEq E] in
lemma route.mono {p q : Finset E} (h : D.route B p) (hp : p ⊆ q) : D.route B q := by
  obtain ⟨x,hx,t⟩ := h
  exact ⟨x,hx,t.mono hp⟩

/-- Starting anywhere, either the last exit yields a path through inactive edges,
or the whole walk already stays outside. -/
lemma trim (front : D.Front B A) {v : V} (h : D.Reach p v) :
    (∃ e ∈ p, e ∈ A ∧ ∃ x, D.exit B e x ∧ D.Reach (p \ A) x) ∨
      (v ∉ B ∧ D.Reach (p \ A) v) := by
  induction h with
  | @target x ht => exact .inr ⟨fun hx ↦ front.away x hx ht, .target ht⟩
  | @step e v x he a _ ih =>
    rcases ih with ok | ⟨hx,r⟩
    · exact .inl ok
    by_cases hv : v ∈ B
    · have h : D.exit B e x := ⟨hx,v,hv,a⟩
      exact .inl ⟨e,he,front.active e x h,x,h,r⟩
    have hn : e ∉ A := fun ha ↦ hv (front.outer e ha v x a hx)
    exact .inr ⟨hv,.step (Finset.mem_sdiff.mpr ⟨he,hn⟩) a r⟩

lemma last_exit (front : D.Front B A) (h : D.route B p) :
    ∃ e ∈ p, e ∈ A ∧ ∃ x, D.exit B e x ∧ D.Reach (p \ A) x := by
  obtain ⟨v,hv,r⟩ := h
  exact (trim front r).resolve_right (fun bad ↦ bad.1 hv)

lemma after_exit (front : D.Front B A) {i : E} (expansion : D.Expand B i B')
    (h : D.route B' p) :
    ∃ e, (e = i ∨ e ∈ p) ∧ e ∈ A ∧ ∃ x, D.exit B e x ∧ D.Reach (p \ A) x := by
  obtain ⟨v,hv,r⟩ := h
  rcases trim front r with ⟨e,he,ha,x,hx,t⟩ | ⟨hn,t⟩
  · exact ⟨e,Or.inr he,ha,x,hx,t⟩
  · have hx := ((expansion v).mp hv).resolve_left hn
    exact ⟨i,Or.inl rfl,front.active i v hx,v,hx,t⟩

lemma join_route {e x} (hx : D.exit B e x) (t : D.Reach q x) :
    D.route B (insert e q) := by
  obtain ⟨v,hv,a⟩ := hx.2
  exact ⟨v,hv,.step (Finset.mem_insert_self _ _) a (t.mono (Finset.subset_insert ..))⟩

lemma join_after {i e x} (hx : D.exit B e x) (t : D.Reach q x)
    (expansion : D.Expand B i B') :
    D.route B' (if i = e then q else insert e q) := by
  split
  next h => subst i; exact ⟨x,(expansion x).mpr (.inr hx),t⟩
  next =>
    obtain ⟨v,hv,a⟩ := join_route hx t
    exact ⟨v,(expansion v).mpr (.inl hv),a⟩

end Graph

def price (w : E → ℝ) (p : Finset E) := ∑ e ∈ p, max 0 (w e)

omit [DecidableEq E] in
lemma price_nonneg (w : E → ℝ) (p : Finset E) : 0 ≤ price w p :=
  Finset.sum_nonneg fun _ _ ↦ le_max_left _ _

omit [DecidableEq E] in
lemma price_mono (w : E → ℝ) {p q : Finset E} (h : p ⊆ q) : price w p ≤ price w q :=
  Finset.sum_le_sum_of_subset_of_nonneg h fun _ _ _ ↦ le_max_left _ _

lemma price_step {A : Finset E} {e : E} (he : e ∈ A) (p : Finset E)
    {i : E} (hi : i ∈ A) {t : ℝ} (ht : 0 < t) (w : E → ℝ) (hw : ∀ j, 0 ≤ w j) :
    price (start A i t w) (insert e (p \ A)) =
    t + price w (if i = e then p \ A else insert e (p \ A)) := by
  have hn : e ∉ p \ A := fun h ↦ (Finset.mem_sdiff.mp h).2 he
  have hold : price (start A i t w) (p \ A) = price w (p \ A) := by
    refine Finset.sum_congr rfl fun j hj ↦ ?_
    have hj' := (Finset.mem_sdiff.mp hj).2
    have hji : j ≠ i := fun h ↦ hj' (h.symm ▸ hi)
    simp [start,shift,hji,hj']
  unfold price at hold ⊢
  rw [Finset.sum_insert hn,hold]
  split
  next h =>
    subst i
    simp [start,max_eq_right ht.le]
  next h =>
    rw [Finset.sum_insert hn]
    simp [start,shift,Ne.symm h,he,max_eq_right (hw e),max_eq_right (add_nonneg ht.le (hw e)),
      add_assoc]

end EdenRace
end
