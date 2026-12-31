import Mixed

/-! Elementary implications used by the supplemental bounds.
The physical model, random processes and exhaustive enumeration remain external. -/
namespace EdenTilt

/-- A negative margin per pair of windows can be charged once to each end. -/
theorem sum_margin {ι : Type} [Fintype ι]
    (fine correction R e : ι → ℝ) (next : Equiv.Perm ι) (a : ℝ)
    (base : ∀ i, fine i ≤ R i)
    (pair : ∀ i, correction i + R i/2 + R (next i)/2 ≤ -a*(e i+e (next i))) :
    (∑ i, fine i) + (∑ i, correction i) ≤ -2*a*(∑ i, e i) := by
  have b : (∑ i, fine i) ≤ ∑ i, R i := Finset.sum_le_sum (fun i _ => base i)
  have h := Finset.sum_le_sum (s:=Finset.univ) (fun i _ => pair i)
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, ← Finset.sum_div,
      ← Finset.sum_div, Equiv.sum_comp next R, ← Finset.mul_sum,
      Finset.sum_add_distrib, Equiv.sum_comp next e] at h
  linarith

theorem drift_gain (V LV c a C E : ℝ) (ha : 0 ≤ a) (hc : 0 < C)
    (control : V ≤ C*E) (margin : 2*(LV-c*V) ≤ -2*a*E) :
    LV ≤ (c-a/C)*V := by
  rw [sub_mul, div_mul_eq_mul_div]
  have h : a*V/C ≤ a*E := by
    apply (div_le_iff₀ hc).mpr
    linarith [mul_le_mul_of_nonneg_left control ha]
  linarith

/-- The factor on the two windows is 1 + q^(D+k) at a gap D+k.
The signed tail test is applied to a shifted starting value and limit. -/
theorem tail_gain (q t m h start last a : ℝ) (k : ℕ)
    (hq : 0 ≤ q) (hq1 : q < 1) (ht : 0 ≤ t) (hm : 0 ≤ m) (hmin : -m ≤ h)
    (s : start ≤ -a*(1+t))
    (l : (1-q)*(last+a) + 2*t*m*q ≤ 0) :
    q^k * start + (1-q^k)*last - 2*k*t*q^k*h ≤ -a*(1+t*q^k) := by
  have aux := EdenMixed.signed_tail q t m h (start+a*(1+t)) (last+a) k
    hq hq1 ht hm hmin (by linarith) l
  linarith only [aux]

/-- These are the three strict-drift checks derived from the 1.374 run. -/
theorem slack_numbers :
    2*(1332868:ℝ) ≤ 2665736 ∧
    159*(1332868:ℝ) ≤ 100*2986828 ∧
    41*100^8*(1332868:ℝ) ≤ 584813142690122000000000 ∧
    (687:ℝ)/500-1332868/(17*10^10) = 3434980399/2500000000 := by
  norm_num

/-- Integrating one waiting time of rate d with exponential tilt l.
Use one summand per arrow. Thus d includes all multiplicities. -/
theorem clock_step {ι : Type} [Fintype ι] (C : ι → ℝ)
    (S l W : ℝ) (pos : 0 ≤ l) (rate : l < (Fintype.card ι : ℝ))
    (bound : S + ∑ i, C i ≤ ((Fintype.card ι : ℝ)-l)*W) :
    (∑ i, (S+l*C i)) / ((Fintype.card ι : ℝ)-l) ≤ S+l*W := by
  apply (div_le_iff₀ (sub_pos.mpr rate)).mpr
  rw [Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul, Finset.card_univ,
      ← Finset.mul_sum]
  linarith only [mul_le_mul_of_nonneg_left bound pos]

/-- Use only at starts of columns. A common shift of V and W is not assumed. -/
theorem ratio_step (S l W V B : ℝ) (hs : 0 < S) (hl : 0 ≤ l)
    (bound : S*(W-V) ≤ B*(S+l*V)) :
    S+l*W ≤ (1+l*B/S)*(S+l*V) := by
  apply (mul_le_mul_iff_right₀ hs).mp
  field_simp
  linarith only [mul_le_mul_of_nonneg_left bound hl]

/-- Multiply successive conditional inequalities. The input X is an
expectation with the terminal weight included. -/
theorem product_steps (X : ℕ → ℝ) (rho : ℝ) (hr : 0 ≤ rho)
    (step : ∀ n, X (n+1) ≤ rho * X n) (n : ℕ) :
    X n ≤ rho^n * X 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    refine (step n).trans ((mul_le_mul_of_nonneg_left ih hr).trans ?_)
    rw [pow_succ]
    exact le_of_eq (by ring)

/-- After the reflected restarts and the limit in the number of blocks,
only the block size remains. This removes its bounded overhead. -/
theorem discard_overhead (mu b overhead : ℝ)
    (blocks : ∀ n : ℕ, mu*(n+4) ≤ overhead+n*b) : mu ≤ b := by
  by_contra! h
  obtain ⟨n, hn⟩ := exists_nat_gt ((overhead-4*mu)/(mu-b))
  have gap := (div_lt_iff₀ (sub_pos.mpr h)).mp hn
  linarith [blocks n]

end EdenTilt
