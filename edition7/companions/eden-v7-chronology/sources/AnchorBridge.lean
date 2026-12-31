import FiniteComparison

/-! A finite race may record an infection and the faster height process
jointly. A graph-only update preserves all heights, so it contributes zero
to the height generator; a height-only event is a self loop for infection.
The proof below leaves the actual coupling and per-word table checks explicit. -/
noncomputable section
namespace EdenLower
open MeasureTheory Set EdenAxis

abbrev Profile (ι : Type) := ι → ℤ

/-- East events and all vertical edges entering an uncovered site. -/
def wall {ι : Type} [Fintype ι] [AddCommGroup ι] (u : ι)
    (h : Profile ι) (f : Profile ι → ℝ) : ℝ := by
  classical
  let jump (i : ι) (x : ℤ) := f (Function.update h i x) - f h
  exact ∑ i, (jump i (h i+1) +
      (∑ x ∈ Finset.Ioc (h i) (h (i+u)), jump i x) +
      (∑ x ∈ Finset.Ioc (h i) (h (i-u)), jump i x))

variable {ι : Type} [AddCommGroup ι] [Fintype ι]

def charge (u : ι) (g : Tables) (h : Profile ι) (c : ℝ)
    (k : ℕ) (a : ι) : ℝ :=
  wall u h (fun H => contribution u g H k a) - c*contribution u g h k a

/-- At each level the antisymmetric correction J and the difference
of right and left exterior inputs combine into a cancelling flux F. -/
def Local (u : ι) (g : Tables) (h : Profile ι) (c : ℝ) : Prop :=
  ∃ F U : ℕ → ι → ℝ,
    (∀ a, U 0 a = 0) ∧
    (∀ k < 5, ∀ a,
      (charge u g h c k a + charge u g h c k (a+u) + F k a - F k (a+u)) +
      U k a/2 + U k (a+u)/2 ≤ U (k+1) a) ∧
    (∀ a, U 5 a ≤ 0)

variable {S : Type} [Fintype S]

theorem generator_sum {J : Type} (r : S → S → ℝ)
    (i : S) (s : Finset J) (G : J → S → ℝ) :
    generator r (fun x => ∑ j ∈ s, G j x) i =
      ∑ j ∈ s, generator r (G j) i := by
  unfold generator
  simp_rw [← Finset.sum_sub_distrib, Finset.mul_sum]
  exact Finset.sum_comm

theorem allocate (u : ι) (g : Tables) (r : S → S → ℝ)
    (h : S → Profile ι) (c : ℝ) (i : S)
    (proj : ∀ f : Profile ι → ℝ,
      generator r (fun j => f (h j)) i = wall u (h i) f)
    (loc : Local u g (h i) c) : Budget u g r h c i := by
  obtain ⟨F,U,h0,localStep,h5⟩ := loc
  let J := charge u g (h i) c
  let D := fun k a => J k a + J k (a+u) + F k a - F k (a+u)
  have summable (k : ℕ) : ∑ a, D k a = 2 * ∑ a, J k a := by
    have jrot : (∑ a, J k (a+u)) = ∑ a, J k a := Equiv.sum_comp (Equiv.addRight u) _
    have frot : (∑ a, F k (a+u)) = ∑ a, F k a := Equiv.sum_comp (Equiv.addRight u) _
    unfold D
    rw [Finset.sum_sub_distrib,Finset.sum_add_distrib,Finset.sum_add_distrib,jrot,frot]
    ring
  refine ⟨D,U,h0,localStep,h5,?_⟩
  have identified (k : ℕ) (a : ι) :
      J k a = generator r (fun j => contribution u g (h j) k a) i -
        c * contribution u g (h i) k a := by
    rw [proj (fun H => contribution u g H k a)]
    rfl
  simp_rw [summable,← Finset.mul_sum]
  apply congrArg (fun x : ℝ => 2 * x)
  unfold potential
  rw [generator_sum r i (Finset.range 5)
    (fun k j => ∑ a, contribution u g (h j) k a),Finset.mul_sum,← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro k _
  rw [generator_sum r i Finset.univ
    (fun a j => contribution u g (h j) k a),Finset.mul_sum,← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun a _ => identified k a

/-- A direct upper estimate of a discounted exit value. No positivity
or normalization of V outside the anchored and terminal sets is needed. -/
theorem discounted (u : ι) (g : Tables) (hg : Floors g)
    (r : S → S → ℝ) (h : S → Profile ι) (c : ℝ) (n : ℕ)
    (T : S → ℝ) (hc : 0 < c) (nonneg : ∀ i j, 0 ≤ r i j)
    (loc : ∀ H, Local u g H c)
    (proj : ∀ i, ¬(∃ a, (n:ℤ) ≤ h i a) → ∀ f : Profile ι → ℝ,
      generator r (fun j => f (h j)) i = wall u (h i) f)
    (upper : ∀ i, T i ≤ 1)
    (step : ∀ i, ¬(∃ a, (n:ℤ) ≤ h i a) → generator r T i = c*T i)
    (i : S) :
    anchor u g * T i ≤ q^n * potential u g (h i) := by
  have pos := anchor_pos u g hg
  refine comparison r c (fun j => ∃ a, (n:ℤ) ≤ h j a)
    (fun j => anchor u g * T j) (fun j => q^n * potential u g (h j))
    hc nonneg ?_ ?_ ?_ i
  · intro j hit
    exact (mul_le_of_le_one_right pos.le (upper j)).trans (anchor_hit u g hg n (h j) hit)
  · intro j hj
    rw [generator_mul,step j hj]
    exact le_of_eq (by ring)
  · intro j hj
    rw [generator_mul r (q^n) (fun y => potential u g (h y))]
    have hq : 0 ≤ q^n := pow_nonneg (by norm_num [q]) _
    have budget := allocate u g r h c j (proj j hj) (loc (h j))
    have drift := budget_drift u g r h c j budget
    exact (mul_le_mul_of_nonneg_left drift hq).trans (le_of_eq (by ring))

end EdenLower
end
