import BandHook
import BandSequence
import LevelCert0
import LevelCert1
import LevelCert2
import LevelCert3
import LevelCert4
import LevelCert5

/-! Binding every band test to the exact global constants. In particular,
the mask on the first two digits and all read shifts are proved in Lean. -/
namespace EdenBands
open EdenBaseFast LatticeNums Wide

variable {k a i j : Nat}

theorem head_eq (k a i : Nat) :
    index k a i = a / (cut k+1) * stride k 0 + (a % (cut k+1) * stride k 1 + i) := by
  rw [EdenStencil.stride01, ← Nat.mul_assoc, ← Nat.add_assoc, ← Nat.add_mul,
    Nat.mul_comm (a/(cut k+1)), Nat.div_add_mod]
  rfl

theorem rise_eq (hk : k < 6) (ha : a < prefixes k) (hi : i < size k)
    (hj : j < 6+k) (hz : digit k (index k a i) j = 0) :
    lane (rise k a j) i = lane (H k) (lifted k (index k a i) - stride k j) := by
  have hf : ¬(j ≤ 1 ∧ headDigit k a j ≠ 0) := by
    rintro ⟨hl,hh⟩
    exact hh ((index_head a hi hl).symm.trans hz)
  have ham : a / (cut k+1) ≤ cut k :=
    Nat.le_of_lt_succ ((Nat.div_lt_iff_lt_mul (Nat.succ_pos _)).mpr ha)
  have hbm : a % (cut k+1) ≤ cut k := Nat.le_of_lt_succ (Nat.mod_lt _ (Nat.succ_pos _))
  rw [rise, if_neg hf, head_eq]
  rw [head_eq] at hz
  exact EdenStencil.liftBand2_lane hk ham hbm hi hj hz _

theorem suffix_zero (k a : Nat) (hi : i < size k) (t : Nat) (ht : t ≤ 4+k) :
    hasZero (cut k+1) (index k a i) t = hasZero (cut k+1) i t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [EdenStencil.has_succ, EdenStencil.has_succ, ih (by omega)]
    have he : index k a i % (cut k+1)^(4+k) = i := by
      rw [← size_pow, index, Nat.mul_comm a, Nat.mul_add_mod, Nat.mod_eq_of_lt hi]
    have h := EdenStencil.digit_mod (Nat.succ_pos (cut k)) ht (index k a i)
    rw [he] at h
    rw [h]

theorem active_ok (hi : i < size k) (hv : valid k (index k a i) = true) :
    lane (activeBand k a) i = 2^80 - 1 := by
  rw [activeBand]
  split
  next => exact lane_splat (by decide) hi
  next h =>
    have h0 : index k a i / (cut k + 1)^(4+k+1) % (cut k + 1) = headDigit k a 0 := by
      have hh := index_head a hi (by decide : 0 ≤ 1)
      rw [digit, stride, Nat.sub_zero, show 5+k = 4+k+1 by omega] at hh
      exact hh
    have h1 : index k a i / (cut k + 1)^(4+k) % (cut k + 1) = headDigit k a 1 := by
      have hh := index_head a hi (by decide : 1 ≤ 1)
      rw [digit, stride, show 5+k-1 = 4+k by omega] at hh
      exact hh
    rw [valid, show 6+k = 4+k+1+1 by omega, EdenStencil.has_succ,
      EdenStencil.has_succ, h0, h1, suffix_zero k a hi (4+k) le_rfl] at hv
    simp only [Bool.or_eq_true, beq_iff_eq] at hv
    have hz : hasZero (cut k+1) i (4+k) = true := by
      rcases hv with (hv | hv) | hv
      · exact hv
      · exact False.elim (h (.inr hv))
      · exact False.elim (h (.inl hv))
    have hi' : i < (cut k+1)^(4+k) := by rwa [← size_pow]
    rw [EdenStencil.zeros_lane (Nat.succ_pos _) le_rfl hi', if_pos hz]

theorem core_bounds (hk : k < 6) :
    Small (count k) (G k) ∧ Small (count k) (F k) ∧ Small (count k) (U k) := by
  match k with
  | 0 => exact ⟨bg0.2, bf0.2, bu0.2⟩
  | 1 => exact ⟨bg1.2, bf1.2, bu1.2⟩
  | 2 => exact ⟨bg2.2, bf2.2, bu2.2⟩
  | 3 => exact ⟨bg3.2, bf3.2, bu3.2⟩
  | 4 => exact ⟨bg4.2, bf4.2, bu4.2⟩
  | 5 => exact ⟨bg5.2, bf5.2, bu5.2⟩
  | _+6 => omega

theorem one_band (hk : k < 6) (ha : a < prefixes k) (hi : i < size k)
    (hv : valid k (index k a i) = true) (cert : pass k a = true) :
    base 13728492 (read G) (read F) (read R) k (index k a i) ≤ read U k (index k a i) := by
  obtain ⟨hg, hf, hu⟩ := core_bounds hk
  exact base_of_check hk ha hi hg hf hu (active_ok hi hv)
    (fun _ hj hz ↦ rise_eq hk ha hi hj hz) cert

theorem all_bands (hk : k < 6) (cert : Checked k 0 (prefixes k))
    (n : Nat) (hn : n < count k) (hv : valid k n = true) :
    base 13728492 (read G) (read F) (read R) k n ≤ read U k n := by
  have ha : n / size k < prefixes k := by rwa [Nat.div_lt_iff_lt_mul (size_pos k), ← count_eq]
  have hi := Nat.mod_lt n (size_pos k)
  have he : index k (n / size k) (n % size k) = n := by
    rw [index, Nat.mul_comm, Nat.div_add_mod]
  have h := one_band hk ha hi (by rwa [he]) (cert _ (Nat.zero_le _) ha)
  rwa [he] at h

end EdenBands
