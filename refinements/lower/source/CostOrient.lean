import LowerCached

/-! Reflection of an equal-height pair exchanges its two costs and reflects its
receiving word. A single orientation is sufficient when R is even. -/
namespace EdenLower.IntScan.Split
open Blocks
open Quinn
variable {k t : ℕ} {x : Word k} {R g u : ITables}

theorem first_le (hx : Good x) : digit x 0 ≤ cut k := by
  rw [digit, dif_pos (by omega)]
  exact hx.1 _

theorem first_back (x : Word k) (t : ℕ) : digit (back x t) 0 = t := by
  simp [digit, back]

theorem back_twice (x : Word k) (t : ℕ) : back (back x t) (digit x 0) = x := by
  funext i
  rw [back]
  split
  next h =>
    rw [digit, dif_pos (by omega)]
    congr 1
    exact Fin.ext h.symm
  next h =>
    rw [digit, dif_pos (by omega), back, if_neg (by simp only; omega)]
    dsimp only
    rw [show 6+k-(6+k-i.val) = i.val by omega, digit, dif_pos i.isLt]

theorem group_reflect (x : Word k) (t : ℕ) :
    group (back x t) 0 (digit x 0) = rev (group x 0 t) := by
  funext j
  unfold rev group
  rw [Fin.val_rev]
  by_cases h : j.val = 6+k
  · rw [if_pos h, show 6+(k+1)-(j.val+1) = 0 by omega, if_neg (by omega), Nat.add_zero]
    rfl
  · have hj : j.val < 6+k := by omega
    rw [if_neg h]
    conv_lhs => rw [digit, dif_pos hj, back]
    dsimp only
    rw [show 6+(k+1)-(j.val+1) = 6+k-j.val by omega]
    by_cases hz : j.val = 0
    · simp [hz]
    · rw [if_neg hz, if_neg (by omega)]

def Even (R : ITables) : Prop :=
  ∀ k < 6, ∀ x : Word k, Good x → R k (rev x) = R k x

theorem bound_reflect (he : Even R) (hx : Good x) (t : ℕ) :
    bound6 R (back x t) 0 (digit x 0) = bound6 R x 0 t := by
  rw [bound6, bound6, group_reflect]
  split
  next h => exact he _ (by omega) _ (good_group x hx 0 t (.inl rfl))
  next => rfl

/-- Select the member of each reflection pair having the smaller score.
A tie keeps both orientations and therefore needs no unique-key hypothesis. -/
abbrev Score := ∀ k, Word k → ℕ
def leading : Score := fun _ x ↦ digit x 0
def lexical : Score := fun _ x ↦ addrMSB x
def middle : Score := fun k x ↦ addrMSB x % (cut k + 1)^(5+k)

def Equal (g R u : ITables) {k : ℕ} (x : Word k) (t : ℕ) : Prop :=
  cachedCost g u x t + cachedCost g u (back x t) (digit x 0) ≤ bound6 R x 0 t

def Oriented (s : Score) (g R u : ITables) (k : ℕ) : Prop :=
  ∀ x : Word k, Good x → ∀ t ≤ cut k, Good (back x t) →
    s k x ≤ s k (back x t) → Equal g R u x t

theorem equal_of_oriented {s : Score} (he : Even R) (test : Oriented s g R u k)
    (hx : Good x) (ht : t ≤ cut k) (hb : Good (back x t)) : Equal g R u x t := by
  rcases le_total (s k x) (s k (back x t)) with h | h
  · exact test _ hx _ ht hb h
  · have hh := test _ hb _ (first_le hx) (by rwa [back_twice]) (by rwa [back_twice])
    rwa [Equal, back_twice, first_back, bound_reflect he hx, add_comm] at hh

/-- Prefix-oriented pairs use all middle words only for (a,t)=(0,0).
For t>0 the middle must contain a zero. -/
theorem leading_order (x : Word k) (t : ℕ) :
    leading k x ≤ leading k (back x t) ↔ digit x 0 ≤ t := by
  rw [leading, leading, first_back]

theorem supported_back (hx : Good x) (ht : t ≤ cut k) :
    Good (back x t) ↔ t = 0 ∨ ∃ j, j.val ≠ 0 ∧ x j = 0 := by
  constructor
  · rintro ⟨_, j, hj⟩
    rw [back] at hj
    split at hj
    next => exact Or.inl hj
    next h =>
      rw [digit, dif_pos (by omega)] at hj
      exact Or.inr ⟨⟨6+k-j.val, by omega⟩, by dsimp; omega, hj⟩
  · intro h
    constructor
    · intro i
      rw [back]
      split
      · exact ht
      · rw [digit, dif_pos (by omega)]
        exact hx.1 _
    · rcases h with rfl | ⟨j,hj,hz⟩
      · exact ⟨⟨0, by omega⟩, by simp [back]⟩
      · refine ⟨⟨6+k-j.val, by omega⟩, ?_⟩
        rw [back]
        dsimp only
        rw [if_neg (by omega), show 6+k-(6+k-j.val) = j.val by omega, digit, dif_pos j.isLt]
        exact hz

end EdenLower.IntScan.Split
