import Policy

/-!
For a finite set of internal states σ and start labels S, r are the rates
of moves within a column and q are those of advances. Acyclicity is needed
only for the r moves, including all fills. Zero advance mass is allowed at
an internal state when its total rate is positive.

The deterministic first-step equations below characterize the transition
law and expected holding costs up to the next advance. The stochastic
interpretation of clocks and their realization in the plane are external.
-/
noncomputable section
namespace EdenInternal

structure Network (σ S : Type) [Fintype σ] [Fintype S] where
  rank : σ → ℕ
  r : σ → σ → ℝ
  q : σ → S → ℝ
  r_nonneg : ∀ i j, 0 ≤ r i j
  q_nonneg : ∀ i s, 0 ≤ q i s
  earlier : ∀ i j, 0 < r i j → rank j < rank i
  positive : ∀ i, 0 < (∑ j, r i j) + ∑ t, q i t

namespace Network
variable {σ S : Type} [Fintype σ] [Fintype S] (N : Network σ S)

def a (i : σ) : ℝ := ∑ t, N.q i t
def d (i : σ) : ℝ := (∑ j, N.r i j) + N.a i

theorem d_pos (i : σ) : 0 < N.d i := N.positive i

theorem mass (i : σ) : ∑ j, N.r i j = N.d i - N.a i := by
  simp [d]

/-- Solve d·x = b + r x by descending rank. -/
def solve (b : σ → ℝ) (i : σ) : ℝ :=
  (b i + ∑ j, if _h : N.rank j < N.rank i then N.r i j * solve b j else 0) / N.d i
termination_by N.rank i

theorem equation (b : σ → ℝ) (i : σ) :
    N.d i * N.solve b i = b i + ∑ j, N.r i j * N.solve b j := by
  rw [solve, mul_div_cancel₀ _ (N.d_pos i).ne']
  congr 1
  apply Finset.sum_congr rfl
  intro j _
  by_cases h : N.rank j < N.rank i
  · simp [h]
  · have zero := le_antisymm (not_lt.mp (mt (N.earlier i j) h)) (N.r_nonneg i j)
    simp [h,zero]

theorem unique (b x : σ → ℝ)
    (hx : ∀ i, N.d i * x i = b i + ∑ j, N.r i j * x j) :
    x = N.solve b := by
  funext i
  induction i using (measure N.rank).wf.induction with
  | h i ih =>
    apply mul_left_cancel₀ (N.d_pos i).ne'
    rw [hx, N.equation]
    congr 1
    apply Finset.sum_congr rfl
    intro j _
    rcases (N.r_nonneg i j).eq_or_lt with he|hp
    · simp [← he]
    · rw [ih j (N.earlier i j hp)]

theorem solve_nonneg (b : σ → ℝ) (hb : ∀ i, 0 ≤ b i) (i : σ) : 0 ≤ N.solve b i := by
  induction i using (measure N.rank).wf.induction with
  | h i ih =>
    apply nonneg_of_mul_nonneg_right _ (N.d_pos i)
    rw [N.equation]
    refine add_nonneg (hb i) (Finset.sum_nonneg ?_)
    intro j _
    rcases (N.r_nonneg i j).eq_or_lt with he|hp
    · simp [← he]
    · exact mul_nonneg hp.le (ih j (N.earlier i j hp))

def hit (i : σ) (t : S) : ℝ := N.solve (fun j => N.q j t) i
def cost (scale : ℝ) (i : σ) : ℝ := N.solve (fun _ => scale) i

theorem hit_eq (i : σ) (t : S) :
    N.d i * N.hit i t = N.q i t + ∑ j, N.r i j * N.hit j t :=
  N.equation (fun j => N.q j t) i

theorem cost_eq (scale : ℝ) (i : σ) :
    N.d i * N.cost scale i = scale + ∑ j, N.r i j * N.cost scale j :=
  N.equation (fun _ => scale) i

theorem hit_nonneg (i : σ) (t : S) : 0 ≤ N.hit i t :=
  N.solve_nonneg _ (fun j => N.q_nonneg j t) i

theorem cost_nonneg (scale : ℝ) (h : 0 ≤ scale) (i : σ) : 0 ≤ N.cost scale i :=
  N.solve_nonneg _ (fun _ => h) i

theorem hit_rowsum (i : σ) : ∑ t, N.hit i t = 1 := by
  have one : (fun _ => (1:ℝ)) = N.solve N.a := by
    apply N.unique
    intro j
    simp [d,add_comm]
  have sums : (fun j => ∑ t, N.hit j t) = N.solve N.a := by
    apply N.unique
    intro j
    rw [Finset.mul_sum]
    simp_rw [N.hit_eq]
    rw [Finset.sum_add_distrib, Finset.sum_comm]
    simp_rw [← Finset.mul_sum]
    rfl
  exact congrFun (sums.trans one.symm) i

variable (start : S → σ)

def P (s t : S) : ℝ := N.hit (start s) t
def g (scale : ℝ) (s : S) : ℝ := N.cost scale (start s)

theorem P_nonneg (i j : S) : 0 ≤ N.P start i j := N.hit_nonneg (start i) j
theorem P_rowsum (i : S) : ∑ j, N.P start i j = 1 := N.hit_rowsum (start i)

theorem g_nonneg (scale : ℝ) (h : 0 ≤ scale) (i : S) : 0 ≤ N.g start scale i :=
  N.cost_nonneg scale h (start i)

def H (scale : ℝ) (V : S → ℝ) (i : σ) : ℝ := N.cost scale i + ∑ t, N.hit i t * V t
def base (scale : ℝ) (V : S → ℝ) (i : σ) : ℝ := scale + ∑ t, N.q i t * V t

theorem H_eq (scale : ℝ) (V : S → ℝ) (i : σ) :
    N.d i * N.H scale V i = N.base scale V i + ∑ j, N.r i j * N.H scale V j := by
  have future : N.d i * (∑ t, N.hit i t * V t) =
      (∑ t, N.q i t * V t) + ∑ j, N.r i j * (∑ t, N.hit j t * V t) := by
    rw [Finset.mul_sum]
    simp_rw [← mul_assoc, N.hit_eq, add_mul, Finset.sum_mul]
    rw [Finset.sum_add_distrib, Finset.sum_comm]
    simp_rw [mul_assoc, ← Finset.mul_sum]
  unfold H base
  rw [mul_add, N.cost_eq, future]
  simp_rw [mul_add, Finset.sum_add_distrib]
  ring


/-- The expected reward and the next-start transition matrix are unique
solutions to their respective first-step equations. -/
theorem characterize (scale : ℝ) (cost' : σ → ℝ) (hit' : σ → S → ℝ)
    (hc : ∀ i, N.d i * cost' i = scale + ∑ j, N.r i j * cost' j)
    (hp : ∀ i t, N.d i * hit' i t = N.q i t + ∑ j, N.r i j * hit' j t) :
    cost' = N.cost scale ∧ hit' = N.hit := by
  refine ⟨N.unique _ _ hc, ?_⟩
  funext i t
  exact congrFun (N.unique (fun j => N.q j t) (fun j => hit' j t) (fun j => hp j t)) i

theorem cost_scale (c scale : ℝ) (i : σ) :
    N.cost (c * scale) i = c * N.cost scale i := by
  have rep : (fun j => c * N.cost scale j) = N.solve (fun _ => c * scale) := by
    apply N.unique
    intro k
    rw [mul_left_comm, N.cost_eq, mul_add, Finset.mul_sum]
    congr 1
    apply Finset.sum_congr rfl
    intro j _
    ring
  exact (congrFun rep i).symm

/-- Only per-row integer certificates (viewed in ℝ) and extrema over
starts are required. W and V may have different domains. -/
theorem bounds (scale : ℝ) (V : S → ℝ) (W : σ → ℝ) (K minDiff maxDiff : ℝ)
    (rows : ∀ i, N.base scale V i + (∑ j, N.r i j * W j) ≤ N.d i * W i ∧
      N.d i * W i ≤ N.base scale V i + (∑ j, N.r i j * W j) + N.a i*K)
    (extrema : ∀ s, minDiff ≤ W (start s) - V s ∧ W (start s) - V s ≤ maxDiff) :
    ∀ i, minDiff - K ≤ N.g start scale i + (∑ j, N.P start i j * V j) - V i ∧
      N.g start scale i + (∑ j, N.P start i j * V j) - V i ≤ maxDiff := by
  intro i
  have h := EdenPolicy.policy_sandwich N.rank N.d N.a W (N.base scale V) (N.H scale V)
    N.r K N.d_pos N.r_nonneg N.earlier N.mass (N.H_eq scale V)
    (fun j => (rows j).1) (fun j => (rows j).2) (start i)
  change minDiff - K ≤ N.H scale V (start i) - V i ∧ N.H scale V (start i) - V i ≤ maxDiff
  constructor <;> linarith only [h.1,h.2,(extrema i).1,(extrema i).2]

theorem bounds13 (V : S → ℝ) (W : σ → ℝ)
    (rows : ∀ i, N.base (10^9) V i + (∑ j, N.r i j * W j) ≤ N.d i * W i ∧
      N.d i * W i ≤ N.base (10^9) V i + (∑ j, N.r i j * W j) + N.a i*33)
    (extrema : ∀ s, 434953262 ≤ W (start s) - V s ∧ W (start s) - V s ≤ 434953314) :
    ∀ i, 434953229 ≤ N.g start (10^9) i + (∑ j, N.P start i j * V j) - V i ∧
      N.g start (10^9) i + (∑ j, N.P start i j * V j) - V i ≤ 434953314 := by
  simpa only [show (434953262:ℝ) - 33 = 434953229 by norm_num] using
    N.bounds start (10^9) V W 33 434953262 434953314 rows extrema

theorem bounds13_normalized (V : S → ℝ) (W : σ → ℝ)
    (rows : ∀ i, N.base (10^9) V i + (∑ j, N.r i j * W j) ≤ N.d i * W i ∧
      N.d i * W i ≤ N.base (10^9) V i + (∑ j, N.r i j * W j) + N.a i*33)
    (extrema : ∀ s, 434953262 ≤ W (start s) - V s ∧ W (start s) - V s ≤ 434953314) :
    ∀ i, 434953229/10^9 ≤ N.g start 1 i + (∑ j, N.P start i j * (V j / 10^9)) - V i / 10^9 ∧
      N.g start 1 i + (∑ j, N.P start i j * (V j / 10^9)) - V i / 10^9 ≤ 434953314/10^9 := by
  intro i
  have hg : N.g start 1 i = N.g start (10^9) i / 10^9 := by
    rw [eq_div_iff (by norm_num : (10:ℝ)^9 ≠ 0), mul_comm]
    simpa only [g, mul_one] using (N.cost_scale (10^9) 1 (start i)).symm
  have hi := N.bounds13 start V W rows extrema i
  have hpos : (0:ℝ) ≤ (10:ℝ)^9 := by norm_num
  have h : (∑ j, N.P start i j * (V j / 10^9)) = (∑ j, N.P start i j * V j) / 10^9 := by
    rw [Finset.sum_div]
    simp_rw [mul_div_assoc]
  rw [hg, h, ← add_div, ← sub_div]
  exact ⟨div_le_div_of_nonneg_right hi.1 hpos, div_le_div_of_nonneg_right hi.2 hpos⟩

end Network
end EdenInternal
end

