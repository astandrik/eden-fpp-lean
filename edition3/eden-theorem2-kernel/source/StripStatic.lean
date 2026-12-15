import UpperPair
import MirrorReach

/-! A capped value for a set of starting vertices and an arbitrary subset
of allowed undirected edges. A constant fallback makes the family nonempty
even if there is no admissible route from any of the representatives. -/
noncomputable section
namespace EdenStrip.Static
open Set MeasureTheory OAI.PlanarFPP EdenAxis EdenUpper EdenGammaPaths
open AhlbergHoffman.Strict.Improvement.EntropyTensorization
local instance : IsProbabilityMeasure EdenAxis.law := exponentialProductLaw_environment.probability
set_option maxHeartbeats 2600000
set_option maxRecDepth 8192

variable {S : Set Edge} {q : Vertex} {B C : Set Vertex} {N : ℕ}

abbrev Job (S : Set Edge) (q : Vertex) (B : Set Vertex) :=
  Option {d : Vertex × List Step // d.1 ∈ B ∧ Allowed S d.1 q d.2}

def expense (N : ℕ) (w : Sample) : Job S q B → ℝ
  | none => N
  | some d => pathCost (weights w) d.val.1 d.val.2

def cost (S : Set Edge) (q : Vertex) (N : ℕ) (B : Set Vertex) (w : Sample) :=
  ⨅ d : Job S q B, expense N w d

theorem le_cost (w : Sample) {v : ℝ} (fallback : v ≤ N)
    (le : ∀ p ∈ B, ∀ ds, Allowed S p q ds → v ≤ pathCost (weights w) p ds) :
    v ≤ cost S q N B w := by
  apply le_ciInf
  rintro (_|d)
  · exact fallback
  · exact le d.val.1 d.property.1 d.val.2 d.property.2

theorem nonneg (w : Sample) : 0 ≤ cost S q N B w :=
  le_cost _ (Nat.cast_nonneg _) fun _ _ _ _ ↦ pathCost_nonneg (fun _ ↦ le_max_left ..) _ _

theorem le_job (N : ℕ) (w : Sample) (j : Job S q B) : cost S q N B w ≤ expense N w j := by
  refine ciInf_le ?_ j
  refine ⟨0, ?_⟩
  rintro _ ⟨(_|d),rfl⟩
  · exact Nat.cast_nonneg _
  · exact pathCost_nonneg (fun _ ↦ le_max_left ..) _ _

theorem le_cap (w : Sample) : cost S q N B w ≤ N := le_job N w none

theorem le_path (w : Sample) {p : Vertex} (hp : p ∈ B) {ds : List Step}
    (hd : Allowed S p q ds) : cost S q N B w ≤ pathCost (weights w) p ds :=
  le_job N w (some ⟨(p,ds),hp,hd⟩)

theorem at_target (w : Sample) (hq : q ∈ B) : cost S q N B w = 0 := by
  refine le_antisymm ?_ (nonneg w)
  have he : Allowed S q q [] := by simp [Allowed,bonds]
  exact le_path w hq he

theorem singleton {x : Vertex} (reach : ∃ ds, Allowed S x q ds) (w : Sample) :
    cost S q N {x} w = min (N:ℝ) (restricted S x q w) := by
  have : Nonempty {ds // Allowed S x q ds} := nonempty_subtype.mpr reach
  refine le_antisymm (le_min (le_cap w) (le_ciInf fun d ↦ le_path w (Set.mem_singleton x) d.property)) ?_
  apply le_cost w (min_le_left ..)
  rintro p rfl ds hd
  exact (min_le_right ..).trans (restricted_le_cost hd w)

theorem mono (sub : C ⊆ B) (w : Sample) : cost S q N B w ≤ cost S q N C w :=
  le_cost w (le_cap w) fun _ hp _ hd ↦ le_path w (sub hp) hd

theorem measurable_cost (S : Set Edge) (q : Vertex) (N : ℕ) (B : Set Vertex) :
    Measurable (cost S q N B) := by
  unfold cost
  apply Measurable.iInf
  rintro (_|d)
  · exact measurable_const
  · exact measurable_pathCost (τ := fun e w ↦ weights w e)
      (fun e ↦ measurable_const.max (measurable_pi_apply e)) _ _

theorem cost_bm (S : Set Edge) (q : Vertex) (N : ℕ) (B : Set Vertex) :
    BM (cost S q N B) :=
  BM.of_bounds (measurable_cost S q N B) (a:=0) (b:=N) fun w ↦ ⟨nonneg w,le_cap w⟩

variable {E : Type} {a : E → Move} {i : E} {t : ℝ} {w z : Sample}

theorem suffix (src : ∀ j, (a j).src ∈ B) (ht : 0 < t)
    (change : Change (fun j ↦ (a j).edge) i t w z)
    (N : ℕ) (v : Vertex) (ds : List Step) (hd : Allowed S v q ds) :
    cost S q N B z ≤ t + pathCost (weights w) v ds ∨
      (v ∉ B ∧ pathCost (weights z) v ds = pathCost (weights w) v ds) := by
  induction ds generalizing v with
  | nil =>
    by_cases hv : v ∈ B
    · exact .inl ((le_path z hv hd).trans (by simpa [pathCost] using ht.le))
    · exact .inr ⟨hv,rfl⟩
  | cons s ds ih =>
    have last : Allowed S (v + s.delta) q ds := by
      refine ⟨?_,fun e he ↦ hd.2 e (by rw [bonds];exact List.mem_cons_of_mem _ he)⟩
      rw [add_assoc, ← displacement_cons]
      exact hd.1
    rcases ih (v + s.delta) last with h|⟨hx,h⟩
    · refine .inl (h.trans (add_le_add_right ?_ _))
      rw [pathCost]
      exact le_add_of_nonneg_left (le_max_left _ _)
    by_cases hv : v ∈ B
    · refine .inl ((le_path z hv hd).trans ?_)
      rw [pathCost,pathCost,h,← add_assoc]
      exact add_le_add_left (change.increase _) _
    · refine .inr ⟨hv,?_⟩
      rw [pathCost,pathCost,h,change.fixed _ (inactive src s hv hx)]

theorem change_step (src : ∀ j, (a j).src ∈ B) (ht : 0 < t)
    (change : Change (fun j ↦ (a j).edge) i t w z)
    (legal : (a i).edge ∈ S) (keep : C ⊆ insert (a i).dst B) :
    cost S q N B z ≤ t + cost S q N C w := by
  rw [add_comm,← sub_le_iff_le_add]
  refine le_cost w ((sub_le_self _ ht.le).trans (le_cap z)) ?_
  intro v hv ds hd
  rw [sub_le_iff_le_add,add_comm]
  rcases suffix src ht change N v ds hd with done|⟨hn,c⟩
  · exact done
  have he : v = (a i).dst := (keep hv).resolve_right hn
  subst v
  have last : Allowed S (a i).src q ((a i).dir :: ds) := by
    constructor
    · rw [displacement_cons,← add_assoc]
      exact hd.1
    · intro e mem
      rw [bonds,List.mem_cons] at mem
      rcases mem with rfl|mem
      · exact legal
      · exact hd.2 _ mem
  refine (le_path z (src i) last).trans ?_
  rw [pathCost]
  exact add_le_add change.winner c.le

end EdenStrip.Static
end

#print axioms EdenStrip.Static.singleton
#print axioms EdenStrip.Static.change_step
