import UpperComparison

/-! A chart on thirteen cyclic rows. All retained labels share a rotation and a
possible reflection, but their chosen representatives need not be adjacent. -/
open Set OAI.PlanarFPP
noncomputable section
namespace EdenUpper

abbrev Label := Fin 5 × ZMod 13
abbrev Address := ℤ × ZMod 13

/-- Relative horizontal displacement from the front and cyclic row. -/
def addr (s : Label) : Address := (-(s.1.val:ℤ),s.2)

structure Frame where
  shift : ZMod 13
  flip : Bool
  deriving DecidableEq

def Frame.act (r : Frame) (y : ZMod 13) := if r.flip then r.shift-y else r.shift+y

def Frame.dir (r : Frame) (s : Step) := if r.flip then reverseV s else s

def Frame.comp (r u : Frame) : Frame := ⟨r.act u.shift,r.flip != u.flip⟩

lemma Frame.apply_comp (r u : Frame) (y : ZMod 13) :
    (r.comp u).act y = r.act (u.act y) := by
  obtain ⟨k,b⟩ := r
  obtain ⟨l,c⟩ := u
  cases b <;> cases c <;> simp [Frame.comp,Frame.act] <;> ring

lemma Frame.act_inj (r : Frame) : Function.Injective r.act := by
  intro i j h
  unfold Frame.act at h
  split at h <;> simpa using h

lemma Frame.dir_inj (r : Frame) : Function.Injective r.dir := by
  suffices Function.Involutive r.dir from this.injective
  intro s
  cases h : r.flip <;> cases s <;> simp [Frame.dir,reverseV,h]

/-- View the next label in the old frame, with horizontal shift d. -/
def rebase (d : ℤ) (u : Frame) (s : Label) : Address := (d + (addr s).1,u.act s.2)

def located (x : ℤ) (r : Frame) (p : Address) (v : Vertex) :=
  v.1 = x + p.1 ∧ (v.2 : ZMod 13) = r.act p.2

lemma located.unique {x : ℤ} {r : Frame} {v : Vertex} {s t : Label}
    (hs : located x r (addr s) v) (ht : located x r (addr t) v) : s = t := by
  have he := hs.1.symm.trans ht.1
  simp only [addr,add_right_inj,neg_inj,Int.natCast_inj] at he
  exact Prod.ext (Fin.ext he) (r.act_inj (hs.2.symm.trans ht.2))

lemma located.after {x d : ℤ} {r u : Frame} {s : Label} {v : Vertex}
    (h : located x r (rebase d u s) v) : located (x+d) (r.comp u) (addr s) v := by
  simpa only [located,rebase,addr,Frame.apply_comp,add_assoc] using h

structure Slot where
  site : Label
  dir : Step
  deriving DecidableEq

def Slot.lift (a : Slot) (r : Frame) (v : Vertex) : Move := ⟨v,r.dir a.dir⟩

def Slot.target (a : Slot) : Address :=
  ((addr a.site).1 + a.dir.delta.1,a.site.2 + (a.dir.delta.2 : ZMod 13))

lemma Slot.arrival {x : ℤ} {r : Frame} {v : Vertex} {a : Slot}
    (h : located x r (addr a.site) v) : located x r a.target (a.lift r v).dst := by
  obtain ⟨s,t⟩ := a
  obtain ⟨k,b⟩ := r
  obtain ⟨hx,hy⟩ := h
  cases b <;> cases t <;>
    simp [located,addr,Slot.target,Slot.lift,Move.dst,Frame.dir,Frame.act,reverseV,Step.delta]
      at hx hy ⊢ <;> simp [hx,hy] <;> ring

lemma Slot.lift_injective {m : ℕ} {a : Fin m → Slot} {v : Fin m → Vertex}
    {x : ℤ} {r : Frame} (inj : Function.Injective a)
    (h : ∀ i, located x r (addr (a i).site) (v i)) :
    Function.Injective (fun i ↦ (a i).lift r (v i)) := by
  intro i j hmove
  have he : v i = v j := congrArg Move.src hmove
  have ht := h i
  rw [he] at ht
  have hs := ht.unique (h j)
  have hd : (a i).dir = (a j).dir := r.dir_inj (congrArg Move.dir hmove)
  apply inj
  cases hi : a i
  cases hj : a j
  simp only [hi,hj] at hs hd
  rw [hs,hd]

end EdenUpper
end
