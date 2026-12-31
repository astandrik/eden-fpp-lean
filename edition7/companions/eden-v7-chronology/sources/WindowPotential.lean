import LongWindows

/-! Integer height profiles and the five signed windows. Coefficient table
entries are reals to allow direct use of exact integers coerced into ℝ.
The five lower bounds here are data, and must be proved for the tables. -/
noncomputable section
namespace EdenLower

def q : ℝ := 59/100

def cut : ℕ → ℕ
  | 0 => 13
  | 1 => 8
  | 2 => 5
  | 3 => 4
  | _ => 3

def minimum : ℕ → ℝ
  | 0 => 3174609244
  | 1 => -1000000015
  | 2 => -99999998
  | 3 => -48000002
  | _ => -211336

theorem signed_minima (k : ℕ) (hk : k < 5) (hne : k ≠ 0) : minimum k ≤ 0 := by
  interval_cases k <;> norm_num [minimum]
  contradiction

theorem linear_margin :
    (∑ k ∈ Finset.range 5, ((6:ℝ)+k)*minimum k) = 10813541997 := by
  norm_num [Finset.sum_range_succ,minimum]

abbrev Tables := ∀ k : ℕ, (Fin (6+k) → ℕ) → ℝ

/-- Only supported indices are tested. -/
def Floors (g : Tables) : Prop :=
  ∀ k < 5, ∀ x : Fin (6+k) → ℕ,
    (∀ j, x j ≤ cut k) → (∃ j, x j = 0) → minimum k ≤ g k x

variable {ι : Type} [AddCommGroup ι] (u : ι)

/-- The maximum of n+1 consecutive heights. -/
def peak (h : ι → ℤ) (i : ι) : ℕ → ℤ
  | 0 => h i
  | n+1 => max (h i) (peak h (i+u) n)

theorem attained (h : ι → ℤ) (i : ι) (n : ℕ) :
    ∃ j : ℕ, j ≤ n ∧ peak u h i n = h (i+j • u) := by
  induction n generalizing i with
  | zero => exact ⟨0,le_rfl,by simp [peak]⟩
  | succ n ih =>
    rw [peak]
    rcases le_total (peak u h (i+u) n) (h i) with hle|hle
    · exact ⟨0,Nat.zero_le _,by simp [max_eq_left hle]⟩
    obtain ⟨j,hj,hx⟩ := ih (i+u)
    refine ⟨j+1,by omega,?_⟩
    rw [max_eq_right hle,hx,add_smul,one_smul]
    congr 1
    abel

theorem peak_left (h : ι → ℤ) (i : ι) (n : ℕ) :
    peak u h i n ≤ peak u h i (n+1) := by
  induction n generalizing i with
  | zero => exact le_max_left _ _
  | succ n ih =>
    rw [peak,peak]
    exact max_le_max le_rfl (ih _)

theorem peak_unite (h : ι → ℤ) (i : ι) (n : ℕ) :
    peak u h i (n+1) = max (peak u h i n) (peak u h (i+u) n) := by
  apply le_antisymm
  · rw [peak]
    refine max_le (le_max_of_le_left ?_) (le_max_right ..)
    cases n with
    | zero => exact le_rfl
    | succ n => exact le_max_left _ _
  · exact max_le (peak_left u h i n) (by rw [peak]; exact le_max_right ..)

def weight (h : ι → ℤ) : ℕ → ι → ℝ
  | 0,_ => 0
  | n+1,i => (100/59:ℝ) ^ peak u h i n

theorem weight_nonneg (h : ι → ℤ) (r : ℕ) (i : ι) : 0 ≤ weight u h r i := by
  cases r
  · exact le_rfl
  · exact zpow_nonneg (by norm_num : (0:ℝ) ≤ 100/59) _

theorem weight_unite (h : ι → ℤ) (r : ℕ) (i : ι) :
    weight u h (r+2) i = max (weight u h (r+1) i) (weight u h (r+1) (i+u)) := by
  simp only [weight,peak_unite]
  rcases le_total (peak u h i r) (peak u h (i+u) r) with hle|hle
  · rw [max_eq_right hle,max_eq_right (zpow_le_zpow_right₀ (by norm_num : (1:ℝ) ≤ 100/59) hle)]
  · rw [max_eq_left hle,max_eq_left (zpow_le_zpow_right₀ (by norm_num : (1:ℝ) ≤ 100/59) hle)]

theorem weight_inside (h : ι → ℤ) (r : ℕ) (i : ι) :
    weight u h r (i+u) ≤ min (weight u h (r+1) i) (weight u h (r+1) (i+u)) := by
  cases r with
  | zero => exact le_min (weight_nonneg ..) (weight_nonneg ..)
  | succ r =>
    rw [weight_unite,weight_unite]
    exact le_min (le_max_right ..) (le_max_left ..)

def code (h : ι → ℤ) (k : ℕ) (i : ι) : Fin (6+k) → ℕ :=
  fun j => min (cut k) (peak u h i (5+k) - h (i+j.val • u)).toNat

theorem code_zero (h : ι → ℤ) (k : ℕ) (i : ι) : ∃ j, code u h k i j = 0 := by
  obtain ⟨j,hj,he⟩ := attained u h i (5+k)
  exact ⟨⟨j,by omega⟩,by simp [code,he]⟩

def contribution (g : Tables) (h : ι → ℤ) (k : ℕ) (i : ι) : ℝ :=
  g k (code u h k i) * weight u h (6+k) i

def translate (h : ι → ℤ) (z : ι) (n : ℕ) : ι → ℤ := fun i => h (i+z) - n

theorem peak_translate (h : ι → ℤ) (z i : ι) (n r : ℕ) :
    peak u (translate h z n) i r = peak u h (i+z) r - n := by
  induction r generalizing i with
  | zero => rfl
  | succ r ih =>
    rw [peak,peak,ih,translate,add_right_comm i u z,max_sub_sub_right]

theorem contribution_translate (g : Tables) (h : ι → ℤ) (z i : ι) (n k : ℕ) :
    contribution u g (translate h z n) k i = q^n * contribution u g h k (i+z) := by
  have hc : code u (translate h z n) k i = code u h k (i+z) := by
    funext j
    simp only [code,peak_translate,translate,add_right_comm i (j.val • u) z,sub_sub_sub_cancel_right]
  unfold contribution
  rw [hc,show 6+k=5+k+1 by omega,weight,weight,peak_translate,zpow_sub₀ (by norm_num),zpow_natCast]
  rw [div_eq_mul_inv,← inv_pow,show ((100/59:ℝ)⁻¹)=q by norm_num [q]]
  ring

variable [Fintype ι]

def potential (g : Tables) (h : ι → ℤ) : ℝ :=
  ∑ k ∈ Finset.range 5, ∑ i, contribution u g h k i

theorem scaled (g : Tables) (h : ι → ℤ) (z : ι) (n : ℕ) :
    potential u g (translate h z n) = q^n * potential u g h := by
  unfold potential
  simp_rw [contribution_translate,← Finset.mul_sum]
  apply congrArg (fun x : ℝ => q^n*x)
  apply Finset.sum_congr rfl
  intro k _
  exact Equiv.sum_comp (Equiv.addRight z) (contribution u g h k)

theorem start_positive (g : Tables) (hg : Floors g) (h : ι → ℤ) (h0 : 0 ≤ h 0) :
    (10813541997:ℝ)/6 ≤ potential u g h := by
  have hc := EdenLong.concave (Equiv.addRight u) (weight u h) (weight_unite u h)
    (weight_inside u h)
  have bound : ∀ k < 5, ∀ i, minimum k * weight u h (6+k) i ≤ contribution u g h k i := by
    intro k hk i
    exact mul_le_mul_of_nonneg_right
      (hg k hk _ (fun j => min_le_left ..) (code_zero ..)) (weight_nonneg ..)
  have H := EdenLong.weighted (contribution u g h) (weight u h) minimum 6 5
    (by simp [EdenLong.mass,weight]) hc bound signed_minima
  norm_num at H
  rw [linear_margin] at H
  have mass : 1 ≤ EdenLong.mass (weight u h) 6 := by
    have hh : 0 ≤ peak u h 0 5 := h0.trans (by rw [peak]; exact le_max_left ..)
    exact (one_le_zpow₀ (by norm_num : (1:ℝ) ≤ 100/59) hh).trans
      (Finset.single_le_sum (f:=weight u h 6) (fun i _ => weight_nonneg ..)
        (Finset.mem_univ (0 : ι)))
  unfold potential
  linarith only [H,mass]

end EdenLower
end
