import BandPrices

/-! Interpretation of the successor-price sum in signed units. -/
namespace EdenBands
open EdenBaseFast Wide

variable {k a G j i s : Nat}

def price (x : Nat) : Data := fun _ n ↦ (lane x n : Int) - 2^46

theorem digit_bound (k n j : Nat) : digit k n j ≤ cut k :=
  Nat.le_of_lt_succ (Nat.mod_lt _ (Nat.succ_pos _))

theorem desc_zero (g : Data) (k n w d : Nat) (v : Int) (t h : Nat) (ht : h ≤ t) :
    descent g k n w d v t h = 0 := by
  cases h with
  | zero => rfl
  | succ h => rw [descent, if_neg (by omega)]

def remCost (G k n j t s : Nat) : Int :=
  descent (price G) k n (stride k j) (digit k n j) (price G k n) t (digit k n j - s)

theorem rem_succ (G k n j t s : Nat) :
    remCost G k n j t s = remCost G k n j t (s+1) +
      (if t+(s+1) ≤ digit k n j then
        price G k (n - (s+1) * stride k j) - price G k n else 0) := by
  unfold remCost
  split
  next h =>
    have hd : digit k n j - s = digit k n j - (s+1) + 1 := by omega
    rw [hd, descent, if_pos (by omega),
      show digit k n j - (digit k n j - (s+1)) = s+1 by omega]
  next h =>
    rw [desc_zero _ _ _ _ _ _ _ _ (by omega : digit k n j - s ≤ t),
      desc_zero _ _ _ _ _ _ _ _ (by omega : digit k n j - (s+1) ≤ t), Int.add_zero]

theorem vert_sum (hg : Small (count k) G) (ha : a < prefixes k) (hi : i < size k)
    (j : Nat) (b : Bool) (hs : s ≤ 14) :
    let n := index k a i
    let t := nearDigit k n j b
    (lane (vertical k a G j b s) i : Int) + remCost G k n j t s =
      remCost G k n j t 0 + (s:Int) * lane G n := by
  induction s with
  | zero =>
    dsimp only
    rw [vertical, EdenStencil.lane_zero]
    simp
  | succ s ih =>
    specialize ih (by omega)
    dsimp only at ih ⊢
    rw [rem_succ G k (index k a i) j _ s] at ih
    rw [vertical, mass_lane (vertical_mass hg ha j b (by omega : s ≤ 14))
      (unit_mass (next_small hg ha j b hs)) (by omega) hi,
      pick_eq (neighbour_bound ha j b).1 (neighbour_bound ha j b).2 (tag_small ha j) hs hi,
      neighbour_lane ha hi, tag_eq ha hi, at_source G a hi]
    rw [Int.natCast_add, Int.natCast_succ, Int.add_mul, Int.one_mul]
    split
    next h =>
      rw [previous_eq G ha hi (by omega : s+1 ≤ digit k (index k a i) j)]
      rw [if_pos h, price, price] at ih
      omega
    next h =>
      rw [if_neg h] at ih
      omega

theorem vert_exact (hg : Small (count k) G) (ha : a < prefixes k) (hi : i < size k)
    (j : Nat) (b : Bool) :
    let n := index k a i
    let t := nearDigit k n j b
    (lane (vertical k a G j b (cut k)) i : Int) =
      descent (price G) k n (stride k j) (digit k n j) (price G k n) t (digit k n j) +
      (cut k : Int) * lane G n := by
  have h := vert_sum hg ha hi j b (cut_lt k).le
  dsimp only [remCost] at h
  rw [Nat.sub_eq_zero_of_le (digit_bound ..), descent, Int.add_zero, Nat.sub_zero] at h
  exact h

def LeaderOK (k a G j r i : Nat) : Prop :=
  digit k (index k a i) j = 0 →
    (lane (low (size k) r) i : Int) - 2^46 =
      (100 * price G k (lifted k (index k a i) - stride k j) + 58) / 59

def eastCost (G k n j : Nat) : Int :=
  if digit k n j = 0 then
    (100 * price G k (lifted k n - stride k j) + 58) / 59 - price G k n
  else
    let delta := price G k (n - stride k j) - price G k n
    if digit k n j = cut k then max 0 delta else delta

theorem east_exact (hg : Small (count k) G) (ha : a < prefixes k) (hi : i < size k)
    {r : Nat} (ok : LeaderOK k a G j r i) :
    (lane (east k a G j r) i : Int) = eastCost G k (index k a i) j + lane G (index k a i) := by
  rw [east_lane hg ha hi, eastCost]
  dsimp only
  have h := digit_bound k (index k a i) j
  by_cases hz : digit k (index k a i) j = 0
  · rw [if_neg (by omega), if_pos hz, ← ok hz, price]
    omega
  · rw [if_pos (by omega), if_neg hz,
      previous_eq G ha hi (by omega : 1 ≤ digit k (index k a i) j), Nat.one_mul]
    unfold price
    split <;> split <;> (try split) <;> omega

theorem row_exact (hg : Small (count k) G) (ha : a < prefixes k) (hi : i < size k)
    {r : Nat} (ok : LeaderOK k a G j r i) :
    let n := index k a i
    (lane (row k a G j r) i : Int) =
      EdenBaseFast.row (price G) k n (lifted k n) (price G k n) j +
        ((1+cut k+cut k : Nat) : Int) * lane G n := by
  dsimp only
  have h := cut_lt k
  have e := unit_mass (east_small hg ha j r)
  have f := vertical_mass hg ha j true h.le
  have l := vertical_mass hg ha j false h.le
  rw [row, mass_lane (mass_add e f (by omega)) l (by omega) hi, mass_lane e f (by omega) hi,
    Int.natCast_add, Int.natCast_add, east_exact hg ha hi ok, vert_exact hg ha hi,
    vert_exact hg ha hi]
  have zero := desc_zero (price G) k (index k a i) (stride k j) (digit k (index k a i) j)
    (price G k (index k a i)) (cut k) _ (digit_bound k (index k a i) j)
  unfold EdenBaseFast.row eastCost
  simp only [nearDigit, Bool.false_eq_true, if_false, if_true, Int.natCast_add,
    Int.natCast_one, Int.add_mul, Int.one_mul]
  by_cases h₁ : j < 5+k <;> by_cases h₂ : 0 < j <;> simp only [h₁,h₂,if_true,if_false,zero] <;> omega

theorem total_exact (hg : Small (count k) G) (ha : a < prefixes k) (hi : i < size k)
    {r : Nat → Nat} (hs : s ≤ 10) (ok : ∀ j < s, LeaderOK k a G j (r j) i) :
    let n := index k a i
    (lane (total k a G r s) i : Int) =
      sumRows (price G) k n (lifted k n) (price G k n) s +
        ((s*(1+cut k+cut k) : Nat) : Int) * lane G n := by
  dsimp only
  induction s with
  | zero => simp [total, lane, sumRows]
  | succ s ih =>
    have hm := mass_limit k hs
    rw [Nat.succ_mul] at hm
    rw [total, sumRows, mass_lane (total_mass hg ha r (by omega : s ≤ 10))
      (row_mass hg ha s _) (by omega) hi, Int.natCast_add, row_exact hg ha hi (ok s (Nat.lt_succ_self s)),
      ih (by omega) (fun j hj ↦ ok j (by omega))]
    simp only [Nat.succ_mul, Int.natCast_add, Int.add_mul]
    omega

end EdenBands
