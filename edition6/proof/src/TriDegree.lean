import TriArrows

/-! A gap has two opposed neighbours, one strictly lower than the gap
and one supporting the head. If the supporter has a matching marked head,
its opposite neighbour must itself support the height. -/
noncomputable section
open OAI.PlanarFPP EdenRect Finset
namespace EdenTri
open scoped Classical
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 16000

variable {T L : ℕ} {f : Field} {x y z : ℤ}

def hit (p : Prop) : ℝ := if p then 1 else 0

theorem hit_yes {p : Prop} (h : p) : hit p = 1 := if_pos h

theorem hit_no {p : Prop} (h : ¬ p) : hit p = 0 := if_neg h

theorem hit_same {p q : Prop} (h : p ↔ q) : hit p = hit q := congrArg hit (propext h)

/-- Directed coefficient supplied by a row having neighbour j. -/
def directed (i j : Row) (x : ℤ) : ℝ :=
  hit (i.h < x ∧ j.owns x) +
    hit (x = i.h-1) * frontPay i j + hit (x = i.h-2) * backPay i j

def cost (T : ℕ) (f : Field) (y z x : ℤ) : ℝ :=
  if inside T z then directed (f y) (f z) x else 0

def receives (T : ℕ) (f : Field) (y x : ℤ) : ℝ :=
  if occupied T f y x then 0 else
    hit (occupied T f y (x-1)) + hit (occupied T f y (x+1)) +
    hit (inside T (y-1) ∧ occupied T f (y-1) x) +
    hit (inside T (y+1) ∧ occupied T f (y+1) x)

theorem hidden_support (s : Supported T f) (h : (f y).m ≠ 0) (inn : inside T y)
    (n : neighbour T y z) (low : (f z).h < x) (bound : x ≤ (f y).h) :
    neighbour T y (2*y-z) ∧ (f (2*y-z)).owns (f y).h ∧ occupied T f (2*y-z) x := by
  obtain ⟨w,nw,hp⟩ := s.single inn h
  have wz : w ≠ z := by
    rintro rfl
    exact low.not_ge (bound.trans hp.le)
  have ew : 2*y-z = w := by have nz := n.2; have c := nw.2; omega
  rw [ew]
  refine ⟨nw,hp,?_⟩
  rcases hp with eq | base
  · have hle := bound.trans_eq eq
    by_cases hm : (f w).m = 0
    · exact owns_occupied (by unfold Row.owns; omega)
    refine ⟨hle,Or.inr ?_⟩
    intro u nu
    obtain ⟨a,b,ha,hb,nb,k⟩ := s (f y).h (fun t ↦ t=y ∨ t=w) ⟨y,Or.inl rfl⟩ (by
      rintro t (rfl | rfl)
      · exact ⟨inn,rfl,h⟩
      · exact ⟨nw.1,eq.symm,hm⟩)
    have bz : b ≠ z := by
      rintro rfl
      exact low.not_ge (bound.trans k.le)
    have byb : b ≠ y ∧ b ≠ w := ⟨fun q ↦ hb (Or.inl q), fun q ↦ hb (Or.inr q)⟩
    have e : u = y ∨ u = b := by
      have nay := n.2
      have nn := nb.2
      have un := nu.2
      change a=y ∨ a=w at ha
      omega
    rcases e with rfl | rfl
    · exact bound
    · exact bound.trans k.le
  · exact owns_occupied (Or.inr (bound.trans_lt base))

theorem active_at (n : neighbour T y z) (low : (f z).h < x)
    (q : ¬ (f y).owns x) : ¬ occupied T f y x :=
  fun h ↦ low.not_ge ((h.2.resolve_left q) z n)

theorem directed_idle (q : x ≤ (f y).h) (n : neighbour T y z)
    (inY : occupied T f y x) : directed (f y) (f z) x = 0 := by
  unfold directed
  rw [hit_no (show ¬((f y).h < x ∧ (f z).owns x) from fun p ↦ q.not_gt p.1),zero_add]
  have held : (f y).owns x ∨ x ≤ (f z).h := inY.2.imp_right (fun p ↦ p z n)
  unfold Row.owns at held
  have h₁ : hit (x=(f y).h-1) * frontPay (f y) (f z) = 0 := by
    by_cases h : x = (f y).h-1
    · rw [frontPay, if_pos (by omega),mul_zero]
    · rw [hit_no h,zero_mul]
  have h₂ : hit (x=(f y).h-2) * backPay (f y) (f z) = 0 := by
    by_cases h : x = (f y).h-2
    · rw [backPay, if_neg (by omega),mul_zero]
    · rw [hit_no h,zero_mul]
  rw [h₁,h₂,add_zero]

theorem directed_forward (hy : inside T y) (z : ℤ) (near : z=y-1 ∨ z=y+1)
    (lift : (f y).h < x) :
    cost T f y z x = hit (inside T z ∧ occupied T f z x) := by
  unfold cost
  split
  · rename_i iz
    rw [directed,hit_no (show x ≠ (f y).h-1 by omega),
      hit_no (show x ≠ (f y).h-2 by omega),zero_mul,zero_mul,add_zero,add_zero]
    exact hit_same ⟨fun h ↦ ⟨iz,owns_occupied h.2⟩,
      fun h ↦ ⟨lift,outside_donor ⟨iz,near⟩ hy lift h.2⟩⟩
  · rename_i hz
    exact (hit_no (fun h ↦ hz h.1)).symm

theorem front_count (ok : Valid T L f) (n : neighbour T y z)
    (inY : inside T y) (low : (f z).h < x)
    (miss : ¬(f y).owns x) (le : x ≤ (f y).h) (m : (f y).m ≠ 0) :
    hit (occupied T f y (x-1)) + hit (occupied T f y (x+1)) + 1 =
      directed (f y) (f z) x := by
  have m2 := (ok.1 y inY).2.2.1
  have no := show ¬ ((f y).h < x ∧ (f z).owns x) from fun h ↦ le.not_gt h.1
  rw [directed,hit_no no,zero_add]
  unfold Row.owns at miss
  by_cases fr : x = (f y).h-1
  · have top : occupied T f y (x+1) := by rw [show x+1=(f y).h by omega]; exact head_occupied
    rw [hit_yes top,hit_yes fr,one_mul,hit_no (show x≠(f y).h-2 by omega),
        zero_mul,add_zero,frontPay,if_neg (by omega)]
    by_cases two : (f y).m = 2 ∧ (f z).h+2 < (f y).h
    · have bot := active_at n (show (f z).h<x-1 by omega)
        (by unfold Row.owns; omega)
      rw [hit_no bot,if_pos two]
      norm_num
    · have bot : occupied T f y (x-1) := by
        by_cases one : (f y).m < 2
        · exact owns_occupied (Or.inr (by omega))
        refine ⟨by omega,Or.inr ?_⟩
        intro v nv
        by_cases vz : v=z
        · subst v
          omega
        have hv := (hidden_support ok.2 m inY n low le).2.1.le
        rw [show v=2*y-z by have one := n.2; have alt := nv.2; omega]
        omega
      rw [hit_yes bot,if_neg two]
      norm_num
  · have back : x=(f y).h-2 := by omega
    have top := active_at n (show (f z).h<x+1 by omega)
      (by unfold Row.owns; omega)
    have bot : occupied T f y (x-1) := owns_occupied (Or.inr (by omega))
    rw [hit_no fr,zero_mul,zero_add,hit_yes back,one_mul,backPay,if_pos (by omega),
        hit_no top,hit_yes bot]
    norm_num

theorem count (ok : Valid T L f) (hy : inside T y) (x : ℤ) :
    receives T f y x =
      hit (x=(f y).h+1) + cost T f y (y-1) x + cost T f y (y+1) x := by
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
      directed_forward hy _ (Or.inl rfl) lift,directed_forward hy _ (Or.inr rfl) lift]
  have le : x ≤ (f y).h := le_of_not_gt lift
  rw [hit_no (show x ≠ (f y).h+1 by omega),zero_add,receives]
  by_cases got : occupied T f y x
  · have idle (v : ℤ) (near : v=y-1 ∨ v=y+1) : cost T f y v x = 0 := by
      unfold cost
      split
      · exact directed_idle le ⟨by assumption,near⟩ got
      · rfl
    rw [if_pos got,idle _ (Or.inl rfl),idle _ (Or.inr rfl),add_zero]
  rw [if_neg got]
  have miss : ¬(f y).owns x := fun q ↦ got (owns_occupied q)
  have m : (f y).m ≠ 0 := by unfold Row.owns at miss; omega
  have no : ¬ ∀ z, neighbour T y z → x ≤ (f z).h := fun q ↦ got ⟨le,Or.inr q⟩
  obtain ⟨z,hz⟩ := not_forall.mp no
  obtain ⟨n,hlo⟩ := Classical.not_imp.mp hz
  have low := lt_of_not_ge hlo
  obtain ⟨nn,head,d⟩ := hidden_support ok.2 m hy n low le
  have other : cost T f y (2*y-z) x = 0 := by
    rw [cost,if_pos nn.1,directed,frontPay,if_pos (Or.inr (by have t := head.le; omega)),
      backPay,if_neg (by have t := head.le; omega),
      hit_no (show ¬ ((f y).h < x ∧ _) from fun h ↦ lift h.1)]
    ring
  have empty : hit (inside T z ∧ occupied T f z x) = 0 :=
    hit_no (fun h ↦ low.not_ge h.2.1)
  have full := hit_yes (show inside T (2*y-z) ∧ occupied T f (2*y-z) x from ⟨nn.1,d⟩)
  have fee := front_count ok n hy low miss le m
  have fixed : cost T f y z x = directed (f y) (f z) x := if_pos n.1
  rcases n.2 with rfl | rfl
  · rw [show 2*y-(y-1)=y+1 by omega] at other full
    rw [empty,full,fixed,other,add_zero,add_zero]
    exact fee
  · rw [show 2*y-(y+1)=y-1 by omega] at other full
    rw [empty,full,fixed,other,zero_add,add_zero]
    exact fee

end EdenTri
#print axioms EdenTri.hidden_support
#print axioms EdenTri.front_count
#print axioms EdenTri.count
