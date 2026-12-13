import Mathlib

/-!
A finite mathematical reduction for the Eden certificates. The physical
coupling and the integer checks on the graph are separate obligations.
-/

open Filter Topology
namespace EdenConditional

/-- Two conditional policies. With a site available we may discard it.
An arrival at the missing site can use the policy bounded by z. -/
theorem conditional_step {d a b s t u z w : ℝ} (hd : 0 < d) (ha : 0 ≤ a)
    (hb : 0 ≤ b) (occupied : s + t ≤ (d + b) * z)
    (missing : s + u + a * z ≤ (d + a) * w) :
    (s + u + a * min w z) / (d + a) ≤ w ∧
    min ((s + u + a * z) / (d + a)) ((s + t) / (d + b)) ≤ min w z := by
  have hp := add_pos_of_pos_of_nonneg hd ha
  have hq := add_pos_of_pos_of_nonneg hd hb
  refine ⟨(div_le_iff₀ hp).mpr ?_, min_le_min ((div_le_iff₀ hp).mpr ?_)
    ((div_le_iff₀ hq).mpr ?_)⟩
  · linarith [mul_le_mul_of_nonneg_left (min_le_right w z) ha]
  · linarith
  · linarith

/-- Replace old potentials on advances with new ones, paying b per advance.
The indicator can be any nonnegative weight for this algebraic lemma. -/
theorem local_drift {ι : Type} [Fintype ι] (A k c : ι → ℝ) (b h : ℝ)
    (pay : ∀ i, k i ≤ c i + b * A i)
    (one : 1 + ∑ i, c i ≤ (Fintype.card ι : ℝ) * h) :
    1 + ∑ i, (k i - b * A i) ≤ (Fintype.card ι : ℝ) * h := by
  exact le_trans (add_le_add_right (Finset.sum_le_sum (fun i _ =>
    sub_le_iff_le_add.mpr (pay i))) _) one

/-- Exponential transform on individual arrows. On an advancing arrow
A=1, with k at least m. On other arrows A=0. The coefficient c satisfies
c * (1 - l*(D-m)) = l*b. There is no independence assumption on k. -/
theorem arrow_transform {ι : Type} [Fintype ι] (A k : ι → ℝ)
    (b h D m l c : ℝ) (hl : 0 ≤ l) (hc : 0 ≤ c) (top : h ≤ D)
    (mult : c * (1 - l * (D - m)) = l * b)
    (hit : ∀ i, 0 ≤ A i * (k i - m))
    (drift : 1 + ∑ i, (k i - b * A i) ≤ (Fintype.card ι : ℝ) * h) :
    ∑ i, (1 - c * A i) * (1 - l * (D - k i))
        ≤ ((Fintype.card ι : ℝ) - l) * (1 - l * (D - h)) := by
  have each (i : ι) :
      (1 - c * A i) * (1 - l * (D - k i)) ≤
      (1 - l*D) + l * (k i - b * A i) := by
    have nonneg := mul_nonneg (mul_nonneg hc hl) (hit i)
    linarith only [nonneg, congrArg (fun x : ℝ => x * A i) mult]
  refine le_trans (Finset.sum_le_sum (fun i _ => each i)) ?_
  rw [Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul, Finset.card_univ,
      ← Finset.mul_sum]
  have hslack := mul_nonneg (sq_nonneg l) (sub_nonneg.mpr top)
  linarith only [mul_le_mul_of_nonneg_left drift hl, hslack]

/-- Recover the undiscounted rate bound from the telescope including
a finite initial cost and a lower bound for the terminal potential. -/
theorem rate_of_line (time line v : ℕ → ℝ) (b mu : ℝ)
    (nonneg : ∀ n, 0 ≤ v n) (couple : ∀ n, line n ≤ time n)
    (step : ∀ n, time (n+1) + v (n+1) ≤ time n + v n + b)
    (lim : Tendsto (fun n : ℕ => line n / n) atTop (𝓝 mu)) :
    mu ≤ b := by
  have cost (n : ℕ) : time n + v n ≤ b * n + (time 0 + v 0) := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Nat.cast_succ]
      linarith [step n]
  have tend : Tendsto (fun n : ℕ => b + (time 0 + v 0) / n) atTop (𝓝 b) := by
    simpa using (tendsto_const_nhds (x := b)).add
      (tendsto_natCast_atTop_atTop.const_div_atTop (time 0 + v 0))
  apply le_of_tendsto_of_tendsto lim tend
  filter_upwards [eventually_ge_atTop (1:ℕ)] with n hn
  have hp : (0:ℝ) < (n:ℝ) := Nat.cast_pos.mpr hn
  change line n / (n:ℝ) ≤ b + (time 0 + v 0) / n
  rw [div_le_iff₀ hp,add_mul,div_mul_cancel₀ _ hp.ne']
  linarith [cost n, nonneg n, couple n]
/-- If the occupied decision discards the site, the missing-site policy can
suppress arrivals at that same site altogether. This avoids a fill cycle. -/
theorem suppress_fill {a d s u z w : ℝ} (ha : 0 ≤ a)
    (drop : w ≤ z) (missing : s + u + a * z ≤ (d + a) * w) :
    s + u ≤ d * w := by
  linarith [mul_le_mul_of_nonneg_left drop ha]

/-- Every future move either uses an already justified internal value
or uses an already justified smaller remaining number of advances.
The two inputs are the one-clock MGF recursion and the tilted drift. -/
theorem mgf_compare {ι : Type} [Fintype ι]
    (weight F ψ : ι → ℝ) (bound parent d l : ℝ)
    (positive : l < d) (nonneg : ∀ i, 0 ≤ weight i)
    (induction_bound : ∀ i, F i ≤ ψ i)
    (first : (d-l) * parent ≤ ∑ i, weight i * F i)
    (majorant : ∑ i, weight i * ψ i ≤ (d-l) * bound) :
    parent ≤ bound := by
  apply (mul_le_mul_iff_right₀ (sub_pos.mpr positive)).mp
  exact first.trans ((Finset.sum_le_sum (fun i _ =>
    mul_le_mul_of_nonneg_left (induction_bound i) (nonneg i))).trans majorant)

/-- The improved coefficient for the variance term uses the lower
potential at every advance destination. -/
theorem improved_coefficient {b D m : ℝ} (hb : 0 < b) (h1 : b < 1)
    (hm : 0 ≤ m) :
    b * (D - m + b/2) < b * (1 + D - b/2) := by
  exact mul_lt_mul_of_pos_left (by linarith) hb

/-- The subgoals for the two-site comparison, in fill order 11,01,10,00.
The ordinary arrival sums (including the time unit) are already bounded
by p. The law for the auxiliary quantities y uses a fresh arrow at each
fill. Subscripts 1 and 2 mean exactly one auxiliary site is available. -/
theorem four_costs {d a b u w χ : ℝ} (hd : 0 < d)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hu : 0 ≤ u) (hw : 0 ≤ w) (hc : 0 ≤ χ)
    (p₀ p₁ p₂ p₃ y₀ y₁ y₂ y₃ z₀ z₁ z₂ z₃ : ℝ)
    (h₃ : (d+u+w)*y₃ ≤ p₃)
    (h₁ : (d+u+b+χ)*y₁ ≤ p₁ + (b+χ)*y₃)
    (h₂ : (d+w+a+χ)*y₂ ≤ p₂ + (a+χ)*y₃)
    (h₀ : (d+a+b)*y₀ ≤ p₀ + a*y₁ + b*y₂)
    (c₃ : p₃ ≤ (d+u+w)*z₃)
    (c₁ : p₁ + (b+χ)*z₃ ≤ (d+u+b+χ)*z₁)
    (c₂ : p₂ + (a+χ)*z₃ ≤ (d+w+a+χ)*z₂)
    (c₀ : p₀ + a*z₁ + b*z₂ ≤ (d+a+b)*z₀) :
    y₀ ≤ z₀ ∧ y₁ ≤ z₁ ∧ y₂ ≤ z₂ ∧ y₃ ≤ z₃ := by
  have t₃ : y₃ ≤ z₃ := (mul_le_mul_iff_right₀ (show 0 < d+u+w by positivity)).mp
    (h₃.trans c₃)
  have t₁ : y₁ ≤ z₁ := by
    apply (mul_le_mul_iff_right₀ (show 0 < d+u+b+χ by positivity)).mp
    linarith only [h₁,c₁,mul_le_mul_of_nonneg_left t₃ (add_nonneg hb hc)]
  have t₂ : y₂ ≤ z₂ := by
    apply (mul_le_mul_iff_right₀ (show 0 < d+w+a+χ by positivity)).mp
    linarith only [h₂,c₂,mul_le_mul_of_nonneg_left t₃ (add_nonneg ha hc)]
  refine ⟨?_,t₁,t₂,t₃⟩
  apply (mul_le_mul_iff_right₀ (show 0 < d+a+b by positivity)).mp
  linarith only [h₀,c₀,mul_le_mul_of_nonneg_left t₁ ha,mul_le_mul_of_nonneg_left t₂ hb]

/-- Acyclic induction for any finite horizon. A state may include the
remaining number of advances. Its rank is decreasing on every edge.
A terminal state always uses the supplied payoff. -/
theorem tilted_horizon {σ : Type} (degree rank : σ → ℕ)
    (dest : (s : σ) → Fin (degree s) → σ)
    (wt : (s : σ) → Fin (degree s) → ℝ)
    (F ψ : σ → ℝ) (l : ℝ)
    (terminal : ∀ s, degree s = 0 → F s ≤ ψ s)
    (positive : ∀ s, degree s ≠ 0 → l < (degree s : ℝ))
    (decrease : ∀ s i, rank (dest s i) < rank s)
    (nonneg : ∀ s i, 0 ≤ wt s i)
    (law : ∀ s, degree s ≠ 0 →
      (degree s - l) * F s ≤ ∑ i, wt s i * F (dest s i))
    (majorant : ∀ s, degree s ≠ 0 →
      ∑ i, wt s i * ψ (dest s i) ≤ (degree s - l) * ψ s) :
    ∀ s, F s ≤ ψ s := by
  have h (n : ℕ) : ∀ s, rank s = n → F s ≤ ψ s := by
    induction n using Nat.strong_induction_on with
    | h n ih =>
      intro s hs
      by_cases end_here : degree s = 0
      · exact terminal s end_here
      apply mgf_compare (wt s) (fun i => F (dest s i)) (fun i => ψ (dest s i))
        (ψ s) (F s) (degree s) l (positive s end_here) (nonneg s) _
        (law s end_here) (majorant s end_here)
      intro i
      exact ih (rank (dest s i)) (hs ▸ decrease s i) (dest s i) rfl
  exact fun s => h (rank s) s rfl

/-- This positive tilt uses only the gap below the maximum price on the
states at which an advance can end. -/
theorem tilt_parameters {D m l b : ℝ} (hl : 0 < l) (hb : 0 < b)
    (room : l * (D-m+b) < 1) :
    let c := l*b / (1 - l*(D-m))
    0 < c ∧ c < 1 ∧ c * (1 - l*(D-m)) = l*b := by
  have pos : 0 < 1 - l*(D-m) := by linarith [mul_pos hl hb]
  dsimp
  exact ⟨div_pos (mul_pos hl hb) pos, (div_lt_one pos).mpr (by linarith),
    div_mul_cancel₀ _ pos.ne'⟩

end EdenConditional
