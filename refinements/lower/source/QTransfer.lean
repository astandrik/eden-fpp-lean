import QTail
import QFaces
import QStopping

/-! The terminal envelope is negative on every twelve-row window. Summing
the six verified inequalities gives the corrected rate in the comparison. -/
noncomputable section
namespace Quinn
open EdenLower OAI.PlanarFPP
set_option maxHeartbeats 1500000

variable {ι : Type} [Fintype ι] [AddCommGroup ι] (u : ι)

/-- Intermediate residuals use the current 6–11-row table. At k=6 the
width-12 extension carries the strict margin, in physical units. -/
def outgoing (R : Tables) (h : Profile ι) (k : ℕ) (a : ι) : ℝ :=
  if k < 6 then residual6 u R h k a else -28 * weight u h 12 a

omit [Fintype ι] in
theorem next6 (R : Tables) (h : Profile ι) (k : ℕ) (hk : k < 6) (a : ι) :
    cap6 (evenTable R) (forward u h k a) (gap u h k a) (lag u h k a) *
      weight u h (6+(k+1)) a = outgoing u (evenTable R) h (k+1) a := by
  unfold cap6 outgoing residual6 contribution
  by_cases earlier : k < 5
  · rw [if_pos earlier, if_pos (by omega : k+1<6), if_pos (by omega : 0<k+1 ∧ k+1<6)]
    apply congrArg (fun z : ℝ ↦ z * weight u h (6+(k+1)) a)
    rcases lt_trichotomy (top u h k a) (top u h k (a+u)) with hl|tie|hr
    · have join : top u h (k+1) a = top u h k (a+u) := by
        rw [top_join,max_eq_right hl.le]
      have endh := top_last u h k a
      unfold forward
      rw [if_pos hl.le,group_forward u h k earlier a]
      · unfold gap
        omega
      · unfold lag gap
        split <;> omega
    · have hz : gap u h k a = 0 := by simp [gap,tie]
      unfold forward lag
      rw [hz,if_pos rfl,if_pos tie.le,group_forward u h k earlier a]
      · rw [top_join,max_eq_left tie.ge]
        simp
      · rw [top_join,max_eq_left tie.ge]
        rfl
    · have join : top u h (k+1) a = top u h k a := by rw [top_join,max_eq_left hr.le]
      have start := top_first u h k a
      have nz : gap u h k a ≠ 0 := by unfold gap; omega
      unfold forward lag
      rw [if_neg nz,if_neg hr.not_ge,group_reverse u h k earlier a,
        even_flip R _ _]
      · unfold gap
        omega
      · omega
  · have e : k = 5 := by omega
    subst k
    rfl

omit [Fintype ι] in
theorem scanned6 (g R : Tables) (W : Costs) (scan : Scan6 g R W)
    (h : Profile ι) (k : ℕ) (hk : k < 6) (a : ι) :
    scanValue u g W h k a ≤ cap6 R (forward u h k a) (gap u h k a) (lag u h k a) := by
  unfold scanValue
  split
  next hz =>
    rw [hz]
    apply scan.same k hk _ (forward_good ..)
    · simp [lag,hz,outside]
    · have tie : top u h k a = top u h k (a+u) := by unfold gap at hz; omega
      unfold forward lag
      rw [hz,if_pos rfl,if_pos tie.le,back_ok u h k a tie]
      exact good_rev _ (good_code ..)
  next nz =>
    unfold lag
    rw [if_neg nz]
    exact scan_unbounded6 g R W scan k hk _ (forward_good ..) _ (Nat.pos_of_ne_zero nz)

theorem profiles (g f R : Tables)
    (scan : Scan6 (evenTable g) (evenTable R)
      (costOf6 (evenTable g) (oddTable f) (evenTable R))) :
    AllProfiles (evenTable g) := by
  intro d h
  let v : ZMod (d+13) := 1
  refine ⟨flux v (evenTable g) (oddTable f) h,outgoing v (evenTable R) h,
    fun _ ↦ by simp [outgoing,residual6],?_,fun _ ↦ by simp [outgoing,v]⟩
  intro k hk a
  rw [outgoing,if_pos hk,outgoing,if_pos hk]
  change pair6 v (evenTable g) (oddTable f) (evenTable R) h k a ≤ outgoing v (evenTable R) h (k+1) a
  rw [← next6 v R h k hk a]
  exact (geometry d g f R h k hk a).trans
    (mul_le_mul_of_nonneg_right (scanned6 v _ _ _ scan h k hk a) (weight_nonneg ..))

theorem cutoff_of_scan (g f R : Tables)
    (scan : Scan6 (evenTable g) (evenTable R)
      (costOf6 (evenTable g) (oddTable f) (evenTable R))) :
    Real.log (100/59) / effective ≤ actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) :=
  cutoff _ scan.range (profiles g f R scan)

end Quinn
end
#print axioms Quinn.next6
#print axioms Quinn.profiles
#print axioms Quinn.cutoff_of_scan
