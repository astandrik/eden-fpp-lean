import EdenPlane

/-! A square stage can start anywhere west of a given plane. Only a suffix
after the last visit to that plane needs to lie in the wall rectangle.
The transformed weights always come from the same full-plane field. -/
open MeasureTheory OAI.PlanarFPP EdenRect EdenWall EdenAxis EdenGammaPaths
noncomputable section
namespace EdenPlane
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 8192

variable {T L : ℕ}

def undoA (r : Frame) : Frame := ⟨r.base,0,false,r.neg⟩
def undoB (r : Frame) : Frame := ⟨0,r.center,r.swap,false⟩
def undo (r : Frame) : Edge → Edge := (undoB r).lift ∘ (undoA r).lift

theorem undo_inj (r : Frame) : Function.Injective (undo r) :=
  (undoB r).injective.comp (undoA r).injective

theorem undo_edge (r : Frame) (e : Edge) : undo r (r.lift e) = e := by
  rcases r with ⟨c,z,t,s⟩
  rcases e with ⟨p,b⟩
  cases t <;> cases s <;> cases b <;>
    simp [undo,undoA,undoB,Frame.lift,Frame.loc,Frame.sign,Prod.ext_iff] <;> omega

def label (T : ℕ) (r : Frame) : Chord T → Edge := fun i => undo r i.val

theorem label_inj (T : ℕ) (r : Frame) : Function.Injective (label T r) :=
  (undo_inj r).comp Subtype.val_injective

def phase (T L : ℕ) (r : Frame) (w : Sample) :=
  (plane T L).time (↑(sites T (flat T))) (EdenRace.read (label T r) w)

theorem phase_int (len : L ≤ 2*T) (r : Frame) : Integrable (phase T L r) law := by
  have h : MeasurePreserving (EdenRace.read (label T r)) law (EdenTensor.law (Chord T)) :=
    ⟨EdenRace.read_meas _, EdenRace.read_law (label_inj T r)⟩
  have ht := time_int (avail len (origin (flat_fits T)))
  exact (h.integrable_comp ht.aestronglyMeasurable).mpr ht

theorem phase_mean (T L : ℕ) (r : Frame) :
    (∫ w, phase T L r w ∂law) = crossing T L :=
  EdenRace.read_integral (label_inj T r) (EdenRace.Graph.time_meas ..)

/-- Either some suffix already connects the two planes, or the start vertex
is strictly east of the first plane and the whole walk reaches the second. -/
theorem suffix {x q c : Vertex} {ds : List Step}
    (hc : c.1 ≤ 0 ∧ c.2 = 0) (hq : (L:ℤ) ≤ q.1) (hl : 0 < L)
    (h : Allowed (square T c) x q ds) (w : Sample) :
    (plane T L).time (↑(sites T (flat T))) (project T w) ≤ pathCost (weights w) x ds ∨
    (0 < x.1 ∧ ∃ p, (plane T L).Reach p x ∧
        EdenRace.price (project T w) p ≤ pathCost (weights w) x ds) := by
  induction ds generalizing x with
  | nil =>
    have hx := h.1
    simp only [displacement_nil,add_zero] at hx
    subst x
    exact .inr ⟨by omega,∅,.target hq,by simp [EdenRace.price,pathCost]⟩
  | cons d ds ih =>
    have tail : Allowed (square T c) (x+d.delta) q ds := by
      refine ⟨by rw [add_assoc, ← displacement_cons]; exact h.1,?_⟩
      exact fun e he => h.2 _ (by simp only [EdenGammaPaths.bonds,List.mem_cons]; exact .inr he)
    rcases ih tail with done | ⟨pos,p,hp,cost⟩
    · left
      rw [pathCost]
      exact done.trans (le_add_of_nonneg_left (le_max_left _ _))
    have ha := (square_step ..).mp (h.2 (d.edge x) (by simp [EdenGammaPaths.bonds]))
    have step : d.delta.1 ≤ 1 := by cases d <;> norm_num [Step.delta]
    have inRect : d.edge x ∈ rect T := by
      rw [rect_bond]
      simp only [Inside,Prod.fst_add,Prod.snd_add] at ha pos ⊢
      omega
    let i : Chord T := ⟨d.edge x,(edges_rect ..).mpr inRect⟩
    have arc : (plane T L).arc i x (x+d.delta) := (arc_iff ..).mpr ⟨d,rfl,rfl⟩
    have walk : (plane T L).Reach (insert i p) x :=
      .step (Finset.mem_insert_self _ _) arc (hp.mono (Finset.subset_insert ..))
    have pay : EdenRace.price (project T w) (insert i p) ≤ pathCost (weights w) x (d::ds) := by
      rw [pathCost]
      exact (EdenRace.price_insert (project T w) i p).trans (add_le_add le_rfl cost)
    by_cases hx : 0 < x.1
    · exact .inr ⟨hx,_,walk,pay⟩
    have site : x ∈ sites T (flat T) := by
      obtain ⟨ax,bx,ay,by'⟩ := ((rect_bond ..).mp inRect).1
      refine mem_sites.mpr ⟨mem_nodes.mpr ⟨ax,bx,ay,by'⟩,?_⟩
      exact (le_of_not_gt hx).trans
        ((flat_fits T).2 _ (height_mem (flat_fits T).1 ay by')).1
    exact .inl ((EdenRace.Graph.time_le _ (show (plane T L).route
      (↑(sites T (flat T))) (insert i p) from ⟨x,site,walk⟩)).trans pay)

theorem phase_le {x q : Vertex} {ds : List Step} {r : Frame}
    (hl : 0 < L) (hc : r.base.1 ≤ 0 ∧ r.base.2 = 0)
    (hx : (r.loc x).1 ≤ 0) (hq : (L:ℤ) ≤ (r.loc q).1)
    (h : Allowed (square T r.center) x q ds) (w : Sample) :
    phase T L r w ≤ pathCost (weights w) x ds := by
  let W : Sample := w ∘ undo r
  have sub : Allowed (square T r.base) (r.loc x) (r.loc q) (ds.map r.turn) := by
    refine ⟨by rw [← r.finish, h.1],?_⟩
    intro e he
    rw [r.via] at he
    obtain ⟨f,hf,rfl⟩ := List.mem_map.mp he
    exact r.send_edge (h.2 _ hf)
  have pay := r.payment W x ds
  have eq : r.pull W = w := by
    funext e
    exact congrArg w (undo_edge r e)
  rw [eq] at pay
  exact ((suffix hc hq hl sub W).resolve_right fun e => (not_lt.mpr hx) e.1).trans_eq pay

end EdenPlane
#print axioms EdenPlane.phase_mean
#print axioms EdenPlane.phase_le
