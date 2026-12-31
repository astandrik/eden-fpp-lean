import GainCuts7

/-! Minimum integer size at the full achieved gain, restricted to the same
seven rows as the earlier decimal target. This is a necessary condition on
certificates that check those rows. The minimizer is only a seven-row witness. -/
namespace Box7.Full
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 20000

theorem impossible (x : Change) (h : Valid seven x) (b : within 1010792161687 x)
    (hg : 53393120000 ≤ gain x) : False := by
  have he : Valid large x := by
    intro r hr
    rcases List.mem_append.mp hr with hx|m
    · exact valid_outer h b r hx
    have e := List.mem_singleton.mp m
    subst r
    exact (geRow_ok _ _ _).2 hg
  have c : within 1010792161687 center := by unfold within; decide +kernel
  have initial := translate_ok he center
  have small : within 96 (sub x center) :=
    (valid_box _ _).1 (layer_ok (within.sub b c) initial _ _ center_receipt)
  have trimmed := layer_ok small initial _ _ simplify_receipt
  exact excluded small _ _ _ branch_receipt trimmed

theorem witness : Valid seven hit ∧ within 1010792161688 hit ∧ gain hit = 53393120000 :=
  ⟨admit_ok _ (by decide +kernel), by unfold within; decide +kernel, by decide +kernel⟩

theorem minimum (R : Int) :
    (∃ x : Change, Valid seven x ∧ within R x ∧
      244709083731903178 ≤ 244709030338783178 + gain x) ↔
    1010792161688 ≤ R := by
  constructor
  · rintro ⟨x,h,b,s⟩
    by_cases e : 1010792161688 ≤ R
    · exact e
    exact False.elim (impossible x h (b.mono (by omega)) (by omega))
  · intro r
    exact ⟨hit, witness.1, witness.2.1.mono r, by rw [witness.2.2]; decide +kernel⟩

theorem cost_ratio (R : Int) (x : Change)
    (v : Valid seven x) (b : within R x) (g : gain revised ≤ gain x) :
    within 1033631834952 revised ∧
    100000 * 1033631834952 < 102260 * R := by
  have eq := actual.2.1
  have e := (minimum R).mp ⟨x,v,b,by omega⟩
  exact ⟨(size _).mpr (by omega), by omega⟩

theorem decimal_after_rounding :
    (102259 : Int) * 1010792161688 < 100000 * 1033631834952 ∧
    (100000 : Int) * 1033631834952 < 102260 * 1010792161688 := by
  decide +kernel

theorem both (R : Int) :
    ((∃ x : Change, Valid seven x ∧ within R x ∧
        (10 : Int)^24 < 4086485 * (244709030338783178 + gain x)) ↔ 1008067821833 ≤ R) ∧
    ((∃ x : Change, Valid seven x ∧ within R x ∧
        244709083731903178 ≤ 244709030338783178 + gain x) ↔ 1010792161688 ≤ R) :=
  ⟨Box7.radius R, minimum R⟩

#check witness
#check minimum
#check both
#check cost_ratio
#print axioms impossible
#print axioms witness
#print axioms minimum
#print axioms both
#print axioms cost_ratio
#print axioms decimal_after_rounding
end Box7.Full
