import Q7Geometry

/-! Both support invariants are hereditary under every permitted physical
update. The external supporter of a front cluster may be a rear-only row.
Its extra witness is what allows the atom test on the opposite side. -/
noncomputable section
namespace EdenQuad.Phys
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 18000

variable {T L : ℕ} {f : Field} {x y z t u : ℤ}

theorem Allowed.gaps (a : Allowed T f y x) (h : Gaps T f) :
    Gaps T (changed f y x) := by
  intro t p ne ok
  by_cases new : p y ∧ (f y).h ≤ t
  · obtain ⟨py,lo⟩ := new
    have changedHole := (ok y py).2
    rw [changed_here] at changedHole
    have jump : (f y).h+1 < x ∧ t < x := by
      have miss := a.missing
      unfold hole at changedHole
      unfold Row.owns at miss changedHole
      unfold amend rise repaired east at changedHole
      split_ifs at changedHole <;> simp at changedHole <;> omega
    by_cases rest : ∃ v, p v ∧ v ≠ y
    · obtain ⟨i,j,⟨pi,_⟩,out,n,high⟩ := h t (fun v ↦ p v ∧ v ≠ y) rest
        (by
          rintro v ⟨pv,vy⟩
          have hv := ok v pv
          rw [changed_other vy] at hv
          exact hv)
      have jy : j ≠ y := by rintro rfl; omega
      exact ⟨i,j,pi,fun pj ↦ out ⟨pj,jy⟩,n,high.trans_le (a.increase j)⟩
    · obtain ⟨j,n,q⟩ := a.2.2.resolve_left (not_le.mpr jump.1)
      exact ⟨y,j,py,fun pj ↦ rest ⟨j,pj,near_ne n⟩,n,
        jump.2.trans_le ((own_le q).trans (a.increase j))⟩
  · obtain ⟨i,j,pi,pj,n,high⟩ := h t p ne (by
      intro v pv
      have hv := ok v pv
      refine ⟨hv.1,?_,fun q ↦ hv.2.2 (a.retains _ _ q)⟩
      by_cases vy : v = y
      · subst v; exact lt_of_not_ge (fun ht ↦ new ⟨pv,ht⟩)
      rw [changed_other vy] at hv
      exact hv.2.1)
    exact ⟨i,j,pi,pj,n,high.trans_le (a.increase j)⟩

theorem Allowed.keep_backup (a : Allowed T f y x) (hz : z ≠ y)
    (old : backup T f u z) : backup T (changed f y x) u z := by
  unfold backup
  rw [changed_other hz]
  intro m
  obtain ⟨w,n,ne,h⟩ := old m
  exact ⟨w,n,ne,by linarith only [h,a.increase w]⟩

theorem becomes_rear (h : (changed f y x y).m = 3) :
    Front (f y) ∧ (changed f y x y).h ≤ (f y).h+1 := by
  rw [changed_here] at h ⊢
  unfold Front amend rise repaired east at *
  split_ifs at * <;> simp at * <;> omega

/-- An old cluster stays supported. When its donor becomes mask 3 at
the cluster height, add that donor to the old cluster before applying
the support invariant a second time. -/
theorem Allowed.old_front (a : Allowed T f y x) (h : Supported T f)
    (t : ℤ) (p : ℤ → Prop) (ne : ∃ v, p v)
    (old : ∀ v, p v → inside T v ∧ (f v).h = t ∧ Front (f v)) :
    ∃ i j, p i ∧ ¬ p j ∧ neighbour T i j ∧ (changed f y x j).owns t ∧
      backup T (changed f y x) i j := by
  obtain ⟨i,j,pi,pj,n,held,b⟩ := h t p ne old
  by_cases jy : j = y
  · subst j
    by_cases mark : (changed f y x y).m = 3
    · obtain ⟨front,height⟩ := becomes_rear mark
      have hu := (old i pi).2.1
      by_cases eq : (f y).h = t
      · obtain ⟨r,k,pr,pk,nk,q,bk⟩ := h t (fun r ↦ p r ∨ r=y) ⟨y,Or.inr rfl⟩ (by
          rintro v (pv|rfl)
          · exact old v pv
          exact ⟨a.1,eq,front⟩)
        have ky : k ≠ y := fun e ↦ pk (Or.inr e)
        have out : ¬p k := fun e ↦ pk (Or.inl e)
        rcases pr with pr|eqr
        · exact ⟨r,k,pr,out,nk,a.retains _ _ q,a.keep_backup ky bk⟩
        subst r
        have ki : k ≠ i := by rintro rfl; exact out pi
        refine ⟨i,y,pi,pj,n,a.retains _ _ held,fun _ ↦ ⟨k,nk,ki,?_⟩⟩
        have := own_le q
        have := a.increase k
        omega
      obtain ⟨k,nk,q⟩ := h.single a.1 front
      have high := own_le q
      have low := own_le held
      have ki : k ≠ i := by rintro rfl; omega
      refine ⟨i,y,pi,pj,n,a.retains _ _ held,fun _ ↦ ⟨k,nk,ki,?_⟩⟩
      have := a.increase k
      omega
    exact ⟨i,y,pi,pj,n,a.retains _ _ held,fun q ↦ (mark q).elim⟩
  exact ⟨i,j,pi,pj,n,a.retains _ _ held,a.keep_backup jy b⟩

theorem Allowed.support (a : Allowed T f y x) (h : Supported T f) (g : Gaps T f) :
    Supported T (changed f y x) := by
  intro t p ne ok
  by_cases old : ∀ v, p v → inside T v ∧ (f v).h = t ∧ Front (f v)
  · exact a.old_front h t p ne old
  have others (v : ℤ) (pv : p v) (vy : v ≠ y) : inside T v ∧ (f v).h = t ∧ Front (f v) := by
    have hv := ok v pv
    rw [changed_other vy] at hv
    exact hv
  have py : p y := by
    by_contra no
    exact old (fun v pv ↦ others v pv (by rintro rfl; contradiction))
  have fresh : ¬ ((f y).h = t ∧ Front (f y)) := by
    intro q
    apply old
    intro v pv
    by_cases vy : v = y
    · subst v; exact ⟨a.1,q⟩
    exact others v pv vy
  have mark := (ok y py).2
  rw [changed_here] at mark
  have jump : (f y).h+1 < x ∧ t = x := by
    unfold Front at fresh mark
    unfold amend rise repaired east at mark
    split_ifs at mark <;> simp at mark <;> omega
  by_cases rest : ∃ v, p v ∧ v ≠ y
  · obtain ⟨i,j,⟨pi,_⟩,out,n,q,b⟩ := h t (fun v ↦ p v ∧ v ≠ y) rest
      (fun v pv ↦ others v pv.1 pv.2)
    have jy : j ≠ y := by rintro rfl; have := own_le q; omega
    exact ⟨i,j,pi,fun pj ↦ out ⟨pj,jy⟩,n,a.retains _ _ q,a.keep_backup jy b⟩
  · obtain ⟨j,n,q⟩ := a.2.2.resolve_left (not_le.mpr jump.1)
    have out : ¬p j := fun pj ↦ rest ⟨j,pj,near_ne n⟩
    refine ⟨y,j,py,out,n,a.retains _ _ (jump.2.symm ▸ q),a.keep_backup (near_ne n) ?_⟩
    intro rear
    obtain ⟨w,nw,hw⟩ := g.single n.1 (rear_hole rear)
    have := own_le q
    exact ⟨w,nw,by rintro rfl; omega,by omega⟩

theorem Allowed.valid (a : Allowed T f y x) (ok : Valid T L f) (pend : Below T L f) :
    Valid T L (changed f y x) := by
  refine ⟨a.fit ok pend,a.support ok.front ok.gaps,a.gaps ok.gaps,?_⟩
  intro v hv
  rw [changed_other (show v ≠ y by rintro rfl; exact hv a.1)]
  exact ok.fixed v hv

end EdenQuad.Phys
#print axioms EdenQuad.Phys.Allowed.gaps
#print axioms EdenQuad.Phys.Allowed.support
#print axioms EdenQuad.Phys.Allowed.valid
