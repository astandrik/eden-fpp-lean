import BandSound
import SingleLevel
import ChargeProof

/-! Binding the signed calculation to the exact article rate and rounded prices. -/
namespace EdenBands
open EdenBaseFast Wide LatticeNums
variable {k a i j : Nat}

theorem pack_bound {b : Nat} (_hb : 0 < b) (x : Nat → Nat) (w : Nat) (hx : ∀ j, x j < b) :
    packDigits b x w < b^w := by
  induction w with
  | zero => simp [packDigits]
  | succ w ih =>
    rw [packDigits, Nat.pow_succ]
    have hn := Nat.mul_le_mul_right b (show packDigits b x w + 1 ≤ b^w from ih)
    rw [Nat.add_mul, Nat.one_mul] at hn
    exact Nat.lt_of_lt_of_le (Nat.add_lt_add_left (hx w) _) hn

theorem lifted_bound (k i j : Nat) : lifted k i - stride k j < count k :=
  Nat.lt_of_le_of_lt (Nat.sub_le ..)
    (pack_bound (Nat.succ_pos (cut k)) (fun t ↦ min (cut k) (digit k i t + 1))
      (6+k) (fun _ ↦ Nat.lt_succ_of_le (min_le_left ..)))

theorem leader_ok (hk : k < 5) {r : Nat}
    (hi : i < size k)
    (h : digit k (index k a i) j = 0 →
      lane r i = lane (H k) (lifted k (index k a i) - stride k j)) :
    LeaderOK k a (G k) j r i := by
  intro hz
  have hn := lifted_bound k (index k a i) j
  have small : lane r i < lim := by rw [h hz]; exact lane_H hk hn
  rw [low_eq hi small, h hz]
  exact read_H hk hn

theorem charge_in (hk : k < 5) {n : Nat} (hn : n < count k) :
    price (P k) k n = if 0 < k ∧ k < 5 then (read R k n + 1) / 2 else 0 := by
  change read P k n = _
  rw [read_P hk hn]
  split
  next => rfl
  next h =>
    have : k = 0 := by omega
    subst k
    change ((lane (splat (count 0) (2^46)) n : Int) - 2^46 + 1) / 2 = 0
    rw [lane_splat (by decide) hn]
    decide

theorem base_of_check (hk : k < 5) (ha : a < prefixes k) (hi : i < size k)
    (hg : Small (count k) (G k)) (hf : Small (count k) (F k)) (hu : Small (count k) (U k))
    {active : Nat} (hm : lane active i = 2^80 - 1)
    {r : Nat → Nat} (lead : ∀ j < 6+k, digit k (index k a i) j = 0 →
      lane (r j) i = lane (H k) (lifted k (index k a i) - stride k j))
    (ht : leAll (size k) (left k a (G k) (F k) (P k) r &&& active)
      (right k a (G k) (C k) (U k)) = true) :
    base 13728496 (read G) (read F) (read R) k (index k a i) ≤ read U k (index k a i) := by
  have hn := index_lt ha hi
  have h := check_sound hk ha hi hg hf (C := C k) (P := P k)
    (fun _ h ↦ lane_C hk h) (fun _ h ↦ lane_P hk h) hu hm
    (fun j hj ↦ leader_ok hk hi (lead j hj)) ht
  have he : price (C k) k (index k a i) =
      13728496 * read G k (index k a i) / 10000000 := read_C hk hn
  have sumEq := single_sum (k := k) (g := read G) (g' := price (G k)) (fun _ ↦ rfl)
    (index k a i) (lifted k (index k a i)) (read G k (index k a i)) (6+k)
  dsimp only at h
  rw [charge_in hk hn, he] at h
  rw [base]
  rw [sumEq]
  exact h

end EdenBands
