import RaceBox
import AnchorBridge

open OAI.PlanarFPP EdenLower EdenRace Finset
noncomputable section
namespace EdenJoint

abbrev Rows (N : ℕ) := ZMod (2*N + 13)
abbrev Ht (N : ℕ) := Profile (Rows N)
abbrev Mark (N : ℕ) := Rows N × Step × ℤ
variable {N : ℕ}

def hits (h : Ht N) (i : Rows N) : Finset (Step × ℤ) :=
  ({(Step.east, h i + 1)} ∪
   (Ioc (h i) (h (i+1))).image (fun x ↦ (Step.south,x))) ∪
   (Ioc (h i) (h (i-1))).image (fun x ↦ (Step.north,x))

def marks (h : Ht N) : Finset (Mark N) :=
  univ.biUnion fun i ↦ (hits h i).image fun t ↦ (i,t)

def move (h : Ht N) (a : Mark N) : Ht N := Function.update h a.1 a.2.2

theorem mem_marks {h : Ht N} {i : Rows N} {s : Step} {x : ℤ} :
    (i,s,x) ∈ marks h ↔
      (s = .east ∧ x = h i + 1) ∨ (s = .south ∧ h i < x ∧ x ≤ h (i+1)) ∨
      (s = .north ∧ h i < x ∧ x ≤ h (i-1)) := by
  have eq : (i,s,x) ∈ marks h ↔ (s,x) ∈ hits h i := by
    constructor
    · intro m
      obtain ⟨b,_,h₁⟩ := mem_biUnion.mp m
      obtain ⟨p,h₂,H⟩ := mem_image.mp h₁
      obtain ⟨rfl,rfl⟩ := Prod.mk.inj H
      exact h₂
    · exact fun m ↦ mem_biUnion.mpr ⟨i,mem_univ _,mem_image.mpr ⟨_,m,rfl⟩⟩
  rw [eq]
  simp [hits,eq_comm, and_comm, and_assoc]

theorem marks_step {h : Ht N} (a : Mark N) (ha : a ∈ marks h) :
    h a.1 < a.2.2 ∧ (a.2.2 = h a.1 + 1 ∨ ∃ j, a.2.2 ≤ h j) := by
  obtain ⟨i,s,x⟩ := a
  rcases mem_marks.mp ha with ⟨_,rfl⟩|⟨_,lt,le⟩|⟨_,lt,le⟩
  · exact ⟨by simp,Or.inl rfl⟩
  · exact ⟨lt,Or.inr ⟨_,le⟩⟩
  · exact ⟨lt,Or.inr ⟨_,le⟩⟩

theorem move_mono {h : Ht N} (a : Mark N) (ha : a ∈ marks h) :
    h ≤ move h a := by
  intro i
  by_cases e : i = a.1
  · subst i; simpa [move] using (marks_step a ha).1.le
  · simp [move,e]

theorem marks_sum (h : Ht N) (f : Ht N → ℝ) :
    (∑ a ∈ marks h, (f (move h a) - f h)) = wall 1 h f := by
  unfold marks
  rw [sum_biUnion]
  · unfold wall
    apply sum_congr rfl
    intro i _
    rw [sum_image (by intro a _ b _ eq; exact (Prod.mk.inj eq).2)]
    unfold hits
    rw [sum_union, sum_union, sum_singleton, sum_image, sum_image]
    · have uni (D : DecidableEq (Rows N)) (x : ℤ) :
          @Function.update (Rows N) (fun _ ↦ ℤ) D h i x =
          (fun j ↦ if j = i then x else h j) := by
        funext j
        by_cases hj : j = i <;> simp [hj]
      simp only [move,uni]
      congr! 10 <;> first | rfl | apply Subsingleton.elim
    · exact fun a _ b _ eq ↦ (Prod.mk.inj eq).2
    · exact fun a _ b _ eq ↦ (Prod.mk.inj eq).2
    · simp
    · simp [Finset.disjoint_left]; grind
  · intro i _ j _ ne
    apply Finset.disjoint_left.mpr
    intro t ht nt
    obtain ⟨a,_,rfl⟩ := mem_image.mp ht
    obtain ⟨b,_,hb⟩ := mem_image.mp nt
    exact ne (Prod.mk.inj hb).1.symm

theorem row_cast_inj {x y : Vertex} (hx : InBox N x) (hy : InBox N y)
    (e : (x.2 : Rows N) = (y.2 : Rows N)) : x.2 = y.2 := by
  have a : (((x.2+N).toNat : ℕ) : Rows N) = ((y.2+N).toNat : ℕ) := by
    have lx : 0 ≤ x.2 + N := by have := hx.2.2.1; omega
    have ly : 0 ≤ y.2 + N := by have := hy.2.2.1; omega
    simpa only [Int.cast_natCast] using
      (show ((↑(x.2+N).toNat : ℤ) : Rows N) = ((↑(y.2+N).toNat : ℤ) : Rows N) by
        rw [Int.toNat_of_nonneg lx, Int.toNat_of_nonneg ly,Int.cast_add,Int.cast_add,e])
  have u := congrArg ZMod.val a
  unfold InBox at hx hy
  rw [ZMod.val_natCast_of_lt (by omega), ZMod.val_natCast_of_lt (by omega)] at u
  omega

end EdenJoint
end

#print axioms EdenJoint.marks_sum
#print axioms EdenJoint.row_cast_inj
