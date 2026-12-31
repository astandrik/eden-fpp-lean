import Q7Step

/-! An elementary flat-start bound. Above level nine each iteration acts on
the physical tail by a centered step. Control the second moment of the
excess by truncating its tail expansion before taking expectations. -/
noncomputable section
namespace EdenQuad
open Finset
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 16000

variable {G : Rule} {p : ℤ → ℝ}

theorem StencilLaw.center (d : StencilLaw p) :
    ∑ z ∈ stencil, p z * (z:ℝ) = 0 := by
  have neg : ∀ z ∈ stencil, -z ∈ stencil := by
    intro z hz
    unfold stencil at *
    rw [mem_Icc] at *
    omega
  have k : ∑ z ∈ stencil, p z * (z:ℝ) = -(∑ z ∈ stencil, p z * (z:ℝ)) := by
    rw [← sum_neg_distrib]
    refine sum_bij (fun z _ ↦ -z) neg ?_ ?_ ?_
    · exact fun _ _ _ _ e ↦ neg_injective e
    · exact fun z hz ↦ ⟨-z,neg z hz,neg_neg _⟩
    · intro z hz
      rw [d.symm z hz,Int.cast_neg,mul_neg,neg_neg]
  linarith

theorem StencilLaw.square (d : StencilLaw p) (x : ℝ) :
    (∑ z ∈ stencil, p z * (x+(z:ℝ))^2) = x^2 + variance p := by
  have exp : ∀ z, p z * (x+(z:ℝ))^2 =
      p z * x^2 + p z * z * (2*x) + p z * (z:ℝ)^2 := by intro z; ring
  simp_rw [exp]
  rw [sum_add_distrib,sum_add_distrib,← sum_mul,← sum_mul,d.unit,d.center]
  unfold variance
  ring

def stripe (k : ℕ) : ℝ := 2*(k:ℝ)+1

def clip (n : ℕ) (z : ℤ) (a : Atm) :=
  ∑ k ∈ range n, stripe k * tail (9+k-z) a

def quad (a : Atm) : ℝ := (max (ht a - 9) 0)^2

theorem clip_lead (n : ℕ) (z : ℤ) (x : Pt) :
    clip n z (some x) = ((min n (x.1+z-9).toNat : ℕ) : ℝ)^2 := by
  induction n with
  | zero => simp [clip]
  | succ n ih =>
    unfold clip at ih ⊢
    rw [sum_range_succ,ih,tail]
    by_cases h : 9+(n:ℤ)-z < x.1
    · rw [if_pos h,min_eq_left (by omega),min_eq_left (by omega),Nat.cast_succ,stripe]
      ring
    · rw [if_neg h,min_eq_right (by omega),min_eq_right (by omega),mul_zero,add_zero]

theorem clip_le (n : ℕ) (z : ℤ) (x : Pt) :
    clip n z (some x) ≤ (max (ht (some x)-9) 0 + (z:ℝ))^2 := by
  rw [clip_lead,ht]
  by_cases h : x.1 + z ≤ 9
  · rw [show (x.1+z-9).toNat = 0 by omega,_root_.min_zero,Nat.cast_zero]
    exact (zero_pow (by decide : 2 ≠ 0)).trans_le (sq_nonneg _)
  have u : ((min n (x.1+z-9).toNat : ℕ) : ℝ) ≤
      (x.1:ℝ)-9+(z:ℝ) := by
    exact_mod_cast (show ((min n (x.1+z-9).toNat : ℕ):ℤ) ≤ x.1-9+z by omega)
  exact pow_le_pow_left₀ (Nat.cast_nonneg _)
    (u.trans (add_le_add_left (le_max_left _ _) _)) _

theorem clip_done {n : ℕ} {x : Pt} (hx : x.1 ≤ (n:ℤ)+9) :
    clip n 0 (some x) = quad (some x) := by
  rw [clip_lead,min_eq_right (by omega),quad,ht]
  congr 1
  exact_mod_cast (show ((x.1+0-9).toNat:ℤ) = max (x.1-9) 0 by omega)

theorem cap_inside (w : Weights) :
    ∃ m : ℕ, ∀ n ≥ m, act w (clip n 0) = act w quad := by
  have lim : ∃ m : ℕ, ∀ u ∈ w, u.2.1 ≤ (m:ℤ) + 9 := by
    induction w with
    | nil => exact ⟨0,by simp⟩
    | cons p w ih =>
      obtain ⟨m,h⟩ := ih
      refine ⟨max m p.2.1.toNat,?_⟩
      intro u hu
      rcases List.mem_cons.mp hu with rfl|q
      · omega
      · have t := h u q
        omega
  obtain ⟨m,h⟩ := lim
  exact ⟨m,fun n hn ↦ act_congr w (fun u hu ↦ clip_done (by have t := h u hu; omega))⟩

theorem cap_twice (w : Weights) (G : Rule) :
    ∃ n, act w (fun b ↦ act (G ground b) (clip n 0)) =
      act w (fun b ↦ act (G ground b) quad) := by
  have cap : ∃ m : ℕ, ∀ n ≥ m, ∀ u ∈ w,
      act (G ground (some u.2)) (clip n 0) = act (G ground (some u.2)) quad := by
    induction w with
    | nil => exact ⟨0,by simp⟩
    | cons p w ih =>
      obtain ⟨m,h⟩ := ih
      obtain ⟨r,q⟩ := cap_inside (G ground (some p.2))
      refine ⟨max m r,?_⟩
      intro n hn u hu
      rcases List.mem_cons.mp hu with rfl | v
      · exact q n (by omega)
      · exact h n (by omega) u v
  obtain ⟨m,h⟩ := cap
  exact ⟨m,act_congr _ (h m le_rfl)⟩

theorem tail_transfer (d : FlatSteps G p) (a : Atm) (n : ℕ) :
    act (G ground a) (fun b ↦ act (G ground b) (clip n 0)) =
      act (G ground a) (fun b ↦ ∑ z ∈ stencil, p z * clip n z b) := by
  have first (b : Atm) : act (G ground b) (clip n 0) =
      ∑ k ∈ range n, stripe k * act (G ground b) (tail (9+k)) := by
    unfold clip
    simp only [sub_zero]
    exact act_weighted (G ground b) _ stripe (fun k ↦ tail (9+k))
  simp_rw [first]
  rw [act_weighted _ _ stripe (fun k b ↦ act (G ground b) (tail (9+k))),
      act_weighted _ _ p (clip n)]
  have step (k : ℕ) :
      act (G ground a) (fun b ↦ act (G ground b) (tail (9+k))) =
        ∑ z ∈ stencil, p z * act (G ground a) (tail (9+k-z)) := d.carry a _ (by omega)
  simp_rw [step,mul_sum]
  rw [sum_comm]
  refine sum_congr rfl ?_
  intro z _
  unfold clip
  rw [act_weighted _ _ stripe (fun k ↦ tail (9+k-z)),mul_sum]
  exact sum_congr rfl fun _ _ ↦ by ring

theorem quad_step (growth : Growth G) (pLaw : StencilLaw p) (d : FlatSteps G p) (a : Atm) :
    act (G ground a) (fun b ↦ act (G ground b) quad) ≤
      act (G ground a) quad + variance p := by
  obtain ⟨n,h⟩ := cap_twice (G ground a) G
  rw [← h,tail_transfer d]
  have point (x : Pt) :
      (∑ z ∈ stencil, p z * clip n z (some x)) ≤ quad (some x) + variance p := by
    rw [quad,← pLaw.square]
    exact sum_le_sum (fun z hz ↦ mul_le_mul_of_nonneg_left (clip_le n z x)
      (pLaw.positive z hz))
  refine (act_mono _ (growth.positive _ _) (g:=fun b ↦ quad b + variance p) point).trans_eq ?_
  rw [act_add,act_const growth]

theorem initial_moment (growth : Growth G) (pLaw : StencilLaw p) (d : FlatSteps G p)
    (n : ℕ) : ev G (List.replicate (n+1) ground) quad ≤ (n:ℝ)*variance p := by
  induction n with
  | zero =>
    rw [List.replicate_succ,List.replicate_zero,ev,ev,Nat.cast_zero,zero_mul]
    obtain ⟨m,h⟩ := cap_inside (G ground none)
    rw [← h m le_rfl]
    unfold clip
    rw [act_weighted _ _ stripe (fun k ↦ tail (9+k-0))]
    refine le_of_eq (sum_eq_zero ?_)
    intro i _
    rw [d.start _ (by omega),mul_zero]
  | succ n ih =>
    rw [List.replicate_succ,List.replicate_succ,ev,ev,Nat.cast_succ,add_mul,one_mul]
    refine (ev_mono growth _ (quad_step growth pLaw d)).trans ?_
    rw [ev_add,ev_const growth]
    rw [List.replicate_succ,ev] at ih
    exact add_le_add_left ih _

theorem price_from_moment {B w : ℝ} {l : List Row} (growth : Growth G)
    (bound : ev G l quad ≤ w) (hb : 11 ≤ B) (hB : w ≤ (B-11)^2) :
    price G l ≤ B := by
  unfold price
  by_contra! over
  let m := ev G l ht - 9
  have high : B - 11 < m := by unfold m; linarith
  have d : 0 ≤ m := by linarith
  have tangent (a : Atm) : 2*m*ht a ≤ quad a + (18*m + m^2) := by
    have u := mul_le_mul_of_nonneg_left (le_max_left (ht a-9) 0) d
    have q := sq_nonneg (max (ht a-9) 0 - m)
    unfold quad
    linarith only [q,u]
  have test := ev_mono growth l tangent
  rw [ev_mul, ev_add, ev_const growth] at test
  have strict := mul_pos (sub_pos.mpr high)
    (show 0 < m + (B-11) by linarith)
  have eq : ev G l ht = m + 9 := by unfold m; ring
  rw [eq] at test
  linarith only [test,bound,hB,strict]

theorem simple_start {B : ℝ} (growth : Growth G) (pLaw : StencilLaw p) (d : Flat G p)
    (n : ℕ) (hb : 11 ≤ B) (hB : (n:ℝ)*variance p ≤ (B-11)^2) :
    price G (List.replicate (n+1) ground) ≤ B :=
  price_from_moment growth (initial_moment growth pLaw d.steps n) hb hB

end EdenQuad
#print axioms EdenQuad.tail_transfer
#print axioms EdenQuad.quad_step
#print axioms EdenQuad.initial_moment
#check EdenQuad.simple_start
#print axioms EdenQuad.simple_start
