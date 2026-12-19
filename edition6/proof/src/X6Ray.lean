import X6Weight

/-! A finite sequence of rays can certify a whole family of products.
The multipliers need no combinatorial interpretation. Nonnegative choices
are sufficient even when their supports overlap. -/
namespace Signed1184.Ray
open Finset
set_option autoImplicit false
set_option maxHeartbeats 3200000
set_option maxRecDepth 10000

def eligible (d : ℕ) (f : Column) : Prop :=
  ∀ l : ℕ, admissible d l → 0 ≤ ∑ k ∈ range (nx d), f k * weight d l k

theorem monotone {d : ℕ} {f g : Column} (hf : eligible d f)
    (h : ∀ k < nx d, f k ≤ g k) : eligible d g := by
  intro l hl
  exact (hf l hl).trans (sum_le_sum fun k hk ↦
    mul_le_mul_of_nonneg_right (h k (mem_range.mp hk)) (weight_nonneg _ _ _))

theorem scale {d : ℕ} {f : Column} {a : ℤ} (ha : 0 < a)
    (h : eligible d (fun i ↦ a * f i)) : eligible d f := by
  intro l hl
  have e := h l hl
  simp only [mul_assoc,← mul_sum] at e
  exact nonneg_of_mul_nonneg_right e ha

theorem cone {d n : ℕ} {f : Column} (rays : Matrix) (price : Column)
    (pos : ∀ s < n, eligible d (rays s))
    (cost : ∀ s < n, 0 ≤ price s)
    (dom : ∀ i < nx d, ∑ s ∈ range n, rays s i * price s ≤ f i) :
    eligible d f := by
  apply monotone _ dom
  intro l hl
  simp only [sum_mul]
  rw [sum_comm]
  refine sum_nonneg fun s hs ↦ ?_
  have t := mul_nonneg (pos s (mem_range.mp hs) l hl) (cost s (mem_range.mp hs))
  rw [sum_mul] at t
  simpa only [mul_right_comm (rays s _) (price s) (weight d l _)] using t

theorem pivot {d n : ℕ} {f β : Column} {a : ℤ} (ha : 0 < a)
    (h : f n ≤ 0) (b : eligible d β)
    (test : ∀ i < nx d, -β i * f n ≤ a * f i) : eligible d f := by
  apply scale ha
  apply monotone (f := fun i ↦ (-f n)*β i)
  · intro l hl
    simp only [mul_assoc,← mul_sum]
    exact mul_nonneg (neg_nonneg.mpr h) (b l hl)
  · intro i hi
    rw [neg_mul,mul_comm,← neg_mul]
    exact test i hi

def reduced (d e : ℕ) (A : Matrix) : Prop :=
  ∀ l r : ℕ, admissible d l → admissible e r →
    0 ≤ ∑ i ∈ range (nx d), weight d l i *
      (∑ j ∈ range (nx e), A i j * weight e r j)

theorem reverse {d e : ℕ} {A : Matrix}
    (h : reduced e d (fun j i ↦ A i j)) : reduced d e A := by
  intro l r hl hr
  have ht := h r l hr hl
  simp only [mul_sum] at ht ⊢
  rw [sum_comm] at ht
  refine ht.trans_eq ?_
  exact sum_congr rfl fun i _ ↦ sum_congr rfl fun j _ ↦ by ring

theorem projection {d e n : ℕ} {A : Matrix} (a : ℤ) (b : Matrix) (u : Matrix)
    (ha : 0 < a)
    (pos : ∀ s < n, eligible d (b s))
    (nonneg : ∀ r, admissible e r → ∀ s < n, 0 ≤ u r s)
    (lower : ∀ r, admissible e r → ∀ i < nx d,
       ∑ s ∈ range n, b s i * u r s ≤
        a * (∑ j ∈ range (nx e), A i j * weight e r j)) :
    reduced d e A := by
  intro l r hl hr
  have t := scale ha (cone b (u r) pos (nonneg r hr) (lower r hr)) l hl
  refine t.trans_eq ?_
  exact sum_congr rfl (fun _ _ ↦ mul_comm _ _)

theorem bill {d u v : ℕ} {A X Y : Matrix} {a : ℤ}
    (ha : 0 < a) (hs : reduced d 0 A)
    (cap : ∀ i < nx d, ∀ j < ny, A i j + X i j + Y j i ≤ a*c d u v i j)
    (hx : ∀ i < nx d, ∀ r, admissible 0 r →
      0 ≤ (∑ j ∈ range ny, X i j * weight 0 r j) + M * (a * t3 d u v r i))
    (hy : ∀ j < ny, ∀ l, admissible d l →
      0 ≤ (∑ i ∈ range (nx d), Y j i * weight d l i) + M * (a * t2 d u v l j))
    (l r : ℕ) (hl : admissible d l) (hr : admissible 0 r) :
    0 ≤ value d (weight d l) (weight 0 r) (c d u v) (t2 d u v l) (t3 d u v r) := by
  have main := score_pos d (weight d l) (weight 0 r)
    (fun i j ↦ a*c d u v i j - A i j) X Y
    (fun j ↦ a*t2 d u v l j) (fun i ↦ a*t3 d u v r i)
    (fun _ _ ↦ weight_nonneg _ _ _) (fun _ _ ↦ weight_nonneg _ _ _)
    (fun i hi j hj ↦ by linarith only [cap i hi j hj])
    (fun i hi _ ↦ hx i hi r hr) (fun j hj _ ↦ hy j hj l hl)
  have base := hs l r hl hr
  apply nonneg_of_mul_nonneg_right _ ha
  refine (add_nonneg main base).trans_eq ?_
  change value d _ _ _ _ _ +
    (∑ i ∈ range (nx d), weight d l i * (∑ j ∈ range ny, A i j * weight 0 r j)) = _
  simp only [value,mul_sum,sub_mul,mul_sub,mul_add,sum_add_distrib,sum_sub_distrib]
  have h₁ : (∑ i ∈ range (nx d), ∑ j ∈ range ny,
      weight d l i * (a*c d u v i j*weight 0 r j)) =
      ∑ i ∈ range (nx d), ∑ j ∈ range ny,
       a*(weight d l i*(c d u v i j*weight 0 r j)) :=
    sum_congr rfl fun _ _ ↦ sum_congr rfl fun _ _ ↦ by ring
  have h₂ : (∑ i ∈ range (nx d), weight d l i * (M * (a*t3 d u v r i))) =
      ∑ i ∈ range (nx d), a * (weight d l i * (M * t3 d u v r i)) :=
    sum_congr rfl fun _ _ ↦ by ring
  have h₃ : (∑ j ∈ range ny, M * (weight 0 r j * (a*t2 d u v l j))) =
      ∑ j ∈ range ny, a * (M * (weight 0 r j * t2 d u v l j)) :=
    sum_congr rfl fun _ _ ↦ by ring
  rw [h₁,h₂,h₃]
  ring

end Signed1184.Ray
#print axioms Signed1184.Ray.monotone
#print axioms Signed1184.Ray.scale
#print axioms Signed1184.Ray.cone
#print axioms Signed1184.Ray.pivot
#print axioms Signed1184.Ray.reverse
#print axioms Signed1184.Ray.projection
#print axioms Signed1184.Ray.bill
