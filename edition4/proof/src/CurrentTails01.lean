import Current01
import Stable01
import FreeFlux01
import JoinTail01

/-! Finite support of the antisymmetric correction and of the symmetric current term. -/

noncomputable section
namespace EdenForty
set_option autoImplicit false
set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

def norm01 (i : ℤ) (a b : Atm) : ℝ :=
  act (g01 i b) (j01 a) + act (g01 i a) (j01 b)

theorem norm01_symm (i : ℤ) (a b : Atm) : norm01 i a b = norm01 i b a :=
  add_comm _ _

theorem s01_low_left (i x : ℤ) (t : Fin 4) (b : Atm) (hx : x ≤ i-12) :
    s01 i (some (x,t)) b = s01 i none b := by
  have h : slot01 i (some (x,t)) = slot01 i none := by
    simp only [slot01, if_pos (show x-i < -11 by omega)]
  unfold s01 correction01
  rw [h]

theorem s01_low_right (i x : ℤ) (t : Fin 4) (a : Atm) (hx : x ≤ i-12) :
    s01 i a (some (x,t)) = s01 i a none := by
  rw [s01_skew i _ a, s01_low_left i x t a hx, s01_skew i none a]

theorem s01_high_left (i x : ℤ) (t : Fin 4) (b : Atm) (hx : i+13 < x) :
    s01 i (some (x,t)) b = 0 := by
  have h : slot01 i (some (x,t)) = 101 := by
    rw [slot01, if_neg (by omega), if_pos (by omega)]
  unfold s01 correction01
  rw [h]
  simp

theorem s01_high_right (i x : ℤ) (t : Fin 4) (a : Atm) (hx : i+13 < x) :
    s01 i a (some (x,t)) = 0 := by
  rw [s01_skew i _ a, s01_high_left i x t a hx, neg_zero]

theorem j01_far (x y : ℤ) (s t : Fin 4) (h : x ≤ y-59) :
    j01 (some (x,s)) (some (y,t)) = v01 := by
  rw [j01, fluxInt01, if_neg (by omega), topFlux01, if_pos (by omega)]
  norm_num [fluxCap01, v01, speedInt01]

theorem j01_far_neg (x y : ℤ) (s t : Fin 4) (h : y ≤ x-59) :
    j01 (some (x,s)) (some (y,t)) = -v01 := by
  rw [j01_skew _ (some (x,s)), j01_far y x t s h]

theorem j01_empty_left (p : Pt) : j01 none (some p) = v01 := by
  norm_num [j01, fluxInt01, fluxCap01, v01, speedInt01]

private theorem freeFluxInt01_far (d : ℤ) (s t : Fin 4) (hd : 68 ≤ d) :
    freeFluxInt01 d s t + freeFluxInt01 (-d) t s = 0 := by
  have h : freeFluxInt01 d s t = mass01 (free01 t) * (-fluxCap01) := by
    rw [freeFluxInt01, ← Join.score_const]
    apply Join.score_eq
    rintro ⟨w,y,u⟩ hp
    have hr : -9 ≤ y ∧ y ≤ 9 := free01_range t _ hp
    rw [fluxInt01, if_pos (by omega), topFlux01, if_pos (by omega)]
  have g : freeFluxInt01 (-d) t s = mass01 (free01 s) * fluxCap01 := by
    rw [freeFluxInt01, ← Join.score_const]
    apply Join.score_eq
    rintro ⟨w,y,u⟩ hp
    have hr : -9 ≤ y ∧ y ≤ 9 := free01_range s _ hp
    rw [fluxInt01, if_neg (by omega), topFlux01, if_pos (by omega)]
  rw [h,g,(free01_checked s).1,(free01_checked t).1, mul_neg, neg_add_cancel]

theorem freeFluxInt01_cancel (d : ℤ) (s t : Fin 4) :
    freeFluxInt01 d s t + freeFluxInt01 (-d) t s = 0 := by
  by_cases h : 68 ≤ d
  · exact freeFluxInt01_far d s t h
  by_cases g : 68 ≤ -d
  · rw [add_comm]
    simpa only [neg_neg] using freeFluxInt01_far (-d) t s g
  exact freeFluxInt01_close d s t (by omega) (by omega)

private theorem centered_j01 (x y : ℤ) (s : Fin 4) :
    (fun a ↦ j01 (some (x,s)) (shiftAtm01 y a)) = j01 (some (x-y,s)) := by
  funext a
  rcases a with _ | ⟨p,t⟩
  · rfl
  · simp only [j01, shiftAtm01, Option.map_some, fluxInt01,
      show y+p < x ↔ p < x-y by omega, show x-(y+p) = x-y-p by omega,
      show y+p-x = p-(x-y) by omega]

private theorem scaled_j01 (r : Row01) (a : Atm) :
    act (weights01 r) (j01 a) * 10^52 * den01 =
      (score01 r (fun p ↦ fluxInt01 a (some p)) : ℝ) := by
  rw [mul_comm (act _ _), ← Mixture.act_mul]
  apply act_weights01
  intro p
  rw [j01, mul_comm, div_mul_cancel₀ _ (by norm_num)]

theorem freeFlux01_scaled (x y : ℤ) (s t : Fin 4) :
    act (weights01 (shiftRow01 y (free01 t))) (j01 (some (x,s))) * 10^52 * den01 =
      (freeFluxInt01 (x-y) s t : ℝ) := by
  rw [act_shiftRow01, centered_j01, scaled_j01]
  rfl

theorem freeFlux01_cancel (x y : ℤ) (s t : Fin 4) :
    act (weights01 (shiftRow01 y (free01 t))) (j01 (some (x,s))) +
    act (weights01 (shiftRow01 x (free01 s))) (j01 (some (y,t))) = 0 := by
  apply mul_right_cancel₀ (show (10 : ℝ)^52 ≠ 0 by norm_num)
  apply mul_right_cancel₀ den01_real_pos.ne'
  rw [add_mul, add_mul, freeFlux01_scaled, freeFlux01_scaled, zero_mul, zero_mul,
    show y-x = -(x-y) by omega, ← Int.cast_add, freeFluxInt01_cancel, Int.cast_zero]

private theorem g01_const_on_row (i : ℤ) (b : Atm) (f : Atm → ℝ) (c : ℝ)
    (h : ∀ p ∈ g01 i b, f (some p.2) = c) : act (g01 i b) f = c := by
  refine Eq.trans ?_ (Mixture.act_const growth01 i b c)
  unfold act
  apply congrArg List.sum
  apply List.map_congr_left
  exact fun p hp ↦ congrArg (p.1 * ·) (h p hp)

private theorem g01_min_level (i : ℤ) (a : Atm) (p : ℝ × Pt) (hp : p ∈ g01 i a) :
    i-2 ≤ p.2.1 := by
  obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hp
  obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hq
  have := table01_floor _ r hr
  change i-2 ≤ i+r.2.1
  omega

private theorem g01_small_level (i : ℤ) (a : Atm)
    (small : ∀ y u, a = some (y,u) → y ≤ i+12) (p : ℝ × Pt) (hp : p ∈ g01 i a) :
    p.2.1 ≤ i+21 := by
  obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hp
  obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hq
  change i+r.2.1 ≤ i+21
  rcases a with _ | ⟨y,u⟩
  · have := Join.blank_span r hr
    omega
  · have h := small y u rfl
    have := Join.span (-i+y) u r hr
    omega

private theorem g01_high_level (i x : ℤ) (t : Fin 4)
    (hx : i+12 < x) (p : ℝ × Pt) (hp : p ∈ g01 i (some (x,t))) :
    x-9 ≤ p.2.1 := by
  rw [g01, raw01_free i x t (by omega)] at hp
  obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hp
  obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hq
  have := free01_range t r hr
  change x-9 ≤ x+r.2.1
  omega

theorem norm01_low_left61 (i x : ℤ) (t : Fin 4) (b : Atm) (hx : x ≤ i-61) :
    norm01 i (some (x,t)) b = norm01 i none b := by
  have e : g01 i (some (x,t)) = g01 i none := by
    rw [g01, g01, raw01_low i x t (by omega), raw01_none]
  have h : act (g01 i b) (j01 (some (x,t))) = v01 := by
    apply g01_const_on_row
    intro p hp
    have := g01_min_level i b p hp
    exact j01_far x p.2.1 t p.2.2 (by omega)
  have g : act (g01 i b) (j01 none) = v01 :=
    g01_const_on_row i b _ v01 (fun p _ ↦ j01_empty_left p.2)
  rw [norm01, norm01, e, h, g]

private theorem norm01_separated (i x : ℤ) (t : Fin 4) (b : Atm) (hx : i+80 ≤ x)
    (small : ∀ y u, b = some (y,u) → y ≤ i+12) : norm01 i (some (x,t)) b = 0 := by
  have h : act (g01 i b) (j01 (some (x,t))) = -v01 := by
    apply g01_const_on_row
    intro p hp
    have := g01_small_level i b small p hp
    exact j01_far_neg x p.2.1 t p.2.2 (by omega)
  have g : act (g01 i (some (x,t))) (j01 b) = v01 := by
    apply g01_const_on_row
    intro p hp
    have level := g01_high_level i x t (by omega) p hp
    rcases b with _ | ⟨y,u⟩
    · exact j01_empty_left p.2
    · have := small y u rfl
      exact j01_far y p.2.1 u p.2.2 (by omega)
  rw [norm01, h, g, neg_add_cancel]

theorem norm01_high_left80 (i x : ℤ) (t : Fin 4) (b : Atm) (hx : i+80 ≤ x) :
    norm01 i (some (x,t)) b = 0 := by
  rcases b with _ | ⟨y,u⟩
  · exact norm01_separated i x t none hx (by simp)
  by_cases hy : y ≤ i+12
  · apply norm01_separated i x t _ hx
    rintro z v eq
    cases eq
    exact hy
  rw [norm01, g01, g01, raw01_free i x t (by omega), raw01_free i y u (by omega)]
  exact freeFlux01_cancel x y t u

theorem norm01_low_right61 (i x : ℤ) (t : Fin 4) (a : Atm) (hx : x ≤ i-61) :
    norm01 i a (some (x,t)) = norm01 i a none := by
  rw [norm01_symm, norm01_low_left61 i x t a hx, norm01_symm]

theorem norm01_high_right80 (i x : ℤ) (t : Fin 4) (a : Atm) (hx : i+80 ≤ x) :
    norm01 i a (some (x,t)) = 0 := by
  rw [norm01_symm, norm01_high_left80 i x t a hx]

theorem norm01_low_left (i x : ℤ) (t : Fin 4) (b : Atm) (hx : x ≤ i-72) :
    norm01 i (some (x,t)) b = norm01 i none b :=
  norm01_low_left61 i x t b (by omega)

theorem norm01_low_right (i x : ℤ) (t : Fin 4) (a : Atm) (hx : x ≤ i-72) :
    norm01 i a (some (x,t)) = norm01 i a none :=
  norm01_low_right61 i x t a (by omega)

theorem norm01_high_left (i x : ℤ) (t : Fin 4) (b : Atm) (hx : i+100 < x) :
    norm01 i (some (x,t)) b = 0 :=
  norm01_high_left80 i x t b (by omega)

theorem norm01_high_right (i x : ℤ) (t : Fin 4) (a : Atm) (hx : i+100 < x) :
    norm01 i a (some (x,t)) = 0 :=
  norm01_high_right80 i x t a (by omega)

end EdenForty

#print axioms EdenForty.s01_low_left
#print axioms EdenForty.s01_high_left
#print axioms EdenForty.j01_far
#print axioms EdenForty.freeFlux01_cancel
#print axioms EdenForty.norm01_low_left61
#print axioms EdenForty.norm01_high_left80
#print axioms EdenForty.norm01_low_right61
#print axioms EdenForty.norm01_high_right80
