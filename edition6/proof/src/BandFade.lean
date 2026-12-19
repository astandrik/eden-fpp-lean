import BandRoute

/-! On all schedules the integer increments are unbounded. A uniform estimate on finite subsums pays for both geometric tails. -/
open OAI.PlanarFPP MeasureTheory ProbabilityTheory Filter EdenAxis EdenGammaPaths
open scoped Topology
noncomputable section
namespace EdenBands
open Real EdenRect EdenMirror Finset
set_option autoImplicit false
set_option maxHeartbeats 4200000
set_option maxRecDepth 16000
local instance : IsProbabilityMeasure law := exponentialProductLaw_environment.probability

def fade (J : ℕ) (j : ℤ) := (3/4:ℝ)^extra J j
theorem positive (J : ℕ) (j : ℤ) : 0 ≤ fade J j := by unfold fade;positivity

theorem outside (J : ℕ) (s : Finset ℤ)
    (h : (∀ j ∈ s, (J:ℤ)<j) ∨ (∀ j ∈ s, j < -(J:ℤ))) :
    (∑ j ∈ s, fade J j) ≤ 3 := by
  let pos := fun j : ℤ ↦ j.natAbs-J-1
  have e : Set.InjOn pos s := by
    intro j hj k hk v
    dsimp [pos] at v
    rcases h with h|h <;> have a := h j hj <;> have b := h k hk <;> omega
  have eq : (∑ j ∈ s, fade J j) = (3/4:ℝ)* ∑ n ∈ s.image pos, (3/4:ℝ)^n := by
    rw [sum_image e,mul_sum]
    apply sum_congr rfl
    intro j hj
    rw [fade,← pow_succ']
    congr 1
    unfold extra
    dsimp only [pos]
    rcases h with h|h <;> have := h j hj <;> omega
  rw [eq]
  have a := summable_geometric_of_lt_one (by norm_num : (0:ℝ)≤3/4) (by norm_num)
  have b := a.sum_le_tsum (s.image pos) (fun _ _ ↦ by positivity)
  rw [tsum_geometric_of_lt_one (by norm_num) (by norm_num)] at b
  linarith only [b]

theorem fade_bound (J : ℕ) (s : Finset ℤ) :
    (∑ j ∈ s, fade J j) ≤ 2*(J:ℝ)+7 := by
  classical
  let a := s.filter (fun j ↦ (J:ℤ)<j)
  let b := s.filter (fun j ↦ ¬ (J:ℤ)<j)
  let c := b.filter (fun j ↦ j < -(J:ℤ))
  let d := b.filter (fun j ↦ ¬ j < -(J:ℤ))
  have hi := outside J a (Or.inl fun _ h ↦ (mem_filter.mp h).2)
  have lo := outside J c (Or.inr fun _ h ↦ (mem_filter.mp h).2)
  have incl : d ⊆ Icc (-(J:ℤ)) J := by
    intro j hj
    obtain ⟨h1,h2⟩ := mem_filter.mp hj
    exact mem_Icc.mpr ⟨le_of_not_gt h2, le_of_not_gt (mem_filter.mp h1).2⟩
  have mid : (∑ j ∈ d, fade J j) ≤ 2*(J:ℝ)+1 := by
    have c1 : d.card ≤ 2*J+1 := by
      apply (card_le_card incl).trans
      rw [Int.card_Icc]
      omega
    have g := sum_le_card_nsmul d (fade J) (1:ℝ)
      (fun _ _ ↦ pow_le_one₀ (by norm_num) (by norm_num))
    rw [nsmul_eq_mul,mul_one] at g
    exact g.trans (by exact_mod_cast c1)
  have x : (∑ j ∈ a, fade J j) + (∑ j ∈ b, fade J j) =
      ∑ j ∈ s, fade J j := sum_filter_add_sum_filter_not _ _ _
  have y : (∑ j ∈ c, fade J j) + (∑ j ∈ d, fade J j) =
      ∑ j ∈ b, fade J j := sum_filter_add_sum_filter_not _ _ _
  linarith only [hi,lo,mid,x,y]

theorem all_bound (J k : ℕ) (S : Finset (Moves k)) :
    (∑ f ∈ S, ∏ i, fade J (f i)) ≤ (2*(J:ℝ)+7)^k := by
  classical
  let t := S.biUnion (fun f ↦ univ.image f)
  have incl : S ⊆ Fintype.piFinset (fun _ : Fin k ↦ t) := by
    intro f hf
    apply Fintype.mem_piFinset.mpr
    intro i
    exact mem_biUnion.mpr ⟨f,hf,mem_image_of_mem _ (mem_univ i)⟩
  refine (sum_le_sum_of_subset_of_nonneg incl (fun _ _ _ ↦ prod_nonneg fun _ _ ↦ positive _ _)).trans ?_
  rw [sum_prod_piFinset t (fun _ : Fin k ↦ fade J),prod_const,card_univ,Fintype.card_fin]
  exact pow_le_pow_left₀ (sum_nonneg fun _ _ ↦ positive _ _) (fade_bound J t) _

end EdenBands
#print axioms EdenBands.outside
#print axioms EdenBands.fade_bound
#print axioms EdenBands.all_bound
