import Current01

/-! Two numerical tolerances for the finite contact tests.
The looser one suffices to cross 2/5 and allows smaller integer comparisons. -/
noncomputable section
namespace EdenForty
open Real Mixture MeasureTheory Filter IndependentAxis
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 3500000
set_option maxRecDepth 8192

theorem lower01 {L : ℕ} {B s η : ℝ}
    (hL : 0 < L) (hs : 0 < s) (hη : 0 ≤ η)
    (initial : price g01 (List.replicate (2*L+1) 0) ≤ B)
    (glue : Glue g01 join01) (checks : Local g01 join01 edge01 η) :
    (log (1+s) * (L * ((2*(L : ℝ)-B) /
      ((2498388/1000000 + (2*(L : ℝ)+2)*η/4) * (2*(L : ℝ))))) -
      log (8*L)) / (s*L) ≤ EdenAxis.mu := by
  have h := EdenWall.scaled_bound (L := L) (F := price g01)
    (v := 2498388/1000000) (eps := η) (B := B) hL (by positivity) initial
    (fun a _ _ j hj ↦ Mixture.finish growth01 a j hj)
    (fun a hlen _ ↦ by
      have hn : a ≠ [] := by
        intro h0
        subst a
        simp at hlen
      have b := Mixture.drift growth01 glue (accounting01 glue) checks a hn
      linarith only [b, v01_le])
  refine le_trans ?_ (EdenRect.rectangle_bound hL hs).1
  exact div_le_div_of_nonneg_right (sub_le_sub
    (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left h (by positivity))
      (log_nonneg (by linarith only [hs]))) le_rfl) (by positivity)

theorem short_flat01 :
    price g01 (List.replicate 2000000001 0) ≤ 90000 := by
  have t (a : Atm) : 179000 * (ht a - 4) ≤ sq a + 89500 ^ 2 := by
    unfold sq
    have hm := le_max_left (ht a - 4) 0
    linarith only [hm, sq_nonneg (max (ht a - 4) 0 - 89500)]
  have h := ev_mono growth01 (List.replicate 2000000001 0)
    (f := fun a ↦ 179000 * (ht a - 4)) (g := fun a ↦ sq a + 89500 ^ 2) t
  have r := flat_sq growth01 2000000001
  rw [ev_mul, ev_sub, ev_const growth01, ev_add, ev_const growth01] at h
  rw [Nat.cast_ofNat] at r
  unfold price
  linarith only [h, r]

theorem two_fifths (glue : Glue g01 join01)
    (checks : Local g01 join01 edge01 (1 / 10^12)) :
    (2 : ℝ)/5 < EdenAxis.mu := by
  have h := lower01 (L := 1000000000) (s := 1/3000) (B := 90000)
    (by decide +kernel) (by norm_num) (by norm_num) short_flat01 glue checks
  rw [Nat.cast_ofNat] at h
  have lo : 1 / 3000 - (1 / 3000 : ℝ)^2 / 2 ≤ log (1 + 1/3000) := by
    refine le_trans ?_ (EdenFitted.Rate.log_lb (x := 1/3000) (by norm_num))
    norm_num [EdenFitted.Rate.odd3, Finset.sum_range_succ]
  have up : log (8 * (1000000000 : ℝ)) ≤ 28 := by
    have q := log_le_log (x := 8 * (1000000000 : ℝ)) (y := 2^40) (by norm_num) (by norm_num)
    rw [log_pow] at q
    norm_num at q ⊢
    linarith only [q, Real.log_two_lt_d9]
  refine lt_of_lt_of_le ?_ h
  refine lt_of_lt_of_le ?_ (div_le_div_of_nonneg_right
    (sub_le_sub (mul_le_mul_of_nonneg_right lo ?_) up) (by norm_num))
  all_goals norm_num

theorem stronger01 (glue : Glue g01 join01)
    (checks : Local g01 join01 edge01 (1 / 10^15)) :
    (40023 : ℝ)/100000 < EdenAxis.mu := by
  have h := lower01 (L := 100000000000) (s := 1/27000) (B := 900000)
    (by decide +kernel) (by norm_num) (by norm_num) (initial growth01) glue checks
  rw [Nat.cast_ofNat] at h
  refine lt_of_lt_of_le ?_ h
  refine lt_of_lt_of_le ?_ (div_le_div_of_nonneg_right
    (sub_le_sub (mul_le_mul_of_nonneg_right short_log ?_) shell_log) (by norm_num))
  all_goals norm_num

theorem limits_of_lower (low : (2 : ℝ) / 5 < EdenAxis.mu) :
    ∃! c : ℝ, (2 : ℝ)/5 < c ∧ c < 41/100 ∧
      (∀ᵐ w ∂law, Tendsto (fun n : ℕ ↦ passage n w / (n:ℝ)) atTop (𝓝 c)) ∧
      (∀ n : ℕ, Integrable (fun w ↦ passage n w / (n:ℝ)) law) ∧
      Tendsto (fun n : ℕ ↦ ∫ w, |passage n w / (n:ℝ) - c| ∂law) atTop (𝓝 0) := by
  refine ⟨EdenAxis.mu, ⟨low, Eden897.upper.trans_lt (by norm_num), IndependentAxis.limits⟩, ?_⟩
  exact fun _ h ↦ IndependentAxis.identify h.2.2.1

end EdenForty
#print axioms EdenForty.two_fifths
#print axioms EdenForty.stronger01
#print axioms EdenForty.limits_of_lower
