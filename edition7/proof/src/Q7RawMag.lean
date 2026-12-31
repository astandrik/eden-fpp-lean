import Q7RawDefs
import Q7ClipSupport

/-! Direct bounds on every unrounded raw contact. -/
noncomputable section
namespace EdenQuad.Raw
open Finset Paid Clip
set_option autoImplicit false
set_option maxHeartbeats 20000000
set_option maxRecDepth 22000

def bounded (g : List (List ℤ)) (v : ℤ) : Bool :=
  g.all fun r ↦ r.all fun z ↦ decide (-v ≤ z ∧ z ≤ v)

private theorem lookup {α : Type} (p : α → Bool) (x : α) (t : List α)
    (h : t.all p = true) (hx : p x = true) (i : ℕ) : p (t.getD i x) = true := by
  induction t generalizing i with
  | nil => simp [hx]
  | cons a r ih =>
    simp only [List.all_cons, Bool.and_eq_true] at h
    cases i with
    | zero => simpa using h.1
    | succ i => simpa using ih h.2 i

theorem bounded_get {g : List (List ℤ)} {v : ℤ} (hv : 0 ≤ v) (h : bounded g v = true)
    (i j : ℕ) : |(g.getD i []).getD j 0| ≤ v := by
  let p (z : ℤ) := decide (-v ≤ z ∧ z ≤ v)
  have u := lookup (fun r : List ℤ ↦ r.all p) [] g h rfl i
  exact abs_le.mpr (of_decide_eq_true (lookup p 0 _ u (by simp [p,hv]) j))

theorem check_flux : bounded j01Grid (3*10^52) = true := by decide +kernel
theorem check_skew : ∀ u : Msk, bounded (s01Grid u) (2*10^78) = true := by decide +kernel
theorem check_join : bounded joinGrid01 (10^26) = true := by decide +kernel

theorem j01_bound (a b : Atm) : |j01 a b| ≤ 3 := by
  have hc : |fluxCap01| ≤ 3*10^52 := by
    rw [abs_le]
    decide +kernel
  have ht (d : ℤ) (s t : Fin 4) : |topFlux01 d s t| ≤ 3*10^52 := by
    unfold topFlux01
    split
    · exact hc
    · exact bounded_get (by norm_num) check_flux _ _
  have h : |fluxInt01 a b| ≤ 3*10^52 := by
    rcases a with _ | ⟨x,s⟩ <;> rcases b with _ | ⟨y,t⟩
    · norm_num [fluxInt01]
    · exact hc
    · simpa only [fluxInt01, abs_neg] using hc
    rw [fluxInt01]
    split
    · rw [abs_neg]
      exact ht _ _ _
    · exact ht _ _ _
  rw [j01, abs_div, abs_of_pos (by norm_num : (0:ℝ) < 10^52)]
  exact (div_le_iff₀ (by norm_num)).mpr (by exact_mod_cast h)

theorem s01_bound (i : Row) (a b : Atm) : |s01 i a b| ≤ 2 := by
  have h : |correction01 i a b| ≤ 2*10^78 := by
    unfold correction01
    dsimp only
    split_ifs
    · norm_num
    · exact bounded_get (by norm_num) (check_skew (cls i)) _ _
    · rw [abs_neg]
      exact bounded_get (by norm_num) (check_skew (cls i)) _ _
    · norm_num
  rw [s01, abs_div, abs_of_pos (by norm_num : (0:ℝ) < 10^78)]
  exact (div_le_iff₀ (by norm_num)).mpr (by exact_mod_cast h)

theorem joinB01_bound (s t : Fin 4) (d : ℤ) : |joinB01 s t d| ≤ 10^26 := by
  unfold joinB01
  split
  · exact bounded_get (by norm_num) check_join _ _
  · norm_num

def short01 (k : ℤ) (a : Atm) : Prop :=
  match a with
  | none => True
  | some p => -k ≤ p.1 ∧ p.1 ≤ k

theorem join01_bound (a b : Atm) (ha : short01 130 a) (hb : short01 130 b) :
    |join01 a b| ≤ 131 := by
  have h : |joinInt01 a b| ≤ 131*10^26 := by
    rcases a with _ | ⟨x,s⟩ <;> rcases b with _ | ⟨y,t⟩
    · norm_num [joinInt01]
    · simp only [short01] at hb
      rw [joinInt01, abs_le]
      norm_num [joinDen01]
      omega
    · simp only [short01] at ha
      rw [joinInt01, abs_le]
      norm_num [joinDen01]
      omega
    · simp only [short01] at ha hb
      have h' := abs_le.mp (joinB01_bound s t (y-x))
      rw [joinInt01, abs_le]
      norm_num [joinDen01] at h' ⊢
      omega
  rw [join01, abs_div, abs_of_pos (by norm_num [joinDen01] : (0:ℝ) < joinDen01)]
  apply (div_le_iff₀ (by norm_num [joinDen01])).mpr
  rw [show joinDen01 = (10:ℤ)^26 by decide, Int.cast_pow, Int.cast_ofNat]
  exact_mod_cast h

theorem occurs01 {i : Row} {r : ℤ} {a : Atm} (hi : -16 ≤ i.h ∧ i.h ≤ 1)
    (hr : 80 ≤ r) (ha : short01 r a) (p : ℝ × Pt) (hp : p ∈ G i a) :
    short01 (r+21) (some p.2) := by
  have h := min_level i a p hp
  change -(r+21) ≤ p.2.1 ∧ p.2.1 ≤ r+21
  refine ⟨by omega,?_⟩
  rcases a with _|⟨x,t⟩
  · obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hp
    obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hq
    have hh := (Join.blank_span (cls i) u hu).2
    change i.h+u.2.1 ≤ r + 21
    omega
  · have hh := upper_support i x t p hp
    change -r ≤ x ∧ x ≤ r at ha
    omega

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

theorem row_bound01 (i : Row) (a : Atm) (f : Atm → ℝ) (v : ℝ)
    (h : ∀ p ∈ G i a, |f (some p.2)| ≤ v) : |act (G i a) f| ≤ v :=
  (eval_bound01 _ f v (growth.positive _ _) h).trans (act_const growth i a v).le

theorem inc_bound01 (i k : Row) (a b : Atm) (hi : -16 ≤ i.h ∧ i.h ≤ 1) (hk : -16 ≤ k.h ∧ k.h ≤ 1)
    (ha : short01 109 a) (hb : short01 109 b) : |inc G join01 i k a b| ≤ 262 := by
  have one (j : Row) (hj : -16 ≤ j.h ∧ j.h ≤ 1) : |act (G j b) (join01 a)| ≤ 131 := by
    apply row_bound01
    intro p h
    exact join01_bound a _ (short_mono01 ha (by decide)) (occurs01 hj (by decide) hb p h)
  exact (abs_sub _ _).trans (le_trans (add_le_add (one k hk) (one i hi)) (by norm_num))

theorem edge_bound01 (i : Row) (a b : Atm) (hi : -16 ≤ i.h ∧ i.h ≤ 0)
    (ha : short01 109 a) (hb : short01 109 b) : |edge01 i a b| ≤ 532 := by
  have cj (a b : Atm) : |act (G i a) (j01 b)| ≤ 3 :=
    row_bound01 i a (j01 b) 3 fun _ _ ↦ j01_bound _ _
  have e : |2 * inc G join01 i (east i) a b| ≤ 524 := by
    rw [abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2)]
    linarith only [inc_bound01 i (east i) a b (by omega) (by simp only [east]; omega) ha hb]
  unfold edge01
  refine (abs_sub _ _).trans ?_
  exact (add_le_add ((abs_add_le _ _).trans (add_le_add e (s01_bound i a b)))
    ((abs_add_le _ _).trans (add_le_add (cj b a) (cj a b)))).trans (by norm_num)

end EdenQuad.Raw
#print axioms EdenQuad.Raw.j01_bound
#print axioms EdenQuad.Raw.s01_bound
#print axioms EdenQuad.Raw.edge_bound01
