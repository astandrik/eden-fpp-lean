import ScanCheck

/-! Address closure on the normalized, supported words. Each actual read
of a shifted window in the integer scan still has a leading row, even
when a digit equal to the cutoff moves inward. -/

namespace EdenLower.IntScan
variable {k : ℕ}

theorem good_rise (x : Word k) (j : Fin (6+k)) (m : ℕ) : Good (riseAt k x j m) := by
  refine ⟨?_, j, by simp [riseAt]⟩
  intro i
  by_cases e : i = j
  · subst i; simp [riseAt]
  · unfold riseAt; rw [Function.update_of_ne e]; exact min_le_left ..

/-- A strictly decreased digit cannot remove the preexisting zero. -/
theorem good_decrease (x : Word k) (hx : Good x) (j : Fin (6+k))
    (b : ℕ) (hb : b < x j) : Good (Function.update x j b) := by
  constructor
  · intro i
    by_cases e : i = j
    · subst i
      rw [Function.update_self]
      exact hb.le.trans (hx.1 j)
    · rw [Function.update_of_ne e]
      exact hx.1 i
  · obtain ⟨i, hi⟩ := hx.2
    have ne : i ≠ j := by rintro rfl; omega
    exact ⟨i, (Function.update_of_ne ne _ _).trans hi⟩

theorem good_east_step (x : Word k) (hx : Good x) (j : Fin (6+k)) (hj : x j ≠ 0) :
    Good (Function.update x j (x j - 1)) :=
  good_decrease x hx j _ (by omega)

theorem good_saturated_step (x : Word k) (hx : Good x) (j : Fin (6+k)) (hj : x j = cut k) :
    Good (Function.update x j (x j - 1)) := by
  have pos : 0 < cut k := by unfold cut; split <;> decide
  exact good_east_step x hx j (by omega)

theorem good_vert_read (x : Word k) (hx : Good x) (j : Fin (6+k))
    (n : ℕ) (hn : n ≤ x j) (b : ℕ) (hb : b ∈ Finset.range n) :
    Good (Function.update x j b) :=
  good_decrease x hx j b ((Finset.mem_range.mp hb).trans_le hn)

theorem good_high (x : Word k) (m : ℕ) : Good (high x m) := by
  refine ⟨?_, ⟨0, by omega⟩, by simp [high]⟩
  intro i
  unfold high
  split
  · exact Nat.zero_le _
  · exact min_le_left ..

theorem good_raised (x : Word k) (m : ℕ) : Good (raised x m) := by
  rw [← riseAt_last k x (atRim k) rfl]
  exact good_rise ..

theorem good_group (x : Word k) (hx : Good x) (m t : ℕ) (ht : m = 0 ∨ t = 0) :
    Good (group x m t) := by
  refine ⟨fun _ ↦ min_le_left .., ?_⟩
  rcases ht with rfl | rfl
  · obtain ⟨j, hj⟩ := hx.2
    refine ⟨⟨j.val, by omega⟩, ?_⟩
    simp [group, digit, j.isLt.ne, j.isLt, hj]
  · exact ⟨⟨6+k, by omega⟩, by simp [group]⟩

theorem good_firstTip (k : ℕ) : Good (firstTip k) := by
  refine ⟨?_, ⟨0, by omega⟩, by simp [firstTip]⟩
  intro j
  unfold firstTip
  split <;> omega

theorem good_lastTip (k : ℕ) : Good (lastTip k) := by
  refine ⟨?_, atRim k, by simp [lastTip, atRim]⟩
  intro j
  unfold lastTip
  split <;> omega

end EdenLower.IntScan
