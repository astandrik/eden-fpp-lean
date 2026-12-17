import TemplateMap01
import JoinTail01

/-! The exact D²-scaled coordinates of a view, including both infinite tails. -/

noncomputable section
namespace EdenForty
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000

theorem score01_shift_pos (r : Row01) (h t : ℤ) (c : ℕ) :
    score01 (shiftRow01 h r) (fun p ↦ pos01 (some p) t c) =
      score01 r (fun p ↦ pos01 (some p) (t-h) c) := by
  induction r with
  | nil => rfl
  | cons p r ih =>
    simp only [score01, shiftRow01, List.map_cons] at ih ⊢
    rw [ih]
    exact congrArg (fun z ↦ (p.1 : ℤ) * z + score01 r (fun q ↦ pos01 (some q) (t-h) c))
      (pos01_shift h (some p.2) t c)

theorem shape01_pos (j : Fin 101) (t : ℤ) (c : ℕ) (hc : c < 3) :
    score01 (shape01 j) (fun p ↦ pos01 (some p) t c) =
      2 * template01 (shapeTemplate01 j) (shapeOffset01 j) t c := by
  obtain ⟨hl,hu⟩ := template01_span j
  by_cases before : t - shapeOffset01 j < -14
  · have e : score01 (shape01 j) (fun p ↦ pos01 (some p) t c) =
        mass01 (shape01 j) * 0 := by
      rw [← Join.score_const]
      apply Join.score_eq
      intro p hp
      have low := (shape01_entry j p hp).2.1
      exact pos01_before p.2 t c (by omega)
    rw [e, template01, if_pos before, mul_zero, mul_zero]
  by_cases after : 9 < t - shapeOffset01 j
  · have e : score01 (shape01 j) (fun p ↦ pos01 (some p) t c) =
        mass01 (shape01 j) * (if c = 0 then 1 else 0) := by
      rw [← Join.score_const]
      apply Join.score_eq
      intro p hp
      have high := (shape01_entry j p hp).2.2.1
      exact pos01_after p.2 t c (by omega)
    rw [e, shape01_mass, template01, if_neg before, if_pos after.le]
    split <;> norm_num [den01]
  let u : Fin 24 := ⟨(t - shapeOffset01 j + 14).toNat, by omega⟩
  have eu : (u.val : ℤ) - 14 = t - shapeOffset01 j := by dsimp [u]; omega
  have e := template01_cells j u ⟨c,hc⟩
  rw [eu, show shapeOffset01 j + (t - shapeOffset01 j) = t by omega] at e
  simpa only [template01, sub_zero] using e

theorem shift_shape01_pos (j : Fin 101) (h t : ℤ) (c : ℕ) (hc : c < 3) :
    score01 (shiftRow01 h (shape01 j)) (fun p ↦ pos01 (some p) t c) =
      2 * template01 (shapeTemplate01 j) (h + shapeOffset01 j) t c := by
  rw [score01_shift_pos, shape01_pos j (t-h) c hc]
  simp only [template01, sub_add_eq_sub_sub]

/-- Coordinate numerators at the original weight denominator 2 D². -/
def viewNum01 (q : View) (t : ℤ) (c : ℕ) : ℤ :=
  match q with
  | none => (den01 : ℤ) * pos01 none t c
  | some (i,x) => score01 (raw01 i x) (fun p ↦ pos01 (some p) t c)

/-- Integer coordinates at denominator D². Exact divisibility is proved below. -/
def profile01 (q : View) (t : ℤ) (c : ℕ) : ℤ := viewNum01 q t c / 2

theorem viewNum01_spec (q : View) (t : ℤ) (c : ℕ) :
    view g01 (fun a ↦ (pos01 a t c : ℝ)) q * den01 = (viewNum01 q t c : ℝ) := by
  rcases q with _ | ⟨i,x⟩
  · rw [view, viewNum01, Int.cast_mul, Int.cast_natCast, mul_comm]
  · exact act_weights01 (raw01 i x) (fun p ↦ pos01 (some p) t c)
      (fun a ↦ (pos01 a t c : ℝ)) (fun _ ↦ rfl)

theorem viewNum01_template (q : View) :
    q = none ∨ ∃ (h : ℤ) (k : Fin 88), ∀ (t : ℤ) (c : ℕ), c < 3 →
      viewNum01 q t c = 2 * template01 k h t c := by
  rcases q with _ | ⟨i,x⟩
  · exact Or.inl rfl
  obtain ⟨j,h,e⟩ := raw01_form i x
  refine Or.inr ⟨h+shapeOffset01 j, shapeTemplate01 j, ?_⟩
  intro t c hc
  rw [viewNum01, e, shift_shape01_pos j h t c hc]

theorem profile01_none (t : ℤ) (c : ℕ) :
    profile01 none t c = if c = 0 then 10^52 else 0 := by
  rw [profile01, viewNum01, pos01_none]
  split <;> norm_num [den01]

theorem profile01_template (q : View) :
    q = none ∨ ∃ (h : ℤ) (k : Fin 88), ∀ (t : ℤ) (c : ℕ), c < 3 →
      profile01 q t c = template01 k h t c := by
  rcases viewNum01_template q with empty | ⟨h,k,e⟩
  · exact Or.inl empty
  refine Or.inr ⟨h,k,?_⟩
  intro t c hc
  rw [profile01, e t c hc]
  omega

theorem viewNum01_even (q : View) (t : ℤ) (c : ℕ) (hc : c < 3) :
    viewNum01 q t c = 2 * profile01 q t c := by
  rcases viewNum01_template q with empty | ⟨h,k,e⟩
  · subst q
    rw [profile01_none, viewNum01, pos01_none]
    split <;> norm_num [den01]
  rw [profile01, e t c hc]
  omega

theorem view01_profile (q : View) (t : ℤ) (c : ℕ) (hc : c < 3) :
    view g01 (fun a ↦ (pos01 a t c : ℝ)) q = (profile01 q t c : ℝ) / 10^52 := by
  have hv := viewNum01_spec q t c
  rw [viewNum01_even q t c hc, Int.cast_mul, Int.cast_ofNat] at hv
  have den : (den01 : ℝ) = 10^52 * 2 := by norm_num [den01]
  apply (eq_div_iff (by norm_num : (10 : ℝ)^52 ≠ 0)).2
  apply mul_right_cancel₀ (by norm_num : (2 : ℝ) ≠ 0)
  rw [mul_assoc, ← den, hv, mul_comm]

theorem view01_template (q : View) :
    q = none ∨ ∃ (h : ℤ) (k : Fin 88), ∀ (t : ℤ) (c : ℕ), c < 3 →
      view g01 (fun a ↦ (pos01 a t c : ℝ)) q = (template01 k h t c : ℝ) / 10^52 := by
  rcases profile01_template q with empty | ⟨h,k,e⟩
  · exact Or.inl empty
  refine Or.inr ⟨h,k,?_⟩
  intro t c hc
  rw [view01_profile q t c hc, e t c hc]

end EdenForty

#check EdenForty.view01_template
#print axioms EdenForty.shape01_pos
#print axioms EdenForty.viewNum01_even
#print axioms EdenForty.view01_profile
#print axioms EdenForty.view01_template
