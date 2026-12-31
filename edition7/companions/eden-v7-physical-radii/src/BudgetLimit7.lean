import PhysicalRadii7

/-! Limits on improvement in this fixed comparison. The actual time constant
does not occur in the hypothesis or conclusion of the obstruction. -/
namespace Port7.Budget
open Box7
set_option autoImplicit false
set_option maxRecDepth 10000
set_option maxHeartbeats 3600000

theorem dual_actual :
    verifies 1033631834952 (outer 1033631834952) (leRow price 53463213439) dividing = true :=
  by decide +kernel
theorem dual_search :
    verifies 1035000000000 (outer 1035000000000) (leRow price 53467412247) dividing = true :=
  by decide +kernel

theorem at_trillion (x : Change) (h : Tests x) (b : within 1000000000000 x) :
    speedNumber x ≤ 244709083698782750 := by
  have k := bounded_gain x (extract x h) b
  rw [speed_value]
  omega

theorem at_actual (x : Change) (h : Tests x) (b : within 1033631834952 x) :
    speedNumber x ≤ 244709083801996617 := by
  have k : gain x ≤ 53463213439 :=
    (leRow_ok _ _ _).1 (verified b (valid_outer (extract x h) b) dual_actual)
  rw [speed_value]
  omega

theorem at_search (x : Change) (h : Tests x) (b : within 1035000000000 x) :
    speedNumber x ≤ 244709083806195425 := by
  have k : gain x ≤ 53467412247 :=
    (leRow_ok _ _ _).1 (verified b (valid_outer (extract x h) b) dual_search)
  rw [speed_value]
  omega

theorem price_limit (x : Change) (h : Tests x) (b : within 1035000000000 x)
    (better : speedNumber revised ≤ speedNumber x) :
    let best := (10:ℝ)^17 / 244709083731903178
    let p := (10:ℝ)^17 / (speedNumber x : ℝ)
    0 ≤ best - p ∧ best - p < 125 / 10^12 := by
  rw [speed_revised] at better
  have upper := at_search x h b
  have hi : (speedNumber x : ℝ) ≤ 244709083806195425 := by exact_mod_cast upper
  have lo : (244709083731903178:ℝ) ≤ (speedNumber x : ℝ) := by exact_mod_cast better
  have hp : (0:ℝ) < (speedNumber x : ℝ) := lt_of_lt_of_le (by norm_num) lo
  have a := div_le_div_of_nonneg_left (show (0:ℝ) ≤ 10^17 by norm_num)
    (show (0:ℝ) < 244709083731903178 by norm_num) lo
  have c := div_le_div_of_nonneg_left (show (0:ℝ) ≤ 10^17 by norm_num) hp hi
  dsimp only
  refine ⟨sub_nonneg.mpr a, ?_⟩
  exact lt_of_le_of_lt (sub_le_sub_left c _) (by norm_num)

def feasible (r : ℕ) : Prop :=
  ∃ x : Change, Tests x ∧ within r x ∧ 244709083731903178 ≤ speedNumber x

theorem least (ok : Tests revised) :
    ∃! m : ℕ, (∀ r : ℕ, feasible r ↔ m ≤ r) ∧
      1010792161688 ≤ m ∧ m ≤ 1033631834952 ∧
      100000 * 1033631834952 < 102260 * m := by
  classical
  have e : feasible 1033631834952 :=
    ⟨revised, ok, (size _).mpr (by decide), speed_revised.ge⟩
  have some : ∃ m, feasible m := ⟨_,e⟩
  let m := Nat.find some
  have attained : feasible m := Nat.find_spec some
  have iff0 (r : ℕ) : feasible r ↔ m ≤ r := by
    constructor
    · exact fun h => Nat.find_min' some h
    intro hab
    obtain ⟨x,h,b,s⟩ := attained
    exact ⟨x,h,b.mono (by exact_mod_cast hab),s⟩
  obtain ⟨x,h,b,s⟩ := attained
  have p := (necessary_radii _ _ h b).2 s
  refine ⟨m,⟨iff0,?_,(iff0 _).mp e,?_⟩,?_⟩
  · exact_mod_cast p.1
  · exact_mod_cast p.2
  · intro n hn
    exact le_antisymm ((hn.1 m).mp ((iff0 _).mpr le_rfl)) ((iff0 n).mp ((hn.1 n).mpr le_rfl))

#check at_search
#check price_limit
#check least
#print axioms at_trillion
#print axioms at_actual
#print axioms at_search
#print axioms price_limit
#print axioms least
end Port7.Budget
