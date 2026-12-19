import TriLazyLaw

/-! The height slope controls the density gradient uniformly by 1/(m+1).
This avoids an integral estimate of the binomial probabilities. -/
noncomputable section
namespace EdenTri.LazyHeat
set_option autoImplicit false
set_option maxRecDepth 18000
set_option maxHeartbeats 5000000

theorem decline (m : ℕ) {x : ℤ} (hx : 0 ≤ x) : pulse m (x+1) ≤ pulse m x := by
  have pos : (0:ℝ) ≤ x := by exact_mod_cast hx
  apply le_of_mul_le_mul_left _ (show (0:ℝ)<m+x+1 by positivity)
  rw [ratio]
  exact mul_le_mul_of_nonneg_right (by linarith) (pulse_pos m x)

theorem slope_lower (m : ℕ) {x : ℤ} (hx : 0 ≤ x) :
    (2*(x:ℝ)+1)*pulse m x ≤ slope m x := by
  suffices step : ∀ n : ℕ, (2*((n:ℤ):ℝ)+1)*pulse m n ≤ slope m n by
    simpa only [Int.toNat_of_nonneg hx] using step x.toNat
  intro n
  induction n with
  | zero =>
    have t := second m 0
    rw [zero_add,zero_sub,shape_even] at t
    simp only [Nat.cast_zero,Int.cast_zero,slope,zero_add]
    linarith only [t]
  | succ n ih =>
    have d := second m ((n:ℤ)+1)
    rw [add_sub_cancel_right] at d
    have u := mul_le_mul_of_nonneg_left (decline m (Int.natCast_nonneg n))
      (show (0:ℝ) ≤ 2*((n:ℤ):ℝ)+1 by positivity)
    unfold slope at ih ⊢
    rw [Nat.cast_succ,Int.cast_add,Int.cast_one]
    linarith only [d,u,ih]

theorem mono (m : ℕ) {x y : ℤ} (hx : 0 ≤ x) (h : x≤y) :
    shape m x ≤ shape m y := by
  suffices step : ∀ k : ℕ, shape m x ≤ shape m (x+k) by
    simpa only [Int.toNat_of_nonneg (sub_nonneg.mpr h),add_sub_cancel] using step (y-x).toNat
  intro k
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.cast_succ,← add_assoc]
    refine ih.trans (sub_nonneg.mp ?_)
    have u : (0:ℝ) ≤ ((x+(k:ℤ):ℤ):ℝ) := by exact_mod_cast (show 0≤x+k by omega)
    exact (mul_nonneg (by positivity) (pulse_pos _ _)).trans
      (slope_lower m (show (0:ℤ)≤x+k by omega))

theorem gradient (m : ℕ) (x : ℤ) :
    |pulse m (x+1)-pulse m x| ≤ 1/((m:ℝ)+1) := by
  have right (z : ℤ) (hz : 0≤z) :
      |pulse m (z+1)-pulse m z| ≤ 1/((m:ℝ)+1) := by
    have d := decline m hz
    rw [abs_of_nonpos (sub_nonpos.mpr d),neg_sub,le_div_iff₀ (by positivity)]
    have q := (slope_lower m hz).trans (upper m z)
    have pos : (0:ℝ)≤z := by exact_mod_cast hz
    linarith only [q,ratio m z,mul_nonneg pos (sub_nonneg.mpr d)]
  by_cases h : 0≤x
  · exact right _ h
  have r := right (-x-1) (by omega)
  rw [sub_add_cancel,pulse_even,show -x-1 = -(x+1) by omega,pulse_even,abs_sub_comm] at r
  exact r

theorem distance (m : ℕ) (x : ℤ) (k : ℕ) :
    pulse m (x+k) ≤ pulse m x + (k:ℝ)/(m+1) ∧
    pulse m (x-k) ≤ pulse m x + (k:ℝ)/(m+1) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have l := (abs_le.mp (gradient m (x-(k:ℤ)-1))).1
    have u := (abs_le.mp (gradient m (x+k))).2
    rw [sub_add_cancel] at l
    rw [Nat.cast_succ,Nat.cast_succ,← add_assoc,← sub_sub,add_div]
    constructor
    · linarith only [ih.1,u]
    · linarith only [ih.2,l]

end EdenTri.LazyHeat
#print axioms EdenTri.LazyHeat.mono
#print axioms EdenTri.LazyHeat.gradient
#print axioms EdenTri.LazyHeat.distance
