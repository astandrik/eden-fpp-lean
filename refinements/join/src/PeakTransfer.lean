import PeakStop
import PeakLog

/-! The sharper cost is used only when the two length-eleven peaks agree.
All unequal and infinite gaps are handled by the original six-level scan. -/
noncomputable section
namespace EdenPeak
open Quinn EdenLower EdenLower.IntScan OAI.PlanarFPP
set_option maxHeartbeats 1500000

def Tie (W : Costs) : Prop :=
  ∀ x : Word 5, Good x → ∀ t ≤ cut 5, Good (back x t) → equalCost W x t ≤ -42

def exit42 {ι : Type} [AddCommGroup ι] (u : ι) (R : Tables) (h : Profile ι)
    (k : ℕ) (a : ι) : ℝ :=
  if k < 6 then residual6 u R h k a else allowance u h a

theorem exit_estimate {ι : Type} [AddCommGroup ι] (u : ι)
    (g R : Tables) (W : Costs) (scan : Scan6 g (evenTable R) W) (strong : Tie W)
    (h : Profile ι) (k : ℕ) (hk : k < 6) (a : ι) :
    scanValue u g W h k a * weight u h (6+(k+1)) a ≤
      exit42 u (evenTable R) h (k+1) a := by
  have b := scanned6 u g (evenTable R) W scan h k hk a
  by_cases earlier : k < 5
  · have eq : exit42 u (evenTable R) h (k+1) a = outgoing u (evenTable R) h (k+1) a := by
      simp only [exit42, outgoing, if_pos (show k+1 < 6 by omega)]
    rw [eq,← next6 u R h k hk a]
    exact mul_le_mul_of_nonneg_right b (weight_nonneg ..)
  · have eq : k = 5 := by omega
    subst k
    change scanValue u g W h 5 a * weight u h 12 a ≤ allowance u h a
    refine local_allowance u h a _ (by simpa only [cap6,lt_irrefl,if_false] using b) ?_
    intro hz
    unfold scanValue
    rw [if_pos hz]
    apply strong _ (forward_good ..)
    · simp [lag,hz,outside]
    · have e : top u h 5 a = top u h 5 (a+u) := by unfold gap at hz; omega
      unfold forward lag
      rw [hz,if_pos rfl,if_pos e.le,back_ok u h 5 a e]
      exact good_rev _ (good_code ..)

theorem profiles42 (g f R : Tables)
    (scan : Scan6 (evenTable g) (evenTable R)
      (costOf6 (evenTable g) (oddTable f) (evenTable R)))
    (strong : Tie (costOf6 (evenTable g) (oddTable f) (evenTable R))) :
    AllProfiles42 (evenTable g) := by
  intro d h
  let v : ZMod (d+13) := 1
  refine ⟨flux v (evenTable g) (oddTable f) h,exit42 v (evenTable R) h,
    fun _ ↦ by simp [exit42,residual6],?_,fun _ ↦ by simp [exit42,v]⟩
  intro k hk a
  rw [exit42,if_pos hk,exit42,if_pos hk]
  change pair6 v (evenTable g) (oddTable f) (evenTable R) h k a ≤ exit42 v (evenTable R) h (k+1) a
  exact (geometry d g f R h k hk a).trans (exit_estimate v _ R _ scan strong h k hk a)

def EqualBound (g f R : ITables) : Prop :=
  ∀ x : Word 5, Good x → ∀ t ≤ cut 5, Good (back x t) →
    same6 (pad6 g) (pad6 f) (pad6 R) x t ≤ -42

theorem improved (g f R : ITables) (ok : checkAll6 g f R = true) (strong : EqualBound g f R) :
    Real.log (100/59) / (4321247915177881/3147649367500000) ≤
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) := by
  have s := (checkAll_iff6 g f R).mp ok
  have scan := s.scan
  rw [← newRate_eq]
  refine cutoff42 _ scan.range (profiles42 _ _ _ scan ?_)
  rw [s.even_g, s.odd_f, s.even_R]
  change Tie (realCost6 (pad6 g) (pad6 f) (pad6 R))
  intro x hx t ht hb
  rw [same_eq6]
  exact_mod_cast strong x hx t ht hb

theorem lower (g f R : ITables) (ok : checkAll6 g f R = true) (strong : EqualBound g f R) :
    (384334085775197:ℝ)/1000000000000000 <
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) := by
  have h := improved g f R ok strong
  rw [← newRate_eq] at h
  exact logarithm42.1.trans_le h

end EdenPeak
end
#check EdenPeak.lower
#print axioms EdenPeak.profiles42
#print axioms EdenPeak.improved
#print axioms EdenPeak.lower
