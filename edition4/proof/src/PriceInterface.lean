import PriceEnvelope

/-! Integer API between a marked exterior message and the G01 interval screen. -/

namespace EdenPrice

set_option autoImplicit false
set_option maxHeartbeats 2000000

abbrev denom : ℤ := 10 ^ 26
abbrev scaleT : ℤ := 2 ^ 53
abbrev scaleQ : ℤ := 2 ^ 61

/-- The budget after paying entrywise rounding on the two true CDF inputs. -/
def cap (d : ℕ) : ℤ :=
  scaleQ * scaleT^2 / 10^13 - ((134 + (d:ℤ)) * 134 * scaleT^2) / 2

/-- Twenty-three levels, physical component first. Centers/radii use scale 2^53. -/
structure Shapes where
  mid : ℕ → ℕ → ℤ
  rad : ℕ → ℕ → ℤ

def placed (base : ℕ → ℕ → ℤ) (tail : ℤ) (lo h : ℤ) (k i : ℕ) : ℤ :=
  let v := lo + ((i / 3 : ℕ) : ℤ) - h
  if v < -14 then 0 else
    if 9 ≤ v then (if i % 3 = 0 then tail else 0)
    else base k (3 * (v + 14).toNat + i % 3)

/-- The zero projection is allowed independently of the finite windows. -/
def Fits (S : Shapes) (lo : ℤ) (n : ℕ) (x : ℕ → ℤ) : Prop :=
  (∀ i < 3*n, x i = 0) ∨ ∃ (h : ℤ) (k : ℕ), lo-9 ≤ h ∧ h ≤ lo+(n:ℤ)+13 ∧
    k < 88 ∧ ∀ i < 3*n,
    |scaleT * x i - denom^2 * placed S.mid scaleT lo h k i| ≤
      denom^2 * placed S.rad 0 lo h k i

/-- All pairs of placed boxes, in local addresses counted from each lower endpoint. -/
def Certified (S : Shapes) (d : ℕ) (A : ℕ → ℕ → ℤ) : Prop :=
  ∀ (h : ℤ) (a : ℕ), -(d:ℤ)-70 ≤ h → h ≤ 85 → a < 88 →
  ∀ (k : ℤ) (b : ℕ), -70 ≤ k → k ≤ 85 → b < 88 →
  envelope (Finset.range (3*(133+d))) (Finset.range 399) A
    (placed S.mid scaleT (-(d:ℤ)-61) h a) (placed S.rad 0 (-(d:ℤ)-61) h a)
    (placed S.mid scaleT (-61) k b) (placed S.rad 0 (-61) k b) ≤ cap d

section Scale

variable (I J : Finset ℕ) (A : ℕ → ℕ → ℤ)

theorem scale_contact (x y : ℕ → ℤ) (t : ℤ) :
    contact I J A (fun i ↦ t*x i) (fun j ↦ t*y j) = contact I J A x y * t^2 := by
  unfold contact
  rw [Finset.sum_mul]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  rw [Finset.sum_mul]
  refine Finset.sum_congr rfl fun j _ ↦ ?_
  ring

theorem scale_envelope (m r n s : ℕ → ℤ) (t : ℤ) (ht : 0 ≤ t) :
    envelope I J A (fun i ↦ t*m i) (fun i ↦ t*r i) (fun j ↦ t*n j)
      (fun j ↦ t*s j) = envelope I J A m r n s * t^2 := by
  have first (i : ℕ) :
      (∑ j ∈ J, A i j * (t*n j)) = t * ∑ j ∈ J, A i j * n j := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ ↦ ?_
    ring
  have second (j : ℕ) :
      (∑ i ∈ I, t*m i*A i j) = t * ∑ i ∈ I, m i*A i j := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    ring
  unfold envelope
  rw [scale_contact,scale_contact,add_mul,add_mul,add_mul]
  congr 2
  · congr 1
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    rw [first,abs_mul,abs_of_nonneg ht]
    ring
  · rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun j _ ↦ ?_
    rw [second,abs_mul,abs_of_nonneg ht]
    ring

end Scale

/-- The statement expected by the bridge to the signed atomic contact table. -/
theorem bound_of_certified (S : Shapes) (d : ℕ) (A : ℕ → ℕ → ℤ)
    (proof : Certified S d A) (budget : 0 ≤ cap d)
    (x y : ℕ → ℤ) (hx : Fits S (-(d:ℤ)-61) (133+d) x) (hy : Fits S (-61) 133 y) :
    contact (Finset.range (3*(133+d))) (Finset.range 399) A x y * scaleT^2 ≤
      cap d * (denom^2)^2 := by
  have pos : 0 ≤ cap d * (denom^2)^2 := mul_nonneg budget (sq_nonneg _)
  rcases hx with zero | ⟨h,a,hl,hu,ha,hx⟩
  · have Z : contact (Finset.range (3*(133+d))) (Finset.range 399) A x y = 0 := by
      apply Finset.sum_eq_zero
      intro i hi
      rw [zero i (Finset.mem_range.mp hi)]
      simp
    rwa [Z,zero_mul]
  rcases hy with zero | ⟨k,b,kl,ku,hb,hy⟩
  · have Z : contact (Finset.range (3*(133+d))) (Finset.range 399) A x y = 0 := by
      apply Finset.sum_eq_zero
      intro i _
      apply Finset.sum_eq_zero
      intro j hj
      rw [zero j (Finset.mem_range.mp hj),mul_zero]
    rwa [Z,zero_mul]
  have step := proof h a (by omega) (by push_cast at hu; omega) ha k b kl (by omega) hb
  rw [← scale_contact]
  refine le_trans ?_ (mul_le_mul_of_nonneg_right step (sq_nonneg (denom^2)))
  rw [← scale_envelope _ _ _ _ _ _ _ _ (sq_nonneg denom)]
  exact contact_le_envelope _ _ _ _ _ _ _ _ _
    (fun i hi ↦ hx i (Finset.mem_range.mp hi))
    (fun j hj ↦ hy j (Finset.mem_range.mp hj))

end EdenPrice

#check EdenPrice.bound_of_certified
#print axioms EdenPrice.bound_of_certified
