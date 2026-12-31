import Q7TInteger

/-! A signed lane narrower than half its radix cannot make an invisible borrow.
The series stores all 101 probes of a marked, translated input in one natural. -/
namespace EdenQuad.Packet
set_option autoImplicit false
set_option maxHeartbeats 3600000
set_option maxRecDepth 15000
set_option exponentiation.threshold 400000

def radix : Nat := 1536

def pw (k : Nat) (i : Int) : Int := ((1 : Nat) <<< (k*i.toNat) : Nat)

def repeated (n : Nat) : Int := (pw radix n - 1) / (pw radix 1 - 1)
def cover (n : Nat) : Nat := (repeated n * (pw (radix-1) 1 - 1)).toNat
def good (n : Nat) (val : Int) : Bool :=
  decide (0 ≤ val) && ((val.toNat &&& cover n) == val.toNat)

def series (n : ℕ) (f : ℕ → ℤ) : ℤ :=
  ∑ k ∈ Finset.range n, (f k * (2:ℤ)^(1536*k))

def grid (n : ℕ) (f : ℕ → ℕ → ℤ) : ℤ :=
  ∑ j ∈ Finset.range n, ∑ i ∈ Finset.range n,
    (f i j * (2:ℤ)^(1536*i) * (2:ℤ)^((1536*n)*j))

private theorem decode_pw (k n : ℕ) : pw k n = (2:ℤ)^(k*n) := by
  simp [pw, Nat.shiftLeft_eq]

private theorem decode_head (n : ℕ) (f : ℕ → ℤ) :
    series (n+1) f = f 0 + (2:ℤ)^1536 * series n (fun j => f (j+1)) := by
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
    (2:ℤ)^(1536*n) - 1 = series n (fun _ => 1) * ((2:ℤ)^1536 - 1) := by
  induction n with
  | zero => simp [series]
  | succ n ih =>
    rw [decode_head, Nat.mul_succ, pow_add]
    calc
      _ = ((2:ℤ)^(1536*n) - 1) * (2:ℤ)^1536 + ((2:ℤ)^1536 - 1) := by ring
      _ = _ := by rw [ih]; ring

theorem repeated_series (n : ℕ) : repeated n = series n (fun _ => 1) := by
  unfold repeated
  rw [decode_pw]
  have one : pw radix 1 = (2:ℤ)^1536 := by decide
  rw [one, radix, decode_geom, Int.mul_ediv_cancel _ (by decide)]

private theorem decode_cover (n : ℕ) :
    cover (n+1) = (2:ℕ)^1535 - 1 + 2^1536 * cover n := by
  have pos : 0 ≤ series n (fun _ => 1) := by
    unfold series
    apply Finset.sum_nonneg
    intro i _
    positivity
  have one : pw (radix - 1) 1 = (2:ℤ)^1535 := by decide
  unfold cover
  rw [one, repeated_series, repeated_series, decode_head, add_mul, one_mul, mul_assoc]
  have nonneg : 0 ≤ (2:ℤ)^1535 - 1 := by decide
  have more : 0 ≤ (2:ℤ)^1536 := by decide
  rw [Int.toNat_add nonneg (mul_nonneg more (mul_nonneg pos nonneg)),
      Int.toNat_mul more (mul_nonneg pos nonneg)]
  rfl

private theorem decode_split {n : ℕ} (x y : ℤ) (mag : |x| < (2:ℤ)^1535)
    (ok : good (n+1) (x + (2:ℤ)^1536*y) = true) :
    0 ≤ x ∧ good n y = true := by
  have first : cover (n+1) % 2^1536 = 2^1535-1 := by
    rw [decode_cover, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by decide)]
  have rest : cover (n+1) / 2^1536 = cover n := by
    rw [decode_cover, Nat.add_mul_div_left _ _ (by decide), Nat.div_eq_of_lt (by decide),
        Nat.zero_add]
  rw [good, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at ok
  have lo := congrArg (fun z : ℕ => z % 2^1536) ok.2
  rw [Nat.and_mod_two_pow, first] at lo
  have hi := congrArg (fun z : ℕ => z / 2^1536) ok.2
  rw [Nat.and_div_two_pow, rest] at hi
  have hw : (x + (2:ℤ)^1536*y).toNat % 2^1536 ≤ 2^1535-1 :=
    le_trans (le_of_eq lo.symm) Nat.and_le_right
  have ht : 0 ≤ x ∧ 0 ≤ y ∧ (x + (2:ℤ)^1536*y).toNat / 2^1536 = y.toNat := by
    have h := abs_lt.mp mag
    have ok' := ok.1
    omega
  rw [ht.2.2] at hi
  refine ⟨ht.1, ?_⟩
  rw [good, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  exact ⟨ht.2.1, hi⟩

theorem series_nonneg {n : ℕ} (f : ℕ → ℤ) (mag : ∀ i < n, |f i| < (2:ℤ)^1535)
    (ok : good n (series n f) = true) : ∀ i < n, 0 ≤ f i := by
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


def slice (b pos len : ℕ) : ℕ := (b >>> (1536*pos)) % (2^(1536*len))
def digit (b pos : ℕ) : ℤ := ((slice b pos 1 : ℕ) : ℤ)

theorem slice_series (b pos len : ℕ) :
    (slice b pos len:ℤ) = series len (fun i ↦ digit b (pos+i)) := by
  induction len generalizing pos with
  | zero => simp [slice,series]
  | succ n ih =>
    rw [decode_head,Nat.add_zero]
    have a : (fun j ↦ digit b (pos+(j+1))) = fun j ↦ digit b ((pos+1)+j) :=
      funext fun j ↦ by rw [show pos+(j+1) = (pos+1)+j by omega]
    rw [a,← ih,digit]
    simp only [slice,Nat.shiftRight_eq_div_pow,Nat.mul_succ,Nat.mul_zero,Nat.zero_add,Nat.add_zero]
    rw [pow_add,mul_comm (2^(1536*n):ℕ),Nat.mod_mul, pow_add,← Nat.div_div_eq_div_mul]
    push_cast
    rfl

theorem plus (n : ℕ) (f g : ℕ → ℤ) :
    series n (fun i ↦ f i + g i) = series n f + series n g := by
  simp [series,add_mul,Finset.sum_add_distrib]

theorem minus (n : ℕ) (f g : ℕ → ℤ) :
    series n (fun i ↦ f i - g i) = series n f - series n g := by
  simp [series,sub_mul,Finset.sum_sub_distrib]

theorem scale (n : ℕ) (c : ℤ) (f : ℕ → ℤ) :
    series n (fun i ↦ c * f i) = c * series n f := by
  simp [series,mul_assoc,Finset.mul_sum]

theorem const (n : ℕ) (c : ℤ) :
    series n (fun _ ↦ c) = c * repeated n := by
  simpa only [mul_one,repeated_series] using scale n c (fun _ ↦ 1)

open EdenQuad.Paid
theorem action (n : ℕ) (r : Row01) (f : Pt → ℕ → ℤ) :
    series n (fun i ↦ score01 r (fun p ↦ f p i)) =
      score01 r (fun p ↦ series n (f p)) := by
  induction r with
  | nil => simp [score01,series]
  | cons p r ih =>
    simp only [score01]
    rw [plus,scale,ih]

end EdenQuad.Packet
#print axioms EdenQuad.Packet.series_nonneg
#print axioms EdenQuad.Packet.slice_series
#print axioms EdenQuad.Packet.action
