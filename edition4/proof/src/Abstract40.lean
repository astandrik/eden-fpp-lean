import Machine40

/-! An open-wall potential for any finite mixture satisfying the four local conditions. -/

noncomputable section
namespace EdenForty
namespace Mixture
open Finset
set_option autoImplicit false
set_option maxHeartbeats 2500000
set_option maxRecDepth 8192

variable {G : Rule} {I J : Two} {E : ℤ → Two} {v η : ℝ}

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

theorem act_const (growth : Growth G) (i : ℤ) (a : Atm) (c : ℝ) :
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

/-- Testing a nearest-first message against a real-valued function. -/
def ev (G : Rule) : List ℤ → (Atm → ℝ) → ℝ
  | [], f => f none
  | i :: h, f => ev G h (fun a ↦ act (G i a) f)

theorem ev_add (G : Rule) (h : List ℤ) (f g : Atm → ℝ) :
    ev G h (fun a ↦ f a + g a) = ev G h f + ev G h g := by
  induction h generalizing f g with
  | nil => rfl
  | cons i h ih => simp only [ev, act_add, ih]

theorem ev_mul (G : Rule) (h : List ℤ) (c : ℝ) (f : Atm → ℝ) :
    ev G h (fun a ↦ c * f a) = c * ev G h f := by
  induction h generalizing f with
  | nil => rfl
  | cons i h ih => simp only [ev, act_mul, ih]

theorem ev_sub (G : Rule) (h : List ℤ) (f g : Atm → ℝ) :
    ev G h (fun a ↦ f a - g a) = ev G h f - ev G h g := by
  have neg := ev_mul G h (-1) g
  simp only [neg_one_mul] at neg
  simp only [sub_eq_add_neg, ev_add, neg]

theorem ev_zero (G : Rule) (h : List ℤ) : ev G h (fun _ ↦ 0) = 0 := by
  simpa only [zero_mul] using ev_mul G h 0 ht

theorem ev_const (growth : Growth G) (h : List ℤ) (c : ℝ) :
    ev G h (fun _ ↦ c) = c := by
  induction h with
  | nil => rfl
  | cons i h ih => simp only [ev, act_const growth, ih]

theorem ev_sum (G : Rule) (h : List ℤ) (s : Finset ℤ) (f : ℤ → Atm → ℝ) :
    ev G h (fun a ↦ ∑ k ∈ s, f k a) = ∑ k ∈ s, ev G h (f k) := by
  induction s using Finset.induction_on with
  | empty => simp only [sum_empty, ev_zero]
  | @insert k s hk ih => simp only [sum_insert hk, ev_add, ih]

theorem ev_mono (growth : Growth G) (h : List ℤ) {f g : Atm → ℝ}
    (le : ∀ a, f a ≤ g a) : ev G h f ≤ ev G h g := by
  induction h generalizing f g with
  | nil => exact le none
  | cons i h ih =>
    simp only [ev]
    exact ih fun a ↦ act_mono _ (growth.positive i a) fun p ↦ le (some p)

theorem ev_nonempty (growth : Growth G) (h : List ℤ) (ne : h ≠ []) {f g : Atm → ℝ}
    (le : ∀ p, f (some p) ≤ g (some p)) : ev G h f ≤ ev G h g := by
  cases h with
  | nil => contradiction
  | cons i h =>
    simp only [ev]
    exact ev_mono growth h fun a ↦ act_mono _ (growth.positive i a) le

theorem ev_fixed (growth : Growth G) (i : ℤ) (h : List ℤ) (f : Atm → ℝ)
    (c : ℝ) (eq : ∀ p, f (some p) = c) : ev G (i :: h) f = c := by
  rw [← ev_const growth (i :: h) c]
  exact le_antisymm
    (ev_nonempty growth _ (by simp) fun p ↦ (eq p).le)
    (ev_nonempty growth _ (by simp) fun p ↦ (eq p).ge)

theorem exchange_act (G : Rule) (l : List ℤ) (w : Weights) (b : Two) :
    ev G l (fun a ↦ act w (b a)) = act w (fun x ↦ ev G l (fun a ↦ b a x)) := by
  induction w with
  | nil => simp only [act, List.map_nil, List.sum_nil, ev_zero]
  | cons p w ih =>
    unfold act at *
    simp only [List.map_cons, List.sum_cons, ev_add, ev_mul, ih]

theorem exchange (G : Rule) (l r : List ℤ) (b : Two) :
    ev G l (fun a ↦ ev G r (b a)) = ev G r (fun x ↦ ev G l (fun a ↦ b a x)) := by
  induction r generalizing b with
  | nil => rfl
  | cons i r ih =>
    simp only [ev]
    rw [ih (fun a t ↦ act (G i t) (b a))]
    simp only [exchange_act]

def both (G : Rule) (l r : List ℤ) (b : Two) : ℝ :=
  ev G l (fun a ↦ ev G r (b a))

theorem flip (G : Rule) (l r : List ℤ) (b : Two) :
    both G l r (fun a c ↦ b c a) = both G r l b :=
  exchange G l r (fun a c ↦ b c a)

theorem on_left (G : Rule) (l r : List ℤ) (i : ℤ) (b : Two) :
    both G (i :: l) r b = both G l r (fun a t ↦ act (G i a) (fun x ↦ b x t)) := by
  simp only [both, ev, exchange_act]

theorem on_right (G : Rule) (l r : List ℤ) (i : ℤ) (b : Two) :
    both G l (i :: r) b = both G l r (fun a t ↦ act (G i t) (b a)) := rfl

theorem slide (glue : Glue G I) (l r : List ℤ) (i : ℤ) :
    both G (i :: l) r I = both G l (i :: r) I := by
  rw [on_left, on_right]
  apply congrArg (both G l r)
  funext a b
  rw [glue.step i a b]
  exact congrArg _ (funext fun x ↦ glue.symm x b)

theorem stitch (glue : Glue G I) (l r : List ℤ) :
    both G l r I = ev G (l.reverse ++ r) ht := by
  induction l generalizing r with
  | nil =>
    have e : I none = ht := funext glue.blank
    simp only [both, ev, e, List.reverse_nil, List.nil_append]
  | cons i l ih =>
    rw [slide glue, ih]
    simp only [List.reverse_cons, List.append_assoc, List.cons_append, List.nil_append]

def price (G : Rule) (h : List ℤ) : ℝ := ev G h ht + 2

theorem gain (glue : Glue G I) (l r : List ℤ) (i k : ℤ) :
    price G (l ++ k :: r) - price G (l ++ i :: r) =
      both G l.reverse r (inc G I i k) := by
  have e (x : ℤ) : ev G (l ++ x :: r) ht = both G l.reverse (x :: r) I := by
    rw [stitch glue, List.reverse_reverse]
  unfold price
  rw [e, e, on_right, on_right]
  unfold inc
  simp only [both, ev_sub]
  ring

theorem finish (growth : Growth G) (h : List ℤ) (j : ℤ) (hj : j ∈ h) :
    (j : ℝ) ≤ price G h := by
  induction h with
  | nil => contradiction
  | cons i h ih =>
    rcases List.mem_cons.mp hj with rfl | hmem
    · have emin := ev_mono growth h (f := fun _ ↦ (j : ℝ) - 2)
        (g := fun a ↦ act (G j a) ht) (growth.floor j)
      rw [ev_const growth] at emin
      unfold price
      rw [ev]
      linarith only [emin]
    · have ne : h ≠ [] := by intro he; subst h; contradiction
      have rise := ev_nonempty growth h ne (f := ht)
        (g := fun a ↦ act (G i a) ht) (growth.rises i)
      exact (ih hmem).trans (add_le_add_left rise 2)

theorem flat_sq (growth : Growth G) (n : ℕ) :
    ev G (List.replicate n 0) sq ≤ 4 * (n : ℝ) := by
  induction n with
  | zero => norm_num [ev, sq, ht]
  | succ n ih =>
    have h := ev_mono growth (List.replicate n 0)
      (f := fun a ↦ act (G 0 a) sq) (g := fun a ↦ sq a + 4) growth.flat
    rw [ev_add, ev_const growth] at h
    rw [List.replicate_succ, ev, Nat.cast_succ]
    linarith only [h, ih]

theorem tangent (x : Atm) : 1800000 * (ht x - 4) ≤ sq x + 900000 ^ 2 := by
  unfold sq
  have hm := le_max_left (ht x - 4) 0
  linarith only [hm, sq_nonneg (max (ht x - 4) 0 - 900000)]

theorem flat_price (growth : Growth G) (n : ℕ) :
    1800000 * (price G (List.replicate n 0) - 6) ≤ 4 * (n : ℝ) + 900000 ^ 2 := by
  have e := ev_mono growth (List.replicate n 0) (f := fun a ↦ 1800000 * (ht a - 4))
    (g := fun a ↦ sq a + 900000 ^ 2) tangent
  rw [ev_mul, ev_sub, ev_const growth, ev_add, ev_const growth] at e
  unfold price
  linarith only [e, flat_sq growth n]

theorem initial (growth : Growth G) :
    price G (List.replicate 200000000001 0) ≤ 900000 := by
  have h := flat_price growth 200000000001
  rw [Nat.cast_ofNat] at h
  linarith only [h]

theorem from_views (growth : Growth G) (h : List ℤ) (f : Atm → ℝ)
    (test : ∀ x, view G f x ≤ η) : ev G h f ≤ η := by
  cases h with
  | nil => exact test none
  | cons i h =>
    rw [ev, ← ev_const growth h η]
    exact ev_mono growth h fun a ↦ test (some (i, a))

theorem edge_bound (growth : Growth G) (loc : Local G I E η) (i : ℤ) (l : List ℤ) :
    both G l [] (E i) ≤ η :=
  from_views growth l (fun a ↦ E i a none) (loc.edge i)

theorem pair_bound (growth : Growth G) (loc : Local G I E η) (i j : ℤ) (l r : List ℤ) :
    both G l r (contact G I E i j) ≤ η := by
  rw [both, exchange]
  apply from_views growth
  intro y
  cases y with
  | none =>
    exact from_views growth l (fun a ↦ contact G I E i j a none) fun x ↦ loc.pair i j x none
  | some p =>
    rw [view]
    rw [← exchange_act G l _ (contact G I E i j)]
    exact from_views growth l _ fun x ↦ loc.pair i j x (some p)

theorem start (growth : Growth G) (ac : Accounting G I J E v) (i : ℤ) (r : List ℤ) :
    both G [] (i :: r) J = 2 * v :=
  ev_fixed growth i r (J none) _ ac.start

theorem stop (growth : Growth G) (ac : Accounting G I J E v) (i : ℤ) (l : List ℤ) :
    both G (i :: l) [] J = 0 :=
  ev_fixed growth i l (fun a ↦ J a none) _ ac.stop

theorem both_add (G : Rule) (l r : List ℤ) (f g : Two) :
    both G l r (fun a b ↦ f a b + g a b) = both G l r f + both G l r g := by
  simp only [both, ev_add]

theorem both_sub (G : Rule) (l r : List ℤ) (f g : Two) :
    both G l r (fun a b ↦ f a b - g a b) = both G l r f - both G l r g := by
  simp only [both, ev_sub]

theorem both_mul (G : Rule) (l r : List ℤ) (c : ℝ) (f : Two) :
    both G l r (fun a b ↦ c * f a b) = c * both G l r f := by
  simp only [both, ev_mul]

theorem both_sum (G : Rule) (l r : List ℤ) (s : Finset ℤ) (f : ℤ → Two) :
    both G l r (fun a b ↦ ∑ k ∈ s, f k a b) = ∑ k ∈ s, both G l r (f k) := by
  simp only [both, ev_sum]

theorem balance (glue : Glue G I) (ac : Accounting G I J E v) (p r : List ℤ) (i : ℤ) :
    both G p.reverse r (E i) + both G r p.reverse (E i) =
      4 * (price G (p ++ (i+1) :: r) - price G (p ++ i :: r)) -
      2 * (both G p.reverse (i :: r) J - both G (i :: p.reverse) r J) := by
  have e := congrArg (both G p.reverse r)
    (show (fun a b ↦ E i a b + E i b a) =
      fun a b ↦ 4 * inc G I i (i+1) a b -
        2 * (act (G i b) (J a) - act (G i a) (fun x ↦ J x b)) from
      funext fun a ↦ funext fun b ↦ ac.split i a b)
  rw [both_add, flip G p.reverse r (E i), both_sub, both_mul, both_mul, both_sub] at e
  rw [gain glue, on_right, on_left]
  exact e

theorem face (G : Rule) (I : Two) (E : ℤ → Two) (l r : List ℤ) (i j : ℤ) :
    both G l r (part G I E i j) = both G l (j :: r) (E i) +
      4 * ∑ k ∈ Ioc i j, both G l (j :: r) (inc G I i k) := by
  change both G l (j :: r)
    (fun a b ↦ E i a b + 4 * ∑ k ∈ Ioc i j, inc G I i k a b) = _
  rw [both_add, both_mul, both_sum]

theorem inc_swap (glue : Glue G I) (l r : List ℤ) (i k : ℤ) :
    both G l r (inc G I i k) = both G r l (inc G I i k) := by
  rw [← flip G l r (inc G I i k)]
  apply congrArg (both G l r)
  funext a b
  unfold inc
  rw [glue.step k a b, glue.step i a b]

theorem pair_formula (glue : Glue G I) (E : ℤ → Two) (p r : List ℤ) (i j : ℤ) :
    both G p.reverse r (contact G I E i j) =
      both G p.reverse (j :: r) (E i) + both G r (i :: p.reverse) (E j) +
      4 * EdenWall.pair (price G) p i (j :: r) := by
  have right (k : ℤ) :
      price G (p ++ i :: k :: r) - price G (p ++ i :: j :: r) =
        both G r (i :: p.reverse) (inc G I j k) := by
    rw [inc_swap glue]
    simpa only [List.reverse_append, List.reverse_singleton, List.append_assoc,
      List.cons_append, List.nil_append] using gain glue (p ++ [i]) r j k
  unfold contact
  rw [both_add, flip G p.reverse r (part G I E j i), face, face, EdenWall.pair]
  simp only [gain glue p (j :: r) i, right]
  ring

/-- The flux through one cut pays for the remaining pairs and the far end. -/
theorem charge (growth : Growth G) (glue : Glue G I) (ac : Accounting G I J E v)
    (loc : Local G I E η) (p : List ℤ) (i : ℤ) (r : List ℤ) :
    4 * EdenWall.front (price G) p (i :: r) - 2 * both G p.reverse (i :: r) J ≤
      both G r p.reverse (E i) + ((r.length : ℝ) + 1) * η := by
  induction r generalizing p i with
  | nil =>
    have a := balance glue ac p [] i
    rw [stop growth ac] at a
    have b := edge_bound growth loc i p.reverse
    simp only [EdenWall.front, EdenWall.pair, List.length_nil, Nat.cast_zero]
    linarith only [a, b]
  | cons j r ih =>
    have a := balance glue ac p (j :: r) i
    have b := pair_bound growth loc i j p.reverse r
    rw [pair_formula glue] at b
    have c := ih (p ++ [i]) j
    simp only [List.reverse_append, List.reverse_singleton, List.cons_append,
      List.nil_append] at c
    rw [EdenWall.front, List.length_cons, Nat.cast_add, Nat.cast_one]
    linarith only [a, b, c]

theorem drift (growth : Growth G) (glue : Glue G I) (ac : Accounting G I J E v)
    (loc : Local G I E η) (h : List ℤ) (ne : h ≠ []) :
    4 * EdenWall.drift (price G) h ≤ 4 * v + ((h.length : ℝ) + 1) * η := by
  cases h with
  | nil => contradiction
  | cons i r =>
    have a := charge growth glue ac loc [] i r
    rw [List.reverse_nil, start growth ac] at a
    rw [EdenWall.drift, List.length_cons, Nat.cast_add, Nat.cast_one]
    linarith only [a, edge_bound growth loc i r]

end Mixture

/-- A single potential works simultaneously for every row, the initial state and the drift. -/
theorem of_machine {G : Rule} {I J : Two} {E : ℤ → Two} {v η : ℝ}
    (growth : Growth G) (glue : Glue G I) (ac : Accounting G I J E v) (loc : Local G I E η) :
    ∃ F : List ℤ → ℝ,
      (∀ h : List ℤ, ∀ j ∈ h, (j : ℝ) ≤ F h) ∧
      F (List.replicate 200000000001 0) ≤ 900000 ∧
      (∀ h : List ℤ, h ≠ [] →
        4 * EdenWall.drift F h ≤ 4 * v + ((h.length : ℝ) + 1) * η) :=
  ⟨Mixture.price G, Mixture.finish growth, Mixture.initial growth,
    Mixture.drift growth glue ac loc⟩

end EdenForty

#check EdenForty.of_machine
#print axioms EdenForty.of_machine
