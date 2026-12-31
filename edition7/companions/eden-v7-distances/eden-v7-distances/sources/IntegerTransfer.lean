import Internal

/-! Binding the real certificate to the signed integer inequalities on rates. -/
noncomputable section
namespace EdenInternal

/-- An internal ordinary arrow lowers the word number. A fill instead
increases the mask while leaving the word number unchanged. -/
def key (word : ℕ) (mask : Fin 8) := 8*word+(7-mask.val)

theorem key_decreases {i j : ℕ} {m n : Fin 8}
    (h : j < i ∨ (i = j ∧ m < n)) : key j n < key i m := by
  unfold key
  omega

structure Counts (σ S : Type) [Fintype σ] [Fintype S] where
  rank : σ → ℕ
  r : σ → σ → ℤ
  q : σ → S → ℤ
  r_nonneg : ∀ i j, 0 ≤ r i j
  q_nonneg : ∀ i s, 0 ≤ q i s
  earlier : ∀ i j, 0 < r i j → rank j < rank i
  positive : ∀ i, 0 < (∑ j, r i j) + ∑ t, q i t

namespace Counts
variable {σ S : Type} [Fintype σ] [Fintype S] (T : Counts σ S)

def advance (i : σ) : ℤ := ∑ t, T.q i t
def degree (i : σ) : ℤ := (∑ j, T.r i j) + T.advance i

def numerator (V : S → ℤ) (W : σ → ℤ) (i : σ) : ℤ :=
  (10^9 + ∑ t, T.q i t * V t) + ∑ j, T.r i j * W j

def slack (V : S → ℤ) (W : σ → ℤ) (i : σ) : ℤ :=
  T.degree i * W i - T.numerator V W i

def network : Network σ S where
  rank := T.rank
  r i j := T.r i j
  q i t := T.q i t
  r_nonneg i j := by exact_mod_cast T.r_nonneg i j
  q_nonneg i t := by exact_mod_cast T.q_nonneg i t
  earlier i j h := T.earlier i j (by exact_mod_cast h)
  positive i := by exact_mod_cast T.positive i

theorem cast_advance (i : σ) : (T.advance i : ℝ) = T.network.a i := by
  simp [Network.a, network, advance]

theorem cast_degree (i : σ) : (T.degree i : ℝ) = T.network.d i := by
  simp [Network.d, degree, network, Network.a, advance]

theorem cast_numerator (V : S → ℤ) (W : σ → ℤ) (i : σ) :
    (T.numerator V W i : ℝ) =
      T.network.base (10^9) (fun s => V s) i +
      ∑ j, T.network.r i j * (W j : ℝ) := by
  simp [Network.base, network, numerator]
  norm_num

theorem rows_of_slack (V : S → ℤ) (W : σ → ℤ)
    (sl : ∀ i, 0 ≤ T.slack V W i ∧ T.slack V W i ≤ T.advance i * 33) (i : σ) :
    T.network.base (10^9) (fun s => V s) i + (∑ j, T.network.r i j * (W j : ℝ))
        ≤ T.network.d i * W i ∧
    T.network.d i * W i ≤
      T.network.base (10^9) (fun s => V s) i + (∑ j, T.network.r i j * (W j : ℝ)) +
        T.network.a i * 33 := by
  rw [← T.cast_numerator, ← T.cast_degree, ← T.cast_advance]
  obtain ⟨hl,hu⟩ := sl i
  unfold slack at hl hu
  have b : T.numerator V W i ≤ T.degree i * W i ∧
      T.degree i * W i ≤ T.numerator V W i + T.advance i * 33 := by omega
  exact_mod_cast b

/-- Integer inputs suffice. No assumptions on expected hitting times,
matrix entries, irreducibility, or invariant distributions are needed. -/
theorem integer_bounds13 (start : S → σ) (V : S → ℤ) (W : σ → ℤ)
    (sl : ∀ i, 0 ≤ T.slack V W i ∧ T.slack V W i ≤ T.advance i * 33)
    (extrema : ∀ s, 434953262 ≤ W (start s) - V s ∧ W (start s) - V s ≤ 434953314) :
    ∀ i, 434953229/10^9 ≤ T.network.g start 1 i +
        (∑ j, T.network.P start i j * ((V j : ℝ) / 10^9)) - (V i : ℝ) / 10^9 ∧
      T.network.g start 1 i +
        (∑ j, T.network.P start i j * ((V j : ℝ) / 10^9)) - (V i : ℝ) / 10^9
        ≤ 434953314/10^9 := by
  apply T.network.bounds13_normalized start (fun s => V s) (fun i => W i)
  · exact T.rows_of_slack V W sl
  · intro s
    exact_mod_cast extrema s

end Counts
end EdenInternal
end

