import TriLazyLaw

/-! The absolute first moment at the origin is m times the central mass.
A single finite rational estimate and a decreasing ratio yield a sharp
uniform bound for every m from 1024 onward. -/
noncomputable section
namespace EdenTri.LazyHeat
set_option autoImplicit false
set_option maxRecDepth 18000
set_option maxHeartbeats 5000000

theorem center_step (m : ℕ) :
    (2*(m:ℝ)+2)*pulse (m+1) 0 = (2*(m:ℝ)+1)*pulse m 0 := by
  have a := ratio m 0
  rw [zero_add,Int.cast_zero] at a
  rw [pulse_next,zero_sub,pulse_even,zero_add]
  linarith only [a]

theorem origin (m : ℕ) : shape m 0 = (m:ℝ)*pulse m 0 := by
  induction m with
  | zero => rw [shape_zero]; norm_num
  | succ m ih =>
    rw [evolve,ih,Nat.cast_succ]
    linarith only [center_step m]

def od : ℕ → ℕ
  | 0 => 1
  | m+1 => (2*m+1)*od m

def evenProd : ℕ → ℕ
  | 0 => 1
  | m+1 => (2*m+2)*evenProd m

theorem product (m : ℕ) : (evenProd m:ℝ)*pulse m 0 = od m := by
  induction m with
  | zero => rw [evenProd,od,pulse_zero]; norm_num
  | succ m ih =>
    rw [evenProd,od]
    push_cast
    rw [mul_right_comm,center_step,mul_right_comm _ (pulse m 0),mul_assoc,ih]

def peak (m : ℕ) := (3*(m:ℝ)+1)*pulse m 0^2

theorem decreases (m : ℕ) : peak (m+1) ≤ peak m := by
  apply le_of_mul_le_mul_left _ (show (0:ℝ)<(2*m+2)^2 by positivity)
  have e := congrArg (fun t : ℝ ↦ t^2) (center_step m)
  unfold peak
  rw [Nat.cast_succ]
  have h : 0 ≤ (m:ℝ)*pulse m 0^2 := mul_nonneg (Nat.cast_nonneg _) (sq_nonneg _)
  linarith only [h,congrArg (fun t : ℝ ↦ (3*((m:ℝ)+1)+1)*t) e]

def verifiedCenter (m : ℕ) : Prop :=
  0 < evenProd m ∧ (3*m+1)*od m^2 * 1000000 ≤ 955008*evenProd m^2

theorem snapshot : verifiedCenter 1024 := by
  unfold verifiedCenter
  decide +kernel

theorem peak_bound (m : ℕ) (v : verifiedCenter m) : peak m ≤ 955008/1000000 := by
  have pos : (0:ℝ) < evenProd m := by exact_mod_cast v.1
  have e : (3*(m:ℝ)+1)*(od m:ℝ)^2*1000000 ≤ 955008*(evenProd m:ℝ)^2 := by
    exact_mod_cast v.2
  rw [← product m] at e
  apply le_of_mul_le_mul_left _ (sq_pos_of_pos pos)
  unfold peak
  linarith only [e]

theorem start_cap (m : ℕ) (hm : 1024 ≤ m) :
    shape m 0 ^ 2 ≤ (318336:ℝ)/1000000*m := by
  have h : peak m ≤ 955008/1000000 := by
    induction m,hm using Nat.le_induction with
    | base => exact peak_bound _ snapshot
    | succ n _ ih => exact (decreases n).trans ih
  rw [origin]
  unfold peak at h
  linarith only [mul_le_mul_of_nonneg_left h (Nat.cast_nonneg m),
    mul_nonneg (Nat.cast_nonneg m) (sq_nonneg (pulse m 0))]

end EdenTri.LazyHeat
#print axioms EdenTri.LazyHeat.origin
#print axioms EdenTri.LazyHeat.snapshot
#print axioms EdenTri.LazyHeat.start_cap
