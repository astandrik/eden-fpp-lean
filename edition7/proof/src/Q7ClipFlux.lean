import Q7ClipBase

/-! Centered outgoing fluxes cancel when both exterior rows act freely.
The inner test covers d=0,…,35. At d≥36 the deviation by at most nine
preserves saturation at 27. -/
noncomputable section
namespace EdenQuad.Clip
open Paid
set_option autoImplicit false
set_option maxRecDepth 18000
set_option maxHeartbeats 65000000

/-- The free output is centered at 0 and the other atom is centered at d. -/
def freeFluxInt01 (d : ℤ) (s t : Fin 4) : ℤ :=
  score01 (free01 t) (fun p ↦ fluxInt01 (some (d,s)) (some p))

theorem freeFluxInt01_checked (k : Fin 36) (s t : Fin 4) :
    freeFluxInt01 k.val s t + freeFluxInt01 (-(k.val : ℤ)) t s = 0 := by
  revert k s t
  decide +kernel

theorem freeFluxInt01_close (d : ℤ) (s t : Fin 4) (lo : -36 < d) (hi : d < 36) :
    freeFluxInt01 d s t + freeFluxInt01 (-d) t s = 0 := by
  by_cases h : 0 ≤ d
  · let k : Fin 36 := ⟨d.toNat, by omega⟩
    have hk : (k.val : ℤ) = d := by dsimp [k]; omega
    simpa only [hk] using freeFluxInt01_checked k s t
  · let k : Fin 36 := ⟨(-d).toNat, by omega⟩
    have hk : (k.val : ℤ) = -d := by dsimp [k]; omega
    rw [add_comm]
    simpa only [hk, neg_neg] using freeFluxInt01_checked k t s

theorem j01_far (x y : ℤ) (s t : Fin 4) (h : x ≤ y-27) :
    j01 (some (x,s)) (some (y,t)) = v01 := by
  rw [j01, fluxInt01, if_neg (by omega), topFlux01, if_pos (by omega)]
  norm_num [fluxCap01, v01, speedInt01]

theorem j01_far_neg (x y : ℤ) (s t : Fin 4) (h : y ≤ x-27) :
    j01 (some (x,s)) (some (y,t)) = -v01 := by
  rw [j01_skew _ (some (x,s)), j01_far y x t s h]

theorem j01_empty_left (p : Pt) : j01 none (some p) = v01 := by
  norm_num [j01, fluxInt01, fluxCap01, v01, speedInt01]

private theorem freeFluxInt01_far (d : ℤ) (s t : Fin 4) (hd : 36 ≤ d) :
    freeFluxInt01 d s t + freeFluxInt01 (-d) t s = 0 := by
  have h : freeFluxInt01 d s t = mass01 (free01 t) * (-fluxCap01) := by
    rw [freeFluxInt01, ← Join.score_const]
    apply Join.score_eq
    rintro ⟨w,y,u⟩ hp
    have hr : -9 ≤ y ∧ y ≤ 9 := Join.free_span t _ hp
    rw [fluxInt01, if_pos (by omega), topFlux01, if_pos (by omega)]
  have g : freeFluxInt01 (-d) t s = mass01 (free01 s) * fluxCap01 := by
    rw [freeFluxInt01, ← Join.score_const]
    apply Join.score_eq
    rintro ⟨w,y,u⟩ hp
    have hr : -9 ≤ y ∧ y ≤ 9 := Join.free_span s _ hp
    rw [fluxInt01, if_neg (by omega), topFlux01, if_pos (by omega)]
  rw [h,g,(free01_checked s).1,(free01_checked t).1, mul_neg, neg_add_cancel]

theorem freeFluxInt01_cancel (d : ℤ) (s t : Fin 4) :
    freeFluxInt01 d s t + freeFluxInt01 (-d) t s = 0 := by
  by_cases h : 36 ≤ d
  · exact freeFluxInt01_far d s t h
  by_cases g : 36 ≤ -d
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
  rw [mul_comm (act _ _), ← act_mul]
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

end EdenQuad.Clip
#print axioms EdenQuad.Clip.freeFluxInt01_checked
#print axioms EdenQuad.Clip.freeFlux01_cancel
