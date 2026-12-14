import UpperFrame

/-! A finite slot check implies the planar lift. The actual representative of a
label may be chosen at each step from the entire set of reached vertices. -/
open Set OAI.PlanarFPP EdenInternal
noncomputable section
namespace EdenUpper

/-- A common frame works for every required label of the successor, including tags.
The shift d is 0 for an internal move, 1 for an advance. -/
def Supplied (s t : Finset Label) (d : ℤ) (a : Slot) : Prop :=
  ∃ u : Frame, ∀ b ∈ t, rebase d u b = a.target ∨ ∃ c ∈ s, rebase d u b = addr c

def Holds (s : Finset Label) (x : ℤ) (B : Set Vertex) (r : Frame) :=
  ∀ c ∈ s, ∃ v ∈ B, located x r (addr c) v

lemma Holds.seed {s : Finset Label} (flat : ∀ b ∈ s, b.2 = 0) (x y : ℤ) :
    Holds s (x+4) (row x y 4) ⟨y,false⟩ := by
  intro b hb
  refine ⟨(x+4-(b.1.val:ℤ),y),?_,?_⟩
  · simp only [row,mem_ofPred_eq,Nat.cast_ofNat,and_true]
    have hb' := b.1.isLt
    omega
  · simp [located,addr,Frame.act,flat b hb,sub_eq_add_neg]

lemma Holds.leader {s : Finset Label} {x : ℤ} {B : Set Vertex} {r : Frame}
    (h : Holds s x B r) (lead : ∃ c ∈ s, c.1 = 0) : ∃ v ∈ B, v.1 = x := by
  obtain ⟨c,hc,hz⟩ := lead
  obtain ⟨v,hv,loc⟩ := h c hc
  exact ⟨v,hv,by simpa [addr,hz] using loc.1⟩

lemma Holds.transfer {s t : Finset Label} {x d : ℤ} {B : Set Vertex} {r : Frame}
    {a : Slot} {v : Vertex} (h : Holds s x B r) (source : located x r (addr a.site) v)
    (ht : Supplied s t d a) : ∃ f, Holds t (x+d) (insert (a.lift r v).dst B) f := by
  obtain ⟨u,hu⟩ := ht
  refine ⟨r.comp u,?_⟩
  intro b hb
  rcases hu b hb with he | ⟨c,hc,he⟩
  · refine ⟨_,Set.mem_insert _ _,located.after ?_⟩
    rw [he]
    exact Slot.arrival source
  · obtain ⟨w,hw,loc⟩ := h c hc
    exact ⟨w,Set.mem_insert_of_mem _ hw,located.after (by rw [he]; exact loc)⟩

variable {σ S : Type} [Fintype σ] [Fintype S] [DecidableEq σ] [DecidableEq S]
  {N : Network σ S} {start : S → σ} {seed : S} {sites : σ → Finset Label}

/-- Each e records one directed arrow, so any multiplicity is expanded into
that many distinct source-and-direction pairs. All tests are local to the table. -/
structure Chart (N : Network σ S) (start : S → σ) (seed : S)
    (sites : σ → Finset Label) : Prop where
  rank : ∀ i, N.rank i < 107586808
  flat : ∀ b ∈ sites (start seed), b.2 = 0
  leader : ∀ i, ∃ b ∈ sites i, b.1 = 0
  slots : ∀ i, ∃ (m : ℕ) (a : Fin m → Slot) (tag : Fin m → σ ⊕ S),
    (∀ e, (a e).site ∈ sites i) ∧ Function.Injective a ∧ Counts N i tag ∧
    ∀ e, Sum.elim (fun j ↦ Supplied (sites i) (sites j) 0 (a e))
      (fun s ↦ Supplied (sites i) (sites (start s)) 1 (a e)) (tag e)

def represented (sites : σ → Finset Label) (x : ℤ) (i : σ) (B : Set Vertex) :=
  ∃ r, Holds (sites i) x B r

theorem Chart.lift (ch : Chart N start seed sites) : Lift N start seed (represented sites) := by
  refine ⟨ch.rank,fun x y ↦ ⟨_,Holds.seed ch.flat x y⟩,?_,?_⟩
  · rintro x i B ⟨r,h⟩
    exact h.leader (ch.leader i)
  rintro x i B ⟨r,h⟩
  obtain ⟨m,a,tag,src,inj,cnt,transfer⟩ := ch.slots i
  have reps (e : Fin m) : ∃ v ∈ B, located x r (addr (a e).site) v :=
    h _ (src e)
  choose v hv loc using reps
  let move (e : Fin m) := (a e).lift r (v e)
  refine ⟨m,move,fun e ↦ insert (move e).dst B,tag,hv,Slot.lift_injective inj loc,
    fun _ ↦ Set.Subset.rfl,cnt,?_⟩
  intro e
  have ht := transfer e
  cases he : tag e with
  | inl j =>
    rw [he] at ht
    have result := h.transfer (a := a e) (t := sites j) (d := 0) (loc e) ht
    rw [add_zero] at result
    exact result
  | inr s =>
    rw [he] at ht
    exact h.transfer (a := a e) (t := sites (start s)) (d := 1) (loc e) ht

end EdenUpper
end
