import UpperLocal

/-! A selected arrow starts at a concrete reached point. The policy may discard any
representatives. No assumption on which displacements it chooses is needed. -/
open Set MeasureTheory Real Filter OAI.PlanarFPP EdenAxis
open AhlbergHoffman.Strict.Improvement.EntropyTensorization
noncomputable section
namespace EdenUpper

structure Move where
  src : Vertex
  dir : Step
  deriving DecidableEq

def Move.dst (a : Move) := a.src + a.dir.delta
def Move.edge (a : Move) := a.dir.edge a.src

lemma Move.same_edge {a b : Move} (he : a.edge = b.edge) :
    a = b ∨ (a.src = b.dst ∧ a.dst = b.src) := by
  obtain ⟨⟨x,y⟩,s⟩ := a
  obtain ⟨⟨u,v⟩,r⟩ := b
  cases s <;> cases r <;>
    simp [Move.edge,Move.dst,Step.edge,Step.delta,Prod.ext_iff] at * <;> omega

/-- Static time to q from a set of representatives. -/
def time (q : Vertex) (B : Set Vertex) (w : Sample) :=
  ⨅ x : B, passageTime (weights w) x.val q

lemma time_meas (q : Vertex) (B : Set Vertex) : Measurable (time q B) :=
  Measurable.iInf fun x : B ↦ measurable_passageTime
    (τ := fun e w ↦ weights w e) (fun e ↦ measurable_const.max (measurable_pi_apply e)) x.val q

lemma time_nonneg (q : Vertex) {B : Set Vertex} (hb : B.Nonempty) (w : Sample) :
    0 ≤ time q B w := by
  have : Nonempty B := hb.to_subtype
  exact le_ciInf fun _ ↦ passageTime_nonneg _ (fun _ ↦ le_max_left _ _) _ _

lemma time_le (q : Vertex) {B : Set Vertex} {v : Vertex} (hv : v ∈ B) (w : Sample) :
    time q B w ≤ passageTime (weights w) v q := by
  refine ciInf_le (f := fun x : B ↦ passageTime (weights w) x.val q) ?_ ⟨v,hv⟩
  refine ⟨0,?_⟩
  rintro _ ⟨x,rfl⟩
  exact passageTime_nonneg _ (fun _ ↦ le_max_left _ _) _ _

lemma le_time (q : Vertex) {B : Set Vertex} (hb : B.Nonempty) (w : Sample)
    (c : ℝ) (h : ∀ v ∈ B, ∀ ds, v + displacement ds = q → c ≤ pathCost (weights w) v ds) :
    c ≤ time q B w := by
  have : Nonempty B := hb.to_subtype
  refine le_ciInf fun v ↦ le_csInf (path_costs_nonempty _ _ _) ?_
  rintro _ ⟨ds,hd,rfl⟩
  exact h v.val v.property ds hd

lemma time_path (q : Vertex) {B : Set Vertex} {v : Vertex} (hv : v ∈ B) (w : Sample)
    (ds : List Step) (hd : v + displacement ds = q) :
    time q B w ≤ pathCost (weights w) v ds :=
  (time_le q hv w).trans (passageTime_le_cost _ (fun _ ↦ le_max_left _ _) _ _ ds hd)

lemma time_antitone (q : Vertex) {B C : Set Vertex} (hc : C.Nonempty) (h : C ⊆ B)
    (w : Sample) : time q B w ≤ time q C w :=
  le_time q hc w _ fun _ hv ds hd ↦ time_path q (h hv) w ds hd

variable {E : Type} {a : E → Move} {B : Set Vertex}
    {i : E} {t : ℝ} {w z : Sample}

lemma inactive (src : ∀ j, (a j).src ∈ B) {v : Vertex} (s : Step)
    (hv : v ∉ B) (hx : v + s.delta ∉ B) : s.edge v ∉ Set.range (fun j ↦ (a j).edge) := by
  rintro ⟨j,hj⟩
  rcases Move.same_edge (a := a j) (b := ⟨v,s⟩) hj with h|h
  · have hh := src j
    rw [h] at hh
    exact hv hh
  · exact hx (h.1 ▸ src j : (⟨v,s⟩ : Move).dst ∈ B)

/-- Every walk is unchanged until it meets B or can be replaced by its suffix after
the last visit to B. The first arrow of that suffix costs at most an extra t. -/
lemma suffix (src : ∀ j, (a j).src ∈ B) (ht : 0 < t)
    (change : Change (fun j ↦ (a j).edge) i t w z)
    (q v : Vertex) (ds : List Step) (hd : v + displacement ds = q) :
    time q B z ≤ t + pathCost (weights w) v ds ∨
      (v ∉ B ∧ pathCost (weights z) v ds = pathCost (weights w) v ds) := by
  induction ds generalizing v with
  | nil =>
    by_cases hv : v ∈ B
    · exact .inl ((time_path q hv z [] hd).trans (by simpa [pathCost] using ht.le))
    · exact .inr ⟨hv,rfl⟩
  | cons s ds ih =>
    have last := hd
    rw [displacement_cons,← add_assoc] at last
    rcases ih (v + s.delta) last with h|⟨hx,h⟩
    · refine .inl (h.trans (add_le_add_right ?_ _))
      rw [pathCost]
      exact le_add_of_nonneg_left (le_max_left _ _)
    by_cases hv : v ∈ B
    · refine .inl ((time_path q hv z (s::ds) hd).trans ?_)
      rw [pathCost,pathCost,h,← add_assoc]
      exact add_le_add_left (change.increase _) _
    · refine .inr ⟨hv,?_⟩
      rw [pathCost,pathCost,h,change.fixed _ (inactive src s hv hx)]

theorem time_step (src : ∀ j, (a j).src ∈ B) (ht : 0 < t)
    (change : Change (fun j ↦ (a j).edge) i t w z)
    (q : Vertex) {C : Set Vertex} (hc : C.Nonempty) (keep : C ⊆ insert (a i).dst B) :
    time q B z ≤ t + time q C w := by
  rw [add_comm,← sub_le_iff_le_add]
  refine le_time q hc w _ fun v hv ds hd ↦ ?_
  rw [sub_le_iff_le_add,add_comm]
  rcases suffix src ht change q v ds hd with done|⟨hn,cost⟩
  · exact done
  have he : v = (a i).dst := (keep hv).resolve_right hn
  subst v
  have last : (a i).src + displacement ((a i).dir :: ds) = q := by
    rw [displacement_cons,← add_assoc]
    exact hd
  refine (time_path q (src i) z _ last).trans ?_
  rw [pathCost]
  exact add_le_add change.winner cost.le

end EdenUpper
end
