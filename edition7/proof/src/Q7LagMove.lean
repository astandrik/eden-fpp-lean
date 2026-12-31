import Q7GainMinor

/-! An interval growing with the lag dominates the deterministic motion of
the prefix. One factor rho pays for the random deviations at each insertion. -/
noncomputable section
namespace EdenQuad.Propagate
open Paid Gain Cash
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 20000

def dist (t : ℕ) (h x : ℤ) : ℕ := (max (h-x) (x-(h+14+9*(t:ℤ)))).toNat

def profile (t : ℕ) (h x : ℤ) : ℝ := rho^(dist t h x)

def near (t : ℕ) (h : ℤ) : Atm → ℝ
  | none => 0
  | some p => profile t h p.1

def weight (h : ℤ) : Atm → ℝ
  | none => 0
  | some p => decay (p.1-h)

theorem profile_nonneg (t : ℕ) (h x : ℤ) : 0 ≤ profile t h x := pow_nonneg small.1.le _

theorem near_nonneg (t : ℕ) (h : ℤ) (a : Atm) : 0 ≤ near t h a := by
  cases a
  · exact le_rfl
  · exact profile_nonneg _ _ _

theorem weight_bounds (h : ℤ) (a : Atm) : 0 ≤ weight h a ∧ weight h a ≤ 1 := by
  cases a
  · exact ⟨le_rfl,zero_le_one⟩
  · exact ⟨dp0 _,pow_le_one₀ small.1.le small.2.le⟩

theorem profile_move (k t : ℕ) (h z : ℤ) :
    rho * profile t h z ≤ act (weights01 (prof k))
      (fun y ↦ near t h (shiftAtm01 z y)) := by
  let w := weights01 (prof k)
  have p : ∀ q ∈ w, 0 ≤ q.1 := by
    intro q hq
    obtain ⟨u,_,rfl⟩ := List.mem_map.mp hq
    exact div_nonneg (Nat.cast_nonneg _) den01_real_pos.le
  have unit : act w (fun _ ↦ 1) = 1 := by
    apply mul_right_cancel₀ den01_real_pos.ne'
    rw [act_one01,unit_profile,Int.cast_natCast,one_mul]
  have e : act w (fun a ↦ 1 + (rho-1)* |ht a|) ≥ rho := by
    rw [act_add,unit,act_mul]
    have bound : act w (fun p ↦ |ht p|) ≤ 1 := norm_fee k
    linarith only [mul_le_mul_of_nonpos_left bound (sub_nonpos.mpr small.2.le)]
  rw [mul_comm]
  refine (mul_le_mul_of_nonneg_left e (profile_nonneg t h z)).trans ?_
  rw [← act_mul]
  refine act_mono _ p (fun a ↦ ?_)
  change profile t h z * (1+(rho-1)*|(a.1:ℝ)|) ≤ profile t h (z+a.1)
  have h0 : 1+(rho-1)*|(a.1:ℝ)| ≤ decay a.1 := by linarith only [lower a.1]
  refine (mul_le_mul_of_nonneg_left h0 (profile_nonneg t h z)).trans ?_
  rw [profile,decay,← pow_add,profile]
  exact pow_le_pow_of_le_one small.1.le small.2.le (by unfold dist;omega)

theorem first (h : ℤ) (l : Row) (x : Pt) (le : l.h ≤ x.1) :
    rho * weight h (some x) ≤ act (G l (some x)) (near 0 h) := by
  change rho * decay (x.1-h) ≤ ap l (some (x.1,x.2)) (near 0 h)
  rw [act_row,max_eq_left le]
  refine le_trans ?_ (profile_move _ _ _ _)
  apply mul_le_mul_of_nonneg_left _ small.1.le
  exact pow_le_pow_of_le_one small.1.le small.2.le (by unfold dist; omega)

theorem step_move (t : ℕ) (_ : t < 55) (h : ℤ) (i : Row) (a : Atm)
    (hi : i.h ≤ h+14+9*(t:ℤ)) :
    rho * near t h a ≤ act (G i a) (near (t+1) h) := by
  rcases a with _|⟨x,s⟩
  · rw [near,mul_zero]
    exact ap_nonneg i none _ (near_nonneg _ _)
  change rho * profile t h x ≤ ap i (some (x,s)) (near (t+1) h)
  rw [act_row]
  refine le_trans ?_ (profile_move _ _ _ _)
  apply mul_le_mul_of_nonneg_left _ small.1.le
  exact pow_le_pow_of_le_one small.1.le small.2.le (by unfold dist; omega)

end EdenQuad.Propagate
#print axioms EdenQuad.Propagate.profile_move
#print axioms EdenQuad.Propagate.step_move
