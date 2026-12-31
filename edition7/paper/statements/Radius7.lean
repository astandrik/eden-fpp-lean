import Partition7

/-! Exact radius and exact bounded gain for the seven indicated linear
contact inequalities. No sufficiency for the full sign system is asserted. -/
namespace Box7
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 16000

theorem valid_outer {x : Change} {R : Int} (h : Valid seven x) (b : within R x) :
    Valid (outer R) x := by
  intro r hr
  rcases List.mem_append.mp hr with c|d
  · exact h r c
  simp only [List.mem_cons,List.not_mem_nil,or_false] at d
  unfold within at b
  rcases d with rfl|rfl|rfl|rfl|rfl
  · apply (geRow_ok _ _ _).2
    simp [evaluate,direction3]
    omega
  · apply (leRow_ok _ _ _).2
    simp [evaluate,direction9]
    omega
  · apply (leRow_ok _ _ _).2
    simp [evaluate,direction10]
    omega
  · apply (leRow_ok _ _ _).2
    simp [evaluate,direction11]
    omega
  · apply (leRow_ok _ _ _).2
    simp [evaluate,direction12]
    omega

theorem bounded_gain (x : Change) (h : Valid seven x) (b : within 1000000000000 x) :
    gain x ≤ 53359999572 :=
  (leRow_ok _ _ _).1 (verified b (valid_outer h b) dual_receipt)

def admitted (x : Change) := seven.all (fun r => decide (0 ≤ evaluate r x))
theorem admit_ok (x : Change) (c : admitted x = true) : Valid seven x := by
  intro r hr
  exact of_decide_eq_true (List.all_eq_true.mp c r hr)

theorem attainable :
    ∃ x : Change, Valid seven x ∧ within 1000000000000 x ∧ gain x = 53359999572 :=
  ⟨common,admit_ok _ (by decide +kernel),by unfold within; decide +kernel,by decide +kernel⟩

theorem impossible (x : Change) (h : Valid seven x) (b : within 1008067821832 x)
    (hg : 53384759182 ≤ gain x) : False := by
  have he : Valid large x := by
    intro r hr
    rcases List.mem_append.mp hr with hx|m
    · exact valid_outer h b r hx
    have e := List.mem_singleton.mp m
    subst r
    exact (geRow_ok _ _ _).2 hg
  have c : within 1008067821832 center := by unfold within; decide +kernel
  have initial := translate_ok he center
  have small : within 96 (sub x center) :=
    (valid_box _ _).1 (layer_ok (within.sub b c) initial _ _ center_receipt)
  have trimmed := layer_ok small initial _ _ simplify_receipt
  exact excluded small _ _ _ branch_receipt trimmed

theorem speed_test (x : Change) :
    (10 : Int)^24 < 4086485 * (244709030338783178 + gain x) ↔ 53384759182 ≤ gain x := by
  change (1000000000000000000000000 : Int) < _ ↔ _
  omega

theorem radius (R : Int) :
    (∃ x : Change, Valid seven x ∧ within R x ∧
      (10 : Int)^24 < 4086485 * (244709030338783178 + gain x)) ↔
    1008067821833 ≤ R := by
  constructor
  · rintro ⟨x,h,b,s⟩
    by_cases e : 1008067821833 ≤ R
    · exact e
    exact False.elim (impossible x h (b.mono (by omega)) ((speed_test x).mp s))
  · intro r
    have bw : within 1008067821833 hit := by unfold within; decide +kernel
    exact ⟨hit,admit_ok _ (by decide +kernel),bw.mono r,by decide +kernel⟩

#check bounded_gain
#check attainable
#check radius
#print axioms bounded_gain
#print axioms attainable
#print axioms impossible
#print axioms radius
end Box7
