import RectCore

/-! Decompose a walk into successive first exits in the sup norm. An arbitrary
remainder after the last exit is permitted. The route never has to be optimal. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths
open scoped Topology
noncomputable section
namespace EdenRect
set_option autoImplicit false
set_option maxHeartbeats 2400000
set_option maxRecDepth 8192
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

def Away (m : ℕ) (x y : Vertex) : Prop :=
  y.1 ≤ x.1-m ∨ x.1 + m ≤ y.1 ∨ y.2 ≤ x.2-m ∨ x.2+m ≤ y.2

theorem step_stays {L : ℕ} {x p : Vertex} (hp : ¬Away L x p) (d : Step) :
    d.edge p ∈ square L x ∧ Inside L x (p+d.delta) := by
  rw [square_step]
  unfold Away at hp
  cases d <;> simp only [Inside, Step.delta, Prod.fst_add, Prod.snd_add] <;> omega

theorem cut {L : ℕ} (hl : 0 < L) (x p : Vertex) (ds : List Step)
    (h : ¬Away L x p) (e : Away L x (p + displacement ds)) :
    ∃ (v : Exit L) (a b : List Step), ds = a ++ b ∧
      Allowed (square L x) p (x + v.val) a := by
  induction ds generalizing p with
  | nil => exact (h (by simpa using e)).elim
  | cons d ds ih =>
    obtain ⟨ok,hi⟩ := step_stays h d
    rw [displacement_cons,← add_assoc] at e
    have lift (y : Vertex) (a : List Step)
        (ha : Allowed (square L x) (p+d.delta) y a) :
        Allowed (square L x) p y (d :: a) := by
      refine ⟨by rw [displacement_cons,← add_assoc,ha.1],?_⟩
      intro f hf
      rcases List.mem_cons.mp hf with rfl|ht
      · exact ok
      · exact ha.2 _ ht
    by_cases he : Away L x (p+d.delta)
    · have hv : p + d.delta - x ∈ boundary L := by
        simp only [boundary, Finset.mem_sdiff, box_mem, Prod.fst_sub, Prod.snd_sub]
        unfold Away at he
        unfold Inside at hi
        omega
      refine ⟨⟨_,hv⟩, [d],ds,rfl,lift _ [] ?_⟩
      change Allowed _ _ (x + (p+d.delta-x)) []
      rw [add_sub_cancel]
      simp [Allowed,bonds]
    · obtain ⟨v,a,b,rfl,ha⟩ := ih _ he e
      exact ⟨v,d::a,b,rfl,lift _ _ ha⟩

abbrev Schedule (L k : ℕ) := Fin k → Exit L

def Loc (x : Vertex) {L : ℕ} (v : Exit L) := x + v.val

def Route (L : ℕ) (x : Vertex) : (k : ℕ) → Schedule L k → List Step → Prop
  | 0, _, _ => True
  | k+1, f, ds => ∃ a b, ds = a ++ b ∧ Allowed (square L x) x (Loc x (f 0)) a ∧
      Route L (Loc x (f 0)) k (fun i => f i.succ) b

theorem schedule_exists {L : ℕ} (hl : 0 < L) (k : ℕ) (x : Vertex) (ds : List Step)
    (hf : Away (k*L) x (x+displacement ds)) : ∃ f, Route L x k f ds := by
  induction k generalizing x ds with
  | zero => exact ⟨Fin.elim0, trivial⟩
  | succ k ih =>
    rw [Nat.succ_mul] at hf
    have hfar : Away L x (x + displacement ds) := by
      unfold Away at *
      omega
    obtain ⟨v,a,b,rfl,hv⟩ := cut hl x x ds (by unfold Away; omega) hfar
    rw [displacement_append,← add_assoc,hv.1] at hf
    have hrest : Away (k*L) (x+v.val) (x+v.val+displacement b) := by
      have hx := box_mem.mp (Finset.mem_sdiff.mp v.property).1
      unfold Away at hf ⊢
      simp only [Prod.fst_add, Prod.snd_add] at hf ⊢
      omega
    obtain ⟨g,hg⟩ := ih _ b hrest
    refine ⟨Fin.cons v g, ?_⟩
    simp only [Route, Fin.cons_zero, Fin.cons_succ, Loc]
    exact ⟨a,b,rfl,hv,hg⟩

theorem schedule_count {L : ℕ} (hl : 0 < L) (k : ℕ) :
    Fintype.card (Schedule L k) = (8*L)^k := by
  rw [Fintype.card_fun, Fintype.card_fin, shell_size L hl]

end EdenRect
#print axioms EdenRect.schedule_exists
#print axioms EdenRect.schedule_count
