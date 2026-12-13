import Mathlib

/-!
A margin redistribution for two adjacent window tests. Conditions on the
actual normalized state costs are explicit. This statement does not assume
that the transfer is flat at the height cutoff.
-/

namespace Eden

noncomputable def corrected {ι : Type} (rev : ι → ι) (f R : ι → ℝ) (x : ι) :=
  f x + (R (rev x) - R x)/4

theorem corrected_antisymm {ι : Type} (rev : ι → ι) (inv : Function.Involutive rev)
    (f R : ι → ℝ) (anti : ∀ i, f (rev i) = -f i) (x : ι) :
    corrected rev f R (rev x) = - corrected rev f R x := by
  unfold corrected
  rw [inv x, anti x]
  ring

/-- D is the original contribution of one seven-row block.
Weights a,b are exponentials of the two window maxima. -/
theorem one_from_pair {ι : Type} (rev : ι → ι) (f R : ι → ℝ)
    (pair : ∀ i, R i + R (rev i) ≤ 0)
    (x y : ι) {D a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (left : D ≤ a * R x) (right : D ≤ b * R y) :
    D + a * (corrected rev f R x - f x) + b * (corrected rev f R y - f y) ≤ 0 := by
  have l := mul_nonpos_of_nonneg_of_nonpos ha (pair x)
  have r := mul_nonpos_of_nonneg_of_nonpos hb (pair y)
  unfold corrected
  linarith

/-- No division is needed if the potential and the drift are scaled by four. -/
theorem integer_transfer {ι : Type} (rev : ι → ι) (R : ι → ℤ)
    (pair : ∀ i, R i + R (rev i) ≤ 0)
    (x y : ι) {D a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (left : D ≤ a * (R x : ℝ)) (right : D ≤ b * (R y : ℝ)) :
    4*D + a*((R (rev x)-R x : ℤ) : ℝ) + b*((R (rev y)-R y : ℤ) : ℝ) ≤ 0 := by
  have p (i : ι) : (R i : ℝ) + (R (rev i) : ℝ) ≤ 0 := by exact_mod_cast pair i
  have l := mul_nonpos_of_nonneg_of_nonpos ha (p x)
  have r := mul_nonpos_of_nonneg_of_nonpos hb (p y)
  push_cast
  linarith

end Eden

