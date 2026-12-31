import Q7Support

/-! Local admissibility on the extended word. Use the strengthened cluster
property to rule out a front supported solely by a weak rear-only donor. -/
noncomputable section
namespace EdenQuad.Phys
open scoped Classical
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 18000

variable {T L : ℕ} {f : Field} {x y z : ℤ} {a b : Atm}

structure Marked (T : ℕ) (f : Field) : Prop where
  size : ∀ y, inside T y → (f y).m ≤ 3
  front : Supported T f
  gaps : Gaps T f

theorem Valid.extend (ok : Valid T L f) : Marked (T+1) f := by
  constructor
  · intro y _
    by_cases hy : inside T y
    · exact (ok.fit y hy).2.2.1
    rw [ok.fixed y hy]
    decide
  · intro t p ne h
    obtain ⟨i,j,pi,pj,n,held,bk⟩ := ok.front t p ne (by
      intro v pv
      obtain ⟨_,eq,q⟩ := h v pv
      refine ⟨?_,eq,q⟩
      by_contra out
      simp [ok.fixed v out,Front,exterior] at q)
    refine ⟨i,j,pi,pj,⟨larger n.1,n.2⟩,held,?_⟩
    intro m
    obtain ⟨w,nw,u,b⟩ := bk m
    exact ⟨w,⟨larger nw.1,nw.2⟩,u,b⟩
  · intro t p ne h
    obtain ⟨i,j,pi,pj,n,high⟩ := ok.gaps t p ne (by
      intro v pv
      obtain ⟨_,q⟩ := h v pv
      refine ⟨?_,q⟩
      by_contra out
      rw [ok.fixed v out] at q
      obtain ⟨lt,miss⟩ := q
      exact miss (Or.inr ⟨lt,by simp [exterior]⟩))
    exact ⟨i,j,pi,pj,⟨larger n.1,n.2⟩,high⟩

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
  have := own_le covered
  exact Or.inr ⟨p,eq,by split <;> omega⟩

theorem real_rear (inp : RealInput T f z a) (insideZ : inside T z)
    {r : Row} (m : r.m = 3) (high : r.h ≤ (f z).h+1) : Strong r a := by
  rw [RealInput,if_pos insideZ] at inp
  obtain ⟨p,eq,bound⟩ := inp
  exact Or.inr ⟨p,eq,by rw [if_pos m]; omega⟩

theorem side_valid (ok : Marked T f) (hy : inside T y) (distance : z=y-1 ∨ z=y+1)
    (inp : RealInput T f (2*z-y) a) :
    SideOK (f y) (outer T f z) a := by
  unfold outer
  by_cases insideZ : inside T z
  · rw [if_pos insideZ]
    have sm := ok.size z insideZ
    refine ⟨sm,?_⟩
    by_cases mark : (f z).m = 0
    · exact Or.inl (Or.inl mark)
    by_cases back : (f z).m = 3
    · obtain ⟨w,nw,high⟩ := ok.gaps.single insideZ (rear_hole back)
      by_cases wIn : w = y
      · exact Or.inr (by rw [if_pos back]; subst w; omega)
      have e : w=2*z-y := by have t := nw.2; omega
      subst w
      exact Or.inl (real_rear inp nw.1 back (by omega))
    obtain ⟨w,nw,head⟩ := ok.front.single insideZ (by unfold Front; omega)
    by_cases wIn : w = y
    · exact Or.inr (by rw [if_neg back]; subst w; exact head)
    have e : w=2*z-y := by have t := nw.2; omega
    subst w
    exact Or.inl (real_strong inp nw.1 head)
  · rw [if_neg insideZ]
    have noneZ : ¬ inside T (2*z-y) := by unfold inside at *; omega
    rw [RealInput,if_neg noneZ] at inp
    exact inp

theorem outside_strong (ok : Marked T f) (n : neighbour T y z)
    (head : (f y).h = x) (held : (f z).owns x) (back : backup T f y z)
    (notSame : ¬((f z).h = x ∧ Front (f z))) (inp : RealInput T f (2*z-y) a) :
    Strong (f z) a := by
  have adj := n.2
  by_cases blank : (f z).m = 0
  · exact Or.inl blank
  by_cases rear : (f z).m = 3
  · obtain ⟨w,nw,ne,high⟩ := back rear
    have eq : w = 2*z-y := by have := nw.2; omega
    subst w
    exact real_rear inp nw.1 rear high
  have front : Front (f z) := by have := ok.size z n.1; unfold Front; omega
  have ne : (f z).h ≠ x := fun e ↦ notSame ⟨e,front⟩
  obtain ⟨w,nw,target⟩ := ok.front.single n.1 front
  have eq : w = 2*z-y := by
    have := nw.2
    have := own_le target
    have := own_le held
    by_cases wy : w = y
    · subst w; omega
    omega
  subst w
  exact real_strong inp nw.1 target

theorem escape (ok : Marked T f) (ile : y ≤ z) (_bound : z ≤ y+1)
    (block : ∀ i, y ≤ i → i ≤ z → inside T i ∧ (f i).h=x ∧ Front (f i))
    (lhs : RealInput T f (y-2) a) (rhs : RealInput T f (z+2) b) :
    Donor x (outer T f (y-1)) a ∨ Donor x (outer T f (z+1)) b := by
  let hold := fun u ↦ y-1 ≤ u ∧ u ≤ z+1 ∧ inside T u ∧ (f u).h=x ∧ Front (f u)
  obtain ⟨i,j,⟨lo,hi,inn,eq,mark⟩,away,n,held,bk⟩ := ok.front x hold
    ⟨y,by omega,by omega,block y le_rfl ile⟩ (fun _ h ↦ h.2.2)
  have nb := n.2
  have out : ¬(y ≤ j ∧ j ≤ z) :=
    fun h ↦ away ⟨by omega,by omega,block j h.1 h.2⟩
  rcases show (i=y ∧ j=y-1) ∨ (i=z ∧ j=z+1) ∨
      (i=y-1 ∧ j=y-2) ∨ (i=z+1 ∧ j=z+2) by omega with e|e|e|e
  · have h := outside_strong ok n eq held bk
      (fun q ↦ away ⟨by omega,by omega,n.1,q⟩)
      (a:=a) (by rw [show 2*j-i=y-2 by omega]; exact lhs)
    exact Or.inl ⟨f j,by rw [← e.2,outer,if_pos n.1],held,h⟩
  · have h := outside_strong ok n eq held bk
      (fun q ↦ away ⟨by omega,by omega,n.1,q⟩)
      (a:=b) (by rw [show 2*j-i=z+2 by omega]; exact rhs)
    exact Or.inr ⟨f j,by rw [← e.2,outer,if_pos n.1],held,h⟩
  · exact Or.inl ⟨f i,by rw [← e.1,outer,if_pos inn],Or.inl eq.symm,
      real_strong (z:=j) (by rw [e.2]; exact lhs) n.1 (by rw [eq]; exact held)⟩
  · exact Or.inr ⟨f i,by rw [← e.1,outer,if_pos inn],Or.inl eq.symm,
      real_strong (z:=j) (by rw [e.2]; exact rhs) n.1 (by rw [eq]; exact held)⟩

theorem rear_valid (ok : Marked T f) (hy : inside T y) (near : z=y-1 ∨ z=y+1) :
    Rear (f y) (f z) (outer T f (2*y-z)) := by
  intro m low
  obtain ⟨w,nw,high⟩ := ok.gaps.single hy (rear_hole m)
  have ne : w ≠ z := by rintro rfl; omega
  have eq : w = 2*y-z := by have := nw.2; omega
  exact ⟨f w,by rw [← eq,outer,if_pos nw.1],by omega⟩

theorem donor_owns (h : Donor x (outer T f y) a) :
    inside T y ∧ (f y).owns x := by
  obtain ⟨i,e,o,_⟩ := h
  unfold outer at e
  split at e
  · injection e with h
    subst i
    exact ⟨by assumption,o⟩
  · contradiction

theorem left_need (ok : Marked T f) (hy : inside T y)
    (inp : RealInput T f (y-2) a) (m : Front (f y)) :
    Donor (f y).h (outer T f (y-1)) a ∨ (inside T (y+1) ∧ (f (y+1)).owns (f y).h) := by
  obtain ⟨b,hb⟩ := input_exists T f (y+2)
  exact (escape ok (y:=y) le_rfl (by omega)
    (fun i lo hi ↦ by rw [show i=y by omega]; exact ⟨hy,rfl,m⟩) inp hb).imp_right donor_owns

theorem right_need (ok : Marked T f) (hy : inside T y)
    (inp : RealInput T f (y+2) b) (m : Front (f y)) :
    Donor (f y).h (outer T f (y+1)) b ∨ (inside T (y-1) ∧ (f (y-1)).owns (f y).h) := by
  obtain ⟨a,ha⟩ := input_exists T f (y-2)
  exact (escape ok (y:=y) le_rfl (by omega)
    (fun i lo hi ↦ by rw [show i=y by omega]; exact ⟨hy,rfl,m⟩) ha inp).symm.imp_right donor_owns

theorem pair_ok (ok : Marked T f) (hy : inside T y) (hz : inside T (y+1))
    (lhs : RealInput T f (y-2) a) (rhs : RealInput T f (y+3) b) :
    PairOK (f y) (f (y+1)) (outer T f (y-1)) (outer T f (y+2)) a b := by
  have lhs' : RealInput T f (2*(y-1)-y) a := by
    rw [show 2*(y-1)-y = y-2 by omega]
    exact lhs
  have rhs' : RealInput T f (2*(y+2)-(y+1)) b := by
    rw [show 2*(y+2)-(y+1) = y+3 by omega]
    exact rhs
  refine ⟨(ok.size _ hy),(ok.size _ hz),side_valid ok hy (Or.inl rfl) lhs',
    side_valid ok hz (Or.inr (by omega)) rhs',?_,?_,?_,?_,?_⟩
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

  · have r := rear_valid (z:=y+1) ok hy (Or.inr rfl)
    rw [show 2*y-(y+1) = y-1 by omega] at r
    exact r
  · have r := rear_valid (z:=y) ok hz (Or.inl (by omega))
    rw [show 2*(y+1)-y = y+2 by omega] at r
    exact r

theorem admissible (ok : Valid T L f) : Admissible (T+1) f :=
  ⟨ok.extend.size,fun _ hy hz _ _ lhs rhs ↦ pair_ok ok.extend hy hz lhs rhs⟩

end EdenQuad.Phys
#print axioms EdenQuad.Phys.escape
#print axioms EdenQuad.Phys.admissible
