import MarkOrigin7

/-! The first distance pays for the extra windows. The original thresholds
at all other distances and the common error probability do not change. -/
noncomputable section
namespace Scheduled7
open EdenDistance Real IndependentAxis MeasureTheory V7Front
open scoped Topology
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 20000
local instance : IsProbabilityMeasure law := IndependentAxis.probability

def marks (m u : ℝ) (s : Finset ℕ) : Set IndependentAxis.Field :=
  {w | ∀ n ∈ s, w ∈ one m u n}

theorem joined {E F : Set IndependentAxis.Field} (me : MeasurableSet E)
    {a b : ℝ} (he : 1-a ≤ law.real E) (hf : 1-b ≤ law.real F) :
    1-(a+b) ≤ law.real (E ∩ F) := by
  have sub : F ⊆ Eᶜ ∪ (E ∩ F) := by
    intro w h
    by_cases e : w ∈ E
    · exact Or.inr ⟨e,h⟩
    · exact Or.inl e
  have test := (measureReal_mono (μ:=law) sub).trans (measureReal_union_le Eᶜ (E ∩ F))
  rw [probReal_compl_eq_one_sub me] at test
  linarith only [test,he,hf]

theorem finite_charge {m u : ℝ} (hp : 0 < m) (lo : m ≤ EdenAxis.mu) (hi : EdenAxis.mu ≤ u)
    (s : Finset ℕ) (hs : ∀ n ∈ s, 0<n) :
    MeasurableSet (marks m u s) ∧ 1-s.card*(fee+fee) ≤ law.real (marks m u s) := by
  induction s using Finset.induction_on with
  | empty =>
    have e : marks m u ∅ = Set.univ := by ext w; simp [marks]
    simp [e]
  | @insert a s ha ih =>
    obtain ⟨me,b⟩ := ih (fun n hn => hs n (Finset.mem_insert_of_mem hn))
    have pos := hs a (Finset.mem_insert_self _ _)
    have ma : MeasurableSet (one m u a) := measurable_window a _ _
    have eq : marks m u (insert a s) = one m u a ∩ marks m u s := by
      ext w
      simp [marks]
    rw [eq,Finset.card_insert_of_notMem ha,Nat.cast_add,Nat.cast_one]
    refine ⟨ma.inter me,?_⟩
    convert joined ma (one_probability hp lo hi pos) b using 1
    ring

/-- A version of the telescoping argument for arbitrary measurable events. -/
theorem scheduled (G : ℕ → Set IndependentAxis.Field)
    (me : ∀ n, MeasurableSet (G n))
    (per : ∀ n : ℕ, 0<n → 1-allowance budget n ≤ law.real (G n)) :
    1-budget ≤ law.real {w | ∀ n : ℕ, 0<n → w ∈ G n} := by
  let bad (i : ℕ) := (G (i+1))ᶜ
  have bound (i : ℕ) : law (bad i) ≤ ENNReal.ofReal (allowance budget (i+1)) := by
    have v : law.real (bad i) ≤ allowance budget (i+1) := by
      rw [show bad i = (G (i+1))ᶜ from rfl, probReal_compl_eq_one_sub (me _)]
      linarith only [per _ (Nat.succ_pos i)]
    have w := ENNReal.ofReal_le_ofReal v
    rwa [Measure.real, ENNReal.ofReal_toReal (measure_ne_top _ _)] at w
  have total : law (⋃ i, bad i) ≤ ENNReal.ofReal budget := by
    refine (measure_iUnion_le bad).trans ((ENNReal.tsum_le_tsum bound).trans_eq ?_)
    rw [← ENNReal.ofReal_tsum_of_nonneg (fun i ↦ allowance_nonneg budget_pos (Nat.succ_pos i))
      (allowance_sum budget_pos).summable, (allowance_sum budget_pos).tsum_eq]
  have h := ENNReal.toReal_mono ENNReal.ofReal_ne_top total
  rw [ENNReal.toReal_ofReal budget_pos.le] at h
  have failure : law.real (⋃ i, bad i) ≤ budget := h
  refine le_trans ?_ (measureReal_mono (s₁ := (⋃ i, bad i)ᶜ) ?_)
  · rw [probReal_compl_eq_one_sub (MeasurableSet.iUnion (fun i ↦ (me (i+1)).compl))]
    exact sub_le_sub_left failure _
  · intro w hw n hn
    obtain ⟨i,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
    by_contra out
    exact hw (Set.mem_iUnion.mpr ⟨i,out⟩)

theorem all_and_marked {m u : ℝ} (hp : 0<m) (lo : m ≤ EdenAxis.mu)
    (hi : EdenAxis.mu ≤ u) (s : Finset ℕ) (hs : ∀ n ∈ s, 0<n) (lim : s.card ≤ 41) :
    1-budget ≤ law.real {w |
      band (V7Formula.A m budget) (V7Formula.B u budget) w ∧ w ∈ marks m u s} := by
  let U (n : ℕ) := {w | V7Formula.A m budget n ≤ line n w ∧ line n w ≤ passage n w ∧
                    passage n w ≤ V7Formula.B u budget n}
  have um (n : ℕ) : MeasurableSet (U n) := measurable_window _ _ _
  obtain ⟨em,pr⟩ := finite_charge hp lo hi s hs
  let G (n : ℕ) := if n=1 then U n ∩ marks m u s else U n
  have gm (n : ℕ) : MeasurableSet (G n) := by
    unfold G
    split
    · exact (um _).inter em
    · exact um _
  have per (n : ℕ) (hn : 0<n) : 1-allowance budget n ≤ law.real (G n) := by
    have rates := rectRates hp lo hi n hn
    obtain ⟨a,b⟩ := V7Formula.as_printed hp lo hi budget_pos hn
    by_cases e : n=1
    · subst n
      have firstU : 1-(fee/2+fee) ≤ law.real (U 1) := by
        unfold U
        rw [← a,← b,rectA,rectB,min_eq_left budget_le]
        exact first_both rates.1 rates.2.1 rates.2.2
      rw [show G 1=U 1 ∩ marks m u s by simp [G]]
      refine le_trans ?_ (joined (um 1) firstU pr)
      have c : (s.card:ℝ) ≤ 41 := by exact_mod_cast lim
      norm_num [allowance,budget,fee]
      linarith only [c]
    · rw [show G n = U n by simp [G,e]]
      unfold U
      rw [← a,← b,rectA,rectB,min_eq_left budget_le,← exact_payment hn budget_pos]
      exact one_window rates.1 rates.2.1 rates.2.2 (lineLog_pos hn budget_pos budget_le)
        (pointLog_pos hn budget_pos budget_le) hn
  refine (scheduled G gm per).trans (measureReal_mono ?_)
  intro w hw
  have f : ∀ n : ℕ, 0<n → w ∈ G n := hw
  have extra := f 1 (by decide)
  rw [show G 1=U 1 ∩ marks m u s by simp [G]] at extra
  refine ⟨?_,extra.2⟩
  intro n hn
  by_cases h : n=1
  · subst n; exact extra.1
  · have j := f n hn
    rw [show G n=U n by simp [G,h]] at j
    exact j

#check all_and_marked
#print axioms finite_charge
#print axioms scheduled
#print axioms all_and_marked
end Scheduled7
