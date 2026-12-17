import FitWallPacked
import RectCore

/-! Decoding signed coefficients whose absolute values are strictly below
the midpoint of a 256-bit digit. Testing each low residue first prevents
a negative digit from borrowing across a packed boundary. -/
namespace EdenFitted
set_option autoImplicit false
set_option maxHeartbeats 2400000
set_option maxRecDepth 8192

def series (n : ℕ) (f : ℕ → ℤ) : ℤ :=
  ∑ k ∈ Finset.range n, (f k * (2:ℤ)^(256*k))

def grid (n : ℕ) (f : ℕ → ℕ → ℤ) : ℤ :=
  ∑ j ∈ Finset.range n, ∑ i ∈ Finset.range n,
    (f i j * (2:ℤ)^(256*i) * (2:ℤ)^((256*n)*j))

private theorem decode_pw (k n : ℕ) : FittedInt.pw k n = (2:ℤ)^(k*n) := by
  simp [FittedInt.pw, Nat.shiftLeft_eq]

private theorem decode_head (n : ℕ) (f : ℕ → ℤ) :
    series (n+1) f = f 0 + (2:ℤ)^256 * series n (fun j => f (j+1)) := by
  unfold series
  rw [Finset.sum_range_succ', Finset.mul_sum]
  simp only [Nat.mul_zero, pow_zero, mul_one]
  rw [add_comm]
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  rw [Nat.mul_succ, pow_add]
  ring


private theorem decode_geom (n : ℕ) :
    (2:ℤ)^(256*n) - 1 = series n (fun _ => 1) * ((2:ℤ)^256 - 1) := by
  induction n with
  | zero => simp [series]
  | succ n ih =>
    rw [decode_head, Nat.mul_succ, pow_add]
    calc
      _ = ((2:ℤ)^(256*n) - 1) * (2:ℤ)^256 + ((2:ℤ)^256 - 1) := by ring
      _ = _ := by rw [ih]; ring

theorem repeated_series (n : ℕ) : FittedInt.repeated n = series n (fun _ => 1) := by
  unfold FittedInt.repeated
  rw [decode_pw]
  have one : FittedInt.pw FittedInt.radix 1 = (2:ℤ)^256 := by decide
  rw [one, FittedInt.radix, decode_geom, Int.mul_ediv_cancel _ (by decide)]

private theorem decode_cover (n : ℕ) :
    FittedInt.cover (n+1) = (2:ℕ)^255 - 1 + 2^256 * FittedInt.cover n := by
  have pos : 0 ≤ series n (fun _ => 1) := by
    unfold series
    apply Finset.sum_nonneg
    intro i _
    positivity
  have one : FittedInt.pw (FittedInt.radix - 1) 1 = (2:ℤ)^255 := by decide
  unfold FittedInt.cover
  rw [one, repeated_series, repeated_series, decode_head, add_mul, one_mul, mul_assoc]
  have nonneg : 0 ≤ (2:ℤ)^255 - 1 := by decide
  have more : 0 ≤ (2:ℤ)^256 := by decide
  rw [Int.toNat_add nonneg (mul_nonneg more (mul_nonneg pos nonneg)),
      Int.toNat_mul more (mul_nonneg pos nonneg)]
  rfl

private theorem decode_split {n : ℕ} (x y : ℤ) (mag : |x| < (2:ℤ)^255)
    (ok : FittedInt.good (n+1) (x + (2:ℤ)^256*y) = true) :
    0 ≤ x ∧ FittedInt.good n y = true := by
  have first : FittedInt.cover (n+1) % 2^256 = 2^255-1 := by
    rw [decode_cover, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by decide)]
  have rest : FittedInt.cover (n+1) / 2^256 = FittedInt.cover n := by
    rw [decode_cover, Nat.add_mul_div_left _ _ (by decide), Nat.div_eq_of_lt (by decide),
        Nat.zero_add]
  rw [FittedInt.good, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at ok
  have lo := congrArg (fun z : ℕ => z % 2^256) ok.2
  rw [Nat.and_mod_two_pow, first] at lo
  have hi := congrArg (fun z : ℕ => z / 2^256) ok.2
  rw [Nat.and_div_two_pow, rest] at hi
  have hw : (x + (2:ℤ)^256*y).toNat % 2^256 ≤ 2^255-1 :=
    le_trans (le_of_eq lo.symm) Nat.and_le_right
  have ht : 0 ≤ x ∧ 0 ≤ y ∧ (x + (2:ℤ)^256*y).toNat / 2^256 = y.toNat := by
    have h := abs_lt.mp mag
    have ok' := ok.1
    omega
  rw [ht.2.2] at hi
  refine ⟨ht.1, ?_⟩
  rw [FittedInt.good, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  exact ⟨ht.2.1, hi⟩

theorem series_nonneg {n : ℕ} (f : ℕ → ℤ) (mag : ∀ i < n, |f i| < (2:ℤ)^255)
    (ok : FittedInt.good n (series n f) = true) : ∀ i < n, 0 ≤ f i := by
  induction n generalizing f with
  | zero => simp
  | succ n ih =>
    rw [decode_head] at ok
    obtain ⟨first, rest⟩ := decode_split _ _ (mag 0 (by omega)) ok
    intro i hi
    cases i with
    | zero => exact first
    | succ i =>
      exact ih (fun j => f (j+1)) (fun j hj => mag (j+1) (by omega)) rest i (by omega)

private theorem decode_blocks (n : ℕ) (hn : 0 < n) (f : ℕ → ℕ → ℤ) (k : ℕ) :
    (∑ j ∈ Finset.range k, ∑ i ∈ Finset.range n,
      (f i j * (2:ℤ)^(256*i) * (2:ℤ)^((256*n)*j))) =
    series (n*k) (fun t => f (t%n) (t/n)) := by
  induction k with
  | zero => simp [series]
  | succ j ih =>
    rw [Finset.sum_range_succ, ih, Nat.mul_succ]
    unfold series
    rw [Finset.sum_range_add]
    congr 1
    apply Finset.sum_congr rfl
    intro i hi
    have lt := Finset.mem_range.mp hi
    dsimp only
    rw [Nat.add_comm (n*j) i, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt lt,
        Nat.add_mul_div_left _ _ hn, Nat.div_eq_of_lt lt, Nat.zero_add,
        show 256*(i+n*j) = 256*i + 256*n*j by ring, pow_add, mul_assoc]

theorem grid_nonneg {n : ℕ} (f : ℕ → ℕ → ℤ)
    (mag : ∀ i < n, ∀ j < n, |f i j| < (2:ℤ)^255)
    (ok : FittedInt.good (n*n) (grid n f) = true) : ∀ i < n, ∀ j < n, 0 ≤ f i j := by
  by_cases hzero : n = 0
  · subst n
    simp
  have hn : 0 < n := Nat.pos_of_ne_zero hzero
  rw [grid, decode_blocks n hn f n] at ok
  have got := series_nonneg (fun t => f (t%n) (t/n))
    (fun k hk => mag _ (Nat.mod_lt k hn) _ ((Nat.div_lt_iff_lt_mul hn).mpr hk)) ok
  intro i hi j hj
  have bound : i+n*j < n*n := calc
    _ < n+n*j := Nat.add_lt_add_right hi _
    _ = n*(j+1) := by ring
    _ ≤ n*n := Nat.mul_le_mul_left n hj
  have atIndex := got _ bound
  rw [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hi, Nat.add_mul_div_left _ _ hn,
      Nat.div_eq_of_lt hi, Nat.zero_add] at atIndex
  exact atIndex

end EdenFitted

#print axioms EdenFitted.series_nonneg
#print axioms EdenFitted.grid_nonneg
#print axioms EdenFitted.repeated_series
