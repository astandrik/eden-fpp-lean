import CostOrient
import CostTail

/-! Sufficient conditions for the original checkAll6. Prefixes and positive gaps are
independent test families. Only one global lower bound6 on R is required per level. -/
namespace EdenLower.IntScan.Split
open Blocks
open Quinn

def Header (g f R : ITables) {k : ℕ} (x : Word k) : Prop :=
  g k (rev x) = g k x ∧ f k (rev x) = -f k x ∧ R k (rev x) = R k x ∧ lowerZ k ≤ g k x ∧ g k x ≤ upperZ k

theorem checkAll_of_exact (g f R u : ITables) (s : Score)
    (tips : ∀ k < 6, checkTip6 g f R k = true)
    (bases : ∀ k < 6, Bases g f R u k)
    (rows : ∀ k < 6, ∀ x : Word k, Good x → Header g f R x)
    (cells : ∀ k < 6, cellMin k ≤ cell R k)
    (equal : ∀ k < 6, Oriented s g R u k)
    (gaps : ∀ k < 6, ∀ m, 0 < m → m ≤ EdenBaseFast.stop k → ∀ x : Word k, Good x → Gap g R u x m) :
    checkAll6 g f R = true := by
  apply (checkAll_iff6 ..).mpr
  refine ⟨tips, ?_⟩
  have he : Even R := fun k hk x hx ↦ (rows k hk x hx).2.2.1
  intro k hk x hx
  obtain ⟨hg, hf, hR, hfloor, hceiling⟩ := rows k hk x hx
  have hc : ceilingZ k ≤ cell R k :=
    (constants ⟨k, hk⟩).1.trans (cells k hk)
  simp only [checkWord6, (valid_iff _).mpr hx, if_true, Bool.and_eq_true, decide_eq_true_eq,
    List.all_eq_true, List.mem_range]
  refine ⟨⟨hg, hf, hR, ⟨?_, ?_⟩, ?_⟩, ?_, ?_⟩
  · rwa [pad_good6 g hk hx]
  · rwa [pad_good6 g hk hx]
  · rwa [← bound_unpad R hx _ _ (.inr rfl), cell_eq R hk x (gaps_info6 k hk).2.1]
  · intro t ht
    split
    next hv =>
      have hb := (valid_iff _).mp hv
      have hh := equal_of_oriented he (equal k hk) hx (Nat.le_of_lt_succ ht) hb
      rw [Equal, cachedCost_eq hk (bases k hk) hx, cachedCost_eq hk (bases k hk) hb,
        bound_unpad R hx _ _ (.inl rfl)] at hh
      exact decide_eq_true hh
    next => rfl
  · intro i hi
    exact different_of_gap hk (bases k hk) hx
      (through_tail hk hfloor (cells k hk) (tip_eq hk (bases k hk) (tips k hk))
        (fun m hp hd ↦ gaps k hk m hp hd x hx) (Nat.succ_pos i) hi)

/-- An upper price is sufficient, even when the exact tip uses a smaller base. -/
def UpperBases (g f R u : ITables) (k : ℕ) : Prop :=
  ∀ x : Word k, Good x → cost6 (pad6 g) (pad6 f) (pad6 R) k x (cut k) ≤ u k x

def exactBase (g f R : ITables) : ITables := fun k x ↦
  cost6 (pad6 g) (pad6 f) (pad6 R) k x (cut k)

variable {k : ℕ} {x : Word k} {g f R u : ITables}

theorem cached_le (hu : UpperBases g f R u k) (hx : Good x) (t : ℕ) :
    cachedCost g (exactBase g f R) x t ≤ cachedCost g u x t :=
  add_le_add_left (hu x hx) _

/-- Only the first cost6 uses u. The discounts are independent of this witness. -/
theorem state_le (hu : UpperBases g f R u k) (hx : Good x) (m : ℕ) :
    (state g (exactBase g f R) x m).1 = (state g u x m).1 ∧
    (state g (exactBase g f R) x m).2 ≤ (state g u x m).2 := by
  induction m with
  | zero => exact ⟨rfl, cached_le hu hx 0⟩
  | succ m ih =>
    rw [state, state, advance, advance]
    dsimp only
    omega

theorem equal_le {s : Score} (hu : UpperBases g f R u k) (h : Oriented s g R u k) :
    Oriented s g R (exactBase g f R) k := by
  intro x hx t ht hb hs
  exact (add_le_add (cached_le hu hx t) (cached_le hu hb _)).trans (h x hx t ht hb hs)

theorem gap_le {m : ℕ} (hu : UpperBases g f R u k) (hx : Good x) (h : Gap g R u x m) :
    Gap g R (exactBase g f R) x m :=
  (add_le_add (add_le_add (state_le hu hx m).2 (cached_le hu (good_high x m) _))
    (le_refl _)).trans h

theorem checkAll_of_split (g f R u : ITables) (s : Score)
    (tips : ∀ k < 6, checkTip6 g f R k = true)
    (bases : ∀ k < 6, UpperBases g f R u k)
    (rows : ∀ k < 6, ∀ x : Word k, Good x → Header g f R x)
    (cells : ∀ k < 6, cellMin k ≤ cell R k)
    (equal : ∀ k < 6, Oriented s g R u k)
    (gaps : ∀ k < 6, ∀ m, 0 < m → m ≤ EdenBaseFast.stop k → ∀ x : Word k, Good x → Gap g R u x m) :
    checkAll6 g f R = true :=
  checkAll_of_exact g f R (exactBase g f R) s tips (fun _ _ _ _ ↦ rfl) rows cells
    (fun k hk ↦ equal_le (bases k hk) (equal k hk))
    (fun k hk m hp hd x hx ↦ gap_le (bases k hk) hx (gaps k hk m hp hd x hx))

end EdenLower.IntScan.Split
