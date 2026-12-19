import TriMachine

/-! Physical reached sets for the wall with zero, one or two missing sites.
Membership changes with neighbour heights even if the stored row is unchanged.
The support invariant is preserved by restricting any putative new isolated set
of leaders to the rows that did not change. -/
noncomputable section
open OAI.PlanarFPP EdenRect Finset
namespace EdenTri
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 18000

variable {T L : ℕ} {f : Field} {x y z : ℤ}

def occupied (T : ℕ) (f : Field) (y x : ℤ) : Prop :=
  x ≤ (f y).h ∧ ((f y).owns x ∨ ∀ z, neighbour T y z → x ≤ (f z).h)

def sites (T : ℕ) (f : Field) : Finset Vertex := by
  classical
  exact (nodes T).filter (fun p ↦ occupied T f p.2 p.1)

theorem mem_sites {p : Vertex} :
    p ∈ sites T f ↔ p ∈ nodes T ∧ occupied T f p.2 p.1 := by
  classical
  exact mem_filter

theorem Row.owns.le {i : Row} (h : i.owns x) : x ≤ i.h := by
  unfold Row.owns at h
  omega

theorem owns_occupied (h : (f y).owns x) : occupied T f y x :=
  ⟨h.le,Or.inl h⟩

theorem head_occupied : occupied T f y (f y).h := owns_occupied (Or.inl rfl)

theorem valid_zero (fok : Valid T L f) (hy : inside T y) (le : x ≤ 0) :
    occupied T f y x := by
  obtain ⟨h,_,_,_,_⟩ := fok.1 y hy
  exact ⟨le.trans h, Or.inr fun z nz ↦ le.trans (fok.1 z nz.1).1⟩

theorem neighbour.symm (h : neighbour T y z) (hy : inside T y) : neighbour T z y :=
  ⟨hy,by obtain ⟨_,r⟩ := h; omega⟩

theorem neighbour.ne (h : neighbour T y z) : z ≠ y := by
  obtain ⟨_,h⟩ := h
  omega

theorem outside_donor (h : neighbour T y z) (hy : inside T y)
    (low : (f y).h < x) (hz : occupied T f z x) : (f z).owns x := by
  exact hz.2.resolve_right (fun b ↦ low.not_ge (b y (h.symm hy)))

theorem Supported.single (h : Supported T f) (hy : inside T y) (m : (f y).m ≠ 0) :
    ∃ z, neighbour T y z ∧ (f z).owns (f y).h := by
  obtain ⟨u,z,hu,_,n,k⟩ := h (f y).h (fun u ↦ u=y) ⟨y,rfl⟩
    (by rintro _ rfl; exact ⟨hy,rfl,m⟩)
  change u = y at hu
  subst u
  exact ⟨z,n,k⟩

def amend (i : Row) (x : ℤ) : Row :=
  if i.h < x then rise i x
  else if x = i.h - 2 then ⟨i.h,1⟩ else ⟨i.h,0⟩

def changed (f : Field) (y x : ℤ) := Function.update f y (amend (f y) x)

@[simp] theorem changed_here : changed f y x y = amend (f y) x := by
  simp [changed]

theorem changed_other (h : z ≠ y) : changed f y x z = f z :=
  Function.update_of_ne h _ _

def Allowed (T : ℕ) (f : Field) (y x : ℤ) : Prop :=
  inside T y ∧ ¬ occupied T f y x ∧
    (x ≤ (f y).h + 1 ∨ ∃ z, neighbour T y z ∧ (f z).owns x)

theorem Allowed.missing (a : Allowed T f y x) : ¬ (f y).owns x :=
  fun h ↦ a.2.1 (owns_occupied h)

theorem Allowed.increase (_a : Allowed T f y x) (u : ℤ) :
    (f u).h ≤ (changed f y x u).h := by
  by_cases e : u = y
  · subst u
    rw [changed_here]
    unfold amend rise
    split_ifs <;> simp <;> omega
  · rw [changed_other e]

theorem Allowed.retains (a : Allowed T f y x) (u t : ℤ)
    (h : (f u).owns t) : (changed f y x u).owns t := by
  by_cases e : u = y
  · subst u
    rw [changed_here]
    have q := a.missing
    unfold Row.owns at h q ⊢
    unfold amend rise
    split_ifs <;> simp <;> omega
  · rw [changed_other e]
    exact h

theorem Allowed.gains (a : Allowed T f y x) :
    (changed f y x y).owns x := by
  rw [changed_here]
  have q := a.missing
  unfold Row.owns at q ⊢
  unfold amend rise
  split_ifs <;> simp <;> omega

theorem Allowed.monotone (a : Allowed T f y x) : sites T f ⊆ sites T (changed f y x) := by
  intro p hp
  obtain ⟨n,h,r⟩ := mem_sites.mp hp
  refine mem_sites.mpr ⟨n,h.trans (a.increase _),?_⟩
  rcases r with base|all
  · exact Or.inl (a.retains _ _ base)
  · exact Or.inr fun z hz ↦ (all z hz).trans (a.increase z)

theorem Allowed.support (a : Allowed T f y x) (h : Supported T f) :
    Supported T (changed f y x) := by
  intro t p ne ok
  by_cases raise : (f y).h < x
  · by_cases py : p y
    · obtain ⟨_,ht,mark⟩ := ok y py
      rw [changed_here,amend,if_pos raise] at ht mark
      change x = t at ht
      subst t
      have donor : ∃ z, neighbour T y z ∧ (f z).owns x := by
        apply a.2.2.resolve_left
        intro k
        exact mark (by simp [rise,k])
      by_cases rest : ∃ u, p u ∧ u ≠ y
      · obtain ⟨u,z,⟨pu,_⟩,out,n,old⟩ := h x (fun u ↦ p u ∧ u ≠ y) rest
          (by
            rintro i ⟨hp,hi⟩
            have q := ok i hp
            rw [changed_other hi] at q
            exact q)
        have zy : z ≠ y := by
          intro zy
          subst z
          exact raise.not_ge old.le
        exact ⟨u,z,pu,fun vz ↦ out ⟨vz,zy⟩,n,a.retains _ _ old⟩
      · obtain ⟨z,n,hz⟩ := donor
        exact ⟨y,z,py,fun vz ↦ rest ⟨z,vz,n.ne⟩,n,a.retains _ _ hz⟩
    · obtain ⟨u,z,pu,pz,n,hz⟩ := h t p ne (by
        intro i hp
        have q := ok i hp
        rw [changed_other (show i ≠ y from fun eq ↦ py (eq ▸ hp))] at q
        exact q)
      exact ⟨u,z,pu,pz,n,a.retains _ _ hz⟩
  · obtain ⟨u,z,pu,pz,n,hz⟩ := h t p ne (by
      intro i hp
      have q := ok i hp
      by_cases hi : i = y
      · subst i
        rw [changed_here,amend,if_neg raise] at q
        split at q
        · obtain ⟨inn,hx,_⟩ := q
          refine ⟨inn,hx,?_⟩
          have out := a.missing
          unfold Row.owns at out
          omega
        · exact (q.2.2 rfl).elim
      · rw [changed_other hi] at q
        exact q)
    exact ⟨u,z,pu,pz,n,a.retains _ _ hz⟩

theorem Allowed.valid (a : Allowed T f y x) (ok : Valid T L f) (pend : Below T L f) :
    Valid T L (changed f y x) := by
  refine ⟨?_,a.support ok.2⟩
  intro i hi
  by_cases eq : i = y
  · subst i
    obtain ⟨h0,_,_,_,_⟩ := ok.1 y hi
    have miss := a.missing
    unfold Row.owns at miss
    have hL := pend y hi
    have stop : x ≤ (f y).h + 1 ∨ x < (L:ℤ) := by
      rcases a.2.2 with u|⟨z,n,hz⟩
      · exact Or.inl u
      · exact Or.inr (hz.le.trans_lt (pend z n.1))
    rw [changed_here]
    unfold amend rise
    split_ifs <;> simp <;> omega
  · rw [changed_other eq]
    exact ok.1 i hi

end EdenTri
#print axioms EdenTri.Allowed.retains
#print axioms EdenTri.Allowed.support
#print axioms EdenTri.Allowed.valid
