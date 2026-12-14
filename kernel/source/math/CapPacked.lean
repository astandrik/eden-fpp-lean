import CapLink

/-! Any consecutive subvector is checked in its own local numbering.
No agreement of row witnesses across equal source values is required. -/
namespace EdenCap
open WideGeo (item)
set_option exponentiation.threshold 1024

def slice (x offset n : ℕ) := (x >>> (640*offset)) % 2^(640*n)

def Series (S : Set ℕ) (n src : ℕ) : Prop :=
  ∀ i < n, WordOK S (item src i)

variable {S : Set ℕ} {x i n : ℕ}

theorem low_item (x : ℕ) (hi : i < n) :
    item (x % 2^(640*n)) i = item x i := by
  change ((x % 2^(640*n)) >>> (640*i)) % 2^640 = (x >>> (640*i)) % 2^640
  have div : (2:ℕ)^(640*i) * 2^640 ∣ 2^(640*n) := by
    rw [← Nat.pow_add]
    exact Nat.pow_dvd_pow _ (by omega)
  rw [Nat.shiftRight_eq_div_pow, Nat.shiftRight_eq_div_pow,
    ← Nat.mod_mul_right_div_self, ← Nat.mod_mul_right_div_self x,
    Nat.mod_mod_of_dvd _ div]

theorem slice_item (x a : ℕ) (hi : i < n) :
    item (slice x a n) i = item x (a+i) := by
  rw [slice, low_item _ hi]
  change ((x >>> (640*a)) >>> (640*i)) % 2^640 = (x >>> (640*(a+i))) % 2^640
  rw [Nat.mul_add, Nat.shiftRight_add]

theorem Series.sub {a m : ℕ} (h : Series S n x) (le : a+m ≤ n) :
    Series S m (slice x a m) := by
  intro j hj
  rw [slice_item _ _ hj]
  exact h _ (by omega)

theorem Series.join {m r : ℕ}
    (h : ∀ j < r, Series S m (slice x (j*m) m)) : Series S (r*m) x := by
  intro i hi
  have pos : 0 < m := Nat.pos_of_ne_zero (by intro e; simp [e] at hi)
  have ho : i/m < r := (Nat.div_lt_iff_lt_mul pos).mpr hi
  have k := Nat.mod_lt i pos
  have he := h _ ho _ k
  rwa [slice_item x _ k, Nat.mul_comm (i/m), Nat.div_add_mod] at he

theorem Series.join2 (h0 : Series S 1024 (slice x 0 1024))
    (h1 : Series S 1024 (slice x 1024 1024)) : Series S 2048 x := by
  apply Series.join (m := 1024) (r := 2)
  intro j hj
  interval_cases j
  · exact h0
  · exact h1

theorem Series.join4 (h0 : Series S 512 (slice x 0 512))
    (h1 : Series S 512 (slice x 512 512))
    (h2 : Series S 512 (slice x 1024 512))
    (h3 : Series S 512 (slice x 1536 512)) : Series S 2048 x := by
  apply Series.join (m := 512) (r := 4)
  intro j hj
  interval_cases j
  · exact h0
  · exact h1
  · exact h2
  · exact h3

/-- Apply the exact same slicing operation to every column. -/
def columns (data : ℕ → ℕ) (offset n : ℕ) : ℕ → ℕ := fun j ↦ slice (data j) offset n

theorem column_item (data : ℕ → ℕ) (a j : ℕ) (hi : i < n) :
    item (columns data a n j) i = item (data j) (a+i) := slice_item _ _ hi

/-- Several independent sources of local proofs may cover a block.
The intervals may overlap. Only one witness is used at each covered index. -/
theorem Series.cover
    (h : ∀ i < n, ∃ a len, a ≤ i ∧ i < a+len ∧ Series S len (slice x a len)) :
    Series S n x := by
  intro i hi
  obtain ⟨a,len,h₁,h₂,ok⟩ := h i hi
  have hit : i-a < len := by omega
  have hrow := ok _ hit
  rwa [slice_item _ _ hit, Nat.add_sub_of_le h₁] at hrow

end EdenCap
