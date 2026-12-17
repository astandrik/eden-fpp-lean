import PricesBounded01
import IntImpulse01

/-! A conservative bound on all signed coordinates before rounding. -/
noncomputable section
namespace EdenForty.Packed
open Finset Mixture
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 12000

theorem short_mono01 {x : Atm} {r s : ℤ} (h : short01 r x) (hrs : r ≤ s) :
    short01 s x := by
  rcases x with _ | ⟨z,t⟩
  · exact trivial
  change -r ≤ z ∧ z ≤ r at h
  change -s ≤ z ∧ z ≤ s
  omega

theorem eval_bound01 (w : Weights) (f : Atm → ℝ) (v : ℝ)
    (hp : ∀ p ∈ w, 0 ≤ p.1) (h : ∀ p ∈ w, |f (some p.2)| ≤ v) :
    |act w f| ≤ act w (fun _ ↦ v) := by
  induction w with
  | nil => simp [act]
  | cons a w ih =>
    have ha := hp a (List.mem_cons_self ..)
    have hw := ih (fun p b ↦ hp p (List.mem_cons_of_mem _ b))
      (fun p b ↦ h p (List.mem_cons_of_mem _ b))
    have e := mul_le_mul_of_nonneg_left (h a (List.mem_cons_self ..)) ha
    rw [← abs_of_nonneg ha] at e
    rw [← abs_mul, abs_of_nonneg ha] at e
    have actcons (g : Atm → ℝ) : act (a::w) g = a.1*g (some a.2) + act w g := by
      simp [act]
    rw [actcons, actcons]
    exact (abs_add_le _ _).trans (add_le_add e hw)

theorem row_bound01 (i : ℤ) (a : Atm) (f : Atm → ℝ) (v : ℝ)
    (h : ∀ p ∈ g01 i a, |f (some p.2)| ≤ v) : |act (g01 i a) f| ≤ v :=
  (eval_bound01 _ f v (growth01.positive _ _) h).trans (act_const growth01 i a v).le

theorem inc_bound01 (i k : ℤ) (a b : Atm) (hi : -16 ≤ i ∧ i ≤ 1) (hk : -16 ≤ k ∧ k ≤ 1)
    (ha : short01 109 a) (hb : short01 109 b) : |inc g01 join01 i k a b| ≤ 262 := by
  have one (j : ℤ) (hj : -16 ≤ j ∧ j ≤ 1) : |act (g01 j b) (join01 a)| ≤ 131 := by
    apply row_bound01
    intro p h
    exact join01_bound a _ (short_mono01 ha (by decide)) (occurs01 hj (by decide) hb p h)
  exact (abs_sub _ _).trans (le_trans (add_le_add (one k hk) (one i hi)) (by norm_num))

theorem edge_bound01 (i : ℤ) (a b : Atm) (hi : -16 ≤ i ∧ i ≤ 0)
    (ha : short01 109 a) (hb : short01 109 b) : |edge01 i a b| ≤ 532 := by
  have cj (a b : Atm) : |act (g01 i a) (j01 b)| ≤ 3 :=
    row_bound01 i a (j01 b) 3 fun _ _ ↦ j01_bound _ _
  have e : |2 * inc g01 join01 i (i+1) a b| ≤ 524 := by
    rw [abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2)]
    linarith only [inc_bound01 i (i+1) a b (by omega) (by omega) ha hb]
  unfold edge01
  refine (abs_sub _ _).trans ?_
  exact (add_le_add ((abs_add_le _ _).trans (add_le_add e (s01_bound i a b)))
    ((abs_add_le _ _).trans (add_le_add (cj b a) (cj a b)))).trans (by norm_num)

theorem part_bound01 (i j : ℤ) (a b : Atm) (hi : -16 ≤ i ∧ i ≤ 0)
    (hj : -16 ≤ j ∧ j ≤ 0) (ha : short01 80 a) (hb : short01 80 b) :
    |part g01 join01 edge01 i j a b| ≤ 17300 := by
  apply row_bound01
  intro p h
  have hs : short01 109 (some p.2) :=
    short_mono01 (occurs01 (i := j) (by omega) (by decide) hb p h) (by decide)
  have ht : short01 109 a := short_mono01 ha (by decide)
  have v : |∑ k ∈ Ioc i j, inc g01 join01 i k a (some p.2)| ≤ 4192 := by
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    have w : ∑ k ∈ Ioc i j, |inc g01 join01 i k a (some p.2)| ≤
        ∑ _k ∈ Ioc i j, (262:ℝ) := by
      apply sum_le_sum
      intro k hk
      rw [mem_Ioc] at hk
      exact inc_bound01 i k a _ (by omega) (by omega) ht hs
    refine w.trans ?_
    rw [sum_const, nsmul_eq_mul, Int.card_Ioc]
    have hu : ((j-i).toNat:ℝ) ≤ 16 := by exact_mod_cast (show (j-i).toNat ≤ 16 by omega)
    linarith only [hu]
  refine (abs_add_le _ _).trans ?_
  rw [abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 4)]
  linarith only [v, edge_bound01 i a _ hi ht hs]

theorem raw_bound01 (d : ℕ) (hd : d ≤ 16) (a b : Atm)
    (ha : short01 80 a) (hb : short01 80 b) :
    |contactInt01 (-(d:ℤ)) 0 a b| ≤ 34600 * cd01 := by
  have e : |contact g01 join01 edge01 (-(d:ℤ)) 0 a b| ≤ 34600 :=
    (abs_add_le _ _).trans ((add_le_add
      (part_bound01 (-(d:ℤ)) 0 a b (by omega) (by omega) ha hb)
      (part_bound01 0 (-(d:ℤ)) b a (by omega) (by omega) hb ha)).trans (by norm_num))
  rw [contact01_eq, abs_div, abs_of_pos cd01_pos, div_le_iff₀ cd01_pos] at e
  exact_mod_cast e

theorem dif_bound01 (l : ℤ) (i : ℕ) (f : Atm → ℤ) (B : ℤ)
    (hl : -80 ≤ l) (hu : l+(i/3:ℕ)+1 ≤ 80)
    (h : ∀ a, short01 80 a → |f a| ≤ B) :
    |diffZ01 l i f| ≤ 4*B := by
  let u := l + ((i/3:ℕ):ℤ)
  have h0 (s : Fin 4) : |f (some (u,s))| ≤ B := h _ (by
    change -80 ≤ u ∧ u ≤ 80
    unfold u
    omega)
  have h1 (s : Fin 4) : |f (some (u+1,s))| ≤ B := h _ (by
    change -80 ≤ u+1 ∧ u+1 ≤ 80
    unfold u
    omega)
  have bp := (abs_nonneg _).trans (h0 0)
  change |impulseZ01 f u (i%3)| ≤ 4*B
  unfold impulseZ01 weightZ01
  split_ifs
  · exact (abs_sub _ _).trans ((add_le_add
      ((abs_add_le _ _).trans (add_le_add (h0 0) (h0 1)))
      ((abs_add_le _ _).trans (add_le_add (h1 0) (h1 1)))).trans (by omega))
  · exact (abs_sub _ _).trans ((add_le_add (h0 1) (h0 0)).trans (by omega))
  · exact (abs_sub _ _).trans ((add_le_add (h0 3) (h0 2)).trans (by omega))

theorem matrix_bound01 (d i j : ℕ) (hd : d ≤ 16)
    (hi : i < 3*(133+d)) (hj : j < 399) : |matrixZ01 d i j| < (2:ℤ)^560 := by
  have h : |matrixZ01 d i j| ≤ 4*(4*(34600*cd01)) := by
    apply dif_bound01 _ _ _ _ (by omega) (by omega)
    intro a ha
    apply dif_bound01 _ _ _ _ (by omega) (by omega)
    exact fun b hb ↦ raw_bound01 d hd a b ha hb
  exact h.trans_lt (by rw [cd01_eq]; decide +kernel)

end EdenForty.Packed
#print axioms EdenForty.Packed.matrix_bound01
