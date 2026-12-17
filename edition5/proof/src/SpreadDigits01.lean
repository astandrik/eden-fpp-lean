import SmallDecode

/-! Upper and lower endpoint comparisons for three-channel data. -/
namespace EdenPrice
open EdenFitted Finset
set_option autoImplicit false
set_option maxHeartbeats 1500000
set_option maxRecDepth 12000

def inSegment01 (a c r : ℤ) : Bool :=
  let z := 2*a-c
  FittedInt.good 133 (r-z) && FittedInt.good 133 (r+z)

theorem series01_sub (n : ℕ) (f g : ℕ → ℤ) :
    series n (fun t ↦ f t - g t) = series n f - series n g := by
  simp only [series, sub_mul, sum_sub_distrib]

theorem series01_add (n : ℕ) (f g : ℕ → ℤ) :
    series n (fun t ↦ f t + g t) = series n f + series n g := by
  simp only [series, add_mul, sum_add_distrib]

theorem series01_scale (n : ℕ) (z : ℤ) (f : ℕ → ℤ) :
    series n (fun t ↦ z*f t) = z*series n f := by
  simp only [series, mul_sum, mul_assoc]

theorem inSegment01_sound (a c r : ℤ) (ha : small 133 67 a = true)
    (hc : small 133 67 c = true) (hr : small 133 67 r = true)
    (ok : inSegment01 a c r = true) (i : ℕ) (hi : i < 133) :
    |2*limb 133 67 i a - limb 133 67 i c| ≤ limb 133 67 i r := by
  obtain ⟨ea,ma⟩ := small_decode 133 67 a (by decide) ha
  obtain ⟨ec,mc⟩ := small_decode 133 67 c (by decide) hc
  obtain ⟨er,mr⟩ := small_decode 133 67 r (by decide) hr
  let f (x : ℤ) := fun t ↦ limb 133 67 t x
  let g := fun t ↦ 2*f a t - f c t
  have e : series 133 g = 2*a-c := by
    dsimp only [g]
    rw [series01_sub, series01_scale]
    exact congrArg₂ (· - ·) (congrArg (2*·) ea.symm) ec.symm
  simp only [inSegment01, Bool.and_eq_true] at ok
  have upper : ∀ t < 133, |f r t - g t| < (2:ℤ)^255 := by
    intro t ht
    have x := abs_le.mp (ma t ht)
    have y := abs_le.mp (mc t ht)
    have z := abs_le.mp (mr t ht)
    simp only [abs_lt, g, f]
    omega
  have lower : ∀ t < 133, |f r t + g t| < (2:ℤ)^255 := by
    intro t ht
    have x := abs_le.mp (ma t ht)
    have y := abs_le.mp (mc t ht)
    have z := abs_le.mp (mr t ht)
    simp only [abs_lt, g, f]
    omega
  have u := series_nonneg (fun t ↦ f r t - g t) upper (by
    rw [series01_sub,e,show series 133 (f r) = r from er.symm]
    exact ok.1) i hi
  have l := series_nonneg (fun t ↦ f r t + g t) lower (by
    rw [series01_add,e,show series 133 (f r) = r from er.symm]
    exact ok.2) i hi
  change |g i| ≤ f r i
  rw [abs_le]
  omega

def inTriple01 (a c r : Triple) : Bool :=
  inSegment01 a.x c.x r.x && inSegment01 a.y c.y r.y && inSegment01 a.z c.z r.z

def goodTriple01 (t : Triple) : Bool :=
  small 133 67 t.x && small 133 67 t.y && small 133 67 t.z

theorem inTriple01_sound (a c r : Triple) (ha : goodTriple01 a = true)
    (hc : goodTriple01 c = true) (hr : goodTriple01 r = true) (ok : inTriple01 a c r = true)
    (j : ℕ) (hj : j < 399) :
    |2*limb 133 67 (j/3) (a.atC (j%3)) - limb 133 67 (j/3) (c.atC (j%3))| ≤
      limb 133 67 (j/3) (r.atC (j%3)) := by
  simp only [goodTriple01, inTriple01, Bool.and_eq_true] at *
  rcases show j%3 = 0 ∨ j%3 = 1 ∨ j%3 = 2 by omega with h|h|h
  · rw [h]
    exact inSegment01_sound _ _ _ ha.1.1 hc.1.1 hr.1.1 ok.1.1 _ (by omega)
  · rw [h]
    exact inSegment01_sound _ _ _ ha.1.2 hc.1.2 hr.1.2 ok.1.2 _ (by omega)
  · rw [h]
    exact inSegment01_sound _ _ _ ha.2 hc.2 hr.2 ok.2 _ (by omega)

end EdenPrice
#print axioms EdenPrice.inTriple01_sound
