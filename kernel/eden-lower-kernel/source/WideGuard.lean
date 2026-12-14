import WideDigits

/-! Replication of a scalar, exact guard predicates and lane-wise comparison. -/
namespace Wide.Width

variable {p n x y a i : Nat}

private def series (p : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => 1 + radix p * series p n

private theorem series_eq (p n : Nat) :
    series p n * (radix p - 1) + 1 = radix p ^ n := by
  induction n with
  | zero => simp [series]
  | succ k ih =>
    rw [series,Nat.add_mul,Nat.one_mul,Nat.mul_assoc,Nat.pow_succ',← ih,Nat.mul_add,
      Nat.mul_one]
    have := one_lt_radix p
    omega

private theorem ones_eq (p n : Nat) : ones p n = series p n := by
  rw [ones,Nat.shiftLeft_eq,Nat.one_mul,Nat.pow_mul]
  change (radix p ^ n - 1) / (radix p - 1) = series p n
  exact Nat.div_eq_of_eq_mul_left (Nat.sub_pos_of_lt (one_lt_radix p))
    (Nat.sub_eq_of_eq_add (series_eq p n).symm)

theorem ones_succ (p n : Nat) : ones p (n+1) = 1 + radix p * ones p n := by
  rw [ones_eq,ones_eq,series]

theorem splat_succ (p n a : Nat) :
    splat p (n+1) a = a + radix p * splat p n a := by
  rw [splat,splat,ones_succ]
  ring

private theorem splat_drop (n : Nat) (ha : a < radix p) :
    splat p (n+1) a / radix p = splat p n a := by
  rw [splat_succ,Nat.add_mul_div_left _ _ (radix_pos p),Nat.div_eq_of_lt ha,Nat.zero_add]

theorem splat_small (n : Nat) (ha : a < radix p) :
    splat p n a < 2 ^ ((p+1)*n) := by
  rw [Nat.pow_mul]
  change splat p n a < radix p ^ n
  induction n with
  | zero => simp [splat,ones_eq,series]
  | succ k ih =>
    rw [Nat.pow_succ,← Nat.div_lt_iff_lt_mul (radix_pos p),splat_drop k ha]
    exact ih

theorem lane_splat (ha : a < radix p) (hi : i < n) :
    lane p (splat p n a) i = a := by
  induction n generalizing i with
  | zero => omega
  | succ k ih =>
    cases i with
    | zero =>
      change tail p (splat p (k+1) a) 0 % radix p = a
      rw [tail_zero,splat_succ,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt ha]
    | succ i =>
      rw [Nat.add_comm i,← lane_shift_right p _ 1 i,Nat.mul_one,Nat.shiftRight_eq_div_pow]
      exact (congrArg (fun z ↦ lane p z i) (splat_drop k ha)).trans (ih (by omega))

theorem lane_ones (p : Nat) (hi : i < n) : lane p (ones p n) i = 1 := by
  simpa only [splat,Nat.one_mul] using lane_splat (one_lt_radix p) hi

theorem lane_high (small : x < 2 ^ ((p+1)*n)) (h : n ≤ i) : lane p x i = 0 := by
  change tail p x i % radix p = 0
  rw [(tail_zero_iff p x i).mpr (small.trans_le (Nat.pow_le_pow_right (by decide)
    (Nat.mul_le_mul_left _ h))),Nat.zero_mod]

theorem payload_lt (p : Nat) : 2^p < radix p := by
  rw [radix,Nat.pow_succ]
  have := Nat.pow_pos (n := p) (show (0:Nat) < 2 by decide)
  omega

theorem guard_eq (p n : Nat) : guard p n = splat p n (2^p) := by
  rw [guard,Nat.shiftLeft_eq,splat,Nat.mul_comm]

theorem lane_guard (p : Nat) (hi : i < n) : lane p (guard p n) i = 2^p := by
  rw [guard_eq]
  exact lane_splat (payload_lt p) hi

theorem guard_small (p n : Nat) : guard p n < 2 ^ ((p+1)*n) := by
  rw [guard_eq]
  exact splat_small _ (payload_lt p)

private theorem guard_value (p x i : Nat) :
    (lane p x i &&& 2^p) = if lane p x i < 2^p then 0 else 2^p := by
  apply Nat.eq_of_testBit_eq
  intro j
  rw [Nat.testBit_and,Nat.testBit_two_pow]
  by_cases e : p = j
  · subst j
    split
    next h => simp [Nat.testBit_lt_two_pow h]
    next h =>
      have bit := Nat.testBit_of_two_pow_le_and_two_pow_add_one_gt
        (Nat.le_of_not_gt h) (lane_lt p x i)
      simp [bit]
  · split <;> simp [e]

theorem fits_iff (p n x : Nat) :
    fits p n x = true ↔ ∀ i < n, lane p x i < 2^p := by
  rw [fits,beq_iff_eq]
  constructor
  · intro eq i hi
    have e := congrArg (fun z ↦ lane p z i) eq
    simp only [lane_and,lane_guard p hi,guard_value,lane_zero] at e
    by_contra bad
    rw [if_neg bad] at e
    exact (Nat.pow_pos (by decide : (0:Nat) < 2)).ne' e
  · intro h
    apply eq_of_lanes p
    intro i
    rw [lane_and,lane_zero]
    by_cases hi : i < n
    · rw [lane_guard p hi,guard_value,if_pos (h i hi)]
    · rw [lane_high (guard_small p n) (Nat.le_of_not_gt hi),Nat.and_zero]

theorem guards_set_iff (p n x : Nat) :
    (x &&& guard p n) = guard p n ↔ ∀ i < n, 2^p ≤ lane p x i := by
  constructor
  · intro eq i hi
    have e := congrArg (fun z ↦ lane p z i) eq
    simp only [lane_and,lane_guard p hi,guard_value] at e
    by_contra bad
    rw [if_pos (Nat.lt_of_not_ge bad)] at e
    exact (Nat.pow_pos (by decide : (0:Nat) < 2)).ne e
  · intro h
    apply eq_of_lanes p
    intro i
    rw [lane_and]
    by_cases hi : i < n
    · rw [lane_guard p hi,guard_value,if_neg (Nat.not_lt_of_ge (h i hi))]
    · rw [lane_high (guard_small p n) (Nat.le_of_not_gt hi),Nat.and_zero]

theorem guarded_lane (hy : fits p n y = true) (hi : i < n) :
    lane p (y ||| guard p n) i = lane p y i + 2^p := by
  rw [lane_or,lane_guard p hi,Nat.or_two_pow_eq_add_of_lt ((fits_iff p n y).mp hy i hi)]

private theorem no_borrow (hx : fits p n x = true) (hy : fits p n y = true) :
    ∀ j < n, lane p x j ≤ lane p (y ||| guard p n) j := by
  intro j hj
  rw [guarded_lane hy hj]
  have := (fits_iff p n x).mp hx j hj
  omega

theorem guarded_sub (hx : fits p n x = true) (hy : fits p n y = true)
    (hxy : x ≤ y ||| guard p n) (hi : i < n) :
    lane p ((y ||| guard p n) - x) i = lane p y i + 2^p - lane p x i := by
  rw [lane_sub hxy (no_borrow hx hy) hi,guarded_lane hy hi]

/-- A true result suffices even with high garbage. A global underflow produces zero,
and a zero word cannot pass the comparison for a nonempty collection of lanes. -/
theorem leAll_sound (hx : fits p n x = true) (hy : fits p n y = true)
    (h : leAll p n x y = true) : ∀ i < n, lane p x i ≤ lane p y i := by
  intro i hi
  have g : 2^p ≤ lane p ((y ||| guard p n) - x) i :=
    (guards_set_iff p n _).mp (beq_iff_eq.mp h) i hi
  have pos := Nat.pow_pos (n := p) (by decide : (0:Nat) < 2)
  by_cases ok : x ≤ y ||| guard p n
  · rw [guarded_sub hx hy ok hi] at g
    omega
  · rw [Nat.sub_eq_zero_of_le (Nat.le_of_not_ge ok),lane_zero] at g
    omega

theorem leAll_iff (small : x < 2 ^ ((p+1)*n))
    (hx : fits p n x = true) (hy : fits p n y = true) :
    leAll p n x y = true ↔ ∀ i < n, lane p x i ≤ lane p y i := by
  refine ⟨leAll_sound hx hy,fun h ↦ beq_iff_eq.mpr ((guards_set_iff p n _).mpr ?_)⟩
  intro i hi
  rw [guarded_sub hx hy (le_of_lanes small (no_borrow hx hy)) hi]
  have := h i hi
  omega

end Wide.Width
