import Q7GainProfile

/-! A lower test function for all three receivers on either side of a cut. -/
noncomputable section
namespace EdenQuad.Gain
open Paid Cash
set_option autoImplicit false
set_option maxHeartbeats 6000000

theorem decay_le {a b : ℤ} (ha : b.natAbs ≤ a.natAbs) : decay a ≤ decay b :=
  pow_le_pow_of_le_one small.1.le small.2.le ha

theorem lower (x : ℤ) : 1 - |(x:ℝ)| * (1-rho) ≤ decay x := by
  have a (n : ℕ) : 1 - (n:ℝ) * (1-rho) ≤ rho^n := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Nat.cast_succ,pow_succ]
      have h : 0 ≤ (n:ℝ)*(1-rho)^2 := mul_nonneg (Nat.cast_nonneg _) (sq_nonneg _)
      linarith only [h,mul_le_mul_of_nonneg_right ih small.1.le]
  have e : (x.natAbs:ℝ) = |(x:ℝ)| := by
    rw [← Int.cast_abs, ← Int.natCast_natAbs, Int.cast_natCast]
  simpa only [e,decay] using a x.natAbs

theorem norm_fee (t : ℕ) :
    act (weights01 (prof t)) (fun p ↦ |ht p|) ≤ 1 := by
  apply le_of_mul_le_mul_right _ den01_real_pos
  rw [act_weights01 (prof t) (fun u ↦ |u.1|) _ (by intro q; simp [ht]),one_mul]
  exact_mod_cast (profile_bound t).2.2

theorem move_profile (t : ℕ) (z : ℤ) :
    rho * decay z ≤ act (weights01 (prof t))
      (fun y ↦ atHeight (shiftAtm01 z y)) := by
  let w := weights01 (prof t)
  have p : ∀ q ∈ w, 0 ≤ q.1 := by
    intro q h
    obtain ⟨u,_,rfl⟩ := List.mem_map.mp h
    exact div_nonneg (Nat.cast_nonneg _) den01_real_pos.le
  have unit : act w (fun _ ↦ 1) = 1 := by
    apply mul_right_cancel₀ den01_real_pos.ne'
    rw [act_one01,unit_profile,Int.cast_natCast,one_mul]
  have e : act w (fun a ↦ 1 + (rho-1)* |ht a|) ≥ rho := by
    rw [act_add,unit,act_mul]
    have e : act w (fun p ↦ |ht p|) ≤ 1 := norm_fee t
    linarith only [mul_le_mul_of_nonpos_left e (sub_nonpos.mpr small.2.le)]
  rw [mul_comm]
  refine (mul_le_mul_of_nonneg_left e (dp0 z)).trans ?_
  rw [← act_mul]
  refine act_mono _ p (fun a ↦ ?_)
  change decay z * (1+(rho-1)*|(a.1:ℝ)|) ≤ decay (z+a.1)
  apply le_trans _ (decay_add z a.1)
  apply mul_le_mul_of_nonneg_left _ (dp0 _)
  linarith only [lower a.1]

theorem natural (i : Row) (x : ℤ) (s : Fin 4) :
    rho * decay (max x i.h) ≤ ap i (some (x,s)) atHeight := by
  rw [act_row]
  exact move_profile _ _

theorem next_decay (l i : Row) (hi : i.h ≤ 0) (a : Atm) :
    rho * height1 l a ≤ height2 l i a := by
  unfold height1 height2
  rw [← mul]
  exact act_mono _ (growth.positive l a) fun ⟨x,s⟩ ↦
    le_trans (mul_le_mul_of_nonneg_left (decay_le (a := x) (b := max x i.h)
      (by omega)) small.1.le) (natural i x s)

def cover (z x : ℤ) : ℕ := max (z.natAbs+2) x.natAbs

theorem affordable (l i : Row) (x : ℤ) (s : Fin 4) (hi : i.h ≤ 0) :
    Minor l i (some (x,s)) (rho^cover (max x l.h) x) where
  head := pow_le_pow_of_le_one small.1.le small.2.le (le_max_right _ _)
  first := by
    refine le_trans ?_ (natural l x s)
    rw [decay,mul_comm,← pow_succ]
    exact pow_le_pow_of_le_one small.1.le small.2.le (by unfold cover;omega)
  second := by
    apply le_trans _ (next_decay l i hi _)
    apply le_trans _ (mul_le_mul_of_nonneg_left (natural l x s) small.1.le)
    rw [decay, mul_comm rho (_^_), ← pow_succ,mul_comm,← pow_succ]
    exact pow_le_pow_of_le_one small.1.le small.2.le (le_max_left _ _)

end EdenQuad.Gain
#print axioms EdenQuad.Gain.affordable
#print axioms EdenQuad.Gain.norm_fee
