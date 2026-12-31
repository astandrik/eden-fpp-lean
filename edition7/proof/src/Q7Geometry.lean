import Q7Machine
import Q7Local

/-! The two exterior rows are part of the word only. For a physical
hole the automatic filling test uses both adjacent rows of that word.
The support of a marked front is strengthened for rear-only donors. -/
noncomputable section
open OAI.PlanarFPP EdenRect Finset
namespace EdenQuad.Phys
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 18000

variable {T L : ℕ} {f : Field} {x y z : ℤ}

def hole (i : Row) (x : ℤ) : Prop := x < i.h ∧ ¬ i.owns x

/-- A donor with just the rear hole needs support on its opposite side. -/
def backup (T : ℕ) (f : Field) (y z : ℤ) : Prop :=
  (f z).m = 3 → ∃ w, neighbour T z w ∧ w ≠ y ∧ (f z).h ≤ (f w).h+1

def Supported (T : ℕ) (f : Field) : Prop :=
  ∀ (x : ℤ) (a : ℤ → Prop), (∃ y, a y) →
    (∀ y, a y → inside T y ∧ (f y).h = x ∧ Front (f y)) →
      ∃ y z, a y ∧ ¬a z ∧ neighbour T y z ∧ (f z).owns x ∧ backup T f y z

def Gaps (T : ℕ) (f : Field) : Prop :=
  ∀ (x : ℤ) (a : ℤ → Prop), (∃ y, a y) →
    (∀ y, a y → inside T y ∧ hole (f y) x) →
      ∃ y z, a y ∧ ¬a z ∧ neighbour T y z ∧ x < (f z).h

def Fit (L : ℕ) (i : Row) : Prop :=
  0 ≤ i.h ∧ i.h ≤ (L:ℤ) ∧ i.m ≤ 3 ∧ (i.m ≠ 0 → 1 < i.h) ∧
    (i.m = 2 ∨ i.m = 3 → 2 < i.h)

structure Valid (T L : ℕ) (f : Field) : Prop where
  fit : ∀ y, inside T y → Fit L (f y)
  front : Supported T f
  gaps : Gaps T f
  fixed : ∀ y, ¬ inside T y → f y = exterior

def Below (T L : ℕ) (f : Field) : Prop :=
  ∀ y, inside T y → (f y).h < (L:ℤ)

def occupied (T : ℕ) (f : Field) (y x : ℤ) : Prop :=
  x ≤ (f y).h ∧ ((f y).owns x ∨ ∀ z, neighbour (T+1) y z → x ≤ (f z).h)

def sites (T : ℕ) (f : Field) : Finset Vertex := by
  classical
  exact (nodes T).filter (fun p ↦ occupied T f p.2 p.1)

theorem mem_sites {p : Vertex} :
    p ∈ sites T f ↔ p ∈ nodes T ∧ occupied T f p.2 p.1 := by
  classical
  exact mem_filter

theorem own_le {i : Row} (h : i.owns x) : x ≤ i.h := by
  unfold Row.owns at h
  omega

theorem owns_occupied (h : (f y).owns x) : occupied T f y x :=
  ⟨own_le h,Or.inl h⟩

theorem head_occupied : occupied T f y (f y).h := owns_occupied (Or.inl rfl)

theorem valid_zero (fok : Valid T L f) (hy : inside T y) (le : x ≤ 0) :
    occupied T f y x := by
  obtain ⟨_,_,_,_,_⟩ := fok.fit y hy
  apply owns_occupied
  unfold Row.owns
  omega

theorem larger (h : inside T y) : inside (T+1) y := by unfold inside at *; omega

theorem near_ext (h : inside T y) (n : z=y-1 ∨ z=y+1) :
    neighbour (T+1) y z := by
  exact ⟨by unfold inside at *; omega,n⟩

theorem near_symm (h : neighbour T y z) (hy : inside T y) : neighbour T z y :=
  ⟨hy,by obtain ⟨_,r⟩ := h; omega⟩

theorem near_ne (h : neighbour T y z) : z ≠ y := by
  obtain ⟨_,h⟩ := h
  omega

theorem outside_donor (h : neighbour T y z) (hy : inside T y)
    (low : (f y).h < x) (hz : occupied T f z x) : (f z).owns x := by
  exact hz.2.resolve_right (fun b ↦ low.not_ge (b y ⟨larger hy,(near_symm h hy).2⟩))

theorem Supported.single (h : Supported T f) (hy : inside T y) (m : Front (f y)) :
    ∃ z, neighbour T y z ∧ (f z).owns (f y).h := by
  obtain ⟨u,z,hu,_,n,k,_⟩ := h (f y).h (fun u ↦ u=y) ⟨y,rfl⟩
    (by rintro _ rfl; exact ⟨hy,rfl,m⟩)
  change u = y at hu
  subst u
  exact ⟨z,n,k⟩

theorem Gaps.single (h : Gaps T f) (hy : inside T y) (m : hole (f y) x) :
    ∃ z, neighbour T y z ∧ x < (f z).h := by
  obtain ⟨u,z,hu,_,n,k⟩ := h x (fun u ↦ u=y) ⟨y,rfl⟩
    (by rintro _ rfl; exact ⟨hy,m⟩)
  change u = y at hu
  subst u
  exact ⟨z,n,k⟩

theorem rear_hole {i : Row} (h : i.m = 3) : hole i (i.h-2) := by
  unfold hole Row.owns
  omega

def amend (i : Row) (x : ℤ) : Row :=
  if i.h < x then rise i x
  else if x = i.h-2 ∧ i.m = 2 then ⟨i.h,1⟩ else repaired i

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
    unfold amend rise repaired
    split_ifs <;> simp <;> omega
  · rw [changed_other e]

theorem Allowed.retains (a : Allowed T f y x) (u t : ℤ)
    (h : (f u).owns t) : (changed f y x u).owns t := by
  by_cases e : u = y
  · subst u
    rw [changed_here]
    have q := a.missing
    unfold Row.owns at h q ⊢
    unfold amend rise repaired east
    split_ifs <;> simp <;> omega
  · rw [changed_other e]
    exact h

theorem Allowed.gains (a : Allowed T f y x) :
    (changed f y x y).owns x := by
  rw [changed_here]
  have q := a.missing
  unfold Row.owns at q ⊢
  unfold amend rise repaired east
  split_ifs <;> simp <;> omega

theorem Allowed.monotone (a : Allowed T f y x) : sites T f ⊆ sites T (changed f y x) := by
  intro p hp
  obtain ⟨n,h,r⟩ := mem_sites.mp hp
  refine mem_sites.mpr ⟨n,h.trans (a.increase _),?_⟩
  rcases r with base|all
  · exact Or.inl (a.retains _ _ base)
  · exact Or.inr fun z hz ↦ (all z hz).trans (a.increase z)

theorem Allowed.fit (a : Allowed T f y x) (ok : Valid T L f) (pend : Below T L f) :
    ∀ i, inside T i → Fit L (changed f y x i) := by
  intro i hi
  by_cases eq : i = y
  · subst i
    obtain ⟨h0,_,_,_,_⟩ := ok.fit y hi
    have miss := a.missing
    unfold Row.owns at miss
    have hL := pend y hi
    have stop : x ≤ (f y).h + 1 ∨ x < (L:ℤ) := by
      rcases a.2.2 with u|⟨z,n,hz⟩
      · exact Or.inl u
      · exact Or.inr ((own_le hz).trans_lt (pend z n.1))
    rw [changed_here]
    unfold Fit amend rise repaired east
    split_ifs <;> simp <;> omega
  · rw [changed_other eq]
    exact ok.fit i hi

end EdenQuad.Phys
#print axioms EdenQuad.Phys.Allowed.retains
#print axioms EdenQuad.Phys.Allowed.gains
#print axioms EdenQuad.Phys.Allowed.fit
