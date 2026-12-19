import TriLocal
import TriGeometry

/-! A discharging exterior must be strong. An exterior supported only
from the central interval cannot also be its unique support. -/
noncomputable section
namespace EdenTri
open scoped Classical
set_option autoImplicit false
set_option maxHeartbeats 7000000
set_option maxRecDepth 18000

variable {T L : ℕ} {f : Field} {x y z : ℤ} {a b : Atm}

def outer (T : ℕ) (f : Field) (z : ℤ) : Option Row :=
  if inside T z then some (f z) else none

def RealInput (T : ℕ) (f : Field) (z : ℤ) (a : Atm) : Prop :=
  if inside T z then ∃ p : Pt, a = some p ∧ (f z).h-2 ≤ p.1 else a = none

theorem input_exists (T : ℕ) (f : Field) (z : ℤ) : ∃ a, RealInput T f z a := by
  by_cases h : inside T z
  · refine ⟨some ((f z).h,0),?_⟩
    rw [RealInput,if_pos h]
    exact ⟨_,rfl,sub_le_self _ (by norm_num)⟩
  · exact ⟨none,by rw [RealInput,if_neg h]⟩

theorem real_strong (inp : RealInput T f z a) (insideZ : inside T z)
    {r : Row} (covered : (f z).owns r.h) : Strong r a := by
  rw [RealInput,if_pos insideZ] at inp
  obtain ⟨p,eq,bound⟩ := inp
  exact Or.inr ⟨p,eq,by have t := covered.le; omega⟩

theorem side_valid (ok : Valid T L f) (hy : inside T y) (distance : z=y-1 ∨ z=y+1)
    (inp : RealInput T f (2*z-y) a) :
    SideOK (f y) (outer T f z) a := by
  unfold outer
  by_cases insideZ : inside T z
  · rw [if_pos insideZ]
    refine ⟨(ok.1 z insideZ).2.2.1,?_⟩
    by_cases mark : (f z).m = 0
    · exact Or.inl (Or.inl mark)
    obtain ⟨w,nw,head⟩ := ok.2.single insideZ mark
    by_cases wIn : w = y
    · exact Or.inr (wIn ▸ head)
    · have e : w=2*z-y := by have t := nw.2; omega
      subst w
      exact Or.inl (real_strong inp nw.1 head)
  · rw [if_neg insideZ]
    have noneZ : ¬ inside T (2*z-y) := by unfold inside at *; omega
    rw [RealInput,if_neg noneZ] at inp
    exact inp

theorem weak_neighbor (hz : inside T z) (covered : (f z).owns x)
    (head : (f y).h=x) (side : SideOK (f y) (outer T f z) a)
    (out : ¬ Donor x (outer T f z) a) :
    (f z).h = x ∧ (f z).m ≠ 0 ∧ ¬Strong (f z) a := by
  rw [outer,if_pos hz] at out side
  have w : ¬ Strong (f z) a := fun h ↦ out ⟨_,rfl,covered,h⟩
  have high := covered.le
  have low := (side.2.resolve_left w).le
  exact ⟨by omega,fun t ↦ w (Or.inl t),w⟩

theorem escape (ok : Valid T L f) (ile : y ≤ z) (_bound : z ≤ y+1)
    (block : ∀ i, y ≤ i → i ≤ z → inside T i ∧ (f i).h=x ∧ (f i).m ≠ 0)
    (lhs : RealInput T f (y-2) a) (rhs : RealInput T f (z+2) b) :
    Donor x (outer T f (y-1)) a ∨ Donor x (outer T f (z+1)) b := by
  by_contra! fail
  have left : ∀ u, u = y-1 → inside T u → (f u).owns x →
      (f u).h=x ∧ (f u).m ≠ 0 ∧ ¬ Strong (f u) a := by
    rintro u rfl' inU covered
    subst u
    exact weak_neighbor inU covered (block y le_rfl ile).2.1
      (side_valid ok (block y le_rfl ile).1 (Or.inl rfl)
        (by rw [show 2*(y-1)-y=y-2 by omega]; exact lhs)) fail.1
  have right : ∀ u, u = z+1 → inside T u → (f u).owns x →
      (f u).h=x ∧ (f u).m ≠ 0 ∧ ¬ Strong (f u) b := by
    rintro u rfl' inU covered
    subst u
    exact weak_neighbor inU covered (block z ile le_rfl).2.1
      (side_valid ok (block z ile le_rfl).1 (Or.inr rfl)
        (by rw [show 2*(z+1)-z=z+2 by omega]; exact rhs)) fail.2
  let hold := fun u ↦ inside T u ∧ y-1 ≤ u ∧ u ≤ z+1 ∧ (f u).owns x
  have center : hold y := ⟨(block _ le_rfl ile).1,by omega,by omega,
    Or.inl (block _ le_rfl ile).2.1.symm⟩
  have marked : ∀ u, hold u → inside T u ∧ (f u).h=x ∧ (f u).m ≠ 0 := by
    rintro u ⟨inn,bot,top,owns⟩
    rcases show u=y-1 ∨ u=z+1 ∨ (y≤u ∧ u≤z) by omega with e|e|h
    · obtain ⟨e,m,_⟩ := left _ e inn owns
      exact ⟨inn,e,m⟩
    · obtain ⟨e,m,_⟩ := right _ e inn owns
      exact ⟨inn,e,m⟩
    · exact block _ h.1 h.2
  obtain ⟨i,j,⟨inn,lo,hi,own⟩,away,n,held⟩ := ok.2 x hold ⟨y,center⟩ marked
  have edge : ¬(y-1 ≤ j ∧ j ≤ z+1) := fun e ↦ away ⟨n.1,e.1,e.2,held⟩
  have faces := n.2
  rcases show (i=y-1 ∧ j=y-2) ∨ (i=z+1 ∧ j=z+2) by omega with e|e
  · obtain ⟨eq,_,notStrong⟩ := left _ e.1 inn own
    exact notStrong (real_strong (z:=j) (by rw [e.2]; exact lhs) n.1 (eq.symm ▸ held))
  · obtain ⟨eq,_,notStrong⟩ := right _ e.1 inn own
    exact notStrong (real_strong (z:=j) (by rw [e.2]; exact rhs) n.1 (eq.symm ▸ held))

theorem donor_owns (h : Donor x (outer T f y) a) :
    inside T y ∧ (f y).owns x := by
  obtain ⟨i,e,o,_⟩ := h
  unfold outer at e
  split at e
  · injection e with h
    subst i
    exact ⟨by assumption,o⟩
  · contradiction

theorem left_need (ok : Valid T L f) (hy : inside T y)
    (inp : RealInput T f (y-2) a) (m : (f y).m ≠ 0) :
    Donor (f y).h (outer T f (y-1)) a ∨ (inside T (y+1) ∧ (f (y+1)).owns (f y).h) := by
  obtain ⟨b,hb⟩ := input_exists T f (y+2)
  exact (escape ok (y:=y) le_rfl (by omega)
    (fun i lo hi ↦ by rw [show i=y by omega]; exact ⟨hy,rfl,m⟩) inp hb).imp_right donor_owns

theorem right_need (ok : Valid T L f) (hy : inside T y)
    (inp : RealInput T f (y+2) b) (m : (f y).m ≠ 0) :
    Donor (f y).h (outer T f (y+1)) b ∨ (inside T (y-1) ∧ (f (y-1)).owns (f y).h) := by
  obtain ⟨a,ha⟩ := input_exists T f (y-2)
  exact (escape ok (y:=y) le_rfl (by omega)
    (fun i lo hi ↦ by rw [show i=y by omega]; exact ⟨hy,rfl,m⟩) ha inp).symm.imp_right donor_owns

theorem pair_ok (ok : Valid T L f) (hy : inside T y) (hz : inside T (y+1))
    (lhs : RealInput T f (y-2) a) (rhs : RealInput T f (y+3) b) :
    PairOK (f y) (f (y+1)) (outer T f (y-1)) (outer T f (y+2)) a b := by
  have lhs' : RealInput T f (2*(y-1)-y) a := by
    rw [show 2*(y-1)-y = y-2 by omega]
    exact lhs
  have rhs' : RealInput T f (2*(y+2)-(y+1)) b := by
    rw [show 2*(y+2)-(y+1) = y+3 by omega]
    exact rhs
  refine ⟨(ok.1 _ hy).2.2.1,(ok.1 _ hz).2.2.1,side_valid ok hy (Or.inl rfl) lhs',
    side_valid ok hz (Or.inr (by omega)) rhs',?_,?_,?_⟩
  · intro m
    exact (left_need ok hy lhs m).symm.imp_left And.right
  · intro m
    have t := right_need ok hz (b:=b) (by rw [show y+1+2=y+3 by omega]; exact rhs) m
    rw [show y+1-1=y by omega,show y+1+1=y+2 by omega] at t
    exact t.symm.imp_left And.right
  · intro mi mj eq
    rw [← eq,show y+2=y+1+1 by omega]
    apply escape ok (by omega) le_rfl _ lhs (by rw [show y+1+2=y+3 by omega]; exact rhs)
    intro i lo hi
    rcases show i=y ∨ i=y+1 by omega with rfl|rfl
    · exact ⟨hy,rfl,mi⟩
    · exact ⟨hz,eq.symm,mj⟩

theorem edge_west (ok : Valid T L f) (a : Atm) (inp : RealInput T f ((T:ℤ)-2) a) :
    EdgeOK (f T) (outer T f ((T:ℤ)-1)) a := by
  have inT : inside T T := by unfold inside; omega
  refine ⟨(ok.1 _ inT).2.2.1,side_valid ok inT (Or.inl rfl) ?_,?_⟩
  · rw [show 2*((T:ℤ)-1)-T=(T:ℤ)-2 by omega]
    exact inp
  · exact fun m ↦ (left_need ok inT inp m).resolve_right
      (fun u ↦ by unfold inside at u; omega)

theorem edge_east (ok : Valid T L f) (a : Atm) (inp : RealInput T f (-(T:ℤ)+2) a) :
    EdgeOK (f (-(T:ℤ))) (outer T f (-(T:ℤ)+1)) a := by
  have inT : inside T (-(T:ℤ)) := by unfold inside; omega
  refine ⟨(ok.1 _ inT).2.2.1,side_valid ok inT (Or.inr rfl) ?_,?_⟩
  · rw [show 2*(-(T:ℤ)+1)-(-(T:ℤ))= -(T:ℤ)+2 by omega]
    exact inp
  · exact fun m ↦ (right_need ok inT inp m).resolve_right
      (fun u ↦ by unfold inside at u; omega)

end EdenTri
#check EdenTri.pair_ok
#print axioms EdenTri.escape
#print axioms EdenTri.pair_ok
#print axioms EdenTri.edge_west
#print axioms EdenTri.edge_east
