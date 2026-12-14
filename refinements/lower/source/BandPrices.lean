import BandDigits

/-! No packed carry can reach an adjacent result. Each component is either a selected
price or the price at the current address. -/
namespace EdenBands
open EdenBaseFast Wide

variable {n x y h l s i k a G j r u v : Nat}

theorem pick_small (hx : Small n x) (hc : x < 2^(80*n)) (hy : Small n y)
    (hs : s ≤ 14) (hh : Small n h) (hl : Small n l) : Small n (pick n s x y h l) := by
  intro i hi
  rw [pick_eq hx hc hy hs hi]
  split
  · exact hh _ hi
  · exact hl _ hi

theorem clean_zero (n : Nat) : 0 < 2^(80*n) := Nat.two_pow_pos _

theorem east_small (hg : Small (count k) G) (ha : a < prefixes k) (j r : Nat) :
    Small (size k) (east k a G j r) := by
  let v := source_small hg ha
  have p := previous_small hg ha j 1
  have t := tag_small ha j
  have z := small_zero (size k)
  have c := clean_zero (size k)
  have sat := pick_small v (trim_lt _ _) p (by decide : 0 ≤ 14) p v
  have e := pick_small z c t (cut_lt k).le sat p
  exact pick_small z c t (by decide : 1 ≤ 14) e (low_small _ _)

theorem east_lane (hg : Small (count k) G) (ha : a < prefixes k) (hi : i < size k)
    (j r : Nat) :
    lane (east k a G j r) i =
      let d := digit k (index k a i) j
      let g := lane G (index k a i)
      let p := lane (previous k a G j 1) i
      if 1 ≤ d then (if cut k ≤ d then (if g ≤ p then p else g) else p)
      else lane (low (size k) r) i := by
  have ts := tag_small ha j
  have z := small_zero (size k)
  have c := clean_zero (size k)
  rw [east]
  dsimp only
  rw [pick_eq z c ts (by decide : 1 ≤ 14) hi, pick_eq z c ts (cut_lt k).le hi,
    pick_eq (source_small hg ha) (trim_lt _ _) (previous_small hg ha j 1)
      (by decide : 0 ≤ 14) hi, tag_eq ha hi, at_source G a hi, EdenStencil.lane_zero]
  simp only [Nat.zero_add, Nat.add_zero]

def nearDigit (k n j : Nat) (right : Bool) : Nat :=
  if right then
    if j < 5+k then digit k n (j+1) else cut k
  else
    if 0 < j then digit k n (j-1) else cut k

theorem neighbour_lane (ha : a < prefixes k) (hi : i < size k) (j : Nat) (b : Bool) :
    lane (neighbour k a j b) i = nearDigit k (index k a i) j b := by
  have h := cut_lt k
  unfold neighbour nearDigit
  split <;> split
  · exact tag_eq ha hi _
  · exact lane_splat (by omega) hi
  · exact tag_eq ha hi _
  · exact lane_splat (by omega) hi

theorem neighbour_bound (ha : a < prefixes k) (j : Nat) (b : Bool) :
    Small (size k) (neighbour k a j b) ∧ neighbour k a j b < 2^(80 * size k) := by
  have h := cut_lt k
  have h₀ : cut k < lim := by unfold lim; omega
  have h₁ : cut k < 2^80 := by omega
  unfold neighbour
  split <;> split
  · exact ⟨tag_small ha _, tag_clean ha _⟩
  · exact ⟨small_splat h₀ _, (Rep.const _ h₁).small⟩
  · exact ⟨tag_small ha _, tag_clean ha _⟩
  · exact ⟨small_splat h₀ _, (Rep.const _ h₁).small⟩

def Mass (n x r : Nat) : Prop := ∀ j < n, lane x j ≤ r * lim

theorem unit_mass (hx : Small n x) : Mass n x 1 :=
  fun i hi ↦ by rw [Nat.one_mul]; exact (hx i hi).le

theorem mass_zero (n : Nat) : Mass n 0 0 := by
  intro i _
  rw [EdenStencil.lane_zero, Nat.zero_mul]

theorem mass_lane (hx : Mass n x u) (hy : Mass n y v) (hs : u+v ≤ 1000)
    (hi : i < n) : lane (x+y) i = lane x i + lane y i := by
  apply lane_add _ hi
  intro j hj
  have a : lane x j ≤ u * 2^47 := hx j hj
  have b : lane y j ≤ v * 2^47 := hy j hj
  omega

theorem mass_add (hx : Mass n x u) (hy : Mass n y v) (hs : u+v ≤ 1000) :
    Mass n (x+y) (u+v) := by
  intro i hi
  rw [mass_lane hx hy hs hi, Nat.add_mul]
  exact Nat.add_le_add (hx i hi) (hy i hi)

theorem next_small (hg : Small (count k) G) (ha : a < prefixes k) (j : Nat)
    (b : Bool) (hs : s ≤ 14) :
    Small (size k) (pick (size k) s (neighbour k a j b) (tag k a j)
      (previous k a G j s) (source k a G)) :=
  pick_small (neighbour_bound ha j b).1 (neighbour_bound ha j b).2 (tag_small ha j) hs
    (previous_small hg ha j s) (source_small hg ha)

theorem vertical_mass (hg : Small (count k) G) (ha : a < prefixes k) (j : Nat) (b : Bool)
    (hs : s ≤ 14) : Mass (size k) (vertical k a G j b s) s := by
  induction s with
  | zero => exact mass_zero _
  | succ s ih =>
    exact mass_add (ih (by omega)) (unit_mass (next_small hg ha j b hs)) (by omega)

theorem row_mass (hg : Small (count k) G) (ha : a < prefixes k) (j r : Nat) :
    Mass (size k) (row k a G j r) (1+cut k+cut k) := by
  have h := cut_lt k
  exact mass_add (mass_add (unit_mass (east_small hg ha j r))
    (vertical_mass hg ha j true h.le) (by omega)) (vertical_mass hg ha j false h.le) (by omega)

theorem mass_limit (k : Nat) (hm : s ≤ 11) : s * (1+cut k+cut k) ≤ 297 := by
  have h := cut_lt k
  exact Nat.mul_le_mul hm (by omega : 1+cut k+cut k ≤ 27)

theorem total_mass (hg : Small (count k) G) (ha : a < prefixes k) (r : Nat → Nat)
    (hs : s ≤ 11) : Mass (size k) (total k a G r s) (s*(1+cut k+cut k)) := by
  induction s with
  | zero => rw [Nat.zero_mul]; exact mass_zero _
  | succ s ih =>
    have h := mass_limit k hs
    rw [Nat.succ_mul] at h ⊢
    exact mass_add (ih (by omega)) (row_mass hg ha s _) (by omega)

end EdenBands
