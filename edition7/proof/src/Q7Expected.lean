import Q7Machine

/-! Finite-mixture linearity and the current identity. Adapted from
Eden v5 Abstract40.lean to row indices with held masks. -/
noncomputable section
namespace EdenQuad
open Finset
set_option autoImplicit false
set_option maxHeartbeats 3500000
set_option maxRecDepth 18000

variable {G : Rule} {I J : Two} {E : Row → Two} {v η : ℝ}

theorem act_add (w : Weights) (f g : Atm → ℝ) :
    act w (fun a ↦ f a + g a) = act w f + act w g := by
  induction w with
  | nil => simp [act]
  | cons p w ih =>
    unfold act at *
    simp only [List.map_cons, List.sum_cons, ih]
    ring

theorem act_mul (w : Weights) (c : ℝ) (f : Atm → ℝ) :
    act w (fun a ↦ c * f a) = c * act w f := by
  induction w with
  | nil => simp [act]
  | cons p w ih =>
    unfold act at *
    simp only [List.map_cons, List.sum_cons, ih]
    ring

theorem act_const (growth : Growth G) (i : Row) (a : Atm) (c : ℝ) :
    act (G i a) (fun _ ↦ c) = c := by
  simpa only [mul_one, growth.unit] using act_mul (G i a) c (fun _ ↦ 1)

theorem act_mono (w : Weights) (pos : ∀ t ∈ w, 0 ≤ t.1) {f g : Atm → ℝ}
    (h : ∀ p, f (some p) ≤ g (some p)) : act w f ≤ act w g := by
  induction w with
  | nil => exact le_rfl
  | cons p w ih =>
    have hp := mul_le_mul_of_nonneg_left (h p.2) (pos p (List.mem_cons_self ..))
    have hw := ih (fun t ht ↦ pos t (List.mem_cons_of_mem _ ht))
    simpa only [act, List.map_cons, List.sum_cons] using add_le_add hp hw

theorem ev_add (G : Rule) (h : List Row) (f g : Atm → ℝ) :
    ev G h (fun a ↦ f a + g a) = ev G h f + ev G h g := by
  induction h generalizing f g with
  | nil => rfl
  | cons i h ih => simp only [ev, act_add, ih]

theorem ev_mul (G : Rule) (h : List Row) (c : ℝ) (f : Atm → ℝ) :
    ev G h (fun a ↦ c * f a) = c * ev G h f := by
  induction h generalizing f with
  | nil => rfl
  | cons i h ih => simp only [ev, act_mul, ih]

theorem ev_sub (G : Rule) (h : List Row) (f g : Atm → ℝ) :
    ev G h (fun a ↦ f a - g a) = ev G h f - ev G h g := by
  have neg := ev_mul G h (-1) g
  simp only [neg_one_mul] at neg
  simp only [sub_eq_add_neg, ev_add, neg]

theorem ev_zero (G : Rule) (h : List Row) : ev G h (fun _ ↦ 0) = 0 := by
  simpa only [zero_mul] using ev_mul G h 0 ht

theorem ev_const (growth : Growth G) (h : List Row) (c : ℝ) :
    ev G h (fun _ ↦ c) = c := by
  induction h with
  | nil => rfl
  | cons i h ih => simp only [ev, act_const growth, ih]

theorem ev_sum (G : Rule) (h : List Row) (s : Finset ℤ) (f : ℤ → Atm → ℝ) :
    ev G h (fun a ↦ ∑ k ∈ s, f k a) = ∑ k ∈ s, ev G h (f k) := by
  induction s using Finset.induction_on with
  | empty => simp only [sum_empty, ev_zero]
  | @insert k s hk ih => simp only [sum_insert hk, ev_add, ih]

theorem ev_mono (growth : Growth G) (h : List Row) {f g : Atm → ℝ}
    (le : ∀ a, f a ≤ g a) : ev G h f ≤ ev G h g := by
  induction h generalizing f g with
  | nil => exact le none
  | cons i h ih =>
    simp only [ev]
    exact ih fun a ↦ act_mono _ (growth.positive i a) fun p ↦ le (some p)

theorem ev_nonempty (growth : Growth G) (h : List Row) (ne : h ≠ []) {f g : Atm → ℝ}
    (le : ∀ p, f (some p) ≤ g (some p)) : ev G h f ≤ ev G h g := by
  cases h with
  | nil => contradiction
  | cons i h =>
    simp only [ev]
    exact ev_mono growth h fun a ↦ act_mono _ (growth.positive i a) le

theorem ev_fixed (growth : Growth G) (i : Row) (h : List Row) (f : Atm → ℝ)
    (c : ℝ) (eq : ∀ p, f (some p) = c) : ev G (i :: h) f = c := by
  rw [← ev_const growth (i :: h) c]
  exact le_antisymm
    (ev_nonempty growth _ (by simp) fun p ↦ (eq p).le)
    (ev_nonempty growth _ (by simp) fun p ↦ (eq p).ge)

theorem exchange_act (G : Rule) (l : List Row) (w : Weights) (b : Two) :
    ev G l (fun a ↦ act w (b a)) = act w (fun x ↦ ev G l (fun a ↦ b a x)) := by
  induction w with
  | nil => simp only [act, List.map_nil, List.sum_nil, ev_zero]
  | cons p w ih =>
    unfold act at *
    simp only [List.map_cons, List.sum_cons, ev_add, ev_mul, ih]

theorem exchange (G : Rule) (l r : List Row) (b : Two) :
    ev G l (fun a ↦ ev G r (b a)) = ev G r (fun x ↦ ev G l (fun a ↦ b a x)) := by
  induction r generalizing b with
  | nil => rfl
  | cons i r ih =>
    simp only [ev]
    rw [ih (fun a t ↦ act (G i t) (b a))]
    simp only [exchange_act]

theorem flip (G : Rule) (l r : List Row) (b : Two) :
    both G l r (fun a c ↦ b c a) = both G r l b :=
  exchange G l r (fun a c ↦ b c a)

theorem on_left (G : Rule) (l r : List Row) (i : Row) (b : Two) :
    both G (i :: l) r b = both G l r (fun a t ↦ act (G i a) (fun x ↦ b x t)) := by
  simp only [both, ev, exchange_act]

theorem on_right (G : Rule) (l r : List Row) (i : Row) (b : Two) :
    both G l (i :: r) b = both G l r (fun a t ↦ act (G i t) (b a)) := rfl

theorem slide (glue : Glue G I) (l r : List Row) (i : Row) :
    both G (i :: l) r I = both G l (i :: r) I := by
  rw [on_left, on_right]
  apply congrArg (both G l r)
  funext a b
  rw [glue.step i a b]
  exact congrArg _ (funext fun x ↦ glue.symm x b)

theorem stitch (glue : Glue G I) (l r : List Row) :
    both G l r I = ev G (l.reverse ++ r) ht := by
  induction l generalizing r with
  | nil =>
    have e : I none = ht := funext glue.blank
    simp only [both, ev, e, List.reverse_nil, List.nil_append]
  | cons i l ih =>
    rw [slide glue, ih]
    simp only [List.reverse_cons, List.append_assoc, List.cons_append, List.nil_append]


theorem gain (glue : Glue G I) (l r : List Row) (i k : Row) :
    price G (l ++ k :: r) - price G (l ++ i :: r) =
      both G l.reverse r (inc G I i k) := by
  have e (x : Row) : ev G (l ++ x :: r) ht = both G l.reverse (x :: r) I := by
    rw [stitch glue, List.reverse_reverse]
  unfold price
  rw [e, e, on_right, on_right]
  unfold inc
  simp only [both, ev_sub]
  ring

theorem finish (growth : Growth G) (h : List Row) (j : ℤ) (hj : (⟨j,0⟩ : Row) ∈ h) :
    (j : ℝ) ≤ price G h := by
  induction h with
  | nil => contradiction
  | cons i h ih =>
    rcases List.mem_cons.mp hj with rfl | hmem
    · have emin := ev_mono growth h (f := fun _ ↦ (j : ℝ) - 2)
        (g := fun a ↦ act (G ⟨j,0⟩ a) ht) (growth.floor j)
      rw [ev_const growth] at emin
      unfold price
      rw [ev]
      linarith only [emin]
    · have ne : h ≠ [] := by intro he; subst h; contradiction
      have rise := ev_nonempty growth h ne (f := ht)
        (g := fun a ↦ act (G i a) ht) (growth.rises i)
      exact (ih hmem).trans (add_le_add_left rise 2)

theorem from_views (growth : Growth G) (h : List Row) (f : Atm → ℝ)
    (test : ∀ x, view G f x ≤ η) : ev G h f ≤ η := by
  cases h with
  | nil => exact test none
  | cons i h =>
    rw [ev, ← ev_const growth h η]
    exact ev_mono growth h fun a ↦ test (some (i, a))

theorem leftCurrent (growth : Growth G) (ac : Accounting G I J E v) (i : Row) (r : List Row) :
    both G [] (i :: r) J = 2 * v :=
  ev_fixed growth i r (J none) _ ac.start

theorem rightCurrent (growth : Growth G) (ac : Accounting G I J E v) (i : Row) (l : List Row) :
    both G (i :: l) [] J = 0 :=
  ev_fixed growth i l (fun a ↦ J a none) _ ac.stop

theorem both_add (G : Rule) (l r : List Row) (f g : Two) :
    both G l r (fun a b ↦ f a b + g a b) = both G l r f + both G l r g := by
  simp only [both, ev_add]

theorem both_sub (G : Rule) (l r : List Row) (f g : Two) :
    both G l r (fun a b ↦ f a b - g a b) = both G l r f - both G l r g := by
  simp only [both, ev_sub]

theorem both_mul (G : Rule) (l r : List Row) (c : ℝ) (f : Two) :
    both G l r (fun a b ↦ c * f a b) = c * both G l r f := by
  simp only [both, ev_mul]

theorem both_sum (G : Rule) (l r : List Row) (s : Finset ℤ) (f : ℤ → Two) :
    both G l r (fun a b ↦ ∑ k ∈ s, f k a b) = ∑ k ∈ s, both G l r (f k) := by
  simp only [both, ev_sum]

theorem balance (glue : Glue G I) (ac : Accounting G I J E v) (p r : List Row) (i : Row) :
    both G p.reverse r (E i) + both G r p.reverse (E i) =
      4 * (price G (p ++ (east i) :: r) - price G (p ++ i :: r)) -
      2 * (both G p.reverse (i :: r) J - both G (i :: p.reverse) r J) := by
  have e := congrArg (both G p.reverse r)
    (show (fun a b ↦ E i a b + E i b a) =
      fun a b ↦ 4 * inc G I i (east i) a b -
        2 * (act (G i b) (J a) - act (G i a) (fun x ↦ J x b)) from
      funext fun a ↦ funext fun b ↦ ac.split i a b)
  rw [both_add, flip G p.reverse r (E i), both_sub, both_mul, both_mul, both_sub] at e
  rw [gain glue, on_right, on_left]
  exact e

theorem inc_swap (glue : Glue G I) (l r : List Row) (i k : Row) :
    both G l r (inc G I i k) = both G r l (inc G I i k) := by
  rw [← flip G l r (inc G I i k)]
  apply congrArg (both G l r)
  funext a b
  unfold inc
  rw [glue.step k a b, glue.step i a b]

theorem edge_bound (growth : Growth G) (edge : Edges G E η) (i : Row)
    (hi : i.m ≤ 3) (l : List Row) : both G l [] (E i) ≤ η :=
  from_views growth l (fun a ↦ E i a none) (edge i hi)

theorem both_zero (G : Rule) (l r : List Row) :
    both G l r (fun _ _ ↦ 0) = 0 := by
  simp only [both,ev_zero]

theorem average_vertical (G : Rule) (l r : List Row) (i j : Row) (F : Row → Two) :
    both G l r (fun a b ↦ vertical i j (fun k ↦ F k a b)) =
      vertical i j (fun k ↦ both G l r (F k)) := by
  unfold vertical
  rw [both_add,both_add,both_mul,both_mul]
  have a : both G l r (fun u v ↦ ∑ x ∈ Ioc i.h j.h,
      if j.owns x then F (rise i x) u v else 0) =
      ∑ x ∈ Ioc i.h j.h, if j.owns x then both G l r (F (rise i x)) else 0 := by
    rw [both_sum G l r _ (fun x u v ↦ if j.owns x then F (rise i x) u v else 0)]
    refine sum_congr rfl ?_
    intro x _
    by_cases h : j.owns x
    · simp only [if_pos h]
    · simp only [if_neg h,both_zero]
  rw [a]

theorem face (G : Rule) (I : Two) (E : Row → Two) (l r : List Row) (i j : Row) :
    both G l r (part G I E i j) = both G l (j :: r) (E i) +
      4 * vertical i j (fun k ↦ both G l (j :: r) (inc G I i k)) := by
  change both G l (j :: r)
    (fun a b ↦ E i a b + 4 * vertical i j (fun k ↦ inc G I i k a b)) = _
  rw [both_add, both_mul, average_vertical G l _ _ _ (inc G I i)]

end EdenQuad
#print axioms EdenQuad.stitch
#print axioms EdenQuad.finish
#print axioms EdenQuad.balance
#print axioms EdenQuad.face
