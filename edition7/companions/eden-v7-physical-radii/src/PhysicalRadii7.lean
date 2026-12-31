import PortTest7
import FullGain7
import PortCell0
import PortCell1
import PortCell2
import PortCell3
import PortCell4
import PortCell5
import PortCell6

namespace Port7
open Signed1329 Arithmetic1329 Box7 Finset
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 60000

/- The lists of row and rim increments from the original integer comparison
vary all eight axial and four rim coefficients. Use each code before
any saturation shift. The grouped input includes all nonzero masses. -/

theorem side_windows0 : windowTest 4 32541 = true ∧ windowTest 0 37193 = true := by
  decide +kernel

theorem actual_row0 (x : Change) :
    bill x 4 5 8 32541 37193 = 36000000000000000000000000000000000000000000000000 * evaluate contact0 x := by
  rw [compression _ _ _ _ _ _ (support side_windows0.1) (support side_windows0.2),
    value0,← mul_assoc]
  rfl

theorem side_windows1 : windowTest 12 35317 = true ∧ windowTest 0 39385 = true := by
  decide +kernel

theorem actual_row1 (x : Change) :
    bill x 12 10 6 35317 39385 = 36000000000000000000000000000000000000000000000000000000000000 * evaluate contact1 x := by
  rw [compression _ _ _ _ _ _ (support side_windows1.1) (support side_windows1.2),
    value1,← mul_assoc]
  rfl

theorem side_windows2 : windowTest 0 38059 = true ∧ windowTest 0 38059 = true := by
  decide +kernel

theorem actual_row2 (x : Change) :
    bill x 0 0 0 38059 38059 = 72000000000000000000000000000000000000000000000000 * evaluate contact2 x := by
  rw [compression _ _ _ _ _ _ (support side_windows2.1) (support side_windows2.2),
    value2,← mul_assoc]
  rfl

theorem side_windows3 : windowTest 6 34553 = true ∧ windowTest 0 41988 = true := by
  decide +kernel

theorem actual_row3 (x : Change) :
    bill x 6 9 8 34553 41988 = 36000000000000000000000000000000000000000000000000000000000000 * evaluate contact3 x := by
  rw [compression _ _ _ _ _ _ (support side_windows3.1) (support side_windows3.2),
    value3,← mul_assoc]
  rfl

theorem side_windows4 : windowTest 14 66498 = true ∧ windowTest 0 45508 = true := by
  decide +kernel

theorem actual_row4 (x : Change) :
    bill x 14 2 0 66498 45508 = 3600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000 * evaluate contact4 x := by
  rw [compression _ _ _ _ _ _ (support side_windows4.1) (support side_windows4.2),
    value4,← mul_assoc]
  rfl

theorem side_windows5 : windowTest 1 38639 = true ∧ windowTest 0 33413 = true := by
  decide +kernel

theorem actual_row5 (x : Change) :
    bill x 1 8 8 38639 33413 = 36000000000000000000000000000000000000000000000000 * evaluate contact5 x := by
  rw [compression _ _ _ _ _ _ (support side_windows5.1) (support side_windows5.2),
    value5,← mul_assoc]
  rfl

theorem side_windows6 : windowTest 0 35754 = true ∧ windowTest 0 38801 = true := by
  decide +kernel

theorem actual_row6 (x : Change) :
    bill x 0 8 8 35754 38801 = 36000000000000000000000000000000000000000000000000 * evaluate contact6 x := by
  rw [compression _ _ _ _ _ _ (support side_windows6.1) (support side_windows6.2),
    value6,← mul_assoc]
  rfl

theorem extract (x : Change) (h : Tests x) : Valid seven x := by
  intro q hq
  simp only [seven,List.mem_cons,List.not_mem_nil,or_false] at hq
  rcases hq with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · have hpos := h 4 5 8 (by decide) (by decide) (by decide) (by decide)
      32541 37193 (by decide) (by decide) (by decide +kernel) (by decide +kernel) GateProof7.pass0
    rw [actual_row0] at hpos
    exact nonneg_of_mul_nonneg_right hpos (by decide +kernel)
  · have hpos := h 12 10 6 (by decide) (by decide) (by decide) (by decide)
      35317 39385 (by decide) (by decide) (by decide +kernel) (by decide +kernel) GateProof7.pass1
    rw [actual_row1] at hpos
    exact nonneg_of_mul_nonneg_right hpos (by decide +kernel)
  · have hpos := h 0 0 0 (by decide) (by decide) (by decide) (by decide)
      38059 38059 (by decide) (by decide) (by decide +kernel) (by decide +kernel) GateProof7.pass2
    rw [actual_row2] at hpos
    exact nonneg_of_mul_nonneg_right hpos (by decide +kernel)
  · have hpos := h 6 9 8 (by decide) (by decide) (by decide) (by decide)
      34553 41988 (by decide) (by decide) (by decide +kernel) (by decide +kernel) GateProof7.pass3
    rw [actual_row3] at hpos
    exact nonneg_of_mul_nonneg_right hpos (by decide +kernel)
  · have hpos := h 14 2 0 (by decide) (by decide) (by decide) (by decide)
      66498 45508 (by decide) (by decide) (by decide +kernel) (by decide +kernel) GateProof7.pass4
    rw [actual_row4] at hpos
    exact nonneg_of_mul_nonneg_right hpos (by decide +kernel)
  · have hpos := h 1 8 8 (by decide) (by decide) (by decide) (by decide)
      38639 33413 (by decide) (by decide) (by decide +kernel) (by decide +kernel) GateProof7.pass5
    rw [actual_row5] at hpos
    exact nonneg_of_mul_nonneg_right hpos (by decide +kernel)
  · have hpos := h 0 8 8 (by decide) (by decide) (by decide) (by decide)
      35754 38801 (by decide) (by decide) (by decide +kernel) (by decide +kernel) GateProof7.pass6
    rw [actual_row6] at hpos
    exact nonneg_of_mul_nonneg_right hpos (by decide +kernel)

/-- These conclusions hold for all integer changes with the other
inputs and the signed-contact requirement fixed. -/
theorem necessary_radii (x : Change) (R : ℤ) (h : Tests x) (bs : within R x) :
    ((10 : ℤ)^24 < 4086485 * speedNumber x → 1008067821833 ≤ R) ∧
    (244709083731903178 ≤ speedNumber x →
      1010792161688 ≤ R ∧ 100000 * 1033631834952 < 102260 * R) := by
  have v := extract x h
  rw [speed_value]
  constructor
  · exact fun a => (radius R).mp ⟨x,v,bs,a⟩
  intro a
  exact ⟨(Full.minimum R).mp ⟨x,v,bs,a⟩,
    (Full.cost_ratio R x v bs (by rw [actual.2.1]; omega)).2⟩

theorem present_signs :
    Tests revised ↔
    (∀ d u v : ℕ, d < 21 → u < 11 → v < 11 → (d = 0 → u ≤ v) →
      ∀ l r : ℕ, 13 ≤ l → 13 ≤ r → admissible d l → admissible 0 r →
      allowed d u v l r →
      0 ≤ ∑ i ∈ range (nx d), weight d l i *
        (∑ j ∈ range (nx 0), cBase d u v i j * weight 0 r j)) := by
  simp only [Tests,bill,actual_matrix]

theorem speed_revised : speedNumber revised = 244709083731903178 := by
  rw [speed_value,actual.2.1]
  decide +kernel
#print axioms actual_row0
#print axioms actual_row1
#print axioms actual_row2
#print axioms actual_row3
#print axioms actual_row4
#print axioms actual_row5
#print axioms actual_row6
#check necessary_radii
#check extract
#check present_signs
#print axioms necessary_radii
#print axioms extract
#print axioms present_signs
#print axioms speed_revised
end Port7
