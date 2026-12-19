import RacePaths
/-! The static minimum satisfies the first-step identity for every nonnegative field.
The probabilistic input is discharged by RaceBridge. -/
open MeasureTheory ProbabilityTheory Set Real Filter
open AhlbergHoffman.Strict.Improvement.EntropyTensorization
open OAI.PlanarFPP EdenLower
open EdenTensor
noncomputable section
namespace EdenRace
variable {E V : Type} [DecidableEq E]

namespace Graph

variable (D : Graph V E)

/-- Minimum over supports of paths, without an ordering choice or tie-breaking. -/
def time (B : Set V) (w : E → ℝ) : ℝ := ⨅ p : {p // D.route B p}, price w p.val

variable {D} {A p : Finset E} {B B' : Set V}

omit [DecidableEq E] in
lemma time_le (w : E → ℝ) (hp : D.route B p) : D.time B w ≤ price w p := by
  refine ciInf_le (f := fun q : {p // D.route B p} ↦ price w q.val) ?_ ⟨p,hp⟩
  refine ⟨0,?_⟩
  rintro _ ⟨q,rfl⟩
  exact price_nonneg _ _

omit [DecidableEq E] in
lemma le_time (avail : ∃ p, D.route B p) (w : E → ℝ) (c : ℝ)
    (bound : ∀ p, D.route B p → c ≤ price w p) : c ≤ D.time B w := by
  have : Nonempty {p // D.route B p} := by obtain ⟨p,hp⟩ := avail; exact ⟨p,hp⟩
  exact le_ciInf fun p ↦ bound p.val p.property

omit [DecidableEq E] in
lemma time_nonneg (avail : ∃ p, D.route B p) (w : E → ℝ) : 0 ≤ D.time B w :=
  le_time avail w 0 fun _ _ ↦ price_nonneg _ _

omit [DecidableEq E] in
lemma time_meas [Fintype E] (D : Graph V E) (B : Set V) : Measurable (D.time B) := by
  unfold time price
  refine Measurable.iInf fun p ↦ ?_
  exact Finset.measurable_fun_sum _ fun e _ ↦ measurable_const.max (measurable_pi_apply e)

lemma shift_lower (front : D.Front B A) (avail : ∃ p, D.route B p)
    {i : E} (hi : i ∈ A) (expansion : D.Expand B i B') {t : ℝ} (ht : 0 < t)
    (w : E → ℝ) (hw : ∀ e, 0 ≤ w e) :
    t + D.time B' w ≤ D.time B (start A i t w) := by
  refine le_time avail _ _ fun p hp ↦ ?_
  obtain ⟨e,he,ha,x,hx,r⟩ := last_exit front hp
  have h := add_le_add_right (time_le w (join_after hx r expansion)) t
  rw [← price_step ha p hi ht w hw] at h
  exact h.trans (price_mono _ (Finset.insert_subset he Finset.sdiff_subset))

lemma shift_upper (front : D.Front B A) (avail : ∃ p, D.route B' p)
    {i : E} (hi : i ∈ A) (expansion : D.Expand B i B') {t : ℝ} (ht : 0 < t)
    (w : E → ℝ) (hw : ∀ e, 0 ≤ w e) :
    D.time B (start A i t w) ≤ t + D.time B' w := by
  rw [add_comm,← sub_le_iff_le_add]
  refine le_time avail _ _ fun p hp ↦ ?_
  obtain ⟨e,he,ha,x,hx,r⟩ := after_exit front expansion hp
  rw [sub_le_iff_le_add,add_comm]
  have h := time_le (start A i t w) (join_route hx r)
  rw [price_step ha p hi ht w hw] at h
  refine h.trans (add_le_add_right (price_mono w ?_) _)
  split
  · exact Finset.sdiff_subset
  next hne =>
    exact Finset.insert_subset (he.resolve_left (Ne.symm hne)) Finset.sdiff_subset

theorem shift_time (front : D.Front B A) (avail : ∃ p, D.route B p)
    (avail' : ∃ p, D.route B' p) {i : E} (hi : i ∈ A) (expansion : D.Expand B i B')
    {t : ℝ} (ht : 0 < t) (w : E → ℝ) (hw : ∀ e, 0 ≤ w e) :
    D.time B (start A i t w) = t + D.time B' w :=
  le_antisymm (shift_upper front avail' hi expansion ht w hw)
    (shift_lower front avail hi expansion ht w hw)

theorem race [Fintype E] {S : Type} [Fintype S] [DecidableEq S]
    {index : E → Edge} (inj : Function.Injective index)
    (D : Graph V E) (B : S → Set V) (A : S → Finset E) (next : S → E → S)
    (hit : S → Prop) (avail : ∀ s, ∃ p, D.route (B s) p)
    (front : ∀ s, ¬hit s → D.Front (B s) (A s))
    (expand : ∀ s, ¬hit s → ∀ i ∈ A s, D.Expand (B s) i (B (next s i))) :
    RaceLaw EdenAxis.law (rates A next) hit (fun j w ↦ D.time (B j) (read index w)) := by
  refine lattice_race inj A next hit (fun j ↦ D.time (B j)) ?_ (fun _ ↦ time_meas ..)
    (fun s ↦ time_nonneg (avail s)) ?_
  · intro s hs
    obtain ⟨_,hp⟩ := avail s
    obtain ⟨e,_,he,_⟩ := last_exit (front s hs) hp
    exact ⟨e,he⟩
  · exact fun s hs i hi _ ht w hw ↦ shift_time (front s hs) (avail _) (avail _)
      hi (expand s hs i hi) ht w hw

end Graph
end EdenRace
end
