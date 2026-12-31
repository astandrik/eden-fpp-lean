import Q7ClipBase

/-! Truncation at the lower seam of a weighted atom. A functional constant
on the discarded levels can act on the freely translated upper tail. -/
noncomputable section
namespace EdenQuad.Clip
open Paid
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 20000000

def upper (r : Row01) : Row01 := r.filter fun p ↦ decide (5 ≤ p.2.1)

theorem center_tail (u : Msk) (k : Fin 24) (s : Fin 4) :
    upper (center01 u ((k.val:ℤ)-11) s) =
      upper (shiftRow01 ((k.val:ℤ)-11) (free01 s)) := by
  revert u k s
  decide +kernel

theorem upper_empty (r : Row01) (hr : ∀ p ∈ r, p.2.1 ≤ 4) : upper r = [] := by
  induction r with
  | nil => rfl
  | cons p r ih =>
    have hp : ¬ 5 ≤ p.2.1 := by have := hr p (by simp); omega
    have h := ih (fun t ht ↦ hr t (List.mem_cons_of_mem _ ht))
    simp only [upper,List.filter_cons,decide_eq_true_eq,if_neg hp] at h ⊢
    exact h

theorem table_tail (u : Msk) (x : ℤ) (s : Fin 4) :
    upper (table01 u (some (x,s))) = upper (shiftRow01 x (free01 s)) := by
  rw [table01]
  split
  · rw [upper_empty _ (fun _ hp ↦ (Join.blank_span u _ hp).2)]
    symm
    apply upper_empty
    intro p hp
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hp
    have t := Join.free_span s q hq
    change x + q.2.1 ≤ 4
    omega
  · split
    · let k : Fin 24 := ⟨(x+11).toNat, by omega⟩
      have hk : (k.val : ℤ) - 11 = x := by dsimp [k]; omega
      simpa only [hk] using center_tail u k s
    · rfl

theorem act_tail (r : Row01) (f : Atm → ℝ) (c : ℝ)
    (low : ∀ p : Pt, p.1 ≤ 4 → f (some p) = c) :
    act (weights01 r) f =
      act (weights01 r) (fun _ ↦ 1) * c +
      act (weights01 (upper r)) (fun a ↦ f a - c) := by
  induction r with
  | nil => simp [act,weights01,upper]
  | cons p r ih =>
    simp only [act,weights01,upper,List.filter_cons,List.map_cons,List.sum_cons,
      mul_one,decide_eq_true_eq] at ih ⊢
    rw [ih]
    split
    · simp only [List.map_cons,List.sum_cons]
      ring
    · rw [low p.2 (by omega)]
      ring

theorem act_tail_eq (i : ℤ) (r q : Row01) (f : Atm → ℝ) (c : ℝ)
    (low : ∀ p : Pt, p.1 ≤ i + 4 → f (some p) = c)
    (same : upper r = upper q) (mass : mass01 r = mass01 q) :
    act (weights01 (shiftRow01 i r)) f = act (weights01 (shiftRow01 i q)) f := by
  have unit : act (weights01 r) (fun _ ↦ 1) = act (weights01 q) (fun _ ↦ 1) := by
    apply mul_right_cancel₀ den01_real_pos.ne'
    rw [act_one01,act_one01,mass]
  have hl : ∀ p : Pt, p.1 ≤ 4 → f (shiftAtm01 i (some p)) = c := by
    intro p hp
    exact low (i+p.1,p.2) (add_le_add le_rfl hp)
  rw [act_shiftRow01,act_shiftRow01,act_tail r _ c hl,act_tail q _ c hl,same,unit]

theorem free_action (i : Row) (x : ℤ) (s : Fin 4) (f : Atm → ℝ) (c : ℝ)
    (low : ∀ p : Pt, p.1 ≤ i.h+4 → f (some p) = c) :
    act (G i (some (x,s))) f = act (weights01 (shiftRow01 x (free01 s))) f := by
  let a : Atm := some (x-i.h,s)
  have eq : shiftAtm01 (-i.h) (some (x,s)) = a := by
    simp [a,shiftAtm01,sub_eq_add_neg,add_comm]
  have mass : mass01 (table01 (cls i) a) = mass01 (shiftRow01 (x-i.h) (free01 s)) := by
    rw [(table01_safe (cls i) a).1,mass01_shift,(free01_checked s).1]
  have he := act_tail_eq i.h _ _ f c low (table_tail (cls i) (x-i.h) s) mass
  rw [shiftRow01_add,show i.h+(x-i.h)=x by omega] at he
  rw [G,lift,raw01,eq]
  exact he

theorem blank_action (i : Row) (f : Atm → ℝ) (c : ℝ)
    (low : ∀ p : Pt, p.1 ≤ i.h+4 → f (some p) = c) :
    act (G i none) f = c := by
  refine Eq.trans ?_ (act_const growth i none c)
  unfold act
  apply congrArg List.sum
  apply List.map_congr_left
  intro p hp
  obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hp
  obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hq
  have h := (Join.blank_span (cls i) r hr).2
  exact congrArg (_ * ·) (low (i.h+r.2.1,r.2.2) (by simp only; omega))

theorem low_action (i j : Row) (hi : i.h ≤ -16) (hj : j.h ≤ -16) (x : Atm)
    (f : Atm → ℝ) (c : ℝ) (low : ∀ p : Pt, p.1 ≤ -12 → f (some p) = c) :
    act (G i x) f = act (G j x) f := by
  have l : ∀ p : Pt, p.1 ≤ i.h+4 → f (some p) = c := fun p h ↦ low p (by omega)
  have r : ∀ p : Pt, p.1 ≤ j.h+4 → f (some p) = c := fun p h ↦ low p (by omega)
  rcases x with _ | ⟨y,s⟩
  · rw [blank_action i f c l,blank_action j f c r]
  · rw [free_action i y s f c l,free_action j y s f c r]

theorem low_then_high (i k j : Row) (hi : i.h ≤ -16) (hk : k.h ≤ -16)
    (hj : j.h = 0) (x : Atm) (f : Atm → ℝ) :
    act (G i x) (fun a ↦ act (G j a) f) = act (G k x) (fun a ↦ act (G j a) f) := by
  refine low_action i k hi hk x _ (act (G j none) f) ?_
  rintro ⟨y,s⟩ hp
  rw [G_low j y s (by simp only at hp; omega)]

theorem high_then_low (i k j : Row) (hi : i.h ≤ -15) (hk : k.h ≤ -15)
    (hj : j.h = 0) (x : Atm) (f : Atm → ℝ) :
    act (G j x) (fun a ↦ act (G i a) f) = act (G j x) (fun a ↦ act (G k a) f) := by
  unfold act
  apply congrArg List.sum
  apply List.map_congr_left
  intro p hp
  have h := min_level j x p hp
  have e : G i (some p.2) = G k (some p.2) := by
    rw [G_high i p.2.1 p.2.2 (by omega),G_high k p.2.1 p.2.2 (by omega)]
  exact congrArg (fun w ↦ p.1 * act w f) e

end EdenQuad.Clip
#print axioms EdenQuad.Clip.table_tail
#print axioms EdenQuad.Clip.low_action
#print axioms EdenQuad.Clip.low_then_high
#print axioms EdenQuad.Clip.high_then_low
