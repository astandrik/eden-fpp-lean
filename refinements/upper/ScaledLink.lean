import Scaled

namespace Tight
open EdenUpper OAI.PlanarFPP
open WideGeo (target rate move adv arrival Slots item)
open EdenCap (State siteOf price Active UniqueTargets successor mem_active successor_eq unique_active)

def PriceOK (w len : ℕ) (groups dst : ℕ → ℕ) (m : ℕ) : Prop :=
  (4000000043 : ℤ) + ∑ j ∈ Finset.range len,
    (rate (groups j) m : ℤ) *
      (4 * (price (dst j) (move (groups j) m) : ℤ) -
        (if adv (groups j) then (1739813255 : ℤ) else 0) - 4 * (price w m : ℤ)) ≤ 0

def weightOf {S : Set ℕ} (i : State S) : ℤ := 4 * (price i.1.val i.2.val : ℤ)

variable {S : Set ℕ} {len : ℕ} {groups dst : ℕ → ℕ}

def WordOK (S : Set ℕ) (w : ℕ) : Prop :=
  ∃ len ≤ 32, ∃ groups dst : ℕ → ℕ,
    (∀ j < len, target (groups j) ≠ 0 → dst j ∈ S) ∧
    UniqueTargets len groups ∧
    (∀ j < len, ∀ m < 8, target (groups j) = 0 → rate (groups j) m = 0) ∧
    (∀ j < len, ∀ m < 8, Slots w (dst j) (groups j) m) ∧
    (∀ m < 8, PriceOK w len groups dst m)

theorem active_price (i : State S)
    (closed : ∀ j < len, target (groups j) ≠ 0 → dst j ∈ S)
    (zero : ∀ j < len, target (groups j) = 0 → rate (groups j) i.2.val = 0)
    (ok : PriceOK i.1.val len groups dst i.2.val) :
    4000000043 + ∑ j ∈ Active len groups, (rate (groups j) i.2.val : ℤ) *
      (weightOf (successor i groups dst j) -
       (if adv (groups j) then 1739813255 else 0) - weightOf i) ≤ 0 := by
  let term (j : ℕ) := (rate (groups j) i.2.val : ℤ) *
    (4 * (price (dst j) (move (groups j) i.2.val):ℤ) -
     (if adv (groups j) then 1739813255 else 0) - 4 * (price i.1.val i.2.val : ℤ))
  have hs : ∑ j ∈ Active len groups, term j = ∑ j ∈ Finset.range len, term j := by
    apply Finset.sum_filter_of_ne
    intro j hj ne he
    exact ne (by simp [term,zero _ (Finset.mem_range.mp hj) he])
  change 4000000043 + ∑ j ∈ Finset.range len, term j ≤ 0 at ok
  rw [← hs] at ok
  refine le_trans (add_le_add_right (le_of_eq (Finset.sum_congr rfl ?_)) _) ok
  intro j hj
  obtain ⟨hj₁,hj₂⟩ := mem_active.mp hj
  rw [successor_eq i groups dst j (closed j hj₁ hj₂)]
  rfl

theorem word_row (i : State S) (h : WordOK S i.1.val) :
    ∃ (s : Finset ℕ) (r : ℕ → ℕ) (dest : ℕ → State S) (flags : ℕ → Bool),
      GroupRow siteOf weightOf i s r dest flags := by
  obtain ⟨l,_,g,d,closed,unique,zero,slots,prices⟩ := h
  refine ⟨Active l g, fun j ↦ rate (g j) i.2.val, successor i g d, fun j ↦ adv (g j),
    groupRow_of_targets _ _ _ _ _ _ _ (fun j ↦ arrival (g j))
      (active_price i closed (fun j hj ↦ zero j hj _ i.2.isLt) (prices _ i.2.isLt))
      (unique_active unique) ?_⟩
  intro j hj
  obtain ⟨hj₁,hj₂⟩ := mem_active.mp hj
  rw [successor_eq i g d j (closed _ hj₁ hj₂)]
  exact slots j hj₁ _ i.2.isLt

theorem upper_of_words (S : Set ℕ) (hf : S.Finite) (hne : S.Nonempty)
    (h : ∀ w ∈ S, WordOK S w) :
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ≤ 1739813255/4000000043 := by
  let _ : Finite ↥S := hf.to_subtype
  let _ : Nonempty ↥S := hne.to_subtype
  exact upper_of_groups (σ := State S) (γ := ℕ) siteOf weightOf
    (fun i ↦ word_row i (h i.1.val i.1.property))

end Tight
#print axioms Tight.active_price
#print axioms Tight.upper_of_words
