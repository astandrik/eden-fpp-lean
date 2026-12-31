import Policy

/-! Cesàro limits of expected rewards for finite chains. -/
open Filter Topology
noncomputable section
namespace EdenCesaro

variable {σ : Type*}

/-- Total expected reward for a specified initial state. -/
def total (P : Module.End ℝ (σ → ℝ)) (g : σ → ℝ) (s : σ) (n : ℕ) : ℝ :=
  ∑ j ∈ Finset.range n, ((P ^ j) g) s

theorem total_succ (P : Module.End ℝ (σ → ℝ)) (g : σ → ℝ) (s : σ) (n : ℕ) :
    total P g s (n + 1) = total P g s n + ((P ^ n) g) s :=
  Finset.sum_range_succ _ _

/-- A fixed vector contributes linearly and a coboundary telescopes. -/
theorem total_decomp (P : Module.End ℝ (σ → ℝ)) (g x y : σ → ℝ)
    (hx : P x = x) (hg : g = y - P y + x) (s : σ) (n : ℕ) :
    total P g s n = y s - ((P ^ n) y) s + n * x s := by
  have fixed (k : ℕ) : (P ^ k) x = x := by
    induction k with
    | zero => simp
    | succ k ih => rw [pow_succ, Module.End.mul_apply, hx, ih]
  induction n with
  | zero => simp [total]
  | succ n ih =>
    rw [total_succ, ih, hg, map_add, map_sub, fixed, Pi.add_apply, Pi.sub_apply,
      pow_succ, Module.End.mul_apply, Nat.cast_succ]
    ring

variable [Fintype σ]

theorem bias_bound (P : Module.End ℝ (σ → ℝ)) (hp : ∀ f, ‖P f‖ ≤ ‖f‖)
    (y : σ → ℝ) (s : σ) (n : ℕ) : |y s - ((P ^ n) y) s| ≤ ‖y‖ + ‖y‖ := by
  have hn : ‖(P ^ n) y‖ ≤ ‖y‖ := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ', Module.End.mul_apply]
      exact (hp _).trans ih
  rw [← Real.norm_eq_abs]
  exact (norm_sub_le _ _).trans
    (add_le_add (norm_le_pi_norm y s) ((norm_le_pi_norm _ s).trans hn))

theorem tendsto_decomp (P : Module.End ℝ (σ → ℝ)) (hp : ∀ f, ‖P f‖ ≤ ‖f‖)
    (g x y : σ → ℝ) (hx : P x = x) (hg : g = y - P y + x) (s : σ) :
    Tendsto (fun n : ℕ ↦ total P g s n / n) atTop (𝓝 (x s)) := by
  have h : Tendsto (fun n : ℕ ↦ (‖y‖ + ‖y‖) / (n : ℝ)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop
  have ht : Tendsto (fun n : ℕ ↦ (y s - ((P ^ n) y) s) / n) atTop (𝓝 0) := by
    refine squeeze_zero_norm (fun n ↦ ?_) h
    rw [Real.norm_eq_abs, abs_div, Nat.abs_cast]
    exact div_le_div_of_nonneg_right (bias_bound P hp y s n) (Nat.cast_nonneg n)
  have he := ht.add (tendsto_const_nhds (x := x s))
  rw [zero_add] at he
  refine he.congr' ?_
  filter_upwards [eventually_gt_atTop (0 : ℕ)] with n hn
  rw [total_decomp P g x y hx hg s n, add_div, mul_div_cancel_left₀ _ (by positivity)]

/-- Finite dimensionality and power boundedness separate the fixed and transient parts. -/
theorem finite_cesaro (P : Module.End ℝ (σ → ℝ)) (hp : ∀ f, ‖P f‖ ≤ ‖f‖) (g : σ → ℝ) :
    ∃ x : σ → ℝ, P x = x ∧ ∀ s, Tendsto (fun n : ℕ ↦ total P g s n / n) atTop (𝓝 (x s)) := by
  let D : Module.End ℝ (σ → ℝ) := 1 - P
  have fixed (x) (hx : x ∈ D.ker) : P x = x :=
    (sub_eq_zero.mp (show x - P x = 0 from LinearMap.mem_ker.mp hx)).symm
  have hd : Disjoint D.range D.ker := by
    refine Submodule.disjoint_def.mpr ?_
    rintro x ⟨y, hy⟩ hx
    have h : y - P y = x := hy
    funext s
    exact tendsto_nhds_unique
      (tendsto_decomp P hp x x 0 (fixed x hx) (by simp) s)
      (tendsto_decomp P hp x 0 y (map_zero P) (by rw [h, add_zero]) s)
  have htop : D.range ⊔ D.ker = ⊤ :=
    Submodule.eq_top_of_disjoint _ _ D.finrank_range_add_finrank_ker.symm.le hd
  have hmem : g ∈ D.range ⊔ D.ker := by rw [htop]; exact Submodule.mem_top
  obtain ⟨v, ⟨y, rfl⟩, x, hx, he⟩ := Submodule.mem_sup.mp hmem
  exact ⟨x, fixed x hx, tendsto_decomp P hp g x y (fixed x hx) he.symm⟩

end EdenCesaro
end
