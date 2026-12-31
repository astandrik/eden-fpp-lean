import Q7Channels

/-! Allow different multipliers to the east and west. The exterior
    term must still separate at the absolute reference level zero. -/
noncomputable section
namespace EdenQuad.Adapt
open Paid Cash Gain
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 16000

structure Shape (f : ℤ → ℝ) : Prop where
  one : ∀ x, 1 ≤ f x
  max : ∀ x, f x * rho^2 ≤ 1
  west : ∀ x y, x ≤ y → y ≤ 0 → f y ≤ f x
  east : ∀ x y, 0 ≤ x → x ≤ y → f x ≤ f y

def h (f : ℤ → ℝ) (x : ℤ) := f x * decay x

theorem shift {f : ℤ → ℝ} (p : Shape f) (x y : ℤ) :
    h f x * decay y ≤ h f (x-y) := by
  unfold h decay
  rw [mul_assoc, ← pow_add]
  by_cases diff : (x-y).natAbs+2 ≤ x.natAbs+y.natAbs
  · have aux := pow_le_pow_of_le_one small.1.le small.2.le diff
    have bound := mul_le_mul_of_nonneg_left aux ((zero_le_one.trans (p.one x)))
    rw [pow_add rho (x-y).natAbs 2, mul_comm (rho ^ (x-y).natAbs), ← mul_assoc] at bound
    exact bound.trans (mul_le_mul_of_nonneg_right ((p.max x).trans (p.one _))
      (pow_nonneg small.1.le _))
  have mf : f x ≤ f (x-y) := by
    by_cases hx : x ≤ 0
    · by_cases hy : 0 ≤ y
      · exact p.west _ _ (by omega) hx
      have : x=0 := by omega
      exact p.east _ _ (by omega) (by omega)
    exact p.east _ _ (by omega) (by omega)
  exact mul_le_mul mf (pow_le_pow_of_le_one small.1.le small.2.le (by omega))
    (pow_nonneg small.1.le _) (zero_le_one.trans (p.one _))

def shape78 (x : ℤ) : ℝ :=
  if x ≤ -3 then 1073/1000 else if x = -2 then 1064/1000 else
  if x = -1 then 1036/1000 else if x=0 then 1 else if x=1 then 1017/1000
  else if x=2 then 1026/1000 else if x=3 then 1031/1000 else 1034/1000

theorem shape78_ok : Shape shape78 := by
  constructor
  · intro x
    unfold shape78
    split_ifs <;> norm_num
  · intro x
    unfold shape78
    split_ifs <;> norm_num [rho]
  · intro x y xy hy
    unfold shape78
    split_ifs <;> first | omega | norm_num
  · intro x y hx xy
    unfold shape78
    split_ifs <;> first | omega | norm_num

theorem shape78_shift (x y : ℤ) :
    h shape78 x * decay y ≤ h shape78 (x-y) := shift shape78_ok x y

end EdenQuad.Adapt
#print axioms EdenQuad.Adapt.shift
#print axioms EdenQuad.Adapt.shape78_shift
