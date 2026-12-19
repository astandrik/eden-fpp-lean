import TiltBound
import FitWRate

/-! A concrete longitudinal count. Exactly nine of the twenty-eight marks
can attain the full possible horizontal increment of six radii. -/
open OAI.PlanarFPP EdenAxis EdenBoxes Real Finset
noncomputable section
namespace EdenTilt
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 12000

def forward (m : Mark 6) : Bool :=
  if m.1 then m.2.2.val == 6 else !m.2.1

theorem counts :
    (Finset.univ.filter fun m : Mark 6 => forward m).card = 9 ∧
    (Finset.univ.filter fun m : Mark 6 => ¬forward m).card = 19 := by
  decide +kernel

theorem short (R : ℕ) (m : Mark 6) (h : ¬forward m) :
    (offset R m).1 ≤ 4*(R:ℤ) := by
  rcases m with ⟨b,t,i⟩
  cases b <;> cases t <;> simp [forward,offset,tangent] at h ⊢
  · omega
  · have hi : i.val ≤ 5 := by omega
    have mul := Nat.mul_le_mul_right (2*R) hi
    have step : (i.val:ℤ) * (2*R) ≤ 5*(2*R) := by exact_mod_cast mul
    linarith
  · have hi : i.val ≤ 5 := by omega
    have mul := Nat.mul_le_mul_right (2*R) hi
    have step : (i.val:ℤ) * (2*R) ≤ 5*(2*R) := by exact_mod_cast mul
    linarith

theorem sum_six {R : ℕ} {θ : ℝ} (ht : 0 ≤ θ) :
    Z R 6 θ ≤ 9 * exp (θ*(6*R)) + 19 * exp (θ*(4*R)) := by
  let g : Mark 6 → ℝ := fun m => exp (θ * ((offset R m).1 : ℝ))
  change ∑ m : Mark 6, g m ≤ _
  rw [← Finset.sum_filter_add_sum_filter_not Finset.univ (fun m : Mark 6 => forward m) g]
  apply add_le_add
  · have step (m : Mark 6) (_ : m ∈ Finset.univ.filter (fun m : Mark 6 => forward m)) :
        g m ≤ exp (θ*(6*R)) := by
      apply exp_le_exp.mpr
      apply mul_le_mul_of_nonneg_left _ ht
      have h := (EdenRect.box_mem.mp (step_box R m)).1.2
      exact_mod_cast h
    refine (Finset.sum_le_card_nsmul _ _ _ step).trans_eq ?_
    rw [counts.1,nsmul_eq_mul,Nat.cast_ofNat]
  · have step (m : Mark 6) (h : m ∈ Finset.univ.filter (fun m : Mark 6 => ¬forward m)) :
        g m ≤ exp (θ*(4*R)) := by
      apply exp_le_exp.mpr
      apply mul_le_mul_of_nonneg_left _ ht
      exact_mod_cast short R m (Finset.mem_filter.mp h).2
    refine (Finset.sum_le_card_nsmul _ _ _ step).trans_eq ?_
    rw [counts.2,nsmul_eq_mul,Nat.cast_ofNat]

def cap : ℝ := 3462072224347 / 1575656250000

theorem nine : log 9 + 3/10^7 ≤ cap := by
  have low := EdenFitted.Rate.log_lb (x := 1/3) (by norm_num)
  have eq : 1 + (1:ℝ)/3 = 2^2/3 := by norm_num
  rw [eq,log_div (by norm_num) (by norm_num),log_pow] at low
  norm_num [EdenFitted.Rate.odd3,Finset.sum_range_succ] at low
  rw [show (9:ℝ) = 3^2 by norm_num,log_pow]
  norm_num [cap]
  linarith only [low, Real.log_two_lt_d9]

theorem units {u : ℝ} (h : 22000 ≤ u) :
    9 + 19*exp (-(u+u)) ≤ exp cap := by
  have q : (22001:ℝ) ≤ exp u := by linarith only [h,add_one_le_exp u]
  have p : exp (-(u+u)) ≤ 1/22001^2 := by
    rw [exp_neg,exp_add,← one_div]
    apply one_div_le_one_div_of_le (by norm_num)
    rw [sq]
    exact mul_self_le_mul_self (by norm_num) q
  refine le_trans ?_ (exp_le_exp.mpr nine)
  rw [exp_add,exp_log (by norm_num : (0:ℝ)<9)]
  linarith only [p,add_one_le_exp (3/(10:ℝ)^7)]

theorem six {R : ℕ} {s θ : ℝ} (hr : 0 < R) (hs : 0 < s)
    (ht : 0 ≤ θ) (size : 22000 ≤ θ*R)
    (fund : θ*(6*R) + cap ≤ payment R 6 s) :
    θ/s ≤ EdenAxis.mu := by
  refine axial (d := 6) (R := R) (by positivity) hs ht ?_ ?_
  · refine (sum_six ht).trans ?_
    refine le_trans ?_ (exp_le_exp.mpr fund)
    rw [exp_add]
    refine le_trans ?_ (mul_le_mul_of_nonneg_left (units size) (exp_pos _).le)
    have eq : exp (θ*(6*R)) * exp (-(θ*R+θ*R)) = exp (θ*(4*R)) := by
      rw [← exp_add]
      congr 1
      ring
    linarith only [eq]
  · push_cast
    refine le_trans ?_ (add_one_le_exp _)
    unfold cap at fund
    linarith only [fund,size]

end EdenTilt
#check EdenTilt.six
#print axioms EdenTilt.counts
#print axioms EdenTilt.nine
#print axioms EdenTilt.six
