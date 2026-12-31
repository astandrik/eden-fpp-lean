import FiveOptima7

/- A second statement uses the direct contact formula, independently of the
selected affine forms and of the reduced test's name. -/
namespace PhysicalAudit7
open Box7 Signed1329 Finset
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 40000

def accepted (z : Change) : Prop :=
  ∀ d u v : ℕ, d < 21 → u < 11 → v < 11 → (d = 0 → u ≤ v) →
    ∀ a b : ℕ, 13 ≤ a → 13 ≤ b → admissible d a → admissible 0 b →
      allowed d u v a b →
        0 ≤ ∑ i ∈ range (nx d), weight d a i *
          ∑ j ∈ range 159, Port7.matrix z d u v i j * weight 0 b j

def gainNumber (x : Change) : ℤ :=
  244709030338783178 + (x.x1 + 2*x.x2 + 3*x.x3 + 4*x.x4 + 5*x.x5 + 6*x.x6 +
    7*x.x7 + 8*x.x8 + x.x9 + 2*x.x10 + 3*x.x11 + 4*x.x12)

theorem outward (x : Change) :
    Port7.speedNumber x = gainNumber x := by
  rw [Port7.speed_value]
  simp only [gainNumber,gain,price,evaluate]
  omega

theorem certified (x : Change) (r : ℤ) (h : accepted x) (w : within r x) :
    (10^24 < 4086485 * gainNumber x → 1008067821833 ≤ r) ∧
    (244709083731903178 ≤ gainNumber x →
      1010792161688 ≤ r ∧ 100000 * 1033631834952 < 102260 * r) := by
  rw [← outward]
  exact Port7.necessary_radii x r h w

example : ∀ x : Change, Port7.Tests x → Valid seven x := Port7.extract

example : ∀ (x : Change) (r : ℤ), Port7.Tests x → within r x →
    (10^24 < 4086485 * Port7.speedNumber x → 1008067821833 ≤ r) ∧
    (244709083731903178 ≤ Port7.speedNumber x →
      1010792161688 ≤ r ∧ 100000 * 1033631834952 < 102260 * r) := Port7.necessary_radii

example : Port7.Tests revised ↔
    (∀ d u v : ℕ, d < 21 → u < 11 → v < 11 → (d = 0 → u ≤ v) →
      ∀ l r : ℕ, 13 ≤ l → 13 ≤ r → admissible d l → admissible 0 r →
      allowed d u v l r →
      0 ≤ ∑ i ∈ range (nx d), weight d l i *
        (∑ j ∈ range (nx 0), cBase d u v i j * weight 0 r j)) := Port7.present_signs

theorem objective_cap (x : Change) (h : accepted x) (b : within 1035000000000 x) :
    gainNumber x ≤ 244709083806195425 := by
  rw [← outward]
  exact Port7.Budget.at_search x h b

example : ∀ x : Change, Port7.Tests x → within 1035000000000 x →
    Port7.speedNumber revised ≤ Port7.speedNumber x →
    let best := (10 : ℝ)^17 / 244709083731903178
    let p := (10 : ℝ)^17 / (Port7.speedNumber x : ℝ)
    0 ≤ best - p ∧ best - p < 125/10^12 := Port7.Budget.price_limit


theorem speed_limit (x : Change) (h : accepted x) :
    gainNumber x ≤ 244709110505787990 := by
  rw [← outward]
  exact Port7.Tight.speed x h

theorem constrained (x : Change) (h : accepted x) (b : within 1035000000000 x) :
    gainNumber x ≤ 244709083802576891 := by
  rw [← outward]
  exact Port7.Cap.bound_search x h b

theorem obstruction (x : Change) (h : accepted x) (p : 0 < gainNumber x) :
    (40864845527536 : ℝ) / 10^14 < (10:ℝ)^17 / (gainNumber x : ℝ) ∧
    (10:ℝ)^17 / 244709083731903178 - (10:ℝ)^17 / (gainNumber x : ℝ) < 44711/10^12 ∧
    (within 1035000000000 x →
      (10:ℝ)^17 / 244709083731903178 - (10:ℝ)^17 / (gainNumber x : ℝ) < 119/10^12) := by
  rw [← outward] at p ⊢
  exact ⟨Port7.Tight.floor x h p,Port7.Tight.limit x h p⟩

example : ∀ x : Change, Port7.Tests x → Port7.speedNumber x ≤ 244709111940142569 :=
  Port7.Cap.unrestricted
example : ∀ x : Change, Port7.Tests x → 0 < Port7.speedNumber x →
    (40864845288 : ℝ)/10^11 < (10:ℝ)^17 / (Port7.speedNumber x : ℝ) := Port7.Cap.price_floor
example : ∀ x : Change, gain x = 81601359391 → ¬Port7.Tests x := Port7.Tight.separation
example : ∀ x : Change, Port7.Tests x → Valid Port7.Finite.core x := Port7.Finite.needed

def extremum (p : Change → Prop) (n : ℤ) :=
  (∃ x, p x ∧ gain x = n) ∧ ∀ x, p x → gain x ≤ n

def exact_system (p : Change → Prop) :=
  extremum p 80167004812 ∧
  extremum (fun x => p x ∧ within 1035000000000 x) 53463793713 ∧
  extremum (fun x => p x ∧ within 1000000000000 x) 53359999572 ∧
  ∀ R : ℤ,
    ((∃ x, p x ∧ within R x ∧
      (10 : ℤ)^24 < 4086485 * (244709030338783178 + gain x)) ↔ 1008067821833 ≤ R) ∧
    ((∃ x, p x ∧ within R x ∧
      244709083731903178 ≤ 244709030338783178 + gain x) ↔ 1010792161688 ≤ R)

theorem values :
    exact_system (Valid Port7.Finite.core) ∧ exact_system (Valid Port7.Finite.pool) :=
  Port7.Finite.same_five

#check obstruction
#check values
#print axioms speed_limit
#print axioms constrained
#print axioms obstruction
#print axioms values
#print axioms Port7.Tight.difference
#print axioms Port7.Finite.between

#check certified
#check objective_cap
#print axioms objective_cap
#print axioms Port7.Budget.price_limit
#print axioms certified
#print axioms Port7.necessary_radii
#print axioms Port7.extract
#print axioms GateProof7.geometric_tests
end PhysicalAudit7
