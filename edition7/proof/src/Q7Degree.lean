import Q7Arrows

/-! A missing physical site behind a leader has exactly one low neighbor
in the extended word. The high neighbor is physical and actually reached
at this column, by gap support for singleton and two-row subsets. -/
noncomputable section
open OAI.PlanarFPP EdenRect Finset
namespace EdenQuad.Phys
open scoped Classical
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 16000

variable {T L : ℕ} {f : Field} {x y z : ℤ}

def hit (p : Prop) : ℝ := if p then 1 else 0

theorem hit_yes {p : Prop} (h : p) : hit p = 1 := if_pos h

theorem hit_no {p : Prop} (h : ¬ p) : hit p = 0 := if_neg h

theorem hit_same {p q : Prop} (h : p ↔ q) : hit p = hit q := congrArg hit (propext h)

/-- The primary repair is at h−2 only for the rear-only mask. -/
def slot (i : Row) := if i.m = 3 then i.h-2 else i.h-1

def directed (i j : Row) (x : ℤ) : ℝ :=
  hit (i.h < x ∧ j.owns x) +
    hit (x = slot i) * frontPay i j + hit (x = i.h-2) * backPay i j

def receives (T : ℕ) (f : Field) (y x : ℤ) : ℝ :=
  if occupied T f y x then 0 else
    hit (occupied T f y (x-1)) + hit (occupied T f y (x+1)) +
    hit (inside T (y-1) ∧ occupied T f (y-1) x) +
    hit (inside T (y+1) ∧ occupied T f (y+1) x)

theorem hidden_support (g : Gaps T f) (m : hole (f y) x) (inn : inside T y)
    (n : neighbour (T+1) y z) (low : (f z).h < x) :
    neighbour T y (2*y-z) ∧ x < (f (2*y-z)).h ∧ occupied T f (2*y-z) x := by
  obtain ⟨w,nw,hp⟩ := g.single inn m
  have wz : w ≠ z := by rintro rfl; omega
  have ew : 2*y-z = w := by have nz := n.2; have c := nw.2; omega
  rw [ew]
  refine ⟨nw,hp,hp.le,?_⟩
  by_cases held : (f w).owns x
  · exact Or.inl held
  refine Or.inr ?_
  intro u nu
  obtain ⟨a,b,ha,hb,nb,k⟩ := g x (fun t ↦ t=y ∨ t=w) ⟨y,Or.inl rfl⟩ (by
    rintro t (e|e)
    · subst t; exact ⟨inn,m⟩
    · subst t; exact ⟨nw.1,hp,held⟩)
  have bz : b ≠ z := by rintro rfl; omega
  have byb : b ≠ y ∧ b ≠ w := ⟨fun q ↦ hb (Or.inl q), fun q ↦ hb (Or.inr q)⟩
  have e : u = y ∨ u = b := by
    have nay := n.2
    have nn := nb.2
    have un := nu.2
    change a=y ∨ a=w at ha
    omega
  rcases e with rfl|rfl
  · exact m.1.le
  · exact k.le

theorem active_at (n : neighbour (T+1) y z) (low : (f z).h < x)
    (q : ¬ (f y).owns x) : ¬ occupied T f y x :=
  fun h ↦ low.not_ge ((h.2.resolve_left q) z n)

theorem directed_idle {i j : Row} (q : x ≤ i.h)
    (held : i.owns x ∨ x ≤ j.h) : directed i j x = 0 := by
  unfold directed
  rw [hit_no (show ¬(i.h < x ∧ j.owns x) from fun p ↦ q.not_gt p.1),zero_add]
  unfold Row.owns at held
  have h₁ : hit (x=slot i) * frontPay i j = 0 := by
    by_cases h : x = slot i
    · have k : frontPay i j = 0 := by
        unfold slot at h
        unfold frontPay
        split_ifs at * <;> first | rfl | omega
      rw [k,mul_zero]
    rw [hit_no h,zero_mul]
  have h₂ : hit (x=i.h-2) * backPay i j = 0 := by
    by_cases h : x = i.h-2
    · rw [backPay, if_neg (by omega),mul_zero]
    rw [hit_no h,zero_mul]
  rw [h₁,h₂,add_zero]

theorem directed_forward (ok : Valid T L f) (hy : inside T y) (z : ℤ) (near : z=y-1 ∨ z=y+1)
    (lift : (f y).h < x) :
    directed (f y) (f z) x = hit (inside T z ∧ occupied T f z x) := by
  rw [directed,hit_no (show x ≠ slot (f y) by unfold slot; split <;> omega),
    hit_no (show x ≠ (f y).h-2 by omega),zero_mul,zero_mul,add_zero,add_zero]
  apply hit_same
  constructor
  · rintro ⟨_,hz⟩
    refine ⟨?_,owns_occupied hz⟩
    by_contra outside
    have le := own_le hz
    rw [ok.fixed z outside] at le
    have := (ok.fit y hy).1
    change x ≤ -100 at le
    omega
  exact fun h ↦ ⟨lift,outside_donor ⟨h.1,near⟩ hy lift h.2⟩

theorem repair_count (ok : Valid T L f) (n : neighbour (T+1) y z)
    (inY : inside T y) (low : (f z).h < x) (m : hole (f y) x) :
    hit (occupied T f y (x-1)) + hit (occupied T f y (x+1)) + 1 =
      directed (f y) (f z) x := by
  have high := (hidden_support ok.gaps m inY n low).2.1
  obtain ⟨le,miss⟩ := m
  rw [directed,hit_no (show ¬((f y).h < x ∧ (f z).owns x) by omega),zero_add]
  unfold Row.owns at miss
  by_cases fr : x = (f y).h-1
  · have top : occupied T f y (x+1) := by rw [show x+1=(f y).h by omega]; exact head_occupied
    have ps : x = slot (f y) := by rw [slot,if_neg (by omega)]; exact fr
    rw [hit_yes top,hit_yes ps,one_mul,hit_no (show x≠(f y).h-2 by omega),
        zero_mul,add_zero]
    by_cases two : (f y).m = 2 ∧ (f z).h+2 < (f y).h
    · have bot := active_at n (show (f z).h<x-1 by omega)
        (by unfold Row.owns; omega)
      rw [hit_no bot,frontPay,if_neg (by omega),if_pos (by omega),if_pos two.2]
      norm_num
    · have bot : occupied T f y (x-1) := by
        by_cases one : (f y).m = 1
        · exact owns_occupied (by unfold Row.owns; omega)
        refine ⟨by omega,Or.inr ?_⟩
        intro v nv
        by_cases vz : v=z
        · subst v; omega
        rw [show v=2*y-z by have one := n.2; have alt := nv.2; omega]
        omega
      rw [hit_yes bot,frontPay]
      split_ifs <;> norm_num
      all_goals omega
  · have back : x=(f y).h-2 := by omega
    have bot : occupied T f y (x-1) := owns_occupied (by unfold Row.owns; omega)
    rw [hit_yes back,one_mul,hit_yes bot]
    by_cases two : (f y).m = 2
    · have top := active_at n (show (f z).h<x+1 by omega)
        (by unfold Row.owns; omega)
      rw [hit_no top,slot,if_neg (by omega),hit_no fr,zero_mul,zero_add,
          backPay,if_pos (by omega)]
      norm_num
    · have top : occupied T f y (x+1) := owns_occupied (by unfold Row.owns; omega)
      rw [hit_yes top,slot,if_pos (by omega),hit_yes back,one_mul,frontPay,if_neg (by omega),
          if_neg (by omega),if_pos (by omega),backPay,if_neg (by omega)]
      norm_num

theorem count (ok : Valid T L f) (hy : inside T y) (x : ℤ) :
    receives T f y x =
      hit (x=(f y).h+1) + directed (f y) (f (y-1)) x + directed (f y) (f (y+1)) x := by
  by_cases lift : (f y).h < x
  · have miss : ¬ occupied T f y x := fun h ↦ lift.not_ge h.1
    have plus : ¬ occupied T f y (x+1) := fun h ↦ by have hle := h.1; omega
    have minus : hit (occupied T f y (x-1)) = hit (x = (f y).h+1) := by
      apply hit_same
      constructor
      · intro q
        have w := q.1
        omega
      · intro e
        rw [show x-1=(f y).h by omega]
        exact head_occupied
    rw [receives,if_neg miss,minus,hit_no plus,add_zero,
      directed_forward ok hy _ (Or.inl rfl) lift,directed_forward ok hy _ (Or.inr rfl) lift]
  have le : x ≤ (f y).h := le_of_not_gt lift
  rw [hit_no (show x ≠ (f y).h+1 by omega),zero_add,receives]
  by_cases got : occupied T f y x
  · have idle (v : ℤ) (near : v=y-1 ∨ v=y+1) : directed (f y) (f v) x = 0 :=
      directed_idle le (got.2.imp_right fun p ↦ p v (near_ext hy near))
    rw [if_pos got,idle _ (Or.inl rfl),idle _ (Or.inr rfl),add_zero]
  rw [if_neg got]
  have miss : ¬(f y).owns x := fun q ↦ got (owns_occupied q)
  have m : hole (f y) x := ⟨lt_of_le_of_ne le (fun e ↦ miss (Or.inl e)),miss⟩
  have no : ¬ ∀ z, neighbour (T+1) y z → x ≤ (f z).h := fun q ↦ got ⟨le,Or.inr q⟩
  obtain ⟨z,hz⟩ := not_forall.mp no
  obtain ⟨n,hlo⟩ := Classical.not_imp.mp hz
  have low := lt_of_not_ge hlo
  obtain ⟨nn,high,d⟩ := hidden_support ok.gaps m hy n low
  have other : directed (f y) (f (2*y-z)) x = 0 := directed_idle le (Or.inr high.le)
  have empty : hit (inside T z ∧ occupied T f z x) = 0 :=
    hit_no (fun h ↦ low.not_ge h.2.1)
  have full := hit_yes (show inside T (2*y-z) ∧ occupied T f (2*y-z) x from ⟨nn.1,d⟩)
  have fee := repair_count ok n hy low m
  rcases n.2 with rfl | rfl
  · rw [show 2*y-(y-1)=y+1 by omega] at other full
    rw [empty,full,other,add_zero,add_zero]
    exact fee
  · rw [show 2*y-(y+1)=y-1 by omega] at other full
    rw [empty,full,other,zero_add,add_zero]
    exact fee

end EdenQuad.Phys
#print axioms EdenQuad.Phys.hidden_support
#print axioms EdenQuad.Phys.repair_count
#print axioms EdenQuad.Phys.count
