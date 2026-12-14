import CostBands

/-! A separate conclusion for equal maxima at width eleven. This proof retains
the stronger signed value before the general cap comparison forgets it. -/
namespace Quinn7463
open EdenBaseFast EdenLowWire
open EdenLower (Word Good back)
open EdenLower.IntScan.Blocks (tableMSB addrMSB cachedCost_eq Bases)
open EdenLower.IntScan.Split (UpperBases exactBase cached_le first_le first_back back_twice)
open Quinn
set_option maxHeartbeats 1500000

theorem equal_of_bands {g R u : Data} (h : Bands g R u 5) :
    ∀ t ≤ cut 5, ∀ n < count 5, valid 5 n = true → digit 5 n 0 ≤ t →
    valid 5 (flip 5 n t) = true →
    rim g u 5 n t + rim g u 5 (flip 5 n t) (digit 5 n 0) ≤ -42 := by
  intro t ht n hn hv ha hb
  have test := h t ht _ ha _ (Nat.mod_lt n (stride_pos 5 0))
    (middle_support (by decide) hn hv ht hb)
  rw [← flip_bands 5 (digit 5 n 0), split_address hn, equalCap, if_pos rfl] at test
  exact test

theorem same_of_bands (g f R u : Data)
    (hu : ∀ n < count 5, valid 5 n = true → base 13728492 g f R 5 n ≤ u 5 n)
    (h : Bands g R u 5) : ∀ x : Word 5, Good x → ∀ t ≤ EdenLower.cut 5, Good (back x t) →
    same6 (pad6 (tableMSB g)) (pad6 (tableMSB f)) (pad6 (tableMSB R)) x t ≤ -42 := by
  have hk : 5 < (6:ℕ) := by decide
  have up : UpperBases (tableMSB g) (tableMSB f) (tableMSB R) (tableMSB u) 5 := by
    intro x hx
    obtain ⟨hn, hv⟩ := good_input hk hx
    have e := hu _ hn hv
    rw [base_ok correct_rate g f R hk hx] at e
    exact e
  have bases : Bases (tableMSB g) (tableMSB f) (tableMSB R)
      (exactBase (tableMSB g) (tableMSB f) (tableMSB R)) 5 := fun _ _ ↦ rfl
  have ordered (x : Word 5) (hx : Good x) (t : ℕ) (ht : t ≤ EdenLower.cut 5)
      (hb : Good (back x t)) (ha : EdenLower.digit x 0 ≤ t) :
      same6 (pad6 (tableMSB g)) (pad6 (tableMSB f)) (pad6 (tableMSB R)) x t ≤ -42 := by
    obtain ⟨hn, hv⟩ := good_input hk hx
    have e := equal_of_bands h t (by rwa [cut_ok]) _ hn hv
      (by rwa [digit_nat hx (by omega)]) (by rw [flip_eq hx]; exact (good_input hk hb).2)
    rw [flip_eq hx, digit_nat hx (by omega), rim_eq g u hx, rim_eq g u hb] at e
    have le := (add_le_add (cached_le up hx t) (cached_le up hb (EdenLower.digit x 0))).trans e
    rw [cachedCost_eq hk bases hx, cachedCost_eq hk bases hb] at le
    exact le
  intro x hx t ht hb
  rcases le_total (EdenLower.digit x 0) t with ha | ha
  · exact ordered x hx t ht hb ha
  · have e := ordered (back x t) hb _ (first_le hx) (by rwa [back_twice]) (by rwa [first_back])
    rwa [same6, back_twice, first_back, add_comm] at e

end Quinn7463
#print axioms Quinn7463.same_of_bands
