import CapPacked
import GeoRates
import GeoSeparate

/-! Composition of column checks. Prices, geometry and membership apply to exactly
the same n source lanes and the same sequence of at most 32 group columns. -/
namespace EdenCap
open WideGeo (target rate item Slots check separate)

def rowAt (x : ℕ → ℕ) (i j : ℕ) : ℕ := item (x j) i

def Closed (S : Set ℕ) (n : ℕ) (groups dst : ℕ → ℕ) (len : ℕ) : Prop :=
  ∀ j < len, ∀ i < n, target (item (groups j) i) ≠ 0 → item (dst j) i ∈ S

def Charged (n src : ℕ) (groups dst : ℕ → ℕ) (len : ℕ) : Prop :=
  ∀ i < n, ∀ m < 8, PriceOK (item src i) len (rowAt groups i) (rowAt dst i) m

def Transfers (n src : ℕ) (groups dst : ℕ → ℕ) (len : ℕ) : Prop :=
  ∀ j < len, ∀ i < n, ∀ m < 8, Slots (item src i) (item (dst j) i) (item (groups j) i) m

variable {S : Set ℕ} {n src len : ℕ} {groups dst : ℕ → ℕ}

theorem unique_of_columns (hs : separate n len groups = true)
    (hg : ∀ j < len, check n src (dst j) (groups j) = true)
    {i : ℕ} (hi : i < n) : UniqueTargets len (rowAt groups i) := by
  intro j hj l hl liveJ liveL eq
  have oneJ := (WideGeo.good_item (hg j hj) hi).single liveJ
  have oneL := (WideGeo.good_item (hg l hl) hi).single liveL
  exact WideGeo.separate_ok hs i hi j hj l hl liveJ (WideGeo.target_of_arrival oneJ oneL eq)

theorem of_columns (hlen : len ≤ 32) (hc : Closed S n groups dst len)
    (hs : separate n len groups = true)
    (hg : ∀ j < len, check n src (dst j) (groups j) = true)
    (ht : Transfers n src groups dst len) (hp : Charged n src groups dst len) :
    Series S n src := by
  intro i hi
  refine ⟨len, hlen, rowAt groups i, rowAt dst i, fun j hj ↦ hc j hj i hi,
    unique_of_columns hs hg hi, ?_, fun j hj ↦ ht j hj i hi, hp i hi⟩
  intro j hj m _ zero
  exact WideGeo.zero_rate (hg j hj) hi zero

/-- All lanes may use the same membership proof, independently of target activity. -/
theorem Closed.of_all (h : ∀ j < len, ∀ i < n, item (dst j) i ∈ S) :
    Closed S n groups dst len := fun j hj i hi _ ↦ h j hj i hi

/-- Restrict a proved routing fact to a smaller local numbering. -/
theorem Closed.sub {m a : ℕ} (h : Closed S n groups dst len) (ha : a+m ≤ n) :
    Closed S m (columns groups a m) (columns dst a m) len := by
  intro j hj i hi live
  rw [column_item _ _ _ hi] at live ⊢
  exact h _ hj _ (by omega) live

/-- Price facts can likewise be proved on a full block or on a slice. -/
theorem Charged.sub {m a : ℕ} (h : Charged n src groups dst len) (ha : a+m ≤ n) :
    Charged m (slice src a m) (columns groups a m) (columns dst a m) len := by
  intro i hi
  have hg (x : ℕ → ℕ) : rowAt (columns x a m) i = rowAt x (a+i) :=
    funext (fun j ↦ column_item x a j hi)
  rw [slice_item _ _ hi, hg, hg]
  exact h _ (by omega)

end EdenCap
