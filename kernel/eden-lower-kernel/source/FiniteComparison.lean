import WindowPotential
import FiniteBridge

/-! A finite maximum principle for a discounted hitting time.
A finite state may record both the reached set and a covering height profile.
Self loops and different rates are allowed. The start can be any profile with
the origin covered. The finite state space may depend on that start. -/
noncomputable section
namespace EdenLower
open MeasureTheory Set

variable {S : Type} [Fintype S]

def degree (r : S → S → ℝ) (s : S) : ℝ := ∑ t, r s t

def generator (r : S → S → ℝ) (f : S → ℝ) (s : S) : ℝ :=
  ∑ t, r s t * (f t - f s)

theorem comparison (r : S → S → ℝ) (c : ℝ) (hit : S → Prop)
    (u v : S → ℝ) (hc : 0 < c) (nonneg : ∀ i j, 0 ≤ r i j)
    (boundary : ∀ i, hit i → u i ≤ v i)
    (sub : ∀ i, ¬hit i → c * u i ≤ generator r u i)
    (sup : ∀ i, ¬hit i → generator r v i ≤ c * v i) :
    ∀ i, u i ≤ v i := by
  intro i
  obtain ⟨s,_,maximal⟩ := Finset.exists_max_image (Finset.univ : Finset S)
    (fun s => u s-v s) ⟨i,Finset.mem_univ _⟩
  have peak (j) : u j - v j ≤ u s - v s := maximal j (Finset.mem_univ _)
  have last : u s ≤ v s := by
    by_cases h : hit s
    · exact boundary s h
    have le : generator r u s ≤ generator r v s := by
      exact Finset.sum_le_sum fun t _ =>
        mul_le_mul_of_nonneg_left (by linarith only [peak t]) (nonneg s t)
    exact le_of_mul_le_mul_left ((sub s h).trans (le.trans (sup s h))) hc
  linarith only [peak i,last]

theorem generator_mul (r : S → S → ℝ) (a : ℝ) (f : S → ℝ) (i : S) :
    generator r (fun j => a * f j) i = a * generator r f i := by
  unfold generator
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun j _ => by ring

/-- Discounting one race with density rᵢⱼ·exp(−dᵢt). -/
theorem hold (d c u : ℝ) (hd : 0 ≤ d) (hc : 0 < c) :
    (∫ t in Set.Ioi (0 : ℝ), Real.exp (-d*t) * (Real.exp (-c*t)*u)) =
      u/(d+c) := by
  have e : (fun t : ℝ => Real.exp (-d*t) * (Real.exp (-c*t)*u)) =
      fun t => Real.exp (-(d+c)*t)*u := by
    ext t
    rw [← mul_assoc,← Real.exp_add]
    ring_nf
  rw [e,integral_mul_const,integral_exp_mul_Ioi (by linarith : -(d+c) < 0)]
  rw [mul_zero,Real.exp_zero,neg_div_neg_eq,one_div,mul_comm,div_eq_mul_inv]

/-- Joint finite-state clock law. On interior states, the first step
adds a waiting time to the remaining hitting time. It suffices to test
against continuous functions in [0,1] on nonnegative arguments. -/
def RaceLaw {Ω : Type} [MeasurableSpace Ω] (P : Measure Ω)
    (r : S → S → ℝ) (hit : S → Prop) (Y : S → Ω → ℝ) : Prop :=
  ∀ s, ¬hit s → ∀ f : ℝ → ℝ, Continuous f → (∀ t, 0 ≤ t → f t ∈ Icc (0:ℝ) 1) →
    (∫ ω, f (Y s ω) ∂P) =
      ∑ j, r s j * ∫ t in Ioi (0:ℝ), Real.exp (-degree r s * t) *
        (∫ ω, f (t + Y j ω) ∂P)

theorem race_eq {Ω : Type} [MeasurableSpace Ω] (P : Measure Ω)
    (r : S → S → ℝ) (hit : S → Prop) (Y : S → Ω → ℝ) (c : ℝ)
    (hc : 0 < c) (nonneg : ∀ i j, 0 ≤ r i j) (race : RaceLaw P r hit Y)
    (i : S) (hi : ¬hit i) :
    generator r (fun j => ∫ ω, Real.exp (-c * Y j ω) ∂P) i =
      c * ∫ ω, Real.exp (-c * Y i ω) ∂P := by
  let U := fun j => ∫ ω, Real.exp (-c * Y j ω) ∂P
  have hd : 0 ≤ degree r i := Finset.sum_nonneg fun j _ => nonneg i j
  have row : U i = ∑ j, r i j * (U j / (degree r i + c)) := by
    have first := race i hi (fun x => Real.exp (-c*x)) (by fun_prop)
      (fun x hx => ⟨(Real.exp_pos _).le,Real.exp_le_one_iff.mpr
        (mul_nonpos_of_nonpos_of_nonneg (by linarith) hx)⟩)
    refine first.trans (Finset.sum_congr rfl fun j _ => ?_)
    apply congrArg (fun t => r i j*t)
    rw [← hold (degree r i) c (U j) hd hc]
    simp_rw [mul_add,Real.exp_add,integral_const_mul]
    rfl
  change generator r U i = c * U i
  have mult : U i * (degree r i + c) = ∑ j, r i j * U j := by
    simp_rw [← mul_div_assoc] at row
    rw [← Finset.sum_div] at row
    exact (eq_div_iff (by linarith)).mp row
  have gen : generator r U i = ∑ j, r i j * U j - degree r i * U i := by
    simp [generator,degree,mul_sub,Finset.sum_sub_distrib,Finset.sum_mul]
  rw [gen]
  linarith only [mult]

variable {ι : Type} [AddCommGroup ι] [Fintype ι]

/-- U is the residual in actual units, including the exponential factor.
The local obligations include the equality allocating the full generator
and all five per-orientation tests. -/
def Budget (u : ι) (g : Tables) (r : S → S → ℝ) (h : S → ι → ℤ)
    (c : ℝ) (i : S) : Prop :=
  ∃ D U : ℕ → ι → ℝ,
    (∀ a, U 0 a = 0) ∧
    (∀ k < 5, ∀ a, D k a + U k a/2 + U k (a+u)/2 ≤ U (k+1) a) ∧
    (∀ a, U 5 a ≤ 0) ∧
    (∑ k ∈ Finset.range 5, ∑ a, D k a) =
      2 * (generator r (fun j => potential u g (h j)) i - c*potential u g (h i))

theorem budget_drift (u : ι) (g : Tables) (r : S → S → ℝ) (h : S → ι → ℤ)
    (c : ℝ) (i : S) (b : Budget u g r h c i) :
    generator r (fun j => potential u g (h j)) i ≤ c*potential u g (h i) := by
  obtain ⟨D,U,h0,loc,stop,total⟩ := b
  have all := EdenLong.close (Equiv.addRight u) D U 5 h0 loc stop
  linarith only [all,total]

abbrev Starts (ι : Type) [AddCommGroup ι] := {h : ι → ℤ // 0 ≤ h 0}

def anchor (u : ι) (g : Tables) : ℝ :=
  ⨅ h : Starts ι, potential u g h.val

theorem anchor_pos (u : ι) (g : Tables) (hg : Floors g) : 0 < anchor u g := by
  have : Nonempty (Starts ι) := ⟨⟨fun _ => 0,le_rfl⟩⟩
  exact lt_of_lt_of_le (by norm_num : (0:ℝ) < 10813541997/6)
    (le_ciInf fun h => start_positive u g hg h.val h.property)

theorem anchor_hit (u : ι) (g : Tables) (hg : Floors g)
    (n : ℕ) (h : ι → ℤ) (hit : ∃ i, (n:ℤ) ≤ h i) :
    anchor u g ≤ q^n * potential u g h := by
  obtain ⟨a,ha⟩ := hit
  rw [← scaled u g h a n]
  let start : Starts ι := ⟨translate h a n,by simp [translate,ha]⟩
  refine ciInf_le (f:=fun h : Starts ι => potential u g h.val) ?_ start
  refine ⟨10813541997/6,?_⟩
  rintro _ ⟨y,rfl⟩
  exact start_positive u g hg y.val y.property

theorem cancel_anchor (u : ι) (g : Tables) (hg : Floors g)
    (n : ℕ) (T : ℝ)
    (all : ∀ H : Starts ι, anchor u g * T ≤ q^n * potential u g H.val) :
    T ≤ q^n := by
  have : Nonempty (Starts ι) := ⟨⟨fun _ => 0,le_rfl⟩⟩
  have qpos : 0 < q^n := pow_pos (by norm_num [q]) _
  have small : anchor u g * T / q^n ≤ anchor u g :=
    le_ciInf fun h => (div_le_iff₀ qpos).mpr (by rw [mul_comm _ (q^n)]; exact all h)
  exact le_of_mul_le_mul_left ((div_le_iff₀ qpos).mp small)
    (anchor_pos u g hg)

end EdenLower
end
