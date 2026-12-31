import ContactSplit7

/-! Independent type checks. All contact coefficients in the change vector
are integer numerators. No LP output is an assumption of these theorems. -/
namespace ContactAudit7
open Box7 Signed1329 Finset
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 60000

def assumptions (z : Change) :=
  ∀ d u v : ℕ, d < 21 → u < 11 → v < 11 → (d = 0 → u ≤ v) →
    ∀ i j : ℕ, 13 ≤ i → 13 ≤ j → admissible d i → admissible 0 j →
      allowed d u v i j → 0 ≤ ∑ k ∈ range (159+3*d), weight d i k *
          ∑ t ∈ range 159, Port7.matrix z d u v k t * weight 0 j t

def speed (x : Change) : ℤ := 244709030338783178 +
  (x.x1 + 2*x.x2 + 3*x.x3 + 4*x.x4 + 5*x.x5 + 6*x.x6 + 7*x.x7 + 8*x.x8 +
    x.x9 + 2*x.x10 + 3*x.x11 + 4*x.x12)

theorem recover_signs (x : Change) (h : assumptions x) : Port7.Tests x := by
  intro d u v hd hu hv ord i j hi hj ia ja ok
  have eq : nx d = 159+3*d := by unfold nx; omega
  rw [Port7.bill, eq]
  exact h d u v hd hu hv ord i j hi hj ia ja ok

theorem speed_value (x : Change) : speed x = Port7.speedNumber x := by
  rw [Port7.speed_value]
  simp only [speed,gain,evaluate,price]
  omega

theorem unavoidable (x : Change) (h : assumptions x) :
    speed x ≤ 244709102146826103 ∧
    (0 < speed x →
      (40864846923429 : ℝ)/10^14 < (10:ℝ)^17 / (speed x:ℝ) ∧
      (10:ℝ)^17/244709083731903178 - (10:ℝ)^17 / (speed x:ℝ) < 30752/10^12) := by
  rw [speed_value]
  exact ⟨Port7.Extend.speed x (recover_signs x h), Port7.Extend.threshold x (recover_signs x h)⟩

def maxGain (k : List Box7.Row) (n : ℤ) :=
  (∃ x, Valid k x ∧ gain x = n) ∧ ∀ x, Valid k x → gain x ≤ n

theorem contrast :
    maxGain (Port7.contact17 :: Port7.Finite.core) 71854272726 ∧
    maxGain (Port7.contact17 :: Port7.Finite.pool) 71808042925 ∧
    (71854272726 : ℤ) - 71808042925 = 46229801 :=
  Port7.Extend.split_optima

example : ∀ x, Valid (Port7.contact17 :: Port7.Finite.core) x → 71854272726 ≤ gain x →
    evaluate Port7.Finite.line14 x < -(2809461700 * Port7.Extend.maxSlope Port7.Finite.line14) :=
  Port7.Extend.mandatory

example : ∀ x, Valid (Port7.contact17 :: Port7.Finite.core) x → 71854272726 ≤ gain x →
    ¬Port7.Tests x := Port7.Extend.failure

example : ∀ x, Port7.Tests x → gain x ≤ 71808042925 := Port7.Extend.physical
example : allowed 1 8 8 38673 35953 := ExtraGates7.pass17
example : allowed 0 8 8 37807 37162 := ExtraGates7.pass18
example : allowed 1 1 2 39378 35314 := ExtraGates7.pass19

-- Geometry ignores changes among ordinary marks at the same threshold.
-- The weights still read those marks.
theorem geometry_only :
    allowed 1 8 8 38674 35953 ∧ allowed 0 8 8 37807 37163 ∧
    allowed 1 1 2 39378 35313 ∧
    atomMass 38673 0 ≠ atomMass 38674 0 ∧
    atomMass 37162 0 ≠ atomMass 37163 0 ∧
    atomMass 35314 0 ≠ atomMass 35313 0 := by
  refine ⟨ExtraGates7.pass17, ExtraGates7.pass18, ExtraGates7.pass19, ?_⟩
  decide +kernel

#print axioms geometry_only
#check unavoidable
#check contrast
#check Port7.Extend.unchanged_before
#print axioms unavoidable
#print axioms contrast
#print axioms Port7.Extend.unchanged_before
#print axioms Port7.Extend.threshold
#print axioms Port7.Extend.mandatory
#print axioms Port7.Finite.same_five
end ContactAudit7
