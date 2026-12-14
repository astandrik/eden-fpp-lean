import CapGroups
import CapPrice
import GeoSites

/-! The finite states are actual packed word values with three activation bits.
Repeated values collapse to a single state. No target ID, ordering, or injectivity
of the source layout is needed. -/
namespace EdenCap
open EdenUpper OAI.PlanarFPP
open WideGeo (target rate move adv arrival Slots item)

def Active (len : ℕ) (g : ℕ → ℕ) : Finset ℕ :=
  (Finset.range len).filter fun j ↦ target (g j) ≠ 0

def UniqueTargets (len : ℕ) (g : ℕ → ℕ) : Prop :=
  ∀ j < len, ∀ l < len, target (g j) ≠ 0 → target (g l) ≠ 0 →
    arrival (g j) = arrival (g l) → j = l

def WordOK (S : Set ℕ) (w : ℕ) : Prop :=
  ∃ len ≤ 32, ∃ groups dst : ℕ → ℕ,
    (∀ j < len, target (groups j) ≠ 0 → dst j ∈ S) ∧
    UniqueTargets len groups ∧
    (∀ j < len, ∀ m < 8, target (groups j) = 0 → rate (groups j) m = 0) ∧
    (∀ j < len, ∀ m < 8, Slots w (dst j) (groups j) m) ∧
    (∀ m < 8, PriceOK w len groups dst m)

abbrev State (S : Set ℕ) := ↥S × Fin 8

def siteOf {S : Set ℕ} (i : State S) := WideGeo.sites i.1.val i.2.val

def weightOf {S : Set ℕ} (i : State S) : ℤ := price i.1.val i.2.val

/-- The fallback is never used in an active term. A null target does not have
to name a valid successor, even if its raw destination field is nonzero. -/
noncomputable def successor {S : Set ℕ} (i : State S) (groups dst : ℕ → ℕ) (j : ℕ) :
    State S := by
  classical
  exact if h : dst j ∈ S then
    (⟨dst j,h⟩, ⟨move (groups j) i.2.val, WideGeo.move_lt ..⟩) else i

variable {S : Set ℕ} {len : ℕ} {groups dst : ℕ → ℕ}

theorem mem_active {j : ℕ} :
    j ∈ Active len groups ↔ j < len ∧ target (groups j) ≠ 0 := by
  simp only [Active, Finset.mem_filter, Finset.mem_range]

theorem successor_eq (i : State S) (groups dst : ℕ → ℕ) (j : ℕ) (h : dst j ∈ S) :
    successor i groups dst j = (⟨dst j,h⟩, ⟨move (groups j) i.2.val, WideGeo.move_lt ..⟩) := by
  rw [successor, dif_pos h]

theorem unique_active (h : UniqueTargets len groups) :
    Function.Injective (fun j : ↥(Active len groups) ↦ arrival (groups j.val)) := by
  intro j l he
  obtain ⟨hj,hj'⟩ := mem_active.mp j.property
  obtain ⟨hl,hl'⟩ := mem_active.mp l.property
  exact Subtype.ext (h _ hj _ hl hj' hl' he)

/-- Dropping zero targets preserves the full signed sum, including all fills. -/
theorem active_price (i : State S)
    (closed : ∀ j < len, target (groups j) ≠ 0 → dst j ∈ S)
    (zero : ∀ j < len, target (groups j) = 0 → rate (groups j) i.2.val = 0)
    (ok : PriceOK i.1.val len groups dst i.2.val) :
    1000000000 + ∑ j ∈ Active len groups, (rate (groups j) i.2.val : ℤ) *
      (weightOf (successor i groups dst j) -
       (if adv (groups j) then 434953314 else 0) - weightOf i) ≤ 0 := by
  let term (j : ℕ) := (rate (groups j) i.2.val : ℤ) *
    ((price (dst j) (move (groups j) i.2.val):ℤ) -
     (if adv (groups j) then 434953314 else 0) - (price i.1.val i.2.val : ℤ))
  have hs : ∑ j ∈ Active len groups, term j = ∑ j ∈ Finset.range len, term j := by
    apply Finset.sum_filter_of_ne
    intro j hj ne he
    exact ne (by simp [term,zero _ (Finset.mem_range.mp hj) he])
  change 1000000000 + ∑ j ∈ Finset.range len, term j ≤ 0 at ok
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
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ≤ 434953314/1000000000 := by
  let _ : Finite ↥S := hf.to_subtype
  let _ : Nonempty ↥S := hne.to_subtype
  exact upper_of_groups (σ := State S) (γ := ℕ) siteOf weightOf
    (fun i ↦ word_row i (h i.1.val i.1.property))

variable {ι : Type}

/-- Source pages may overlap and even the page type need not be finite.
A 640-bit lane takes only finitely many distinct values. -/
def pageSet (src len : ι → ℕ) : Set ℕ :=
  {w | ∃ p i, i < len p ∧ Wide.Width.lane 639 (src p) i = w}

set_option exponentiation.threshold 1024 in
theorem finite_pages (src len : ι → ℕ) : (pageSet src len).Finite := by
  refine (Set.finite_Iio (2^640 : ℕ)).subset ?_
  rintro w ⟨p,i,_,rfl⟩
  exact Nat.mod_lt _ (Nat.two_pow_pos _)

theorem upper_of_pages (src len : ι → ℕ) (hne : ∃ p, 0 < len p)
    (h : ∀ p i, i < len p → WordOK (pageSet src len) (Wide.Width.lane 639 (src p) i)) :
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ≤ 434953314/1000000000 := by
  obtain ⟨p,hp⟩ := hne
  apply upper_of_words (pageSet src len) (finite_pages src len) ⟨_,p,0,hp,rfl⟩
  rintro w ⟨q,i,hi,rfl⟩
  exact h q i hi

theorem upper_of_range [Finite ι] [Nonempty ι] (src : ι → ℕ)
    (h : ∀ i, WordOK (Set.range src) (src i)) :
    actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ≤ 434953314/1000000000 := by
  apply upper_of_words (Set.range src) (Set.finite_range src) (Set.range_nonempty src)
  rintro _ ⟨i,rfl⟩
  exact h i

end EdenCap
