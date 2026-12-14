import BandLogic
import Stripe

/-! Address arithmetic for a band of two fixed leading digits. Costs at the two leading digits
can read a different band, while all other decreases stay inside this band. -/
namespace EdenBands
open EdenBaseFast Wide

variable {k a G j i s : Nat}

abbrev index (k a i : Nat) : Nat := a * size k + i

theorem size_pos (k : Nat) : 0 < size k := Nat.pow_pos (Nat.succ_pos _)
theorem size_pow (k : Nat) : size k = (cut k + 1)^(4+k) := by
  rw [size,stride,show 5+k-1 = 4+k by omega]
theorem count_eq (k : Nat) : count k = prefixes k * size k := by
  rw [count, prefixes, size_pow, show 6+k = 4+k+1+1 by omega, Nat.pow_succ', Nat.pow_succ', Nat.mul_assoc]
theorem cut_lt (k : Nat) : cut k < 14 := by
  unfold cut
  split <;> decide

theorem index_lt (ha : a < prefixes k) (hi : i < size k) : index k a i < count k := by
  rw [count_eq]
  have h := Nat.mul_le_mul_right (size k) (show a+1 ≤ prefixes k from ha)
  rw [Nat.succ_mul] at h
  unfold index
  exact Nat.lt_of_lt_of_le (Nat.add_lt_add_left hi _) h

theorem at_source (G : Nat) (a : Nat) (hi : i < size k) :
    lane (source k a G) i = lane G (index k a i) := lane_block _ _ hi

theorem source_small (hg : Small (count k) G) (ha : a < prefixes k) :
    Small (size k) (source k a G) := by
  intro i hi
  rw [at_source _ _ hi]
  exact hg _ (index_lt ha hi)

theorem stride_head (k : Nat) (hj : j ≤ 1) : stride k j = size k * unit k j := by
  rcases Nat.eq_zero_or_pos j with e|e
  · subst j
    rw [size_pow, stride, unit, if_pos rfl, Nat.sub_zero, show 5+k = 4+k+1 by omega, Nat.pow_succ]
  · have : j = 1 := by omega
    subst j
    rw [unit, if_neg (by decide : (1:Nat) ≠ 0), Nat.mul_one]
    rfl

theorem index_head (a : Nat) (hi : i < size k) (hj : j ≤ 1) :
    digit k (index k a i) j = headDigit k a j := by
  rw [digit, stride_head k hj, ← Nat.div_div_eq_div_mul, index, Nat.mul_comm a,
    Nat.mul_add_div (size_pos k), Nat.div_eq_of_lt hi, Nat.add_zero]
  rfl

theorem index_tail (a : Nat) (hi : i < size k) (hn : ¬ j ≤ 1) :
    digit k (index k a i) j = digit k i j := by
  have he : index k a i % size k = i := by
    rw [index, Nat.mul_comm a, Nat.mul_add_mod, Nat.mod_eq_of_lt hi]
  conv_rhs => rw [← he]
  unfold digit stride
  rw [size_pow k]
  exact (EdenStencil.digit_mod (p := 5+k-j) (Nat.succ_pos _) (by omega) _).symm

theorem head_limit (k a j : Nat) : headDigit k a j < 2^80 :=
  Nat.lt_trans (Nat.mod_lt _ (Nat.succ_pos _)) (by have := cut_lt k; omega)

theorem tag_eq (_ha : a < prefixes k) (hi : i < size k) (j : Nat) :
    lane (tag k a j) i = digit k (index k a i) j := by
  have h := cut_lt k
  rw [tag]
  split
  next hz =>
    rw [lane_splat (head_limit ..) hi, index_head a hi hz]
  next hz =>
    rw [index_tail a hi hz]
    rw [size_pow] at hi
    exact EdenStencil.field_lane (Nat.succ_pos _) (p := 5+k-j) (by omega) hi
      (fun z ↦ z) (fun d hd ↦ by omega)

theorem tag_small (ha : a < prefixes k) (j : Nat) : Small (size k) (tag k a j) := by
  intro i hi
  rw [tag_eq ha hi]
  exact Nat.lt_trans (Nat.mod_lt _ (Nat.succ_pos _)) (by have := cut_lt k; unfold lim; omega)

theorem tag_clean (_ha : a < prefixes k) (j : Nat) : tag k a j < 2^(80 * size k) := by
  have h := cut_lt k
  rw [tag]
  split
  next => exact (Rep.const _ (head_limit ..)).small
  next hn =>
    rw [size_pow]
    have hb (i : Nat) (hi : i < (cut k+1)^(4+k)) :
        EdenReads.mapAddr (cut k+1) (4+k) (fun d v ↦ if d = 5+k-j then v else 0) i < 2^80 := by
      have e := EdenStencil.one_term (cut k+1) (5+k-j) (Nat.succ_pos _) (fun z ↦ z) hi
      rw [if_pos (show 5+k-j < 4+k by omega)] at e
      exact e.trans_lt (Nat.lt_trans (Nat.mod_lt _ (Nat.succ_pos _)) (by omega))
    exact (EdenReads.tagsMap_rep (Nat.succ_pos _) hb).small

theorem previous_small (hg : Small (count k) G) (ha : a < prefixes k) (j s : Nat) :
    Small (size k) (previous k a G j s) := by
  intro i hi
  rw [previous]
  split
  next => exact source_small hg (Nat.lt_of_le_of_lt (Nat.sub_le ..) ha) i hi
  next =>
    rw [lane_trim _ hi]
    rcases Nat.lt_or_ge i (s*stride k j) with h|h
    · rw [lane_shift_left_zero _ _ _ h]
      decide
    · rw [lane_shift_left _ _ _ h]
      exact source_small hg ha _ (by omega)

theorem step_bound (n : Nat) (h : s ≤ digit k n j) : s * stride k j ≤ n := by
  apply Nat.le_trans _ (Nat.div_mul_le_self n (stride k j))
  exact Nat.mul_le_mul_right _ (h.trans (Nat.mod_le ..))

theorem previous_eq (G : Nat) (_ha : a < prefixes k) (hi : i < size k)
    (hs : s ≤ digit k (index k a i) j) :
    lane (previous k a G j s) i = lane G (index k a i - s * stride k j) := by
  rw [previous]
  split
  next hz =>
    rw [index_head a hi hz] at hs
    have hu : s * unit k j ≤ a :=
      Nat.le_trans (Nat.mul_le_mul_right _ (hs.trans (Nat.mod_le ..))) (Nat.div_mul_le_self ..)
    rw [at_source _ _ hi, stride_head k hz, Nat.mul_comm (size k), ← Nat.mul_assoc]
    unfold index
    rw [Nat.sub_mul]
    have := Nat.mul_le_mul_right (size k) hu
    congr 1
    omega
  next hz =>
    rw [index_tail a hi hz] at hs
    have h := step_bound i hs
    rw [lane_trim _ hi, lane_shift_left _ _ _ h, at_source G a (by omega)]
    unfold index
    rw [Nat.add_sub_assoc h]

end EdenBands
