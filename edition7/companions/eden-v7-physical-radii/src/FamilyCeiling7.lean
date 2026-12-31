import DualFree7
import PortCell7
import PortCell8
import PortCell9
import PortCell10
import PortCell11
import PortCell12
import PortCell13
import PortCell14

/-! Necessary conditions for the same fixed sign system with arbitrary
integer currents. The inequalities bound the reciprocal speed produced by
this test. They put no lower bound on the unknown time constant. -/
namespace Port7.Cap
open Signed1329 Box7 Finset
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 50000

theorem window7 : windowTest 0 38828 = true ∧ windowTest 0 36287 = true := by
  decide +kernel

theorem measured7 (x : Change) :
    bill x 0 0 0 38828 36287 = 36000000000000000000000000000000000000000000000000 * evaluate contact7 x := by
  rw [compression _ _ _ _ _ _ (support window7.1) (support window7.2),value7,← mul_assoc]
  rfl

theorem use7 (x : Change) (h : Tests x) : 0 ≤ evaluate contact7 x := by
  have test := h 0 0 0 (by decide) (by decide) (by decide) (by decide)
      38828 36287 (by decide) (by decide) (by decide +kernel) (by decide +kernel) MoreProof7.pass7
  rw [measured7] at test
  exact nonneg_of_mul_nonneg_right test (by decide +kernel)

theorem window8 : windowTest 0 38086 = true ∧ windowTest 0 38086 = true := by
  decide +kernel

theorem measured8 (x : Change) :
    bill x 0 4 4 38086 38086 = 72000000000000000000000000000000000000000000000000 * evaluate contact8 x := by
  rw [compression _ _ _ _ _ _ (support window8.1) (support window8.2),value8,← mul_assoc]
  rfl

theorem use8 (x : Change) (h : Tests x) : 0 ≤ evaluate contact8 x := by
  have test := h 0 4 4 (by decide) (by decide) (by decide) (by decide)
      38086 38086 (by decide) (by decide) (by decide +kernel) (by decide +kernel) MoreProof7.pass8
  rw [measured8] at test
  exact nonneg_of_mul_nonneg_right test (by decide +kernel)

theorem window9 : windowTest 0 36335 = true ∧ windowTest 0 37162 = true := by
  decide +kernel

theorem measured9 (x : Change) :
    bill x 0 8 8 36335 37162 = 36000000000000000000000000000000000000000000000000 * evaluate contact9 x := by
  rw [compression _ _ _ _ _ _ (support window9.1) (support window9.2),value9,← mul_assoc]
  rfl

theorem use9 (x : Change) (h : Tests x) : 0 ≤ evaluate contact9 x := by
  have test := h 0 8 8 (by decide) (by decide) (by decide) (by decide)
      36335 37162 (by decide) (by decide) (by decide +kernel) (by decide +kernel) MoreProof7.pass9
  rw [measured9] at test
  exact nonneg_of_mul_nonneg_right test (by decide +kernel)

theorem window10 : windowTest 0 38059 = true ∧ windowTest 0 38173 = true := by
  decide +kernel

theorem measured10 (x : Change) :
    bill x 0 8 8 38059 38173 = 36000000000000000000000000000000000000000000000000 * evaluate contact10 x := by
  rw [compression _ _ _ _ _ _ (support window10.1) (support window10.2),value10,← mul_assoc]
  rfl

theorem use10 (x : Change) (h : Tests x) : 0 ≤ evaluate contact10 x := by
  have test := h 0 8 8 (by decide) (by decide) (by decide) (by decide)
      38059 38173 (by decide) (by decide) (by decide +kernel) (by decide +kernel) MoreProof7.pass10
  rw [measured10] at test
  exact nonneg_of_mul_nonneg_right test (by decide +kernel)

theorem window11 : windowTest 6 37063 = true ∧ windowTest 0 40632 = true := by
  decide +kernel

theorem measured11 (x : Change) :
    bill x 6 2 7 37063 40632 = 36000000000000000000000000000000000000000000000000 * evaluate contact11 x := by
  rw [compression _ _ _ _ _ _ (support window11.1) (support window11.2),value11,← mul_assoc]
  rfl

theorem use11 (x : Change) (h : Tests x) : 0 ≤ evaluate contact11 x := by
  have test := h 6 2 7 (by decide) (by decide) (by decide) (by decide)
      37063 40632 (by decide) (by decide) (by decide +kernel) (by decide +kernel) MoreProof7.pass11
  rw [measured11] at test
  exact nonneg_of_mul_nonneg_right test (by decide +kernel)

theorem window12 : windowTest 11 37031 = true ∧ windowTest 0 38909 = true := by
  decide +kernel

theorem measured12 (x : Change) :
    bill x 11 10 7 37031 38909 = 36000000000000000000000000000000000000000000000000 * evaluate contact12 x := by
  rw [compression _ _ _ _ _ _ (support window12.1) (support window12.2),value12,← mul_assoc]
  rfl

theorem use12 (x : Change) (h : Tests x) : 0 ≤ evaluate contact12 x := by
  have test := h 11 10 7 (by decide) (by decide) (by decide) (by decide)
      37031 38909 (by decide) (by decide) (by decide +kernel) (by decide +kernel) MoreProof7.pass12
  rw [measured12] at test
  exact nonneg_of_mul_nonneg_right test (by decide +kernel)

theorem window13 : windowTest 19 42851 = true ∧ windowTest 0 38151 = true := by
  decide +kernel

theorem measured13 (x : Change) :
    bill x 19 1 1 42851 38151 = 3600000000000000000000000000000000000000000000000000000000000000000000000000000 * evaluate contact13 x := by
  rw [compression _ _ _ _ _ _ (support window13.1) (support window13.2),value13,← mul_assoc]
  rfl

theorem use13 (x : Change) (h : Tests x) : 0 ≤ evaluate contact13 x := by
  have test := h 19 1 1 (by decide) (by decide) (by decide) (by decide)
      42851 38151 (by decide) (by decide) (by decide +kernel) (by decide +kernel) MoreProof7.pass13
  rw [measured13] at test
  exact nonneg_of_mul_nonneg_right test (by decide +kernel)

theorem window14 : windowTest 20 42401 = true ∧ windowTest 0 41574 = true := by
  decide +kernel

theorem measured14 (x : Change) :
    bill x 20 7 7 42401 41574 = 3600000000000000000000000000000000000000000000000000000000000000000 * evaluate contact14 x := by
  rw [compression _ _ _ _ _ _ (support window14.1) (support window14.2),value14,← mul_assoc]
  rfl

theorem use14 (x : Change) (h : Tests x) : 0 ≤ evaluate contact14 x := by
  have test := h 20 7 7 (by decide) (by decide) (by decide) (by decide)
      42401 41574 (by decide) (by decide) (by decide +kernel) (by decide +kernel) MoreProof7.pass14
  rw [measured14] at test
  exact nonneg_of_mul_nonneg_right test (by decide +kernel)


theorem free_valid (x : Change) (h : Tests x) : Valid freeRows x := by
  intro r hr
  simp only [freeRows,List.mem_cons,List.not_mem_nil,or_false] at hr
  rcases hr with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact extract x h contact2 (by simp [seven])
  · exact use7 x h
  · exact use8 x h
  · exact extract x h contact6 (by simp [seven])
  · exact use9 x h
  · exact use10 x h
  · exact extract x h contact0 (by simp [seven])
  · exact use11 x h
  · exact use12 x h
  · exact extract x h contact4 (by simp [seven])
  · exact use13 x h
  · exact use14 x h

theorem budget_valid (x : Change) (h : Tests x) (R : ℤ) (b : within R x) : Valid (withBudget R) x := by
  intro r hr
  rcases List.mem_append.mp hr with ht|eq
  · exact valid_outer (extract x h) b r ht
  rw [List.mem_singleton.mp eq]
  exact use11 x h

theorem unrestricted (x : Change) (h : Tests x) :
    speedNumber x ≤ 244709111940142569 := by
  rw [speed_value]
  have q := free_bound x (free_valid x h)
  omega

theorem bound_actual (x : Change) (h : Tests x) (b : within 1033631834952 x) :
    speedNumber x ≤ 244709083799784197 := by
  rw [speed_value]
  have q : gain x ≤ 53461001019 :=
    (leRow_ok _ _ _).1 (verified b (budget_valid x h _ b) chosen_bound)
  omega

theorem bound_search (x : Change) (h : Tests x) (b : within 1035000000000 x) :
    speedNumber x ≤ 244709083802576891 := by
  rw [speed_value]
  have q : gain x ≤ 53463793713 :=
    (leRow_ok _ _ _).1 (verified b (budget_valid x h _ b) search_bound)
  omega

theorem price_floor (x : Change) (h : Tests x) (pos : 0 < speedNumber x) :
    (40864845288 : ℝ)/10^11 < (10:ℝ)^17 / (speedNumber x : ℝ) := by
  have lo : (0:ℝ) < (speedNumber x:ℝ) := by exact_mod_cast pos
  have hi : (speedNumber x:ℝ) ≤ 244709111940142569 := by exact_mod_cast unrestricted x h
  have b := div_le_div_of_nonneg_left (show (0:ℝ) ≤ 10^17 by norm_num) lo hi
  exact lt_of_lt_of_le (by norm_num) b

theorem headroom (x : Change) (h : Tests x) (pos : 0 < speedNumber x) :
    let margin := (10:ℝ)^17 / 244709083731903178 - (10:ℝ)^17 / (speedNumber x : ℝ)
    margin < 4711 / 10^11 ∧ (within 1035000000000 x → margin < 119 / 10^12) := by
  have lo : (0:ℝ) < (speedNumber x:ℝ) := by exact_mod_cast pos
  dsimp only
  constructor
  · exact lt_of_lt_of_le (sub_lt_sub_left (price_floor x h pos) _) (by norm_num)
  intro b
  have hi : (speedNumber x:ℝ) ≤ 244709083802576891 := by exact_mod_cast bound_search x h b
  have e := div_le_div_of_nonneg_left (show (0:ℝ) ≤ 10^17 by norm_num) lo hi
  exact lt_of_le_of_lt (sub_le_sub_left e _) (by norm_num)

#check unrestricted
#check price_floor
#check headroom
#print axioms free_valid
#print axioms budget_valid
#print axioms unrestricted
#print axioms bound_actual
#print axioms bound_search
#print axioms price_floor
#print axioms headroom
#print axioms measured7
#print axioms measured8
#print axioms measured9
#print axioms measured10
#print axioms measured11
#print axioms measured12
#print axioms measured13
#print axioms measured14
end Port7.Cap
