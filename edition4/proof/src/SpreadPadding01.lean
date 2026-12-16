import SpreadBlock01

/-! Extending the full coefficient matrix by initial zero rows preserves the
signed envelope on the old anchors. This also covers the new leftmost anchors. -/

namespace EdenPrice
open Finset
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 12000

theorem padZ01_front (d D : ℕ) (A : ℕ → ℕ → ℤ) (i j : ℕ) (hi : i < 3*(D-d)) :
    padZ01 d D A i j = 0 := by rw [padZ01, if_pos hi]

theorem padZ01_suffix (d D : ℕ) (A : ℕ → ℕ → ℤ) (i j : ℕ) :
    padZ01 d D A (3*(D-d)+i) j = A i j := by
  rw [padZ01, if_neg (by omega), Nat.add_sub_cancel_left]

theorem placed_suffix01 (d D : ℕ) (hd : d ≤ D)
    (base : ℕ → ℕ → ℤ) (tail h : ℤ) (k i : ℕ) :
    placed base tail (-(D:ℤ)-61) h k (3*(D-d)+i) =
      placed base tail (-(d:ℤ)-61) h k i := by
  have level : -(D:ℤ)-61 + (((3*(D-d)+i)/3 : ℕ) : ℤ) =
      -(d:ℤ)-61 + ((i/3 : ℕ) : ℤ) := by omega
  unfold placed
  simp only [level, show (3*(D-d)+i)%3 = i%3 by omega]

private theorem drop_sum (d D : ℕ) (hd : d ≤ D) (p q : ℕ → ℤ)
    (zero : ∀ i < 3*(D-d), p i = 0) (eq : ∀ i, p (3*(D-d)+i) = q i) :
    ∑ i ∈ range (3*(133+D)), p i = ∑ i ∈ range (3*(133+d)), q i := by
  rw [show 3*(133+D) = 3*(D-d) + 3*(133+d) by omega, sum_range_add,
    sum_eq_zero (fun i hi ↦ zero i (mem_range.mp hi)), zero_add]
  exact sum_congr rfl fun i _ ↦ eq i

private theorem pad_contact (d D : ℕ) (hd : d ≤ D)
    (A : ℕ → ℕ → ℤ) (M m n : ℕ → ℤ) (hm : ∀ i, M (3*(D-d)+i) = m i) :
    contact (range (3*(133+D))) (range 399) (padZ01 d D A) M n =
    contact (range (3*(133+d))) (range 399) A m n := by
  unfold contact
  apply drop_sum d D hd
  · intro i hi
    simp [padZ01, hi]
  · intro i
    simp only [padZ01_suffix, hm]

theorem pad_envelope01 (d D : ℕ) (hd : d ≤ D)
    (A : ℕ → ℕ → ℤ) (M R m r n s : ℕ → ℤ)
    (hm : ∀ i, M (3*(D-d)+i) = m i) (hr : ∀ i, R (3*(D-d)+i) = r i) :
    envelope (range (3*(133+D))) (range 399) (padZ01 d D A) M R n s =
    envelope (range (3*(133+d))) (range 399) A m r n s := by
  have row :
      ∑ i ∈ range (3*(133+D)), R i * |∑ j ∈ range 399, padZ01 d D A i j * n j| =
      ∑ i ∈ range (3*(133+d)), r i * |∑ j ∈ range 399, A i j * n j| := by
    apply drop_sum d D hd
    · intro i hi
      simp [padZ01, hi]
    · intro i
      simp only [padZ01_suffix, hr]
  have col (j : ℕ) :
      ∑ i ∈ range (3*(133+D)), M i * padZ01 d D A i j =
      ∑ i ∈ range (3*(133+d)), m i * A i j := by
    apply drop_sum d D hd
    · intro i hi
      simp [padZ01, hi]
    · intro i
      simp only [padZ01_suffix, hm]
  have abs_pad : (fun i j ↦ |padZ01 d D A i j|) =
      padZ01 d D (fun i j ↦ |A i j|) := by
    funext i j
    unfold padZ01
    split <;> simp
  unfold envelope
  rw [pad_contact d D hd A M m n hm, row, abs_pad, pad_contact d D hd _ R r s hr]
  simp_rw [col]

theorem cap_antitone01 (d D : ℕ) (hd : d ≤ D) : cap D ≤ cap d := by
  unfold cap scaleT scaleQ
  norm_num
  omega

theorem certified_of_pad01 (d D : ℕ) (hd : d ≤ D) (A : ℕ → ℕ → ℤ)
    (ok : Certified g01 D (padZ01 d D A)) : Certified g01 d A := by
  intro h a hl hu ha k b kl ku hb
  have high := ok h a (by omega) hu ha k b kl ku hb
  rw [pad_envelope01 d D hd A _ _ _ _ _ _
    (placed_suffix01 d D hd g01.mid scaleT h a) (placed_suffix01 d D hd g01.rad 0 h a)] at high
  exact high.trans (cap_antitone01 d D hd)

end EdenPrice

#print axioms EdenPrice.placed_suffix01
#print axioms EdenPrice.pad_envelope01
#print axioms EdenPrice.cap_antitone01
#print axioms EdenPrice.certified_of_pad01
