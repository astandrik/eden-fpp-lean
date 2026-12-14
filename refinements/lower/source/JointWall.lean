import Links

/-! Synchronize the box exploration and the height process using one clock per
boundary edge. A wall arrow that has no physical partner gets a unique auxiliary clock. -/
open OAI.PlanarFPP EdenLower EdenRace Finset
noncomputable section
namespace EdenJoint
set_option maxHeartbeats 650000

variable {N n : ℕ} {H : Starts (Rows N)}
open scoped Classical

def nextH (z : Joint H n) (e : Wire H n) : Ht N :=
  if p : ∃ t, wire z t = e then move (ht z) p.choose.val else ht z

def nextB (z : Joint H n) (e : Wire H n) : Set Vertex :=
  {x | x ∈ seen z ∨ (GraphAt H n).exit (seen z) e x}

theorem nextH_wire (z : Joint H n) (t : ↥(marks (ht z))) :
    nextH z (wire z t) = move (ht z) t.val := by
  have p : ∃ j, wire z j = wire z t := ⟨_,rfl⟩
  rw [nextH,dif_pos p,wire_inj z p.choose_spec]

theorem nextH_mono (z : Joint H n) (e : Wire H n) : ht z ≤ nextH z e := by
  rw [nextH]
  split
  next p => exact move_mono p.choose.val p.choose.property
  next => exact le_rfl

theorem next_valid (z : Joint H n) (e : Wire H n) (live : ¬doneAt z) :
    Valid H n (nextH z e) (nextB z e) := by
  refine ⟨le_trans z.property.lower (nextH_mono z e),?_,Or.inl z.property.orig,?_,?_⟩
  · intro i
    rw [nextH]
    split
    next p => exact move_upper live _ p.choose.property i
    next => exact z.property.upper i
  · intro x hx
    rcases hx with old|⟨_,v,_,a⟩
    · exact z.property.box _ old
    · obtain ⟨s,b⟩ := arc_iff.mp a
      exact (ends b).1
  · intro x hx
    by_cases ok : Covered (ht z) x
    · exact le_trans ok (nextH_mono z e _)
    · rcases hx with old|out
      · exact (ok (z.property.cover _ old)).elim
      obtain ⟨t,a,eq⟩ := exit_uses_mark out ok
      rw [← wire_of_needs a,nextH_wire]
      exact eq.ge

def nextOf (z : Joint H n) (e : Wire H n) (p : ¬doneAt z) : Joint H n := by
  refine ⟨(nextH z e, nextB z e),?_⟩
  exact next_valid z e p

def advance (z : Joint H n) (e : Wire H n) : Joint H n :=
  if p : ¬doneAt z then nextOf z e p else z

theorem advance_ht {z : Joint H n} (live : ¬doneAt z) (e : Wire H n) :
    ht (advance z e) = nextH z e := by
  rw [advance,dif_pos live]; rfl

theorem expand (z : Joint H n) (live : ¬doneAt z) (e : Wire H n) (_ : e ∈ active z) :
    (GraphAt H n).Expand (seen z) e (seen (advance z e)) := by
  rw [advance,dif_pos live]
  exact fun _ ↦ Iff.rfl

theorem project (z : Joint H n) (live : ¬doneAt z) (f : Ht N → ℝ) :
    (∑ e ∈ active z, (f (ht (advance z e)) - f (ht z))) = wall 1 (ht z) f := by
  let P := univ.image (wire z)
  have sub : P ⊆ active z := by
    intro e he
    obtain ⟨t,_,rfl⟩ := mem_image.mp he
    exact wire_mem z t
  have zero : ∀ e ∈ active z, e ∉ P → f (ht (advance z e)) - f (ht z) = 0 := by
    intro e _ hn
    have ne : ¬∃ t, wire z t = e := by simpa [P] using hn
    rw [advance_ht live,nextH,dif_neg ne,sub_self]
  rw [← sum_subset sub zero,← marks_sum]
  unfold P
  rw [sum_image (wire_inj z).injOn]
  simp only [advance_ht live,nextH_wire]
  exact sum_attach (marks (ht z)) (fun e ↦ f (move (ht z) e) - f (ht z))

/-- All short walks of length at most n+k live in the box. Its row projection
is injective on the physical part of the box and includes the origin. -/
theorem realization (n k : ℕ) (H : Starts (Rows (n+k))) :
    Realization 1 n k H :=
  box_realization 1 H le_rfl (initial H n) seen ht active advance rfl
    (fun z ↦ z.property.orig) front expand project

end EdenJoint
end

#check (EdenJoint.realization :
  ∀ n k : ℕ, ∀ H : EdenLower.Starts (ZMod (2*(n+k)+13)),
    EdenLower.Realization 1 n k H)
#print axioms EdenJoint.next_valid
#print axioms EdenJoint.project
#print axioms EdenJoint.realization
