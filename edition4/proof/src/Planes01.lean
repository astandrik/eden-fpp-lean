import MatrixPrice01
import ProjectionBound01
import Ends40

/-! All noncomputational implications for a two-mark signed-matrix certificate. -/
noncomputable section
namespace EdenForty
open Mixture Real MeasureTheory Filter IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 14000

def Encloses01 (d : ℕ) (A : ℕ → ℕ → ℤ) : Prop :=
  ∀ i < 3*(133+d), ∀ j < 399, 2 * |2^61 * matrixZ01 d i j - scaleZ01 * A i j| ≤ scaleZ01

def Passed01 (d : ℕ) : Prop :=
  ∃ A : ℕ → ℕ → ℤ, Encloses01 d A ∧ EdenPrice.Certified EdenPrice.g01 d A

theorem passed01_canonical (d : ℕ)
    (h : EdenPrice.Certified EdenPrice.g01 d (approxZ01 d)) : Passed01 d :=
  ⟨approxZ01 d, fun i _ j _ ↦ approxZ01_error d i j, h⟩

theorem plane40_of_passed01 (d : Fin 17) (h : Passed01 d.val) :
    Plane40 (d.val : ℤ) (1/10^13) := by
  obtain ⟨A,hA,cert⟩ := h
  intro x y
  apply of_contracted01
  exact projected_bound01_of_matrix _ (by omega) _ _ A hA cert

theorem grid40_of_passed01 (verified : ∀ d : Fin 17, Passed01 d.val) :
    Grid40 (1/10^13) :=
  ⟨ends40 (by norm_num), fun d ↦ plane40_of_passed01 d (verified d)⟩

theorem initial01_mid :
    price g01 (List.replicate 10000000001 0) ≤ 201000 := by
  have t (a : Atm) : 400000 * (ht a - 4) ≤ sq a + 200000 ^ 2 := by
    unfold sq
    have hm := le_max_left (ht a - 4) 0
    linarith only [hm, sq_nonneg (max (ht a - 4) 0 - 200000)]
  have h := ev_mono growth01 (List.replicate 10000000001 0)
    (f := fun a ↦ 400000 * (ht a - 4)) (g := fun a ↦ sq a + 200000 ^ 2) t
  have r := flat_sq growth01 10000000001
  rw [ev_mul, ev_sub, ev_const growth01, ev_add, ev_const growth01] at h
  rw [Nat.cast_ofNat] at r
  unfold price
  linarith only [h, r]

theorem lower_of_planes01 (verified : ∀ d : Fin 17, Passed01 d.val) :
    (40014 : ℝ)/100000 < EdenAxis.mu := by
  have checks := local40 (grid40_of_passed01 verified)
  have h := lower01 (L := 5000000000) (s := 1/6000) (B := 201000)
    (by decide +kernel) (by norm_num) (by norm_num) initial01_mid glue01 checks
  rw [Nat.cast_ofNat] at h
  have lo : 1 / 6000 - (1 / 6000 : ℝ)^2 / 2 ≤ log (1 + 1/6000) := by
    refine le_trans ?_ (EdenFitted.Rate.log_lb (x := 1/6000) (by norm_num))
    norm_num [EdenFitted.Rate.odd3, Finset.sum_range_succ]
  have up : log (8 * (5000000000 : ℝ)) ≤ 28 := by
    have q := log_le_log (x := 8 * (5000000000 : ℝ)) (y := 2^40) (by norm_num) (by norm_num)
    rw [log_pow] at q
    norm_num at q ⊢
    linarith only [q, Real.log_two_lt_d9]
  refine lt_of_lt_of_le ?_ h
  refine lt_of_lt_of_le ?_ (div_le_div_of_nonneg_right
    (sub_le_sub (mul_le_mul_of_nonneg_right lo ?_) up) (by norm_num))
  all_goals norm_num

theorem strict_of_planes01 (verified : ∀ d : Fin 17, Passed01 d.val) :
    (2 : ℝ)/5 < EdenAxis.mu ∧ EdenAxis.mu < 41/100 :=
  ⟨lt_trans (by norm_num) (lower_of_planes01 verified), Eden897.upper.trans_lt (by norm_num)⟩

theorem unique_of_planes01 (verified : ∀ d : Fin 17, Passed01 d.val) :
    ∃! c : ℝ, (2 : ℝ)/5 < c ∧ c < 41/100 ∧
      (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
      (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0) :=
  limits_of_lower (strict_of_planes01 verified).1

end EdenForty
#check EdenForty.unique_of_planes01
#print axioms EdenForty.plane40_of_passed01
#print axioms EdenForty.lower_of_planes01
#print axioms EdenForty.strict_of_planes01
#print axioms EdenForty.unique_of_planes01
