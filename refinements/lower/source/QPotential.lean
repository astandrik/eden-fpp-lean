import QRate

/-! The tested drift is at test, the stopped comparison is at effective.
The factor two belongs to the two orientations of every window. -/
noncomputable section
namespace Quinn
open EdenLower
set_option maxHeartbeats 1500000

variable {ι : Type} [AddCommGroup ι] [Fintype ι] (u : ι)

def V (g : Tables) (h : Profile ι) : ℝ :=
  ∑ k ∈ Finset.range 6, ∑ i, contribution u g h k i

theorem V_shift (g : Tables) (h : Profile ι) (z : ι) (n : ℕ) :
    V u g (EdenLower.translate h z n) = q^n * V u g h := by
  unfold V
  simp_rw [contribution_translate,← Finset.mul_sum]
  apply congrArg (fun x : ℝ ↦ q^n*x)
  apply Finset.sum_congr rfl
  intro k _
  exact Equiv.sum_comp (Equiv.addRight z) (contribution u g h k)

theorem V_pos (g : Tables) (hg : Bounds g) (h : Profile ι) (h0 : 0 ≤ h 0) :
    (10813423682:ℝ)/6 ≤ V u g h := by
  have hc := EdenLong.concave (Equiv.addRight u) (weight u h) (weight_unite u h)
    (weight_inside u h)
  have bound : ∀ k < 6, ∀ i, lo k * weight u h (6+k) i ≤ contribution u g h k i := by
    intro k hk i
    exact mul_le_mul_of_nonneg_right (hg k hk _ (good_code ..)).1 (weight_nonneg ..)
  have H := EdenLong.weighted (contribution u g h) (weight u h) lo 6 6
    (by simp [EdenLong.mass,weight]) hc bound (fun k hk ↦ (signs k hk).2)
  norm_num at H
  rw [margins.1] at H
  have mass : 1 ≤ EdenLong.mass (weight u h) 6 := by
    have hh : 0 ≤ peak u h 0 5 := h0.trans (by rw [peak]; exact le_max_left ..)
    exact (one_le_zpow₀ (by norm_num : (1:ℝ) ≤ 100/59) hh).trans
      (Finset.single_le_sum (f:=weight u h 6) (fun i _ ↦ weight_nonneg ..)
        (Finset.mem_univ (0 : ι)))
  unfold V
  linarith only [H,mass]

theorem V_cap (g : Tables) (hg : Bounds g) (h : Profile ι) :
    V u g h ≤ capSum * ∑ i, weight u h 12 i := by
  have mono (i : ι) : Monotone (fun k ↦ weight u h k i) := by
    apply monotone_nat_of_le_succ
    intro k
    simpa only [sub_add_cancel] using
      (le_trans (weight_inside u h k (i-u)) (min_le_right ..))
  rw [← margins.2,Finset.sum_mul,V]
  apply Finset.sum_le_sum
  intro k hk
  have small := Finset.mem_range.mp hk
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i _
  exact (mul_le_mul_of_nonneg_right (hg k small _ (good_code ..)).2
    (weight_nonneg ..)).trans
    (mul_le_mul_of_nonneg_left (mono i (show 6+k ≤ 12 by omega)) (signs k small).1)

def origin (g : Tables) : ℝ := ⨅ h : Starts ι, V u g h.val

theorem origin_pos (g : Tables) (hg : Bounds g) : 0 < origin u g := by
  have : Nonempty (Starts ι) := ⟨⟨fun _ ↦ 0,le_rfl⟩⟩
  exact lt_of_lt_of_le (by norm_num : (0:ℝ) < 10813423682/6)
    (le_ciInf fun h ↦ V_pos u g hg h.val h.property)

theorem origin_hit (g : Tables) (hg : Bounds g) (n : ℕ) (h : Profile ι)
    (hit : ∃ i, (n:ℤ) ≤ h i) : origin u g ≤ q^n * V u g h := by
  obtain ⟨a,ha⟩ := hit
  rw [← V_shift u g h a n]
  let start : Starts ι := ⟨EdenLower.translate h a n,by simp [EdenLower.translate,ha]⟩
  refine ciInf_le (f:=fun h : Starts ι ↦ V u g h.val) ?_ start
  refine ⟨10813423682/6,?_⟩
  rintro _ ⟨y,rfl⟩
  exact V_pos u g hg y.val y.property

theorem cancel_origin (g : Tables) (hg : Bounds g) (n : ℕ) (T : ℝ)
    (all : ∀ H : Starts ι, origin u g * T ≤ q^n * V u g H.val) : T ≤ q^n := by
  have : Nonempty (Starts ι) := ⟨⟨fun _ ↦ 0,le_rfl⟩⟩
  have qpos : 0 < q^n := pow_pos (by norm_num [q]) _
  have small : origin u g * T / q^n ≤ origin u g :=
    le_ciInf fun h ↦ (div_le_iff₀ qpos).mpr (by rw [mul_comm _ (q^n)]; exact all h)
  exact le_of_mul_le_mul_left ((div_le_iff₀ qpos).mp small) (origin_pos u g hg)

def Charged (g : Tables) (h : Profile ι) : Prop :=
  ∃ F U : ℕ → ι → ℝ, (∀ a, U 0 a = 0) ∧
    (∀ k < 6, ∀ a,
      (charge u g h test k a + charge u g h test k (a+u) + F k a - F k (a+u)) +
      U k a/2 + U k (a+u)/2 ≤ U (k+1) a) ∧
    (∀ a, U 6 a ≤ -(28:ℝ)*weight u h 12 a)

variable {S : Type} [Fintype S]

theorem drift (g : Tables) (hg : Bounds g) (r : S → S → ℝ)
    (h : S → Profile ι) (i : S)
    (proj : ∀ f : Profile ι → ℝ,
      generator r (fun j ↦ f (h j)) i = wall u (h i) f)
    (loc : Charged u g (h i)) :
    generator r (fun j ↦ V u g (h j)) i ≤ effective * V u g (h i) := by
  obtain ⟨F,U,h0,localStep,h6⟩ := loc
  let J := charge u g (h i) test
  let D := fun k a ↦ J k a + J k (a+u) + F k a - F k (a+u)
  have summable (k : ℕ) : ∑ a, D k a = 2 * ∑ a, J k a := by
    have jrot : (∑ a, J k (a+u)) = ∑ a, J k a := Equiv.sum_comp (Equiv.addRight u) _
    have frot : (∑ a, F k (a+u)) = ∑ a, F k a := Equiv.sum_comp (Equiv.addRight u) _
    unfold D
    rw [Finset.sum_sub_distrib,Finset.sum_add_distrib,Finset.sum_add_distrib,jrot,frot]
    ring
  have identified (k : ℕ) (a : ι) :
      J k a = generator r (fun j ↦ contribution u g (h j) k a) i -
        test * contribution u g (h i) k a := by
    rw [proj (fun H ↦ contribution u g H k a)]
    rfl
  have total : (∑ k ∈ Finset.range 6, ∑ a, D k a) =
      2 * (generator r (fun j ↦ V u g (h j)) i - test * V u g (h i)) := by
    simp_rw [summable,← Finset.mul_sum]
    apply congrArg (fun x : ℝ ↦ 2 * x)
    unfold V
    rw [generator_sum r i (Finset.range 6)
      (fun k j ↦ ∑ a, contribution u g (h j) k a),Finset.mul_sum,← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro k _
    rw [generator_sum r i Finset.univ
      (fun a j ↦ contribution u g (h j) k a),Finset.mul_sum,← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun a _ ↦ identified k a
  apply correction _ _ _ (V_cap u g hg (h i))
  rw [← total,Finset.mul_sum]
  exact (EdenLong.budget (Equiv.addRight u) D U h0 6 localStep).trans
    (Finset.sum_le_sum fun a _ ↦ h6 a)

end Quinn
end
#print axioms Quinn.V_pos
#print axioms Quinn.V_cap
#print axioms Quinn.drift
