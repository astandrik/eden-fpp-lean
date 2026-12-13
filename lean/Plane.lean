import Mathlib

/-! Local geometry for the 13-residue comparison.
The finite graph checker supplies the support inclusion for each move.
A frame labels actual vertices. Its changes never move a physical site. -/
namespace EdenPlane
set_option autoImplicit false

abbrev Vertex := ℤ × ℤ
abbrev Cell := ℤ × ZMod 13

structure Frame where
  front : ℤ
  offset : ZMod 13
  flip : Bool

inductive Dir where
  | east | west | up | down
  deriving DecidableEq

def orient (f : Frame) (u : ZMod 13) : ZMod 13 :=
  if f.flip then -u else u

def project (f : Frame) (v : Vertex) : Cell :=
  (f.front - v.1, f.offset + orient f (v.2 : ZMod 13))

/-- Coordinates in a new frame, including a possible advance by one column. -/
def relabel (f g : Frame) (u : Cell) : Cell :=
  (u.1 + (g.front - f.front), g.offset + orient g (orient f (u.2 - f.offset)))

def step (f : Frame) (v : Vertex) (d : Dir) : Vertex :=
  match d with
  | .east => (v.1+1,v.2)
  | .west => (v.1-1,v.2)
  | .up => (v.1,v.2 + if f.flip then -1 else 1)
  | .down => (v.1,v.2 - if f.flip then -1 else 1)

def target (u : Cell) (d : Dir) : Cell :=
  match d with
  | .east => (u.1-1,u.2)
  | .west => (u.1+1,u.2)
  | .up => (u.1,u.2+1)
  | .down => (u.1,u.2-1)

def Near (v w : Vertex) : Prop :=
  |w.1-v.1| + |w.2-v.2| = 1

theorem orient_twice (f : Frame) (u : ZMod 13) : orient f (orient f u) = u := by
  cases h : f.flip <;> simp [orient,h]

theorem relabel_project (f g : Frame) (v : Vertex) :
    relabel f g (project f v) = project g v := by
  apply Prod.ext
  · simp only [relabel,project]
    omega
  · simp [relabel,project,orient_twice]

theorem relabel_injective (f g : Frame) : Function.Injective (relabel f g) := by
  apply Function.LeftInverse.injective (g := relabel g f)
  intro u
  apply Prod.ext
  · simp only [relabel]
    omega
  · simp [relabel,orient_twice]

theorem neighbor (f : Frame) (v : Vertex) (d : Dir) : Near v (step f v d) := by
  cases d <;> cases h : f.flip <;> simp [Near,step,h]

theorem project_step (f : Frame) (v : Vertex) (d : Dir) :
    project f (step f v d) = target (project f v) d := by
  cases d <;> cases h : f.flip <;> apply Prod.ext <;>
    simp [project,step,target,orient,h] <;> ring

theorem step_injective (f : Frame) (v : Vertex) : Function.Injective (step f v) := by
  intro d e h
  cases d <;> cases e <;> cases he : f.flip <;> simp [step,he] at h ⊢ <;> omega

/-- A set of retained labels has witnesses among the reached vertices. -/
def Supported (f : Frame) (A : Set Cell) (R : Set Vertex) : Prop :=
  A ⊆ project f '' R

theorem representatives {f : Frame} {A : Set Cell} {R : Set Vertex}
    (h : Supported f A R) :
    ∃ r : A → Vertex, Function.Injective r ∧ ∀ u, r u ∈ R ∧ project f (r u) = u.val := by
  have hex : ∀ u : A, ∃ v, v ∈ R ∧ project f v = u.val := fun u => h u.property
  choose r hr he using hex
  refine ⟨r,?_,fun u => ⟨hr u,he u⟩⟩
  intro u w hw
  exact Subtype.ext ((he u).symm.trans ((congrArg (project f) hw).trans (he w)))

/-- Two distinct source-direction pairs use different directed bonds,
even when the two arrival labels agree. -/
theorem distinct_arrows (f : Frame) {A : Set Cell} (r : A → Vertex)
    (hr : ∀ u, project f (r u) = u.val) :
    Function.Injective (fun a : A × Dir => (r a.1, step f (r a.1) a.2)) := by
  rintro ⟨u,d⟩ ⟨w,e⟩ h
  obtain ⟨hs,ht⟩ := Prod.mk.inj h
  have hlabel : u = w :=
    Subtype.ext ((hr u).symm.trans ((congrArg (project f) hs).trans (hr w)))
  subst w
  exact Prod.ext rfl (step_injective f (r u) ht)

/-- The state used after the horizontal startup, at any terminal height. -/
theorem seed (y : ℤ) {R : Set Vertex}
    (row : ∀ i : ℤ, 0 ≤ i → i ≤ 4 → (i,y) ∈ R) :
    Supported ⟨4, -(y : ZMod 13), false⟩
      {u | 0 ≤ u.1 ∧ u.1 ≤ 4 ∧ u.2 = 0} R := by
  rintro ⟨i,j⟩ ⟨hi,hi',hj⟩
  change j = 0 at hj
  subst j
  change 0 ≤ i at hi
  change i ≤ 4 at hi'
  refine ⟨(4-i,y),row _ (by omega) (by omega),?_⟩
  simp [project,orient]

theorem advance (f g : Frame) (u : Cell) (hu : u.1 = 0)
    (h : g.front = f.front + 1) :
    (relabel f g (target u .east)).1 = 0 ∧
      ∀ a : Cell, (relabel f g a).1 = a.1 + 1 := by
  simp [target,relabel,h,hu]

/-- A common frame for every surviving label, including all optional bits.
The support inclusion is supplied by the integer checker for each transition. -/
theorem lift {f g : Frame} {A B : Set Cell} {R : Set Vertex}
    (h : Supported f A R) {v : Vertex} (d : Dir)
    (keep : B ⊆ relabel f g '' (insert (target (project f v) d) A)) :
    Supported g B (insert (step f v d) R) := by
  intro t ht
  obtain ⟨a,ha,rfl⟩ := keep ht
  rcases Set.mem_insert_iff.mp ha with hnew | hold
  · subst a
    refine ⟨step f v d,Set.mem_insert _ _,?_⟩
    rw [← project_step, relabel_project]
  · obtain ⟨w,hw,rfl⟩ := h hold
    exact ⟨w,Set.mem_insert_of_mem _ hw,(relabel_project f g w).symm⟩

/-- Representatives are chosen before the arrow and the successor are known.
The assertion holds simultaneously for all allowed source-direction pairs. -/
theorem realization {f : Frame} {A : Set Cell} {R : Set Vertex}
    (h : Supported f A R) :
    ∃ r : A → Vertex,
      (∀ u, r u ∈ R ∧ project f (r u) = u.val) ∧
      Function.Injective (fun a : A × Dir => (r a.1, step f (r a.1) a.2)) ∧
      ∀ (u : A) (d : Dir) (g : Frame) (B : Set Cell),
        B ⊆ relabel f g '' (insert (target u.val d) A) →
        Near (r u) (step f (r u) d) ∧
        Supported g B (insert (step f (r u) d) R) := by
  obtain ⟨r,_,hr⟩ := representatives h
  refine ⟨r,hr,distinct_arrows f r (fun u => (hr u).2),?_⟩
  intro u d g B keep
  refine ⟨neighbor _ _ _,lift h d ?_⟩
  rwa [(hr u).2]

end EdenPlane
